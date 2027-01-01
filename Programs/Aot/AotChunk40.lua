-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x4c33c] = function(S)
        -- 0x0004c33c ADDI
        S.R17 = BitAnd((S.R15 + (92)), 0xFFFFFFFF)
        -- 0x0004c340 ADDI
        S.R28 = BitAnd((S.R15 + (91)), 0xFFFFFFFF)
        -- 0x0004c344 SLLI
        S.R10 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004c348 JAL
        S.pc = 0x4bdd4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c33c] = 4

EsoDoom.AotBlocks[0x4c34c] = function(S)
        -- 0x0004c34c LW
        S.R15 = S.mem[(S.R30 + (8))] or 0
        -- 0x0004c350 ADDI
        S.R17 = BitAnd((S.R17 + (-1)), 0xFFFFFFFF)
        -- 0x0004c354 BNE
        if S.R15 ~= S.R30 then S.pc = 0x4c560 else S.pc = 0x4c358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c34c] = 3

EsoDoom.AotBlocks[0x4c358] = function(S)
        -- 0x0004c358 ANDI
        S.R15 = EsoDoom.BitAnd(S.R17, 0x3)
        -- 0x0004c35c ADDI
        S.R30 = BitAnd((S.R30 + (-8)), 0xFFFFFFFF)
        -- 0x0004c360 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4c34c else S.pc = 0x4c364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c358] = 3

EsoDoom.AotBlocks[0x4c364] = function(S)
        -- 0x0004c364 LW
        S.R14 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004c368 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, 0xffffffff), 0xFFFFFFFF)
        -- 0x0004c36c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0004c370 SW
        S.mem[(S.R16 + (4))] = S.R15
        -- 0x0004c374 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004c378 ADDI
        S.R14 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0004c37c BGEU
        if S.R14 >= S.R15 then S.pc = 0x4bf44 else S.pc = 0x4c380 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c364] = 7

EsoDoom.AotBlocks[0x4c374] = function(S)
        -- 0x0004c374 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004c378 ADDI
        S.R14 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0004c37c BGEU
        if S.R14 >= S.R15 then S.pc = 0x4bf44 else S.pc = 0x4c380 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c374] = 3

EsoDoom.AotBlocks[0x4c380] = function(S)
        -- 0x0004c380 AND
        S.R14 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x0004c384 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4c398 else S.pc = 0x4c388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c380] = 2

EsoDoom.AotBlocks[0x4c388] = function(S)
        -- 0x0004c388 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004c38c AND
        S.R14 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x0004c390 ADDI
        S.R31 = BitAnd((S.R31 + (4)), 0xFFFFFFFF)
        -- 0x0004c394 BEQ
        if S.R14 == S.R0 then S.pc = 0x4c388 else S.pc = 0x4c398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c388] = 4

EsoDoom.AotBlocks[0x4c398] = function(S)
        -- 0x0004c398 ADDI
        S.R17 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0004c39c JAL
        S.pc = 0x4becc
        return
end
EsoDoom.AotBlockInsnCounts[0x4c398] = 2

EsoDoom.AotBlocks[0x4c3a0] = function(S)
        -- 0x0004c3a0 ADDI
        S.R11 = BitAnd((S.R11 + (16)), 0xFFFFFFFF)
        -- 0x0004c3a4 JAL
        S.pc = 0x4bf88
        return
end
EsoDoom.AotBlockInsnCounts[0x4c3a0] = 2

EsoDoom.AotBlocks[0x4c3a8] = function(S)
        -- 0x0004c3a8 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004c3ac ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004c3b0 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x0004c3b4 OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, S.R14), 0xFFFFFFFF)
        -- 0x0004c3b8 SW
        S.mem[(S.R16 + (4))] = S.R6
        -- 0x0004c3bc JAL
        S.pc = 0x4c1e4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c3a8] = 6

EsoDoom.AotBlocks[0x4c3c0] = function(S)
        -- 0x0004c3c0 ADD
        S.R12 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x0004c3c4 SUB
        S.R11 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x0004c3c8 SLLI
        S.R11 = BitAnd((S.R11 * 1048576), 0xFFFFFFFF)
        -- 0x0004c3cc SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 20), 0xFFFFFFFF)
        -- 0x0004c3d0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c3d4 SW
        S.mem[(S.R2 + (40))] = S.R29
        -- 0x0004c3d8 SW
        S.mem[(S.R2 + (36))] = S.R16
        -- 0x0004c3dc SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x0004c3e0 SW
        S.mem[(S.R2 + (28))] = S.R13
        -- 0x0004c3e4 SW
        S.mem[(S.R2 + (24))] = S.R6
        -- 0x0004c3e8 SW
        S.mem[(S.R2 + (20))] = S.R28
        -- 0x0004c3ec SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004c3f0 SW
        S.mem[(S.R2 + (16))] = S.R12
        -- 0x0004c3f4 JAL
        S.R1 = 0x4c3f8
        S.pc = 0x54564
        return
end
EsoDoom.AotBlockInsnCounts[0x4c3c0] = 14

EsoDoom.AotBlocks[0x4c3f8] = function(S)
        -- 0x0004c3f8 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004c3fc ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004c400 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c404 LW
        S.R28 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c408 LW
        S.R6 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c40c LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c410 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004c414 LW
        S.R16 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004c418 LW
        S.R29 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004c41c BNE
        if S.R14 ~= S.R10 then S.pc = 0x4c088 else S.pc = 0x4c420 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c3f8] = 10

EsoDoom.AotBlocks[0x4c420] = function(S)
        -- 0x0004c420 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004c424 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004c428 JAL
        S.pc = 0x4c088
        return
end
EsoDoom.AotBlockInsnCounts[0x4c420] = 3

EsoDoom.AotBlocks[0x4c42c] = function(S)
        -- 0x0004c42c ADDI
        S.R11 = BitAnd((S.R0 + (84)), 0xFFFFFFFF)
        -- 0x0004c430 BLTU
        if S.R11 < S.R12 then S.pc = 0x4c4ac else S.pc = 0x4c434 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c42c] = 2

EsoDoom.AotBlocks[0x4c434] = function(S)
        -- 0x0004c434 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 12), 0xFFFFFFFF)
        -- 0x0004c438 ADDI
        S.R10 = BitAnd((S.R12 + (111)), 0xFFFFFFFF)
        -- 0x0004c43c SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004c440 ADDI
        S.R11 = BitAnd((S.R12 + (110)), 0xFFFFFFFF)
        -- 0x0004c444 JAL
        S.pc = 0x4c1b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c434] = 5

EsoDoom.AotBlocks[0x4c448] = function(S)
        -- 0x0004c448 ADDI
        S.R14 = BitAnd((S.R0 + (340)), 0xFFFFFFFF)
        -- 0x0004c44c BLTU
        if S.R14 < S.R15 then S.pc = 0x4c4c8 else S.pc = 0x4c450 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c448] = 2

EsoDoom.AotBlocks[0x4c450] = function(S)
        -- 0x0004c450 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 15), 0xFFFFFFFF)
        -- 0x0004c454 ADDI
        S.R17 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x0004c458 ADDI
        S.R28 = BitAnd((S.R15 + (119)), 0xFFFFFFFF)
        -- 0x0004c45c SLLI
        S.R10 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004c460 JAL
        S.pc = 0x4bdd4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c450] = 5

EsoDoom.AotBlocks[0x4c464] = function(S)
        -- 0x0004c464 AUIPC
        S.R29 = 0x4cc464
        -- 0x0004c468 ADDI
        S.R29 = BitAnd((S.R29 + (-1520)), 0xFFFFFFFF)
        -- 0x0004c46c LW
        S.R12 = S.mem[(S.R29 + (0))] or 0
        -- 0x0004c470 ADD
        S.R12 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0004c474 SW
        S.mem[(S.R29 + (0))] = S.R12
        -- 0x0004c478 JAL
        S.pc = 0x4bfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c464] = 6

EsoDoom.AotBlocks[0x4c47c] = function(S)
        -- 0x0004c47c SLLI
        S.R10 = BitAnd((S.R10 * 1048576), 0xFFFFFFFF)
        -- 0x0004c480 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4bfe8 else S.pc = 0x4c484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c47c] = 2

EsoDoom.AotBlocks[0x4c484] = function(S)
        -- 0x0004c484 LW
        S.R28 = S.mem[(S.R16 + (8))] or 0
        -- 0x0004c488 ADD
        S.R11 = BitAnd((S.R6 + S.R11), 0xFFFFFFFF)
        -- 0x0004c48c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R11, 0x1), 0xFFFFFFFF)
        -- 0x0004c490 SW
        S.mem[(S.R28 + (4))] = S.R14
        -- 0x0004c494 JAL
        S.pc = 0x4c0e4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c484] = 5

EsoDoom.AotBlocks[0x4c498] = function(S)
        -- 0x0004c498 SW
        S.mem[(S.R30 + (0))] = S.R28
        -- 0x0004c49c JAL
        S.pc = 0x4c000
        return
end
EsoDoom.AotBlockInsnCounts[0x4c498] = 2

EsoDoom.AotBlocks[0x4c4a0] = function(S)
        -- 0x0004c4a0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004c4a4 SW
        S.mem[(S.R28 + (4))] = S.R15
        -- 0x0004c4a8 JAL
        S.pc = 0x4c330
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4a0] = 3

EsoDoom.AotBlocks[0x4c4ac] = function(S)
        -- 0x0004c4ac ADDI
        S.R11 = BitAnd((S.R0 + (340)), 0xFFFFFFFF)
        -- 0x0004c4b0 BLTU
        if S.R11 < S.R12 then S.pc = 0x4c528 else S.pc = 0x4c4b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4ac] = 2

EsoDoom.AotBlocks[0x4c4b4] = function(S)
        -- 0x0004c4b4 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 15), 0xFFFFFFFF)
        -- 0x0004c4b8 ADDI
        S.R10 = BitAnd((S.R12 + (120)), 0xFFFFFFFF)
        -- 0x0004c4bc SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004c4c0 ADDI
        S.R11 = BitAnd((S.R12 + (119)), 0xFFFFFFFF)
        -- 0x0004c4c4 JAL
        S.pc = 0x4c1b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4b4] = 5

EsoDoom.AotBlocks[0x4c4c8] = function(S)
        -- 0x0004c4c8 ADDI
        S.R14 = BitAnd((S.R0 + (1364)), 0xFFFFFFFF)
        -- 0x0004c4cc BLTU
        if S.R14 < S.R15 then S.pc = 0x4c544 else S.pc = 0x4c4d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4c8] = 2

EsoDoom.AotBlocks[0x4c4cc] = function(S)
        -- 0x0004c4cc BLTU
        if S.R14 < S.R15 then S.pc = 0x4c544 else S.pc = 0x4c4d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4cc] = 1

EsoDoom.AotBlocks[0x4c4d0] = function(S)
        -- 0x0004c4d0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 18), 0xFFFFFFFF)
        -- 0x0004c4d4 ADDI
        S.R17 = BitAnd((S.R15 + (125)), 0xFFFFFFFF)
        -- 0x0004c4d8 ADDI
        S.R28 = BitAnd((S.R15 + (124)), 0xFFFFFFFF)
        -- 0x0004c4dc SLLI
        S.R10 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004c4e0 JAL
        S.pc = 0x4bdd4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4d0] = 5

EsoDoom.AotBlocks[0x4c4e4] = function(S)
        -- 0x0004c4e4 ADDI
        S.R30 = BitAnd((S.R30 + (-8)), 0xFFFFFFFF)
        -- 0x0004c4e8 ADD
        S.R14 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x0004c4ec ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004c4f0 JAL
        S.pc = 0x4c088
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4e4] = 4

EsoDoom.AotBlocks[0x4c4f4] = function(S)
        -- 0x0004c4f4 ADDI
        S.R11 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c4f8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c4fc SW
        S.mem[(S.R2 + (20))] = S.R29
        -- 0x0004c500 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x0004c504 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0004c508 JAL
        S.R1 = 0x4c50c
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4f4] = 6

EsoDoom.AotBlocks[0x4c50c] = function(S)
        -- 0x0004c50c LW
        S.R16 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004c510 LW
        S.R29 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c514 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c518 LW
        S.R28 = S.mem[(S.R16 + (8))] or 0
        -- 0x0004c51c LW
        S.R12 = S.mem[(S.R29 + (0))] or 0
        -- 0x0004c520 LW
        S.R14 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c524 JAL
        S.pc = 0x4c0e4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c50c] = 7

EsoDoom.AotBlocks[0x4c528] = function(S)
        -- 0x0004c528 ADDI
        S.R11 = BitAnd((S.R0 + (1364)), 0xFFFFFFFF)
        -- 0x0004c52c BLTU
        if S.R11 < S.R12 then S.pc = 0x4c554 else S.pc = 0x4c530 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c528] = 2

EsoDoom.AotBlocks[0x4c530] = function(S)
        -- 0x0004c530 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 18), 0xFFFFFFFF)
        -- 0x0004c534 ADDI
        S.R10 = BitAnd((S.R12 + (125)), 0xFFFFFFFF)
        -- 0x0004c538 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004c53c ADDI
        S.R11 = BitAnd((S.R12 + (124)), 0xFFFFFFFF)
        -- 0x0004c540 JAL
        S.pc = 0x4c1b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c530] = 5

EsoDoom.AotBlocks[0x4c544] = function(S)
        -- 0x0004c544 ADDI
        S.R10 = BitAnd((S.R0 + (1016)), 0xFFFFFFFF)
        -- 0x0004c548 ADDI
        S.R17 = BitAnd((S.R0 + (127)), 0xFFFFFFFF)
        -- 0x0004c54c ADDI
        S.R28 = BitAnd((S.R0 + (126)), 0xFFFFFFFF)
        -- 0x0004c550 JAL
        S.pc = 0x4bdd4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c544] = 4

EsoDoom.AotBlocks[0x4c554] = function(S)
        -- 0x0004c554 ADDI
        S.R10 = BitAnd((S.R0 + (1016)), 0xFFFFFFFF)
        -- 0x0004c558 ADDI
        S.R11 = BitAnd((S.R0 + (126)), 0xFFFFFFFF)
        -- 0x0004c55c JAL
        S.pc = 0x4c1b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c554] = 3

EsoDoom.AotBlocks[0x4c560] = function(S)
        -- 0x0004c560 LW
        S.R15 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004c564 JAL
        S.pc = 0x4c374
        return
end
EsoDoom.AotBlockInsnCounts[0x4c560] = 2

EsoDoom.AotBlocks[0x4c568] = function(S)
        -- 0x0004c568 ADDI
        S.R10 = BitAnd((S.R3 + (796)), 0xFFFFFFFF)
        -- 0x0004c56c JAL
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x4c568] = 2

EsoDoom.AotBlocks[0x4c570] = function(S)
        -- 0x0004c570 ADDI
        S.R10 = BitAnd((S.R3 + (796)), 0xFFFFFFFF)
        -- 0x0004c574 JAL
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x4c570] = 2

EsoDoom.AotBlocks[0x4c578] = function(S)
        -- 0x0004c578 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004c57c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0004c580 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004c584 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004c588 JAL
        S.pc = 0x4c58c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c578] = 5

EsoDoom.AotBlocks[0x4c58c] = function(S)
        -- 0x0004c58c BEQ
        if S.R11 == S.R0 then S.pc = 0x4c778 else S.pc = 0x4c590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c58c] = 1

EsoDoom.AotBlocks[0x4c590] = function(S)
        -- 0x0004c590 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004c594 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004c598 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004c59c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004c5a0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004c5a4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004c5a8 SW
        S.mem[(S.R2 + (0))] = S.R12
        -- 0x0004c5ac JAL
        S.R1 = 0x4c5b0
        S.pc = 0x4c568
        return
end
EsoDoom.AotBlockInsnCounts[0x4c590] = 8

EsoDoom.AotBlocks[0x4c5b0] = function(S)
        -- 0x0004c5b0 LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004c5b4 ADDI
        S.R14 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0004c5b8 ADDI
        S.R15 = BitAnd((S.R11 + (11)), 0xFFFFFFFF)
        -- 0x0004c5bc BGEU
        if S.R14 >= S.R15 then S.pc = 0x4c6e8 else S.pc = 0x4c5c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5b0] = 4

EsoDoom.AotBlocks[0x4c5c0] = function(S)
        -- 0x0004c5c0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffff8)
        -- 0x0004c5c4 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004c5c8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0004c5cc BLTU
        if S.R15 < S.R11 then S.pc = 0x4c7b0 else S.pc = 0x4c5d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5c0] = 4

EsoDoom.AotBlocks[0x4c5cc] = function(S)
        -- 0x0004c5cc BLTU
        if S.R15 < S.R11 then S.pc = 0x4c7b0 else S.pc = 0x4c5d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5cc] = 1

EsoDoom.AotBlocks[0x4c5d0] = function(S)
        -- 0x0004c5d0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4c7b0 else S.pc = 0x4c5d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5d0] = 1

EsoDoom.AotBlocks[0x4c5d4] = function(S)
        -- 0x0004c5d4 LW
        S.R12 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004c5d8 ADDI
        S.R16 = BitAnd((S.R8 + (-8)), 0xFFFFFFFF)
        -- 0x0004c5dc ANDI
        S.R14 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004c5e0 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c70c else S.pc = 0x4c5e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5d4] = 4

EsoDoom.AotBlocks[0x4c5e4] = function(S)
        -- 0x0004c5e4 AUIPC
        S.R17 = 0x4905e4
        -- 0x0004c5e8 LW
        S.R17 = S.mem[(S.R17 + (2032))] or 0
        -- 0x0004c5ec ADD
        S.R6 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x0004c5f0 LW
        S.R10 = S.mem[(S.R6 + (4))] or 0
        -- 0x0004c5f4 BEQ
        if S.R17 == S.R6 then S.pc = 0x4c7d4 else S.pc = 0x4c5f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5e4] = 5

EsoDoom.AotBlocks[0x4c5f8] = function(S)
        -- 0x0004c5f8 ANDI
        S.R17 = EsoDoom.BitAnd(S.R10, 0xfffffffe)
        -- 0x0004c5fc ADD
        S.R17 = BitAnd((S.R6 + S.R17), 0xFFFFFFFF)
        -- 0x0004c600 LW
        S.R17 = S.mem[(S.R17 + (4))] or 0
        -- 0x0004c604 ANDI
        S.R17 = EsoDoom.BitAnd(S.R17, 0x1)
        -- 0x0004c608 BNE
        if S.R17 ~= S.R0 then S.pc = 0x4c75c else S.pc = 0x4c60c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5f8] = 5

EsoDoom.AotBlocks[0x4c60c] = function(S)
        -- 0x0004c60c ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffc)
        -- 0x0004c610 ADD
        S.R17 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0004c614 BGE
        do local a = S.R17; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c6f8 else S.pc = 0x4c618 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c60c] = 3

EsoDoom.AotBlocks[0x4c618] = function(S)
        -- 0x0004c618 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x0004c61c BNE
        if S.R12 ~= S.R0 then S.pc = 0x4c644 else S.pc = 0x4c620 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c618] = 2

EsoDoom.AotBlocks[0x4c620] = function(S)
        -- 0x0004c620 LW
        S.R28 = S.mem[(S.R8 + (-8))] or 0
        -- 0x0004c624 SUB
        S.R28 = BitAnd((S.R16 - S.R28), 0xFFFFFFFF)
        -- 0x0004c628 LW
        S.R12 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c62c ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004c630 ADD
        S.R10 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0004c634 ADD
        S.R17 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0004c638 BGE
        do local a = S.R17; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c964 else S.pc = 0x4c63c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c620] = 7

EsoDoom.AotBlocks[0x4c63c] = function(S)
        -- 0x0004c63c ADD
        S.R17 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004c640 BGE
        do local a = S.R17; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c8dc else S.pc = 0x4c644 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c63c] = 2

EsoDoom.AotBlocks[0x4c644] = function(S)
        -- 0x0004c644 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c648 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0004c64c SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x0004c650 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0004c654 JAL
        S.R1 = 0x4c658
        S.pc = 0x4bce0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c644] = 5

EsoDoom.AotBlocks[0x4c658] = function(S)
        -- 0x0004c658 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004c65c LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004c660 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004c664 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004c668 BEQ
        if S.R10 == S.R0 then S.pc = 0x4cac0 else S.pc = 0x4c66c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c658] = 5

EsoDoom.AotBlocks[0x4c66c] = function(S)
        -- 0x0004c66c LW
        S.R12 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004c670 ADDI
        S.R11 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x0004c674 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffe)
        -- 0x0004c678 ADD
        S.R12 = BitAnd((S.R16 + S.R12), 0xFFFFFFFF)
        -- 0x0004c67c BEQ
        if S.R12 == S.R11 then S.pc = 0x4c8a8 else S.pc = 0x4c680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c66c] = 5

EsoDoom.AotBlocks[0x4c680] = function(S)
        -- 0x0004c680 ADDI
        S.R12 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x0004c684 ADDI
        S.R15 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004c688 BLTU
        if S.R15 < S.R12 then S.pc = 0x4c950 else S.pc = 0x4c68c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c680] = 3

EsoDoom.AotBlocks[0x4c68c] = function(S)
        -- 0x0004c68c ADDI
        S.R14 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x0004c690 BLTU
        if S.R14 < S.R12 then S.pc = 0x4c8b8 else S.pc = 0x4c694 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c68c] = 2

EsoDoom.AotBlocks[0x4c694] = function(S)
        -- 0x0004c694 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004c698 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c69c LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x0004c6a0 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x0004c6a4 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004c6a8 SW
        S.mem[(S.R15 + (4))] = S.R12
        -- 0x0004c6ac LW
        S.R14 = S.mem[(S.R14 + (8))] or 0
        -- 0x0004c6b0 SW
        S.mem[(S.R15 + (8))] = S.R14
        -- 0x0004c6b4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c6b8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c6bc SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c6c0 JAL
        S.R1 = 0x4c6c4
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x4c694] = 12

EsoDoom.AotBlocks[0x4c69c] = function(S)
        -- 0x0004c69c LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x0004c6a0 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x0004c6a4 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004c6a8 SW
        S.mem[(S.R15 + (4))] = S.R12
        -- 0x0004c6ac LW
        S.R14 = S.mem[(S.R14 + (8))] or 0
        -- 0x0004c6b0 SW
        S.mem[(S.R15 + (8))] = S.R14
        -- 0x0004c6b4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c6b8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c6bc SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c6c0 JAL
        S.R1 = 0x4c6c4
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x4c69c] = 10

EsoDoom.AotBlocks[0x4c6b4] = function(S)
        -- 0x0004c6b4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c6b8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c6bc SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c6c0 JAL
        S.R1 = 0x4c6c4
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x4c6b4] = 4

EsoDoom.AotBlocks[0x4c6c4] = function(S)
        -- 0x0004c6c4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c6c8 JAL
        S.R1 = 0x4c6cc
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x4c6c4] = 2

EsoDoom.AotBlocks[0x4c6cc] = function(S)
        -- 0x0004c6cc LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004c6d0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c6d4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c6d8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c6dc ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c6e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004c6e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c6cc] = 7

EsoDoom.AotBlocks[0x4c6e8] = function(S)
        -- 0x0004c6e8 ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004c6ec ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c6f0 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004c6f4 JAL
        S.pc = 0x4c5cc
        return
end
EsoDoom.AotBlockInsnCounts[0x4c6e8] = 4

EsoDoom.AotBlocks[0x4c6f8] = function(S)
        -- 0x0004c6f8 LW
        S.R13 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004c6fc LW
        S.R12 = S.mem[(S.R6 + (8))] or 0
        -- 0x0004c700 ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c704 SW
        S.mem[(S.R12 + (12))] = S.R13
        -- 0x0004c708 SW
        S.mem[(S.R13 + (8))] = S.R12
        -- 0x0004c70c LW
        S.R13 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004c710 SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0004c714 ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004c718 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x0004c71c ADD
        S.R12 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x0004c720 BLTU
        if S.R11 < S.R10 then S.pc = 0x4c780 else S.pc = 0x4c724 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c6f8] = 11

EsoDoom.AotBlocks[0x4c70c] = function(S)
        -- 0x0004c70c LW
        S.R13 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004c710 SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0004c714 ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004c718 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x0004c71c ADD
        S.R12 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x0004c720 BLTU
        if S.R11 < S.R10 then S.pc = 0x4c780 else S.pc = 0x4c724 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c70c] = 6

EsoDoom.AotBlocks[0x4c724] = function(S)
        -- 0x0004c724 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0004c728 SW
        S.mem[(S.R16 + (4))] = S.R13
        -- 0x0004c72c LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x0004c730 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0004c734 SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x0004c738 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c73c JAL
        S.R1 = 0x4c740
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x4c724] = 7

EsoDoom.AotBlocks[0x4c738] = function(S)
        -- 0x0004c738 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c73c JAL
        S.R1 = 0x4c740
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x4c738] = 2

EsoDoom.AotBlocks[0x4c740] = function(S)
        -- 0x0004c740 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c744 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c748 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c74c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c750 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c754 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004c758 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c740] = 7

EsoDoom.AotBlocks[0x4c744] = function(S)
        -- 0x0004c744 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c748 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c74c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c750 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c754 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004c758 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c744] = 6

EsoDoom.AotBlocks[0x4c75c] = function(S)
        -- 0x0004c75c ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x0004c760 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4c644 else S.pc = 0x4c764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c75c] = 2

EsoDoom.AotBlocks[0x4c764] = function(S)
        -- 0x0004c764 LW
        S.R28 = S.mem[(S.R8 + (-8))] or 0
        -- 0x0004c768 SUB
        S.R28 = BitAnd((S.R16 - S.R28), 0xFFFFFFFF)
        -- 0x0004c76c LW
        S.R12 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c770 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004c774 JAL
        S.pc = 0x4c63c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c764] = 5

EsoDoom.AotBlocks[0x4c778] = function(S)
        -- 0x0004c778 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004c77c JAL
        S.pc = 0x4bce0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c778] = 2

EsoDoom.AotBlocks[0x4c780] = function(S)
        -- 0x0004c780 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004c784 SW
        S.mem[(S.R16 + (4))] = S.R13
        -- 0x0004c788 ADD
        S.R11 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0004c78c ORI
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, 0x1), 0xFFFFFFFF)
        -- 0x0004c790 SW
        S.mem[(S.R11 + (4))] = S.R10
        -- 0x0004c794 LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x0004c798 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004c79c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c7a0 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0004c7a4 SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x0004c7a8 JAL
        S.R1 = 0x4c7ac
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x4c780] = 11

EsoDoom.AotBlocks[0x4c7ac] = function(S)
        -- 0x0004c7ac JAL
        S.pc = 0x4c738
        return
end
EsoDoom.AotBlockInsnCounts[0x4c7ac] = 1

EsoDoom.AotBlocks[0x4c7b0] = function(S)
        -- 0x0004c7b0 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0004c7b4 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0004c7b8 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004c7bc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c7c0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c7c4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c7c8 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c7cc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004c7d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c7b0] = 9

EsoDoom.AotBlocks[0x4c7bc] = function(S)
        -- 0x0004c7bc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c7c0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c7c4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c7c8 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c7cc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004c7d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c7bc] = 6

EsoDoom.AotBlocks[0x4c7d4] = function(S)
        -- 0x0004c7d4 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffc)
        -- 0x0004c7d8 ADD
        S.R17 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0004c7dc ADDI
        S.R6 = BitAnd((S.R15 + (16)), 0xFFFFFFFF)
        -- 0x0004c7e0 BGE
        do local a = S.R17; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ca38 else S.pc = 0x4c7e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c7d4] = 4

EsoDoom.AotBlocks[0x4c7e4] = function(S)
        -- 0x0004c7e4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x0004c7e8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4c644 else S.pc = 0x4c7ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c7e4] = 2

EsoDoom.AotBlocks[0x4c7ec] = function(S)
        -- 0x0004c7ec LW
        S.R28 = S.mem[(S.R8 + (-8))] or 0
        -- 0x0004c7f0 SUB
        S.R28 = BitAnd((S.R16 - S.R28), 0xFFFFFFFF)
        -- 0x0004c7f4 LW
        S.R12 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c7f8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004c7fc ADD
        S.R10 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0004c800 ADD
        S.R17 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0004c804 BLT
        do local a = S.R17; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4c63c else S.pc = 0x4c808 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c7ec] = 7

EsoDoom.AotBlocks[0x4c808] = function(S)
        -- 0x0004c808 LW
        S.R13 = S.mem[(S.R28 + (12))] or 0
        -- 0x0004c80c LW
        S.R11 = S.mem[(S.R28 + (8))] or 0
        -- 0x0004c810 ADDI
        S.R12 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x0004c814 ADDI
        S.R14 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004c818 SW
        S.mem[(S.R11 + (12))] = S.R13
        -- 0x0004c81c SW
        S.mem[(S.R13 + (8))] = S.R11
        -- 0x0004c820 ADDI
        S.R13 = BitAnd((S.R28 + (8)), 0xFFFFFFFF)
        -- 0x0004c824 BLTU
        if S.R14 < S.R12 then S.pc = 0x4cb10 else S.pc = 0x4c828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c808] = 8

EsoDoom.AotBlocks[0x4c828] = function(S)
        -- 0x0004c828 ADDI
        S.R11 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x0004c82c ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c830 BGEU
        if S.R11 >= S.R12 then S.pc = 0x4c854 else S.pc = 0x4c834 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c828] = 3

EsoDoom.AotBlocks[0x4c834] = function(S)
        -- 0x0004c834 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c838 ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0004c83c SW
        S.mem[(S.R28 + (8))] = S.R11
        -- 0x0004c840 LW
        S.R11 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c844 SW
        S.mem[(S.R28 + (12))] = S.R11
        -- 0x0004c848 BLTU
        if S.R14 < S.R12 then S.pc = 0x4cb5c else S.pc = 0x4c84c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c834] = 6

EsoDoom.AotBlocks[0x4c84c] = function(S)
        -- 0x0004c84c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004c850 ADDI
        S.R14 = BitAnd((S.R28 + (16)), 0xFFFFFFFF)
        -- 0x0004c854 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c858 SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0004c85c LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c860 SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x0004c864 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c868 SW
        S.mem[(S.R14 + (8))] = S.R12
        -- 0x0004c86c ADD
        S.R12 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0004c870 SUB
        S.R14 = BitAnd((S.R17 - S.R15), 0xFFFFFFFF)
        -- 0x0004c874 AUIPC
        S.R11 = 0x490874
        -- 0x0004c878 SW
        S.mem[(S.R11 + (1376))] = S.R12
        -- 0x0004c87c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0004c880 SW
        S.mem[(S.R12 + (4))] = S.R14
        -- 0x0004c884 LW
        S.R14 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c888 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c88c SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c890 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004c894 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004c898 SW
        S.mem[(S.R28 + (4))] = S.R15
        -- 0x0004c89c JAL
        S.R1 = 0x4c8a0
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x4c84c] = 21

EsoDoom.AotBlocks[0x4c854] = function(S)
        -- 0x0004c854 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c858 SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0004c85c LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c860 SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x0004c864 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c868 SW
        S.mem[(S.R14 + (8))] = S.R12
        -- 0x0004c86c ADD
        S.R12 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0004c870 SUB
        S.R14 = BitAnd((S.R17 - S.R15), 0xFFFFFFFF)
        -- 0x0004c874 AUIPC
        S.R11 = 0x490874
        -- 0x0004c878 SW
        S.mem[(S.R11 + (1376))] = S.R12
        -- 0x0004c87c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0004c880 SW
        S.mem[(S.R12 + (4))] = S.R14
        -- 0x0004c884 LW
        S.R14 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c888 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c88c SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c890 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004c894 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004c898 SW
        S.mem[(S.R28 + (4))] = S.R15
        -- 0x0004c89c JAL
        S.R1 = 0x4c8a0
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x4c854] = 19

EsoDoom.AotBlocks[0x4c86c] = function(S)
        -- 0x0004c86c ADD
        S.R12 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0004c870 SUB
        S.R14 = BitAnd((S.R17 - S.R15), 0xFFFFFFFF)
        -- 0x0004c874 AUIPC
        S.R11 = 0x490874
        -- 0x0004c878 SW
        S.mem[(S.R11 + (1376))] = S.R12
        -- 0x0004c87c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0004c880 SW
        S.mem[(S.R12 + (4))] = S.R14
        -- 0x0004c884 LW
        S.R14 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c888 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c88c SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c890 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004c894 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004c898 SW
        S.mem[(S.R28 + (4))] = S.R15
        -- 0x0004c89c JAL
        S.R1 = 0x4c8a0
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x4c86c] = 13

EsoDoom.AotBlocks[0x4c8a0] = function(S)
        -- 0x0004c8a0 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004c8a4 JAL
        S.pc = 0x4c744
        return
end
EsoDoom.AotBlockInsnCounts[0x4c8a0] = 2

EsoDoom.AotBlocks[0x4c8a8] = function(S)
        -- 0x0004c8a8 LW
        S.R13 = S.mem[(S.R10 + (-4))] or 0
        -- 0x0004c8ac ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffc)
        -- 0x0004c8b0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0004c8b4 JAL
        S.pc = 0x4c70c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c8a8] = 4

EsoDoom.AotBlocks[0x4c8b8] = function(S)
        -- 0x0004c8b8 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c8bc ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0004c8c0 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x0004c8c4 LW
        S.R11 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c8c8 SW
        S.mem[(S.R10 + (4))] = S.R11
        -- 0x0004c8cc BLTU
        if S.R14 < S.R12 then S.pc = 0x4c9e8 else S.pc = 0x4c8d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c8b8] = 6

EsoDoom.AotBlocks[0x4c8d0] = function(S)
        -- 0x0004c8d0 ADDI
        S.R14 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004c8d4 ADDI
        S.R15 = BitAnd((S.R10 + (8)), 0xFFFFFFFF)
        -- 0x0004c8d8 JAL
        S.pc = 0x4c69c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c8d0] = 3

EsoDoom.AotBlocks[0x4c8dc] = function(S)
        -- 0x0004c8dc LW
        S.R13 = S.mem[(S.R28 + (12))] or 0
        -- 0x0004c8e0 LW
        S.R11 = S.mem[(S.R28 + (8))] or 0
        -- 0x0004c8e4 ADDI
        S.R12 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x0004c8e8 ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004c8ec SW
        S.mem[(S.R11 + (12))] = S.R13
        -- 0x0004c8f0 SW
        S.mem[(S.R13 + (8))] = S.R11
        -- 0x0004c8f4 ADDI
        S.R13 = BitAnd((S.R28 + (8)), 0xFFFFFFFF)
        -- 0x0004c8f8 BLTU
        if S.R10 < S.R12 then S.pc = 0x4ca08 else S.pc = 0x4c8fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c8dc] = 8

EsoDoom.AotBlocks[0x4c8fc] = function(S)
        -- 0x0004c8fc ADDI
        S.R11 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x0004c900 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c904 BGEU
        if S.R11 >= S.R12 then S.pc = 0x4c928 else S.pc = 0x4c908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c8fc] = 3

EsoDoom.AotBlocks[0x4c908] = function(S)
        -- 0x0004c908 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c90c ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0004c910 SW
        S.mem[(S.R28 + (8))] = S.R11
        -- 0x0004c914 LW
        S.R11 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c918 SW
        S.mem[(S.R28 + (12))] = S.R11
        -- 0x0004c91c BLTU
        if S.R14 < S.R12 then S.pc = 0x4caa0 else S.pc = 0x4c920 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c908] = 6

EsoDoom.AotBlocks[0x4c920] = function(S)
        -- 0x0004c920 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004c924 ADDI
        S.R14 = BitAnd((S.R28 + (16)), 0xFFFFFFFF)
        -- 0x0004c928 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c92c SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0004c930 LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c934 SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x0004c938 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c93c SW
        S.mem[(S.R14 + (8))] = S.R12
        -- 0x0004c940 ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c944 ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c948 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c94c JAL
        S.pc = 0x4c70c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c920] = 12

EsoDoom.AotBlocks[0x4c928] = function(S)
        -- 0x0004c928 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c92c SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0004c930 LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c934 SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x0004c938 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c93c SW
        S.mem[(S.R14 + (8))] = S.R12
        -- 0x0004c940 ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c944 ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c948 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c94c JAL
        S.pc = 0x4c70c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c928] = 10

EsoDoom.AotBlocks[0x4c940] = function(S)
        -- 0x0004c940 ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c944 ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c948 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c94c JAL
        S.pc = 0x4c70c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c940] = 4

EsoDoom.AotBlocks[0x4c950] = function(S)
        -- 0x0004c950 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c954 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x0004c958 JAL
        S.R1 = 0x4c95c
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x4c950] = 3

EsoDoom.AotBlocks[0x4c95c] = function(S)
        -- 0x0004c95c LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004c960 JAL
        S.pc = 0x4c6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c95c] = 2

EsoDoom.AotBlocks[0x4c964] = function(S)
        -- 0x0004c964 LW
        S.R13 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004c968 LW
        S.R11 = S.mem[(S.R6 + (8))] or 0
        -- 0x0004c96c ADDI
        S.R12 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x0004c970 ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004c974 SW
        S.mem[(S.R11 + (12))] = S.R13
        -- 0x0004c978 SW
        S.mem[(S.R13 + (8))] = S.R11
        -- 0x0004c97c LW
        S.R14 = S.mem[(S.R28 + (12))] or 0
        -- 0x0004c980 LW
        S.R13 = S.mem[(S.R28 + (8))] or 0
        -- 0x0004c984 ADDI
        S.R16 = BitAnd((S.R28 + (8)), 0xFFFFFFFF)
        -- 0x0004c988 SW
        S.mem[(S.R13 + (12))] = S.R14
        -- 0x0004c98c SW
        S.mem[(S.R14 + (8))] = S.R13
        -- 0x0004c990 BLTU
        if S.R10 < S.R12 then S.pc = 0x4ca70 else S.pc = 0x4c994 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c964] = 12

EsoDoom.AotBlocks[0x4c974] = function(S)
        -- 0x0004c974 SW
        S.mem[(S.R11 + (12))] = S.R13
        -- 0x0004c978 SW
        S.mem[(S.R13 + (8))] = S.R11
        -- 0x0004c97c LW
        S.R14 = S.mem[(S.R28 + (12))] or 0
        -- 0x0004c980 LW
        S.R13 = S.mem[(S.R28 + (8))] or 0
        -- 0x0004c984 ADDI
        S.R16 = BitAnd((S.R28 + (8)), 0xFFFFFFFF)
        -- 0x0004c988 SW
        S.mem[(S.R13 + (12))] = S.R14
        -- 0x0004c98c SW
        S.mem[(S.R14 + (8))] = S.R13
        -- 0x0004c990 BLTU
        if S.R10 < S.R12 then S.pc = 0x4ca70 else S.pc = 0x4c994 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c974] = 8

EsoDoom.AotBlocks[0x4c994] = function(S)
        -- 0x0004c994 ADDI
        S.R13 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x0004c998 ADDI
        S.R14 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004c99c BGEU
        if S.R13 >= S.R12 then S.pc = 0x4c9c0 else S.pc = 0x4c9a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c994] = 3

EsoDoom.AotBlocks[0x4c9a0] = function(S)
        -- 0x0004c9a0 LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c9a4 ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0004c9a8 SW
        S.mem[(S.R28 + (8))] = S.R13
        -- 0x0004c9ac LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c9b0 SW
        S.mem[(S.R28 + (12))] = S.R13
        -- 0x0004c9b4 BLTU
        if S.R14 < S.R12 then S.pc = 0x4caec else S.pc = 0x4c9b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c9a0] = 6

EsoDoom.AotBlocks[0x4c9b8] = function(S)
        -- 0x0004c9b8 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004c9bc ADDI
        S.R14 = BitAnd((S.R28 + (16)), 0xFFFFFFFF)
        -- 0x0004c9c0 LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c9c4 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x0004c9c8 LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c9cc SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0004c9d0 LW
        S.R13 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c9d4 SW
        S.mem[(S.R14 + (8))] = S.R13
        -- 0x0004c9d8 ADDI
        S.R8 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004c9dc ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c9e0 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c9e4 JAL
        S.pc = 0x4c70c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c9b8] = 12

EsoDoom.AotBlocks[0x4c9c0] = function(S)
        -- 0x0004c9c0 LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c9c4 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x0004c9c8 LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c9cc SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0004c9d0 LW
        S.R13 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c9d4 SW
        S.mem[(S.R14 + (8))] = S.R13
        -- 0x0004c9d8 ADDI
        S.R8 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004c9dc ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c9e0 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c9e4 JAL
        S.pc = 0x4c70c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c9c0] = 10

EsoDoom.AotBlocks[0x4c9d8] = function(S)
        -- 0x0004c9d8 ADDI
        S.R8 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004c9dc ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c9e0 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c9e4 JAL
        S.pc = 0x4c70c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c9d8] = 4

EsoDoom.AotBlocks[0x4c9e8] = function(S)
        -- 0x0004c9e8 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c9ec SW
        S.mem[(S.R10 + (8))] = S.R14
        -- 0x0004c9f0 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004c9f4 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x0004c9f8 BEQ
        if S.R12 == S.R15 then S.pc = 0x4cad0 else S.pc = 0x4c9fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c9e8] = 5

EsoDoom.AotBlocks[0x4c9fc] = function(S)
        -- 0x0004c9fc ADDI
        S.R14 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0004ca00 ADDI
        S.R15 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x0004ca04 JAL
        S.pc = 0x4c69c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c9fc] = 3

EsoDoom.AotBlocks[0x4ca08] = function(S)
        -- 0x0004ca08 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004ca0c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ca10 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004ca14 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0004ca18 SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x0004ca1c SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004ca20 JAL
        S.R1 = 0x4ca24
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca08] = 7

EsoDoom.AotBlocks[0x4ca24] = function(S)
        -- 0x0004ca24 LW
        S.R28 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004ca28 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ca2c LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004ca30 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004ca34 JAL
        S.pc = 0x4c940
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca24] = 5

EsoDoom.AotBlocks[0x4ca38] = function(S)
        -- 0x0004ca38 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0004ca3c SUB
        S.R14 = BitAnd((S.R17 - S.R15), 0xFFFFFFFF)
        -- 0x0004ca40 AUIPC
        S.R13 = 0x490a40
        -- 0x0004ca44 SW
        S.mem[(S.R13 + (916))] = S.R16
        -- 0x0004ca48 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0004ca4c SW
        S.mem[(S.R16 + (4))] = S.R14
        -- 0x0004ca50 LW
        S.R14 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004ca54 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004ca58 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004ca5c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004ca60 SW
        S.mem[(S.R8 + (-4))] = S.R15
        -- 0x0004ca64 JAL
        S.R1 = 0x4ca68
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca38] = 12

EsoDoom.AotBlocks[0x4ca68] = function(S)
        -- 0x0004ca68 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ca6c JAL
        S.pc = 0x4c744
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca68] = 2

EsoDoom.AotBlocks[0x4ca70] = function(S)
        -- 0x0004ca70 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004ca74 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ca78 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004ca7c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0004ca80 SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x0004ca84 SW
        S.mem[(S.R2 + (0))] = S.R16
        -- 0x0004ca88 JAL
        S.R1 = 0x4ca8c
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca70] = 7

EsoDoom.AotBlocks[0x4ca8c] = function(S)
        -- 0x0004ca8c LW
        S.R16 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004ca90 LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004ca94 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ca98 LW
        S.R28 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004ca9c JAL
        S.pc = 0x4c9d8
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca8c] = 5

EsoDoom.AotBlocks[0x4caa0] = function(S)
        -- 0x0004caa0 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004caa4 SW
        S.mem[(S.R28 + (16))] = S.R14
        -- 0x0004caa8 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004caac SW
        S.mem[(S.R28 + (20))] = S.R14
        -- 0x0004cab0 BEQ
        if S.R12 == S.R10 then S.pc = 0x4cb40 else S.pc = 0x4cab4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4caa0] = 5

EsoDoom.AotBlocks[0x4cab4] = function(S)
        -- 0x0004cab4 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0004cab8 ADDI
        S.R14 = BitAnd((S.R28 + (24)), 0xFFFFFFFF)
        -- 0x0004cabc JAL
        S.pc = 0x4c928
        return
end
EsoDoom.AotBlockInsnCounts[0x4cab4] = 3

EsoDoom.AotBlocks[0x4cac0] = function(S)
        -- 0x0004cac0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004cac4 JAL
        S.R1 = 0x4cac8
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x4cac0] = 2

EsoDoom.AotBlocks[0x4cac8] = function(S)
        -- 0x0004cac8 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cacc JAL
        S.pc = 0x4c7bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4cac8] = 2

EsoDoom.AotBlocks[0x4cad0] = function(S)
        -- 0x0004cad0 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004cad4 ADDI
        S.R14 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0004cad8 ADDI
        S.R15 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x0004cadc SW
        S.mem[(S.R10 + (16))] = S.R12
        -- 0x0004cae0 LW
        S.R12 = S.mem[(S.R8 + (20))] or 0
        -- 0x0004cae4 SW
        S.mem[(S.R10 + (20))] = S.R12
        -- 0x0004cae8 JAL
        S.pc = 0x4c69c
        return
end
EsoDoom.AotBlockInsnCounts[0x4cad0] = 7

EsoDoom.AotBlocks[0x4caec] = function(S)
        -- 0x0004caec LW
        S.R13 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004caf0 ADDI
        S.R14 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004caf4 SW
        S.mem[(S.R28 + (16))] = S.R13
        -- 0x0004caf8 LW
        S.R13 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004cafc SW
        S.mem[(S.R28 + (20))] = S.R13
        -- 0x0004cb00 BEQ
        if S.R12 == S.R14 then S.pc = 0x4cb80 else S.pc = 0x4cb04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4caec] = 6

EsoDoom.AotBlocks[0x4cb04] = function(S)
        -- 0x0004cb04 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0004cb08 ADDI
        S.R14 = BitAnd((S.R28 + (24)), 0xFFFFFFFF)
        -- 0x0004cb0c JAL
        S.pc = 0x4c9c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb04] = 3

EsoDoom.AotBlocks[0x4cb10] = function(S)
        -- 0x0004cb10 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004cb14 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004cb18 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004cb1c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0004cb20 SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x0004cb24 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004cb28 JAL
        S.R1 = 0x4cb2c
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb10] = 7

EsoDoom.AotBlocks[0x4cb2c] = function(S)
        -- 0x0004cb2c LW
        S.R28 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004cb30 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004cb34 LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cb38 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cb3c JAL
        S.pc = 0x4c86c
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb2c] = 5

EsoDoom.AotBlocks[0x4cb40] = function(S)
        -- 0x0004cb40 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004cb44 ADDI
        S.R14 = BitAnd((S.R28 + (32)), 0xFFFFFFFF)
        -- 0x0004cb48 ADDI
        S.R8 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0004cb4c SW
        S.mem[(S.R28 + (24))] = S.R12
        -- 0x0004cb50 LW
        S.R12 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004cb54 SW
        S.mem[(S.R28 + (28))] = S.R12
        -- 0x0004cb58 JAL
        S.pc = 0x4c928
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb40] = 7

EsoDoom.AotBlocks[0x4cb5c] = function(S)
        -- 0x0004cb5c LW
        S.R11 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004cb60 ADDI
        S.R14 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004cb64 SW
        S.mem[(S.R28 + (16))] = S.R11
        -- 0x0004cb68 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004cb6c SW
        S.mem[(S.R28 + (20))] = S.R11
        -- 0x0004cb70 BEQ
        if S.R12 == S.R14 then S.pc = 0x4cb9c else S.pc = 0x4cb74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb5c] = 6

EsoDoom.AotBlocks[0x4cb74] = function(S)
        -- 0x0004cb74 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0004cb78 ADDI
        S.R14 = BitAnd((S.R28 + (24)), 0xFFFFFFFF)
        -- 0x0004cb7c JAL
        S.pc = 0x4c854
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb74] = 3

EsoDoom.AotBlocks[0x4cb80] = function(S)
        -- 0x0004cb80 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004cb84 ADDI
        S.R14 = BitAnd((S.R28 + (32)), 0xFFFFFFFF)
        -- 0x0004cb88 ADDI
        S.R8 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0004cb8c SW
        S.mem[(S.R28 + (24))] = S.R13
        -- 0x0004cb90 LW
        S.R13 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004cb94 SW
        S.mem[(S.R28 + (28))] = S.R13
        -- 0x0004cb98 JAL
        S.pc = 0x4c9c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb80] = 7

EsoDoom.AotBlocks[0x4cb9c] = function(S)
        -- 0x0004cb9c LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004cba0 ADDI
        S.R14 = BitAnd((S.R28 + (32)), 0xFFFFFFFF)
        -- 0x0004cba4 ADDI
        S.R8 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0004cba8 SW
        S.mem[(S.R28 + (24))] = S.R12
        -- 0x0004cbac LW
        S.R12 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004cbb0 SW
        S.mem[(S.R28 + (28))] = S.R12
        -- 0x0004cbb4 JAL
        S.pc = 0x4c854
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb9c] = 7

EsoDoom.AotBlocks[0x4cbb8] = function(S)
        -- 0x0004cbb8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004cbbc SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004cbc0 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004cbc4 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x0004cbc8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004cbcc SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0004cbd0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004cbd4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004cbd8 ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004cbdc JAL
        S.R1 = 0x4cbe0
        S.pc = 0x58434
        return
end
EsoDoom.AotBlockInsnCounts[0x4cbb8] = 10

EsoDoom.AotBlocks[0x4cbe0] = function(S)
        -- 0x0004cbe0 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004cbe4 BEQ
        if S.R12 == S.R0 then S.pc = 0x4cc1c else S.pc = 0x4cbe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cbe0] = 2

EsoDoom.AotBlocks[0x4cbe8] = function(S)
        -- 0x0004cbe8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R9, 20), 0xFFFFFFFF)
        -- 0x0004cbec ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x7ff)
        -- 0x0004cbf0 ADDI
        S.R15 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x0004cbf4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004cbf8 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4cc1c else S.pc = 0x4cbfc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cbe8] = 5

EsoDoom.AotBlocks[0x4cbfc] = function(S)
        -- 0x0004cbfc SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x0004cc00 LUI
        S.R14 = 0x3ff00000
        -- 0x0004cc04 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cc08 ADD
        S.R13 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004cc0c SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0004cc10 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0004cc14 FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x0004cc18 OP_FP
        S.fpu.op_fp(10, 7, 10, 15, 9)
        -- 0x0004cc1c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004cc20 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004cc24 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004cc28 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004cc2c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cbfc] = 13

EsoDoom.AotBlocks[0x4cc1c] = function(S)
        -- 0x0004cc1c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004cc20 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004cc24 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004cc28 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004cc2c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cc1c] = 5

EsoDoom.AotBlocks[0x4cc30] = function(S)
        -- 0x0004cc30 ADDI
        S.R2 = BitAnd((S.R2 + (-160)), 0xFFFFFFFF)
        -- 0x0004cc34 SW
        S.mem[(S.R2 + (152))] = S.R8
        -- 0x0004cc38 SW
        S.mem[(S.R2 + (148))] = S.R9
        -- 0x0004cc3c SW
        S.mem[(S.R2 + (144))] = S.R18
        -- 0x0004cc40 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004cc44 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004cc48 SW
        S.mem[(S.R2 + (156))] = S.R1
        -- 0x0004cc4c SW
        S.mem[(S.R2 + (140))] = S.R19
        -- 0x0004cc50 SW
        S.mem[(S.R2 + (128))] = S.R22
        -- 0x0004cc54 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004cc58 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004cc5c SW
        S.mem[(S.R2 + (80))] = S.R0
        -- 0x0004cc60 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cc64 ADDI
        S.R11 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0004cc68 SW
        S.mem[(S.R2 + (76))] = S.R14
        -- 0x0004cc6c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004cc70 ADDI
        S.R17 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004cc74 BLTU
        if S.R11 < S.R15 then S.pc = 0x4cc94 else S.pc = 0x4cc78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cc30] = 18

EsoDoom.AotBlocks[0x4cc78] = function(S)
        -- 0x0004cc78 AUIPC
        S.R10 = 0x47cc78
        -- 0x0004cc7c ADDI
        S.R10 = BitAnd((S.R10 + (-1896)), 0xFFFFFFFF)
        -- 0x0004cc80 SLLI
        S.R12 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004cc84 ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x0004cc88 LW
        S.R12 = S.mem[(S.R12 + (0))] or 0
        -- 0x0004cc8c ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x0004cc90 JALR
        do local t = S.R12 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cc78] = 7

EsoDoom.AotBlocks[0x4cc94] = function(S)
        -- 0x0004cc94 SW
        S.mem[(S.R2 + (136))] = S.R20
        -- 0x0004cc98 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cc9c ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004cca0 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cca4 BEQ
        if S.R15 == S.R14 then S.pc = 0x4cf14 else S.pc = 0x4cca8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cc94] = 5

EsoDoom.AotBlocks[0x4cca8] = function(S)
        -- 0x0004cca8 SW
        S.mem[(S.R2 + (132))] = S.R21
        -- 0x0004ccac ADDI
        S.R13 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004ccb0 ADDI
        S.R29 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004ccb4 BLTU
        if S.R29 < S.R13 then S.pc = 0x4d928 else S.pc = 0x4ccb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cca8] = 4

EsoDoom.AotBlocks[0x4ccac] = function(S)
        -- 0x0004ccac ADDI
        S.R13 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004ccb0 ADDI
        S.R29 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004ccb4 BLTU
        if S.R29 < S.R13 then S.pc = 0x4d928 else S.pc = 0x4ccb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ccac] = 3

EsoDoom.AotBlocks[0x4ccb8] = function(S)
        -- 0x0004ccb8 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004ccbc ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ccc0 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ccc4 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ccc8 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004cccc BLT
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ced8 else S.pc = 0x4ccd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ccb8] = 6

EsoDoom.AotBlocks[0x4cccc] = function(S)
        -- 0x0004cccc BLT
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ced8 else S.pc = 0x4ccd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cccc] = 1

EsoDoom.AotBlocks[0x4ccd0] = function(S)
        -- 0x0004ccd0 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0004ccd4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004ccd8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004ccdc ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0004cce0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004cce4 SW
        S.mem[(S.R2 + (76))] = S.R10
        -- 0x0004cce8 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ccec ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0004ccf0 ADDI
        S.R13 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004ccf4 BGEU
        if S.R29 >= S.R13 then S.pc = 0x4cccc else S.pc = 0x4ccf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ccd0] = 10

EsoDoom.AotBlocks[0x4cce0] = function(S)
        -- 0x0004cce0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004cce4 SW
        S.mem[(S.R2 + (76))] = S.R10
        -- 0x0004cce8 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ccec ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0004ccf0 ADDI
        S.R13 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004ccf4 BGEU
        if S.R29 >= S.R13 then S.pc = 0x4cccc else S.pc = 0x4ccf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cce0] = 6

EsoDoom.AotBlocks[0x4ccf8] = function(S)
        -- 0x0004ccf8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004ccfc AUIPC
        S.R11 = 0x67cfc
        -- 0x0004cd00 ADDI
        S.R11 = BitAnd((S.R11 + (-872)), 0xFFFFFFFF)
        -- 0x0004cd04 SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x0004cd08 SW
        S.mem[(S.R2 + (16))] = S.R17
        -- 0x0004cd0c SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x0004cd10 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0004cd14 SW
        S.mem[(S.R2 + (0))] = S.R6
        -- 0x0004cd18 SW
        S.mem[(S.R2 + (48))] = S.R15
        -- 0x0004cd1c JAL
        S.R1 = 0x4cd20
        S.pc = 0x541fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4ccf8] = 10

EsoDoom.AotBlocks[0x4cd20] = function(S)
        -- 0x0004cd20 LW
        S.R6 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cd24 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004cd28 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004cd2c LW
        S.R17 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004cd30 LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004cd34 ADDI
        S.R30 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004cd38 ADDI
        S.R29 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004cd3c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4ceec else S.pc = 0x4cd40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd20] = 8

EsoDoom.AotBlocks[0x4cd2c] = function(S)
        -- 0x0004cd2c LW
        S.R17 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004cd30 LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004cd34 ADDI
        S.R30 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004cd38 ADDI
        S.R29 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004cd3c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4ceec else S.pc = 0x4cd40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd2c] = 5

EsoDoom.AotBlocks[0x4cd40] = function(S)
        -- 0x0004cd40 LW
        S.R13 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004cd44 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004cd48 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004cd4c SW
        S.mem[(S.R2 + (76))] = S.R13
        -- 0x0004cd50 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004cd54 ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004cd58 BGEU
        if S.R29 >= S.R11 then S.pc = 0x4d434 else S.pc = 0x4cd5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd40] = 7

EsoDoom.AotBlocks[0x4cd5c] = function(S)
        -- 0x0004cd5c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0004cd60 ADDI
        S.R13 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0004cd64 BEQ
        if S.R15 == S.R13 then S.pc = 0x4ce84 else S.pc = 0x4cd68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd5c] = 3

EsoDoom.AotBlocks[0x4cd68] = function(S)
        -- 0x0004cd68 SW
        S.mem[(S.R2 + (116))] = S.R25
        -- 0x0004cd6c ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cd70 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004cd74 SUB
        S.R25 = BitAnd((S.R30 - S.R29), 0xFFFFFFFF)
        -- 0x0004cd78 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004cd7c BEQ
        if S.R16 == S.R0 then S.pc = 0x4cd84 else S.pc = 0x4cd80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd68] = 6

EsoDoom.AotBlocks[0x4cd74] = function(S)
        -- 0x0004cd74 SUB
        S.R25 = BitAnd((S.R30 - S.R29), 0xFFFFFFFF)
        -- 0x0004cd78 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004cd7c BEQ
        if S.R16 == S.R0 then S.pc = 0x4cd84 else S.pc = 0x4cd80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd74] = 3

EsoDoom.AotBlocks[0x4cd80] = function(S)
        -- 0x0004cd80 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004cd84 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004cd88 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004cd8c BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4cd94 else S.pc = 0x4cd90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd80] = 4

EsoDoom.AotBlocks[0x4cd84] = function(S)
        -- 0x0004cd84 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004cd88 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004cd8c BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4cd94 else S.pc = 0x4cd90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd84] = 3

EsoDoom.AotBlocks[0x4cd90] = function(S)
        -- 0x0004cd90 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004cd94 OP_FP
        S.fpu.op_fp(15, 0, 14, 1, 105)
        -- 0x0004cd98 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004cd9c FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004cda0 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cda4 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cda8 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4cde4 else S.pc = 0x4cdac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd90] = 7

EsoDoom.AotBlocks[0x4cd94] = function(S)
        -- 0x0004cd94 OP_FP
        S.fpu.op_fp(15, 0, 14, 1, 105)
        -- 0x0004cd98 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004cd9c FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004cda0 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cda4 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cda8 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4cde4 else S.pc = 0x4cdac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd94] = 6

EsoDoom.AotBlocks[0x4cdac] = function(S)
        -- 0x0004cdac ADDI
        S.R10 = BitAnd((S.R15 + (-9)), 0xFFFFFFFF)
        -- 0x0004cdb0 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004cdb4 AUIPC
        S.R11 = 0x47cdb4
        -- 0x0004cdb8 ADDI
        S.R11 = BitAnd((S.R11 + (-956)), 0xFFFFFFFF)
        -- 0x0004cdbc ADD
        S.R11 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x0004cdc0 FLD
        S.fpu.fld(14, S.R11 + (0))
        -- 0x0004cdc4 OP_FP
        S.fpu.op_fp(15, 0, 6, 1, 105)
        -- 0x0004cdc8 OP_FP
        S.fpu.op_fp(13, 0, 14, 1, 105)
        -- 0x0004cdcc ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004cdd0 FMADD
        S.fpu.fmadd(15, 7, 13, 14, 1, 15)
        -- 0x0004cdd4 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004cdd8 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cddc LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cde0 BLT
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4cf4c else S.pc = 0x4cde4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cdac] = 14

EsoDoom.AotBlocks[0x4cde4] = function(S)
        -- 0x0004cde4 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004cde8 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004cdec BEQ
        if S.R25 == S.R0 then S.pc = 0x4d588 else S.pc = 0x4cdf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cde4] = 3

EsoDoom.AotBlocks[0x4cdf0] = function(S)
        -- 0x0004cdf0 BGE
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d554 else S.pc = 0x4cdf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cdf0] = 1

EsoDoom.AotBlocks[0x4cdf4] = function(S)
        -- 0x0004cdf4 ADDI
        S.R11 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0004cdf8 BGE
        do local a = S.R11; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4dbd8 else S.pc = 0x4cdfc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cdf4] = 2

EsoDoom.AotBlocks[0x4cdfc] = function(S)
        -- 0x0004cdfc ADDI
        S.R11 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x0004ce00 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x0004ce04 BLT
        do local a = S.R11; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4cf4c else S.pc = 0x4ce08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cdfc] = 3

EsoDoom.AotBlocks[0x4ce08] = function(S)
        -- 0x0004ce08 ADDI
        S.R15 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004ce0c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0004ce10 SLLI
        S.R13 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0004ce14 AUIPC
        S.R14 = 0x47ce14
        -- 0x0004ce18 ADDI
        S.R14 = BitAnd((S.R14 + (-1052)), 0xFFFFFFFF)
        -- 0x0004ce1c ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0004ce20 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004ce24 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004ce28 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004ce2c FLD
        S.fpu.fld(15, S.R13 + (0))
        -- 0x0004ce30 SUB
        S.R15 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x0004ce34 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0004ce38 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004ce3c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004ce40 FLD
        S.fpu.fld(14, S.R14 + (0))
        -- 0x0004ce44 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004ce48 LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004ce4c OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004ce50 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004ce54 BEQ
        if S.R9 == S.R0 then S.pc = 0x4ce60 else S.pc = 0x4ce58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce08] = 20

EsoDoom.AotBlocks[0x4ce30] = function(S)
        -- 0x0004ce30 SUB
        S.R15 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x0004ce34 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0004ce38 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004ce3c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004ce40 FLD
        S.fpu.fld(14, S.R14 + (0))
        -- 0x0004ce44 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004ce48 LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004ce4c OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004ce50 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004ce54 BEQ
        if S.R9 == S.R0 then S.pc = 0x4ce60 else S.pc = 0x4ce58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce30] = 10

EsoDoom.AotBlocks[0x4ce54] = function(S)
        -- 0x0004ce54 BEQ
        if S.R9 == S.R0 then S.pc = 0x4ce60 else S.pc = 0x4ce58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce54] = 1

EsoDoom.AotBlocks[0x4ce58] = function(S)
        -- 0x0004ce58 LW
        S.R15 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004ce5c SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0004ce60 BNE
        if S.R22 ~= S.R0 then S.pc = 0x4ce68 else S.pc = 0x4ce64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce58] = 3

EsoDoom.AotBlocks[0x4ce60] = function(S)
        -- 0x0004ce60 BNE
        if S.R22 ~= S.R0 then S.pc = 0x4ce68 else S.pc = 0x4ce64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce60] = 1

EsoDoom.AotBlocks[0x4ce64] = function(S)
        -- 0x0004ce64 JAL
        S.pc = 0x4ded8
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce64] = 1

EsoDoom.AotBlocks[0x4ce68] = function(S)
        -- 0x0004ce68 FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x0004ce6c LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0004ce70 OP_FP
        S.fpu.op_fp(15, 1, 15, 15, 17)
        -- 0x0004ce74 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004ce78 JAL
        S.pc = 0x4ceb4
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce68] = 5

EsoDoom.AotBlocks[0x4ce84] = function(S)
        -- 0x0004ce84 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004ce88 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ce8c ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004ce90 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R31, S.R16), 0xFFFFFFFF)
        -- 0x0004ce94 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x0004ce98 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4dbc4 else S.pc = 0x4ce9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce84] = 6

EsoDoom.AotBlocks[0x4ce8c] = function(S)
        -- 0x0004ce8c ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004ce90 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R31, S.R16), 0xFFFFFFFF)
        -- 0x0004ce94 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x0004ce98 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4dbc4 else S.pc = 0x4ce9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce8c] = 4

EsoDoom.AotBlocks[0x4ce90] = function(S)
        -- 0x0004ce90 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R31, S.R16), 0xFFFFFFFF)
        -- 0x0004ce94 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x0004ce98 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4dbc4 else S.pc = 0x4ce9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce90] = 3

EsoDoom.AotBlocks[0x4ce94] = function(S)
        -- 0x0004ce94 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x0004ce98 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4dbc4 else S.pc = 0x4ce9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce94] = 2

EsoDoom.AotBlocks[0x4ce9c] = function(S)
        -- 0x0004ce9c LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0004cea0 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004cea4 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004cea8 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004ceac BEQ
        if S.R9 == S.R0 then S.pc = 0x4ceb4 else S.pc = 0x4ceb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce9c] = 5

EsoDoom.AotBlocks[0x4ceac] = function(S)
        -- 0x0004ceac BEQ
        if S.R9 == S.R0 then S.pc = 0x4ceb4 else S.pc = 0x4ceb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ceac] = 1

EsoDoom.AotBlocks[0x4ceb0] = function(S)
        -- 0x0004ceb0 SW
        S.mem[(S.R9 + (0))] = S.R28
        -- 0x0004ceb4 LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x0004ceb8 LW
        S.R8 = S.mem[(S.R2 + (152))] or 0
        -- 0x0004cebc FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004cec0 LW
        S.R9 = S.mem[(S.R2 + (148))] or 0
        -- 0x0004cec4 LW
        S.R18 = S.mem[(S.R2 + (144))] or 0
        -- 0x0004cec8 LW
        S.R19 = S.mem[(S.R2 + (140))] or 0
        -- 0x0004cecc LW
        S.R22 = S.mem[(S.R2 + (128))] or 0
        -- 0x0004ced0 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0004ced4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ceb0] = 10

EsoDoom.AotBlocks[0x4ceb4] = function(S)
        -- 0x0004ceb4 LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x0004ceb8 LW
        S.R8 = S.mem[(S.R2 + (152))] or 0
        -- 0x0004cebc FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004cec0 LW
        S.R9 = S.mem[(S.R2 + (148))] or 0
        -- 0x0004cec4 LW
        S.R18 = S.mem[(S.R2 + (144))] or 0
        -- 0x0004cec8 LW
        S.R19 = S.mem[(S.R2 + (140))] or 0
        -- 0x0004cecc LW
        S.R22 = S.mem[(S.R2 + (128))] or 0
        -- 0x0004ced0 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0004ced4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ceb4] = 9

EsoDoom.AotBlocks[0x4ced8] = function(S)
        -- 0x0004ced8 SLLI
        S.R15 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x0004cedc ADD
        S.R15 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x0004cee0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004cee4 ADD
        S.R6 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0004cee8 JAL
        S.pc = 0x4cce0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ced8] = 5

EsoDoom.AotBlocks[0x4ceec] = function(S)
        -- 0x0004ceec LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004cef0 ADDI
        S.R13 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0004cef4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0004cef8 BEQ
        if S.R15 == S.R13 then S.pc = 0x4d34c else S.pc = 0x4cefc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ceec] = 4

EsoDoom.AotBlocks[0x4cefc] = function(S)
        -- 0x0004cefc SW
        S.mem[(S.R2 + (116))] = S.R25
        -- 0x0004cf00 ADDI
        S.R13 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004cf04 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cf08 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cf0c ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cf10 JAL
        S.pc = 0x4cd80
        return
end
EsoDoom.AotBlockInsnCounts[0x4cefc] = 6

EsoDoom.AotBlocks[0x4cf14] = function(S)
        -- 0x0004cf14 LBU
        do local a = S.R17 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004cf18 ADDI
        S.R11 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0004cf1c ADDI
        S.R6 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x0004cf20 ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0xdf)
        -- 0x0004cf24 BEQ
        if S.R15 == S.R11 then S.pc = 0x4da00 else S.pc = 0x4cf28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf14] = 5

EsoDoom.AotBlocks[0x4cf20] = function(S)
        -- 0x0004cf20 ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0xdf)
        -- 0x0004cf24 BEQ
        if S.R15 == S.R11 then S.pc = 0x4da00 else S.pc = 0x4cf28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf20] = 2

EsoDoom.AotBlocks[0x4cf28] = function(S)
        -- 0x0004cf28 SW
        S.mem[(S.R2 + (76))] = S.R6
        -- 0x0004cf2c LBU
        do local a = S.R6 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004cf30 ADDI
        S.R17 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004cf34 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x0004cf38 BEQ
        if S.R15 == S.R14 then S.pc = 0x4cf28 else S.pc = 0x4cf3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf28] = 5

EsoDoom.AotBlocks[0x4cf3c] = function(S)
        -- 0x0004cf3c BEQ
        if S.R15 == S.R0 then S.pc = 0x4d894 else S.pc = 0x4cf40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf3c] = 1

EsoDoom.AotBlocks[0x4cf40] = function(S)
        -- 0x0004cf40 SW
        S.mem[(S.R2 + (132))] = S.R21
        -- 0x0004cf44 ADDI
        S.R20 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004cf48 JAL
        S.pc = 0x4ccac
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf40] = 3

EsoDoom.AotBlocks[0x4cf4c] = function(S)
        -- 0x0004cf4c SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0004cf50 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0004cf54 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d4d0 else S.pc = 0x4cf58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf4c] = 3

EsoDoom.AotBlocks[0x4cf58] = function(S)
        -- 0x0004cf58 ANDI
        S.R11 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x0004cf5c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffff0)
        -- 0x0004cf60 BNE
        if S.R11 ~= S.R0 then S.pc = 0x4db34 else S.pc = 0x4cf64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf58] = 3

EsoDoom.AotBlocks[0x4cf64] = function(S)
        -- 0x0004cf64 ADDI
        S.R11 = BitAnd((S.R0 + (308)), 0xFFFFFFFF)
        -- 0x0004cf68 BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4dc0c else S.pc = 0x4cf6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf64] = 2

EsoDoom.AotBlocks[0x4cf6c] = function(S)
        -- 0x0004cf6c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0004cf70 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004cf74 BNE
        if S.R15 ~= S.R6 then S.pc = 0x4cf7c else S.pc = 0x4cf78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf6c] = 3

EsoDoom.AotBlocks[0x4cf78] = function(S)
        -- 0x0004cf78 JAL
        S.pc = 0x4dfa8
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf78] = 1

EsoDoom.AotBlocks[0x4cf7c] = function(S)
        -- 0x0004cf7c AUIPC
        S.R28 = 0x47cf7c
        -- 0x0004cf80 ADDI
        S.R28 = BitAnd((S.R28 + (-1452)), 0xFFFFFFFF)
        -- 0x0004cf84 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004cf88 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004cf8c ADDI
        S.R11 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004cf90 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cf94 ANDI
        S.R16 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004cf98 BEQ
        if S.R16 == S.R0 then S.pc = 0x4cfac else S.pc = 0x4cf9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf7c] = 8

EsoDoom.AotBlocks[0x4cf94] = function(S)
        -- 0x0004cf94 ANDI
        S.R16 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004cf98 BEQ
        if S.R16 == S.R0 then S.pc = 0x4cfac else S.pc = 0x4cf9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf94] = 2

EsoDoom.AotBlocks[0x4cf9c] = function(S)
        -- 0x0004cf9c FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004cfa0 FLD
        S.fpu.fld(15, S.R11 + (0))
        -- 0x0004cfa4 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 9)
        -- 0x0004cfa8 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004cfac SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0004cfb0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004cfb4 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004cfb8 BNE
        if S.R15 ~= S.R6 then S.pc = 0x4cf94 else S.pc = 0x4cfbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf9c] = 8

EsoDoom.AotBlocks[0x4cfac] = function(S)
        -- 0x0004cfac SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0004cfb0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004cfb4 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004cfb8 BNE
        if S.R15 ~= S.R6 then S.pc = 0x4cf94 else S.pc = 0x4cfbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cfac] = 4

EsoDoom.AotBlocks[0x4cfbc] = function(S)
        -- 0x0004cfbc LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cfc0 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cfc4 LUI
        S.R15 = 0xfcb00000
        -- 0x0004cfc8 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004cfcc ADD
        S.R19 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0004cfd0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004cfd4 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004cfd8 ADD
        S.R28 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x0004cfdc FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004cfe0 FLD
        S.fpu.fld(15, S.R28 + (0))
        -- 0x0004cfe4 LUI
        S.R15 = 0x7ff00000
        -- 0x0004cfe8 LUI
        S.R16 = 0x7ca00000
        -- 0x0004cfec OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004cff0 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004cff4 LW
        S.R11 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cff8 LW
        S.R10 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cffc AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R11)
        -- 0x0004d000 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d004 BLTU
        if S.R16 < S.R15 then S.pc = 0x4dc0c else S.pc = 0x4d008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cfbc] = 19

EsoDoom.AotBlocks[0x4cfc4] = function(S)
        -- 0x0004cfc4 LUI
        S.R15 = 0xfcb00000
        -- 0x0004cfc8 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004cfcc ADD
        S.R19 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0004cfd0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004cfd4 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004cfd8 ADD
        S.R28 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x0004cfdc FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004cfe0 FLD
        S.fpu.fld(15, S.R28 + (0))
        -- 0x0004cfe4 LUI
        S.R15 = 0x7ff00000
        -- 0x0004cfe8 LUI
        S.R16 = 0x7ca00000
        -- 0x0004cfec OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004cff0 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004cff4 LW
        S.R11 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cff8 LW
        S.R10 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cffc AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R11)
        -- 0x0004d000 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d004 BLTU
        if S.R16 < S.R15 then S.pc = 0x4dc0c else S.pc = 0x4d008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cfc4] = 17

EsoDoom.AotBlocks[0x4d008] = function(S)
        -- 0x0004d008 LUI
        S.R16 = 0x7c900000
        -- 0x0004d00c BGEU
        if S.R16 >= S.R15 then S.pc = 0x4de90 else S.pc = 0x4d010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d008] = 2

EsoDoom.AotBlocks[0x4d010] = function(S)
        -- 0x0004d010 LUI
        S.R19 = 0x7ff00000
        -- 0x0004d014 ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0004d018 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004d01c SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0004d020 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004d024 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d028 SW
        S.mem[(S.R2 + (24))] = S.R29
        -- 0x0004d02c SW
        S.mem[(S.R2 + (0))] = S.R30
        -- 0x0004d030 JAL
        S.R1 = 0x4d034
        S.pc = 0x57828
        return
end
EsoDoom.AotBlockInsnCounts[0x4d010] = 9

EsoDoom.AotBlocks[0x4d01c] = function(S)
        -- 0x0004d01c SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0004d020 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004d024 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d028 SW
        S.mem[(S.R2 + (24))] = S.R29
        -- 0x0004d02c SW
        S.mem[(S.R2 + (0))] = S.R30
        -- 0x0004d030 JAL
        S.R1 = 0x4d034
        S.pc = 0x57828
        return
end
EsoDoom.AotBlockInsnCounts[0x4d01c] = 6

EsoDoom.AotBlocks[0x4d020] = function(S)
        -- 0x0004d020 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004d024 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d028 SW
        S.mem[(S.R2 + (24))] = S.R29
        -- 0x0004d02c SW
        S.mem[(S.R2 + (0))] = S.R30
        -- 0x0004d030 JAL
        S.R1 = 0x4d034
        S.pc = 0x57828
        return
end
EsoDoom.AotBlockInsnCounts[0x4d020] = 5

EsoDoom.AotBlocks[0x4d034] = function(S)
        -- 0x0004d034 SW
        S.mem[(S.R2 + (48))] = S.R10
        -- 0x0004d038 BEQ
        if S.R10 == S.R0 then S.pc = 0x4dc0c else S.pc = 0x4d03c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d034] = 2

EsoDoom.AotBlocks[0x4d03c] = function(S)
        -- 0x0004d03c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R25, 0xffffffff), 0xFFFFFFFF)
        -- 0x0004d040 LW
        S.R29 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004d044 LW
        S.R30 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004d048 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0004d04c AND
        S.R15 = EsoDoom.BitAnd(S.R25, S.R15)
        -- 0x0004d050 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0004d054 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d058 SUB
        S.R12 = BitAnd((S.R29 - S.R30), 0xFFFFFFFF)
        -- 0x0004d05c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 31), 0xFFFFFFFF)
        -- 0x0004d060 AND
        S.R14 = EsoDoom.BitAnd(S.R12, S.R14)
        -- 0x0004d064 SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x0004d068 SLTU
        S.R14 = (S.R0 < S.R15) and 1 or 0
        -- 0x0004d06c SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x0004d070 SW
        S.mem[(S.R2 + (120))] = S.R24
        -- 0x0004d074 SW
        S.mem[(S.R2 + (124))] = S.R23
        -- 0x0004d078 SW
        S.mem[(S.R2 + (112))] = S.R26
        -- 0x0004d07c SW
        S.mem[(S.R2 + (108))] = S.R27
        -- 0x0004d080 SW
        S.mem[(S.R2 + (56))] = S.R14
        -- 0x0004d084 SW
        S.mem[(S.R2 + (60))] = S.R15
        -- 0x0004d088 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d08c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d090 LW
        S.R20 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004d094 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d098 LW
        S.R11 = S.mem[(S.R20 + (4))] or 0
        -- 0x0004d09c JAL
        S.R1 = 0x4d0a0
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x4d03c] = 25

EsoDoom.AotBlocks[0x4d090] = function(S)
        -- 0x0004d090 LW
        S.R20 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004d094 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d098 LW
        S.R11 = S.mem[(S.R20 + (4))] or 0
        -- 0x0004d09c JAL
        S.R1 = 0x4d0a0
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x4d090] = 4

EsoDoom.AotBlocks[0x4d0a0] = function(S)
        -- 0x0004d0a0 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d0a4 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d768 else S.pc = 0x4d0a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0a0] = 2

EsoDoom.AotBlocks[0x4d0a8] = function(S)
        -- 0x0004d0a8 LW
        S.R12 = S.mem[(S.R20 + (16))] or 0
        -- 0x0004d0ac ADDI
        S.R11 = BitAnd((S.R20 + (12)), 0xFFFFFFFF)
        -- 0x0004d0b0 ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x0004d0b4 ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0004d0b8 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0004d0bc JAL
        S.R1 = 0x4d0c0
        S.pc = 0x54984
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0a8] = 6

EsoDoom.AotBlocks[0x4d0c0] = function(S)
        -- 0x0004d0c0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004d0c4 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004d0c8 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004d0cc ADDI
        S.R12 = BitAnd((S.R2 + (88)), 0xFFFFFFFF)
        -- 0x0004d0d0 ADDI
        S.R11 = BitAnd((S.R2 + (84)), 0xFFFFFFFF)
        -- 0x0004d0d4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d0d8 JAL
        S.R1 = 0x4d0dc
        S.pc = 0x585e8
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0c0] = 7

EsoDoom.AotBlocks[0x4d0dc] = function(S)
        -- 0x0004d0dc SW
        S.mem[(S.R2 + (80))] = S.R10
        -- 0x0004d0e0 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d6dc else S.pc = 0x4d0e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0dc] = 2

EsoDoom.AotBlocks[0x4d0e4] = function(S)
        -- 0x0004d0e4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d0e8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d0ec JAL
        S.R1 = 0x4d0f0
        S.pc = 0x57b04
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0e4] = 3

EsoDoom.AotBlocks[0x4d0f0] = function(S)
        -- 0x0004d0f0 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d0f4 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d768 else S.pc = 0x4d0f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0f0] = 2

EsoDoom.AotBlocks[0x4d0f8] = function(S)
        -- 0x0004d0f8 LW
        S.R15 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004d0fc BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d7e8 else S.pc = 0x4d100 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0f8] = 2

EsoDoom.AotBlocks[0x4d100] = function(S)
        -- 0x0004d100 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004d104 LW
        S.R12 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004d108 ADD
        S.R13 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004d10c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d110 LW
        S.R11 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004d114 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004d118 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004d11c ADDI
        S.R14 = BitAnd((S.R0 + (54)), 0xFFFFFFFF)
        -- 0x0004d120 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x0004d124 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004d128 ADDI
        S.R11 = BitAnd((S.R0 + (-1022)), 0xFFFFFFFF)
        -- 0x0004d12c BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d7b8 else S.pc = 0x4d130 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d100] = 12

EsoDoom.AotBlocks[0x4d10c] = function(S)
        -- 0x0004d10c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d110 LW
        S.R11 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004d114 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004d118 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004d11c ADDI
        S.R14 = BitAnd((S.R0 + (54)), 0xFFFFFFFF)
        -- 0x0004d120 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x0004d124 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004d128 ADDI
        S.R11 = BitAnd((S.R0 + (-1022)), 0xFFFFFFFF)
        -- 0x0004d12c BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d7b8 else S.pc = 0x4d130 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d10c] = 9

EsoDoom.AotBlocks[0x4d130] = function(S)
        -- 0x0004d130 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0004d134 ADDI
        S.R10 = BitAnd((S.R0 + (-1053)), 0xFFFFFFFF)
        -- 0x0004d138 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x0004d13c BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d7f8 else S.pc = 0x4d140 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d130] = 4

EsoDoom.AotBlocks[0x4d140] = function(S)
        -- 0x0004d140 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d144 SLL
        S.R26 = BitAnd((S.R15 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x0004d148 ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d14c ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0004d150 ADD
        S.R15 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004d154 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d158 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004d15c ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d160 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d168 else S.pc = 0x4d164 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d140] = 9

EsoDoom.AotBlocks[0x4d14c] = function(S)
        -- 0x0004d14c ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0004d150 ADD
        S.R15 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004d154 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d158 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004d15c ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d160 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d168 else S.pc = 0x4d164 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d14c] = 6

EsoDoom.AotBlocks[0x4d164] = function(S)
        -- 0x0004d164 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d168 BGE
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d170 else S.pc = 0x4d16c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d164] = 2

EsoDoom.AotBlocks[0x4d168] = function(S)
        -- 0x0004d168 BGE
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d170 else S.pc = 0x4d16c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d168] = 1

EsoDoom.AotBlocks[0x4d16c] = function(S)
        -- 0x0004d16c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004d170 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d180 else S.pc = 0x4d174 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d16c] = 2

EsoDoom.AotBlocks[0x4d170] = function(S)
        -- 0x0004d170 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d180 else S.pc = 0x4d174 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d170] = 1

EsoDoom.AotBlocks[0x4d174] = function(S)
        -- 0x0004d174 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0004d178 SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x0004d17c SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0004d180 LW
        S.R12 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004d184 BLT
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d648 else S.pc = 0x4d188 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d174] = 5

EsoDoom.AotBlocks[0x4d180] = function(S)
        -- 0x0004d180 LW
        S.R12 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004d184 BLT
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d648 else S.pc = 0x4d188 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d180] = 2

EsoDoom.AotBlocks[0x4d188] = function(S)
        -- 0x0004d188 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d6b4 else S.pc = 0x4d18c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d188] = 1

EsoDoom.AotBlocks[0x4d18c] = function(S)
        -- 0x0004d18c BLT
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d770 else S.pc = 0x4d190 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d18c] = 1

EsoDoom.AotBlocks[0x4d190] = function(S)
        -- 0x0004d190 BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d748 else S.pc = 0x4d194 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d190] = 1

EsoDoom.AotBlocks[0x4d194] = function(S)
        -- 0x0004d194 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d1b0 else S.pc = 0x4d198 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d194] = 1

EsoDoom.AotBlocks[0x4d198] = function(S)
        -- 0x0004d198 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d19c ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d1a0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d1a4 JAL
        S.R1 = 0x4d1a8
        S.pc = 0x5801c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d198] = 4

EsoDoom.AotBlocks[0x4d1a8] = function(S)
        -- 0x0004d1a8 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d1ac BEQ
        if S.R10 == S.R0 then S.pc = 0x4d768 else S.pc = 0x4d1b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1a8] = 2

EsoDoom.AotBlocks[0x4d1b0] = function(S)
        -- 0x0004d1b0 LW
        S.R11 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d1b4 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004d1b8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d1bc JAL
        S.R1 = 0x4d1c0
        S.pc = 0x581fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1b0] = 4

EsoDoom.AotBlocks[0x4d1c0] = function(S)
        -- 0x0004d1c0 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d1c4 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d768 else S.pc = 0x4d1c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1c0] = 2

EsoDoom.AotBlocks[0x4d1c8] = function(S)
        -- 0x0004d1c8 LW
        S.R14 = S.mem[(S.R10 + (12))] or 0
        -- 0x0004d1cc ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d1d0 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x0004d1d4 ADDI
        S.R20 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004d1d8 JAL
        S.R1 = 0x4d1dc
        S.pc = 0x581a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1c8] = 5

EsoDoom.AotBlocks[0x4d1dc] = function(S)
        -- 0x0004d1dc BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4dee0 else S.pc = 0x4d1e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1dc] = 1

EsoDoom.AotBlocks[0x4d1e0] = function(S)
        -- 0x0004d1e0 ADDI
        S.R15 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004d1e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x4de18 else S.pc = 0x4d1e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1e0] = 2

EsoDoom.AotBlocks[0x4d1e8] = function(S)
        -- 0x0004d1e8 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d1ec ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004d1f0 SW
        S.mem[(S.R2 + (16))] = S.R19
        -- 0x0004d1f4 JAL
        S.R1 = 0x4d1f8
        S.pc = 0x58738
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1e8] = 4

EsoDoom.AotBlocks[0x4d1f8] = function(S)
        -- 0x0004d1f8 AUIPC
        S.R15 = 0x4911f8
        -- 0x0004d1fc ADDI
        S.R15 = BitAnd((S.R15 + (712)), 0xFFFFFFFF)
        -- 0x0004d200 FLD
        S.fpu.fld(15, S.R15 + (0))
        -- 0x0004d204 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d208 OP_FP
        S.fpu.op_fp(14, 0, 10, 15, 81)
        -- 0x0004d20c BEQ
        if S.R14 == S.R0 then S.pc = 0x4d7c4 else S.pc = 0x4d210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1f8] = 6

EsoDoom.AotBlocks[0x4d210] = function(S)
        -- 0x0004d210 BNE
        if S.R20 ~= S.R0 then S.pc = 0x4d810 else S.pc = 0x4d214 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d210] = 1

EsoDoom.AotBlocks[0x4d214] = function(S)
        -- 0x0004d214 BNE
        if S.R18 ~= S.R0 then S.pc = 0x4dacc else S.pc = 0x4d218 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d214] = 1

EsoDoom.AotBlocks[0x4d218] = function(S)
        -- 0x0004d218 SLLI
        S.R14 = BitAnd((S.R15 * 4096), 0xFFFFFFFF)
        -- 0x0004d21c BNE
        if S.R14 ~= S.R0 then S.pc = 0x4d9e0 else S.pc = 0x4d220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d218] = 2

EsoDoom.AotBlocks[0x4d220] = function(S)
        -- 0x0004d220 AUIPC
        S.R14 = 0x491220
        -- 0x0004d224 FLD
        S.fpu.fld(15, S.R14 + (656))
        -- 0x0004d228 OP_FP
        S.fpu.op_fp(14, 1, 10, 15, 81)
        -- 0x0004d22c BNE
        if S.R14 ~= S.R0 then S.pc = 0x4dd6c else S.pc = 0x4d230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d220] = 4

EsoDoom.AotBlocks[0x4d230] = function(S)
        -- 0x0004d230 AUIPC
        S.R14 = 0x491230
        -- 0x0004d234 FLD
        S.fpu.fld(15, S.R14 + (632))
        -- 0x0004d238 OP_FP
        S.fpu.op_fp(15, 7, 10, 15, 9)
        -- 0x0004d23c OP_FP
        S.fpu.op_fp(14, 1, 15, 15, 17)
        -- 0x0004d240 FSD
        S.fpu.fsd(14, S.R2 + (16))
        -- 0x0004d244 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d248 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004d24c LUI
        S.R13 = 0x7ff00000
        -- 0x0004d250 AND
        S.R14 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0004d254 LUI
        S.R12 = 0x7fe00000
        -- 0x0004d258 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d25c ADDI
        S.R27 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d260 BEQ
        if S.R14 == S.R12 then S.pc = 0x4d8a0 else S.pc = 0x4d264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d230] = 13

EsoDoom.AotBlocks[0x4d244] = function(S)
        -- 0x0004d244 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d248 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004d24c LUI
        S.R13 = 0x7ff00000
        -- 0x0004d250 AND
        S.R14 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0004d254 LUI
        S.R12 = 0x7fe00000
        -- 0x0004d258 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d25c ADDI
        S.R27 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d260 BEQ
        if S.R14 == S.R12 then S.pc = 0x4d8a0 else S.pc = 0x4d264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d244] = 8

EsoDoom.AotBlocks[0x4d264] = function(S)
        -- 0x0004d264 LUI
        S.R15 = 0x6a00000
        -- 0x0004d268 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004d26c BGEU
        if S.R14 >= S.R15 then S.pc = 0x4d2c8 else S.pc = 0x4d270 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d264] = 3

EsoDoom.AotBlocks[0x4d270] = function(S)
        -- 0x0004d270 LW
        S.R15 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004d274 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d2c8 else S.pc = 0x4d278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d270] = 2

EsoDoom.AotBlocks[0x4d278] = function(S)
        -- 0x0004d278 AUIPC
        S.R15 = 0x491278
        -- 0x0004d27c ADDI
        S.R15 = BitAnd((S.R15 + (592)), 0xFFFFFFFF)
        -- 0x0004d280 FLD
        S.fpu.fld(14, S.R15 + (0))
        -- 0x0004d284 OP_FP
        S.fpu.op_fp(15, 0, 15, 14, 81)
        -- 0x0004d288 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d2bc else S.pc = 0x4d28c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d278] = 5

EsoDoom.AotBlocks[0x4d28c] = function(S)
        -- 0x0004d28c OP_FP
        S.fpu.op_fp(15, 1, 15, 1, 97)
        -- 0x0004d290 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4d298 else S.pc = 0x4d294 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d28c] = 2

EsoDoom.AotBlocks[0x4d294] = function(S)
        -- 0x0004d294 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d298 OP_FP
        S.fpu.op_fp(15, 0, 15, 1, 105)
        -- 0x0004d29c FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d2a0 BNE
        if S.R20 ~= S.R0 then S.pc = 0x4d2ac else S.pc = 0x4d2a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d294] = 4

EsoDoom.AotBlocks[0x4d298] = function(S)
        -- 0x0004d298 OP_FP
        S.fpu.op_fp(15, 0, 15, 1, 105)
        -- 0x0004d29c FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d2a0 BNE
        if S.R20 ~= S.R0 then S.pc = 0x4d2ac else S.pc = 0x4d2a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d298] = 3

EsoDoom.AotBlocks[0x4d2a4] = function(S)
        -- 0x0004d2a4 OP_FP
        S.fpu.op_fp(14, 1, 15, 15, 17)
        -- 0x0004d2a8 FSD
        S.fpu.fsd(14, S.R2 + (16))
        -- 0x0004d2ac LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d2b0 LW
        S.R16 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004d2b4 ADDI
        S.R26 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d2b8 ADDI
        S.R27 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d2bc LUI
        S.R15 = 0x6b00000
        -- 0x0004d2c0 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0004d2c4 SUB
        S.R27 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004d2c8 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004d2cc SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d2d0 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d2d4 JAL
        S.R1 = 0x4d2d8
        S.pc = 0x58434
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2a4] = 13

EsoDoom.AotBlocks[0x4d2ac] = function(S)
        -- 0x0004d2ac LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d2b0 LW
        S.R16 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004d2b4 ADDI
        S.R26 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d2b8 ADDI
        S.R27 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d2bc LUI
        S.R15 = 0x6b00000
        -- 0x0004d2c0 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0004d2c4 SUB
        S.R27 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004d2c8 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004d2cc SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d2d0 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d2d4 JAL
        S.R1 = 0x4d2d8
        S.pc = 0x58434
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2ac] = 11

EsoDoom.AotBlocks[0x4d2bc] = function(S)
        -- 0x0004d2bc LUI
        S.R15 = 0x6b00000
        -- 0x0004d2c0 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0004d2c4 SUB
        S.R27 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004d2c8 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004d2cc SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d2d0 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d2d4 JAL
        S.R1 = 0x4d2d8
        S.pc = 0x58434
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2bc] = 7

EsoDoom.AotBlocks[0x4d2c8] = function(S)
        -- 0x0004d2c8 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004d2cc SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d2d0 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d2d4 JAL
        S.R1 = 0x4d2d8
        S.pc = 0x58434
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2c8] = 4

EsoDoom.AotBlocks[0x4d2d8] = function(S)
        -- 0x0004d2d8 SW
        S.mem[(S.R2 + (40))] = S.R26
        -- 0x0004d2dc SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0004d2e0 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004d2e4 FLD
        S.fpu.fld(15, S.R2 + (40))
        -- 0x0004d2e8 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004d2ec FMADD
        S.fpu.fmadd(15, 7, 10, 15, 1, 14)
        -- 0x0004d2f0 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004d2f4 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004d2f8 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004d2fc LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004d300 FLD
        S.fpu.fld(15, S.R2 + (16))
        -- 0x0004d304 LUI
        S.R15 = 0x7ff00000
        -- 0x0004d308 AND
        S.R15 = EsoDoom.BitAnd(S.R13, S.R15)
        -- 0x0004d30c BNE
        if S.R15 ~= S.R14 then S.pc = 0x4d318 else S.pc = 0x4d310 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2d8] = 14

EsoDoom.AotBlocks[0x4d304] = function(S)
        -- 0x0004d304 LUI
        S.R15 = 0x7ff00000
        -- 0x0004d308 AND
        S.R15 = EsoDoom.BitAnd(S.R13, S.R15)
        -- 0x0004d30c BNE
        if S.R15 ~= S.R14 then S.pc = 0x4d318 else S.pc = 0x4d310 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d304] = 3

EsoDoom.AotBlocks[0x4d310] = function(S)
        -- 0x0004d310 LW
        S.R15 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004d314 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4da54 else S.pc = 0x4d318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d310] = 2

EsoDoom.AotBlocks[0x4d318] = function(S)
        -- 0x0004d318 LW
        S.R11 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d31c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d320 JAL
        S.R1 = 0x4d324
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d318] = 3

EsoDoom.AotBlocks[0x4d324] = function(S)
        -- 0x0004d324 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004d328 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d32c JAL
        S.R1 = 0x4d330
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d324] = 3

EsoDoom.AotBlocks[0x4d330] = function(S)
        -- 0x0004d330 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d334 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d338 JAL
        S.R1 = 0x4d33c
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d330] = 3

EsoDoom.AotBlocks[0x4d33c] = function(S)
        -- 0x0004d33c ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004d340 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d344 JAL
        S.R1 = 0x4d348
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d33c] = 3

EsoDoom.AotBlocks[0x4d348] = function(S)
        -- 0x0004d348 JAL
        S.pc = 0x4d090
        return
end
EsoDoom.AotBlockInsnCounts[0x4d348] = 1

EsoDoom.AotBlocks[0x4d34c] = function(S)
        -- 0x0004d34c SW
        S.mem[(S.R2 + (124))] = S.R23
        -- 0x0004d350 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d354 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d358 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d35c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d360 LW
        S.R28 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d364 ADDI
        S.R13 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0004d368 ADDI
        S.R15 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0004d36c SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d370 LBU
        do local a = S.R28 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d374 BEQ
        if S.R15 == S.R13 then S.pc = 0x4d9f8 else S.pc = 0x4d378 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d34c] = 11

EsoDoom.AotBlocks[0x4d360] = function(S)
        -- 0x0004d360 LW
        S.R28 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d364 ADDI
        S.R13 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0004d368 ADDI
        S.R15 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0004d36c SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d370 LBU
        do local a = S.R28 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d374 BEQ
        if S.R15 == S.R13 then S.pc = 0x4d9f8 else S.pc = 0x4d378 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d360] = 6

EsoDoom.AotBlocks[0x4d378] = function(S)
        -- 0x0004d378 ADDI
        S.R13 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0004d37c ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d380 BEQ
        if S.R15 == S.R13 then S.pc = 0x4d4bc else S.pc = 0x4d384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d378] = 3

EsoDoom.AotBlocks[0x4d384] = function(S)
        -- 0x0004d384 ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d388 ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d38c BLTU
        if S.R13 < S.R11 then S.pc = 0x4d4ac else S.pc = 0x4d390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d384] = 3

EsoDoom.AotBlocks[0x4d390] = function(S)
        -- 0x0004d390 ADDI
        S.R10 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004d394 LW
        S.R13 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d398 BNE
        if S.R15 ~= S.R10 then S.pc = 0x4d5bc else S.pc = 0x4d39c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d390] = 3

EsoDoom.AotBlocks[0x4d39c] = function(S)
        -- 0x0004d39c ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004d3a0 SW
        S.mem[(S.R2 + (76))] = S.R11
        -- 0x0004d3a4 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d3a8 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d3ac ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004d3b0 BEQ
        if S.R15 == S.R10 then S.pc = 0x4d3a0 else S.pc = 0x4d3b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d39c] = 6

EsoDoom.AotBlocks[0x4d3a0] = function(S)
        -- 0x0004d3a0 SW
        S.mem[(S.R2 + (76))] = S.R11
        -- 0x0004d3a4 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d3a8 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d3ac ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004d3b0 BEQ
        if S.R15 == S.R10 then S.pc = 0x4d3a0 else S.pc = 0x4d3b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3a0] = 5

EsoDoom.AotBlocks[0x4d3b4] = function(S)
        -- 0x0004d3b4 ADDI
        S.R11 = BitAnd((S.R15 + (-49)), 0xFFFFFFFF)
        -- 0x0004d3b8 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d3bc ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d3c0 BGEU
        if S.R10 >= S.R11 then S.pc = 0x4d5b8 else S.pc = 0x4d3c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3b4] = 4

EsoDoom.AotBlocks[0x4d3c4] = function(S)
        -- 0x0004d3c4 LW
        S.R23 = S.mem[(S.R2 + (124))] or 0
        -- 0x0004d3c8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4d9d8 else S.pc = 0x4d3cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3c4] = 2

EsoDoom.AotBlocks[0x4d3c8] = function(S)
        -- 0x0004d3c8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4d9d8 else S.pc = 0x4d3cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3c8] = 1

EsoDoom.AotBlocks[0x4d3cc] = function(S)
        -- 0x0004d3cc OR
        S.R31 = BitAnd(EsoDoom.BitOr(S.R20, S.R31), 0xFFFFFFFF)
        -- 0x0004d3d0 BNE
        if S.R31 ~= S.R0 then S.pc = 0x4d884 else S.pc = 0x4d3d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3cc] = 2

EsoDoom.AotBlocks[0x4d3d4] = function(S)
        -- 0x0004d3d4 BNE
        if S.R21 ~= S.R0 then S.pc = 0x4d634 else S.pc = 0x4d3d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3d4] = 1

EsoDoom.AotBlocks[0x4d3d8] = function(S)
        -- 0x0004d3d8 ADDI
        S.R14 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0004d3dc BEQ
        if S.R15 == S.R14 then S.pc = 0x4db6c else S.pc = 0x4d3e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3d8] = 2

EsoDoom.AotBlocks[0x4d3e0] = function(S)
        -- 0x0004d3e0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d62c else S.pc = 0x4d3e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3e0] = 1

EsoDoom.AotBlocks[0x4d3e4] = function(S)
        -- 0x0004d3e4 ADDI
        S.R14 = BitAnd((S.R0 + (73)), 0xFFFFFFFF)
        -- 0x0004d3e8 BEQ
        if S.R15 == S.R14 then S.pc = 0x4db6c else S.pc = 0x4d3ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3e4] = 2

EsoDoom.AotBlocks[0x4d3ec] = function(S)
        -- 0x0004d3ec ADDI
        S.R14 = BitAnd((S.R0 + (78)), 0xFFFFFFFF)
        -- 0x0004d3f0 BNE
        if S.R15 ~= S.R14 then S.pc = 0x4d634 else S.pc = 0x4d3f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3ec] = 2

EsoDoom.AotBlocks[0x4d3f4] = function(S)
        -- 0x0004d3f4 ADDI
        S.R10 = BitAnd((S.R2 + (76)), 0xFFFFFFFF)
        -- 0x0004d3f8 AUIPC
        S.R11 = 0x6a3f8
        -- 0x0004d3fc ADDI
        S.R11 = BitAnd((S.R11 + (1016)), 0xFFFFFFFF)
        -- 0x0004d400 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004d404 JAL
        S.R1 = 0x4d408
        S.pc = 0x572ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3f4] = 5

EsoDoom.AotBlocks[0x4d408] = function(S)
        -- 0x0004d408 BEQ
        if S.R10 == S.R0 then S.pc = 0x4db0c else S.pc = 0x4d40c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d408] = 1

EsoDoom.AotBlocks[0x4d40c] = function(S)
        -- 0x0004d40c LW
        S.R14 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d410 ADDI
        S.R15 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0004d414 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d418 BEQ
        if S.R14 == S.R15 then S.pc = 0x4de9c else S.pc = 0x4d41c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d40c] = 4

EsoDoom.AotBlocks[0x4d41c] = function(S)
        -- 0x0004d41c AUIPC
        S.R10 = 0x6541c
        -- 0x0004d420 ADDI
        S.R10 = BitAnd((S.R10 + (1760)), 0xFFFFFFFF)
        -- 0x0004d424 JAL
        S.R1 = 0x4d428
        S.pc = 0x54cb4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d41c] = 3

EsoDoom.AotBlocks[0x4d428] = function(S)
        -- 0x0004d428 FSD
        S.fpu.fsd(10, S.R2 + (0))
        -- 0x0004d42c LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d430 JAL
        S.pc = 0x4ce54
        return
end
EsoDoom.AotBlockInsnCounts[0x4d428] = 3

EsoDoom.AotBlocks[0x4d434] = function(S)
        -- 0x0004d434 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d438 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d43c ADDI
        S.R29 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d440 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d444 ADDI
        S.R13 = BitAnd((S.R31 + (1)), 0xFFFFFFFF)
        -- 0x0004d448 BEQ
        if S.R11 == S.R0 then S.pc = 0x4e0d8 else S.pc = 0x4d44c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d434] = 6

EsoDoom.AotBlocks[0x4d43c] = function(S)
        -- 0x0004d43c ADDI
        S.R29 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d440 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d444 ADDI
        S.R13 = BitAnd((S.R31 + (1)), 0xFFFFFFFF)
        -- 0x0004d448 BEQ
        if S.R11 == S.R0 then S.pc = 0x4e0d8 else S.pc = 0x4d44c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d43c] = 4

EsoDoom.AotBlocks[0x4d44c] = function(S)
        -- 0x0004d44c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d450 ADD
        S.R30 = BitAnd((S.R30 + S.R13), 0xFFFFFFFF)
        -- 0x0004d454 BEQ
        if S.R13 == S.R12 then S.pc = 0x4e194 else S.pc = 0x4d458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d44c] = 3

EsoDoom.AotBlocks[0x4d458] = function(S)
        -- 0x0004d458 ADD
        S.R31 = BitAnd((S.R16 + S.R31), 0xFFFFFFFF)
        -- 0x0004d45c ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d460 ADDI
        S.R5 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004d464 ADDI
        S.R13 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d468 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0004d46c BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4e0e0 else S.pc = 0x4d470 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d458] = 6

EsoDoom.AotBlocks[0x4d464] = function(S)
        -- 0x0004d464 ADDI
        S.R13 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d468 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0004d46c BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4e0e0 else S.pc = 0x4d470 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d464] = 3

EsoDoom.AotBlocks[0x4d470] = function(S)
        -- 0x0004d470 SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0004d474 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004d478 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0004d47c BNE
        if S.R31 ~= S.R16 then S.pc = 0x4d464 else S.pc = 0x4d480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d470] = 4

EsoDoom.AotBlocks[0x4d47c] = function(S)
        -- 0x0004d47c BNE
        if S.R31 ~= S.R16 then S.pc = 0x4d464 else S.pc = 0x4d480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d47c] = 1

EsoDoom.AotBlocks[0x4d480] = function(S)
        -- 0x0004d480 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d484 ADDI
        S.R16 = BitAnd((S.R31 + (1)), 0xFFFFFFFF)
        -- 0x0004d488 BGE
        do local a = S.R13; local b = S.R31
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e19c else S.pc = 0x4d48c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d480] = 3

EsoDoom.AotBlocks[0x4d48c] = function(S)
        -- 0x0004d48c ADDI
        S.R15 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004d490 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d494 BLT
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d99c else S.pc = 0x4d498 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d48c] = 3

EsoDoom.AotBlocks[0x4d498] = function(S)
        -- 0x0004d498 SLLI
        S.R15 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x0004d49c ADD
        S.R15 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x0004d4a0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004d4a4 ADD
        S.R6 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004d4a8 JAL
        S.pc = 0x4d99c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d498] = 5

EsoDoom.AotBlocks[0x4d4ac] = function(S)
        -- 0x0004d4ac LW
        S.R23 = S.mem[(S.R2 + (124))] or 0
        -- 0x0004d4b0 SW
        S.mem[(S.R2 + (76))] = S.R28
        -- 0x0004d4b4 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d4b8 JAL
        S.pc = 0x4d3c8
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4ac] = 4

EsoDoom.AotBlocks[0x4d4bc] = function(S)
        -- 0x0004d4bc ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d4c0 ADDI
        S.R15 = BitAnd((S.R28 + (2)), 0xFFFFFFFF)
        -- 0x0004d4c4 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d4c8 LBU
        do local a = S.R28 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d4cc JAL
        S.pc = 0x4d384
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4bc] = 5

EsoDoom.AotBlocks[0x4d4c0] = function(S)
        -- 0x0004d4c0 ADDI
        S.R15 = BitAnd((S.R28 + (2)), 0xFFFFFFFF)
        -- 0x0004d4c4 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d4c8 LBU
        do local a = S.R28 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d4cc JAL
        S.pc = 0x4d384
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4c0] = 4

EsoDoom.AotBlocks[0x4d4d0] = function(S)
        -- 0x0004d4d0 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d01c else S.pc = 0x4d4d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4d0] = 1

EsoDoom.AotBlocks[0x4d4d4] = function(S)
        -- 0x0004d4d4 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0004d4d8 ANDI
        S.R11 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x0004d4dc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0004d4e0 BNE
        if S.R11 ~= S.R0 then S.pc = 0x4dd34 else S.pc = 0x4d4e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4d4] = 4

EsoDoom.AotBlocks[0x4d4e4] = function(S)
        -- 0x0004d4e4 ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0004d4e8 BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ddfc else S.pc = 0x4d4ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4e4] = 2

EsoDoom.AotBlocks[0x4d4ec] = function(S)
        -- 0x0004d4ec ANDI
        S.R11 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x0004d4f0 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004d4f4 BEQ
        if S.R11 == S.R0 then S.pc = 0x4d500 else S.pc = 0x4d4f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4ec] = 3

EsoDoom.AotBlocks[0x4d4f8] = function(S)
        -- 0x0004d4f8 ADDI
        S.R11 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x0004d4fc SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004d500 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004d504 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004d508 AUIPC
        S.R11 = 0x47c508
        -- 0x0004d50c ADDI
        S.R11 = BitAnd((S.R11 + (256)), 0xFFFFFFFF)
        -- 0x0004d510 JAL
        S.pc = 0x4d51c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4f8] = 7

EsoDoom.AotBlocks[0x4d500] = function(S)
        -- 0x0004d500 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004d504 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004d508 AUIPC
        S.R11 = 0x47c508
        -- 0x0004d50c ADDI
        S.R11 = BitAnd((S.R11 + (256)), 0xFFFFFFFF)
        -- 0x0004d510 JAL
        S.pc = 0x4d51c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d500] = 5

EsoDoom.AotBlocks[0x4d514] = function(S)
        -- 0x0004d514 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0004d518 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004d51c ANDI
        S.R10 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004d520 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4d534 else S.pc = 0x4d524 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d514] = 4

EsoDoom.AotBlocks[0x4d51c] = function(S)
        -- 0x0004d51c ANDI
        S.R10 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004d520 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4d534 else S.pc = 0x4d524 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d51c] = 2

EsoDoom.AotBlocks[0x4d524] = function(S)
        -- 0x0004d524 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0004d528 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004d52c ANDI
        S.R10 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004d530 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d514 else S.pc = 0x4d534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d524] = 4

EsoDoom.AotBlocks[0x4d52c] = function(S)
        -- 0x0004d52c ANDI
        S.R10 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004d530 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d514 else S.pc = 0x4d534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d52c] = 2

EsoDoom.AotBlocks[0x4d534] = function(S)
        -- 0x0004d534 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004d538 FLD
        S.fpu.fld(15, S.R11 + (0))
        -- 0x0004d53c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0004d540 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 9)
        -- 0x0004d544 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004d548 BEQ
        if S.R15 == S.R0 then S.pc = 0x4dd84 else S.pc = 0x4d54c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d534] = 6

EsoDoom.AotBlocks[0x4d54c] = function(S)
        -- 0x0004d54c ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004d550 JAL
        S.pc = 0x4d52c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d54c] = 2

EsoDoom.AotBlocks[0x4d554] = function(S)
        -- 0x0004d554 ADDI
        S.R11 = BitAnd((S.R0 + (-22)), 0xFFFFFFFF)
        -- 0x0004d558 BLT
        do local a = S.R25; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4cf4c else S.pc = 0x4d55c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d554] = 2

EsoDoom.AotBlocks[0x4d55c] = function(S)
        -- 0x0004d55c SUB
        S.R14 = BitAnd((S.R29 - S.R30), 0xFFFFFFFF)
        -- 0x0004d560 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0004d564 AUIPC
        S.R15 = 0x47c564
        -- 0x0004d568 ADDI
        S.R15 = BitAnd((S.R15 + (1172)), 0xFFFFFFFF)
        -- 0x0004d56c SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004d570 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004d574 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004d578 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004d57c FLD
        S.fpu.fld(15, S.R15 + (0))
        -- 0x0004d580 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 13)
        -- 0x0004d584 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004d588 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d58c LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004d590 JAL
        S.pc = 0x4ce54
        return
end
EsoDoom.AotBlockInsnCounts[0x4d55c] = 14

EsoDoom.AotBlocks[0x4d560] = function(S)
        -- 0x0004d560 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0004d564 AUIPC
        S.R15 = 0x47c564
        -- 0x0004d568 ADDI
        S.R15 = BitAnd((S.R15 + (1172)), 0xFFFFFFFF)
        -- 0x0004d56c SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004d570 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004d574 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004d578 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004d57c FLD
        S.fpu.fld(15, S.R15 + (0))
        -- 0x0004d580 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 13)
        -- 0x0004d584 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004d588 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d58c LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004d590 JAL
        S.pc = 0x4ce54
        return
end
EsoDoom.AotBlockInsnCounts[0x4d560] = 13

EsoDoom.AotBlocks[0x4d588] = function(S)
        -- 0x0004d588 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d58c LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004d590 JAL
        S.pc = 0x4ce54
        return
end
EsoDoom.AotBlockInsnCounts[0x4d588] = 3

EsoDoom.AotBlocks[0x4d5b8] = function(S)
        -- 0x0004d5b8 ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d5bc ADDI
        S.R15 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004d5c0 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d5c4 LBU
        do local a = S.R13 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d5c8 ADDI
        S.R5 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d5cc ADDI
        S.R30 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d5d0 ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d5d4 BLTU
        if S.R30 < S.R11 then S.pc = 0x4d7a0 else S.pc = 0x4d5d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d5b8] = 8

EsoDoom.AotBlocks[0x4d5bc] = function(S)
        -- 0x0004d5bc ADDI
        S.R15 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004d5c0 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d5c4 LBU
        do local a = S.R13 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d5c8 ADDI
        S.R5 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d5cc ADDI
        S.R30 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d5d0 ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d5d4 BLTU
        if S.R30 < S.R11 then S.pc = 0x4d7a0 else S.pc = 0x4d5d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d5bc] = 7

EsoDoom.AotBlocks[0x4d5d8] = function(S)
        -- 0x0004d5d8 ADDI
        S.R10 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x0004d5dc SLLI
        S.R11 = BitAnd((S.R5 * 4), 0xFFFFFFFF)
        -- 0x0004d5e0 ADD
        S.R11 = BitAnd((S.R11 + S.R5), 0xFFFFFFFF)
        -- 0x0004d5e4 SW
        S.mem[(S.R2 + (76))] = S.R10
        -- 0x0004d5e8 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0004d5ec ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004d5f0 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d5f4 ADDI
        S.R5 = BitAnd((S.R11 + (-48)), 0xFFFFFFFF)
        -- 0x0004d5f8 ADDI
        S.R7 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d5fc ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d600 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004d604 BGEU
        if S.R30 >= S.R11 then S.pc = 0x4d5dc else S.pc = 0x4d608 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d5d8] = 12

EsoDoom.AotBlocks[0x4d5dc] = function(S)
        -- 0x0004d5dc SLLI
        S.R11 = BitAnd((S.R5 * 4), 0xFFFFFFFF)
        -- 0x0004d5e0 ADD
        S.R11 = BitAnd((S.R11 + S.R5), 0xFFFFFFFF)
        -- 0x0004d5e4 SW
        S.mem[(S.R2 + (76))] = S.R10
        -- 0x0004d5e8 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0004d5ec ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004d5f0 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d5f4 ADDI
        S.R5 = BitAnd((S.R11 + (-48)), 0xFFFFFFFF)
        -- 0x0004d5f8 ADDI
        S.R7 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d5fc ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d600 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004d604 BGEU
        if S.R30 >= S.R11 then S.pc = 0x4d5dc else S.pc = 0x4d608 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d5dc] = 11

EsoDoom.AotBlocks[0x4d608] = function(S)
        -- 0x0004d608 LUI
        S.R30 = 0x5000
        -- 0x0004d60c SUB
        S.R13 = BitAnd((S.R7 - S.R13), 0xFFFFFFFF)
        -- 0x0004d610 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d614 ADDI
        S.R30 = BitAnd((S.R30 + (-481)), 0xFFFFFFFF)
        -- 0x0004d618 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d7a0 else S.pc = 0x4d61c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d608] = 5

EsoDoom.AotBlocks[0x4d61c] = function(S)
        -- 0x0004d61c BEQ
        if S.R23 == S.R0 then S.pc = 0x4d3c4 else S.pc = 0x4d620 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d61c] = 1

EsoDoom.AotBlocks[0x4d620] = function(S)
        -- 0x0004d620 LW
        S.R23 = S.mem[(S.R2 + (124))] or 0
        -- 0x0004d624 SUB
        S.R30 = BitAnd((S.R0 - S.R30), 0xFFFFFFFF)
        -- 0x0004d628 JAL
        S.pc = 0x4d3c8
        return
end
EsoDoom.AotBlockInsnCounts[0x4d620] = 3

EsoDoom.AotBlocks[0x4d62c] = function(S)
        -- 0x0004d62c ADDI
        S.R14 = BitAnd((S.R0 + (110)), 0xFFFFFFFF)
        -- 0x0004d630 BEQ
        if S.R15 == S.R14 then S.pc = 0x4d3f4 else S.pc = 0x4d634 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d62c] = 2

EsoDoom.AotBlocks[0x4d634] = function(S)
        -- 0x0004d634 LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0004d638 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d63c SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004d640 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004d644 JAL
        S.pc = 0x4ceac
        return
end
EsoDoom.AotBlockInsnCounts[0x4d634] = 5

EsoDoom.AotBlocks[0x4d648] = function(S)
        -- 0x0004d648 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d64c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d650 SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x0004d654 SW
        S.mem[(S.R2 + (40))] = S.R14
        -- 0x0004d658 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0004d65c JAL
        S.R1 = 0x4d660
        S.pc = 0x57eb0
        return
end
EsoDoom.AotBlockInsnCounts[0x4d648] = 6

EsoDoom.AotBlocks[0x4d660] = function(S)
        -- 0x0004d660 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d664 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d668 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d66c BEQ
        if S.R15 == S.R0 then S.pc = 0x4d6dc else S.pc = 0x4d670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d660] = 4

EsoDoom.AotBlocks[0x4d670] = function(S)
        -- 0x0004d670 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d674 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d678 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d67c JAL
        S.R1 = 0x4d680
        S.pc = 0x57bd4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d670] = 4

EsoDoom.AotBlocks[0x4d680] = function(S)
        -- 0x0004d680 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d684 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d688 BEQ
        if S.R12 == S.R0 then S.pc = 0x4d6dc else S.pc = 0x4d68c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d680] = 3

EsoDoom.AotBlocks[0x4d68c] = function(S)
        -- 0x0004d68c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d690 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d694 SW
        S.mem[(S.R2 + (52))] = S.R12
        -- 0x0004d698 JAL
        S.R1 = 0x4d69c
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d68c] = 4

EsoDoom.AotBlocks[0x4d69c] = function(S)
        -- 0x0004d69c LW
        S.R12 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004d6a0 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004d6a4 LW
        S.R14 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004d6a8 SW
        S.mem[(S.R2 + (80))] = S.R12
        -- 0x0004d6ac LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d6b0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d18c else S.pc = 0x4d6b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d69c] = 6

EsoDoom.AotBlocks[0x4d6b4] = function(S)
        -- 0x0004d6b4 LW
        S.R11 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d6b8 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d6bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d6c0 SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d6c4 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0004d6c8 JAL
        S.R1 = 0x4d6cc
        S.pc = 0x5801c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6b4] = 6

EsoDoom.AotBlocks[0x4d6cc] = function(S)
        -- 0x0004d6cc SW
        S.mem[(S.R2 + (80))] = S.R10
        -- 0x0004d6d0 LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d6d4 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004d6d8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4d18c else S.pc = 0x4d6dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6cc] = 4

EsoDoom.AotBlocks[0x4d6dc] = function(S)
        -- 0x0004d6dc AUIPC
        S.R14 = 0x4916dc
        -- 0x0004d6e0 FLD
        S.fpu.fld(15, S.R14 + (-580))
        -- 0x0004d6e4 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004d6e8 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004d6ec FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004d6f0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d6f4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d6f8 JAL
        S.R1 = 0x4d6fc
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6dc] = 8

EsoDoom.AotBlocks[0x4d6f0] = function(S)
        -- 0x0004d6f0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d6f4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d6f8 JAL
        S.R1 = 0x4d6fc
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6f0] = 3

EsoDoom.AotBlocks[0x4d6fc] = function(S)
        -- 0x0004d6fc ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004d700 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d704 JAL
        S.R1 = 0x4d708
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6fc] = 3

EsoDoom.AotBlocks[0x4d708] = function(S)
        -- 0x0004d708 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d70c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d710 JAL
        S.R1 = 0x4d714
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d708] = 3

EsoDoom.AotBlocks[0x4d714] = function(S)
        -- 0x0004d714 LW
        S.R11 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004d718 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d71c JAL
        S.R1 = 0x4d720
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d714] = 3

EsoDoom.AotBlocks[0x4d720] = function(S)
        -- 0x0004d720 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004d724 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d728 JAL
        S.R1 = 0x4d72c
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d720] = 3

EsoDoom.AotBlocks[0x4d72c] = function(S)
        -- 0x0004d72c LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d730 LW
        S.R23 = S.mem[(S.R2 + (124))] or 0
        -- 0x0004d734 LW
        S.R24 = S.mem[(S.R2 + (120))] or 0
        -- 0x0004d738 LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004d73c LW
        S.R26 = S.mem[(S.R2 + (112))] or 0
        -- 0x0004d740 LW
        S.R27 = S.mem[(S.R2 + (108))] or 0
        -- 0x0004d744 JAL
        S.pc = 0x4ce54
        return
end
EsoDoom.AotBlockInsnCounts[0x4d72c] = 7

EsoDoom.AotBlocks[0x4d748] = function(S)
        -- 0x0004d748 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004d74c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004d750 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d754 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0004d758 JAL
        S.R1 = 0x4d75c
        S.pc = 0x5801c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d748] = 5

EsoDoom.AotBlocks[0x4d75c] = function(S)
        -- 0x0004d75c LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d760 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d764 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4d194 else S.pc = 0x4d768 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d75c] = 3

EsoDoom.AotBlocks[0x4d768] = function(S)
        -- 0x0004d768 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d76c JAL
        S.pc = 0x4d6dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d768] = 2

EsoDoom.AotBlocks[0x4d770] = function(S)
        -- 0x0004d770 LW
        S.R12 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004d774 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004d778 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d77c SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d780 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0004d784 JAL
        S.R1 = 0x4d788
        S.pc = 0x57eb0
        return
end
EsoDoom.AotBlockInsnCounts[0x4d770] = 6

EsoDoom.AotBlocks[0x4d788] = function(S)
        -- 0x0004d788 LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d78c LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004d790 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d794 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d768 else S.pc = 0x4d798 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d788] = 4

EsoDoom.AotBlocks[0x4d798] = function(S)
        -- 0x0004d798 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d194 else S.pc = 0x4d79c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d798] = 1

EsoDoom.AotBlocks[0x4d79c] = function(S)
        -- 0x0004d79c JAL
        S.pc = 0x4d748
        return
end
EsoDoom.AotBlockInsnCounts[0x4d79c] = 1

EsoDoom.AotBlocks[0x4d7a0] = function(S)
        -- 0x0004d7a0 LUI
        S.R13 = 0x5000
        -- 0x0004d7a4 ADDI
        S.R13 = BitAnd((S.R13 + (-481)), 0xFFFFFFFF)
        -- 0x0004d7a8 ADDI
        S.R30 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x0004d7ac BGE
        do local a = S.R13; local b = S.R5
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d61c else S.pc = 0x4d7b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7a0] = 4

EsoDoom.AotBlocks[0x4d7b0] = function(S)
        -- 0x0004d7b0 ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d7b4 JAL
        S.pc = 0x4d61c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7b0] = 2

EsoDoom.AotBlocks[0x4d7b8] = function(S)
        -- 0x0004d7b8 ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d7bc ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d7c0 JAL
        S.pc = 0x4d14c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7b8] = 3

EsoDoom.AotBlocks[0x4d7c4] = function(S)
        -- 0x0004d7c4 AUIPC
        S.R14 = 0x4917c4
        -- 0x0004d7c8 ADDI
        S.R14 = BitAnd((S.R14 + (-796)), 0xFFFFFFFF)
        -- 0x0004d7cc FLD
        S.fpu.fld(15, S.R14 + (0))
        -- 0x0004d7d0 OP_FP
        S.fpu.op_fp(15, 7, 10, 15, 9)
        -- 0x0004d7d4 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d7d8 BNE
        if S.R20 ~= S.R0 then S.pc = 0x4d244 else S.pc = 0x4d7dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7c4] = 6

EsoDoom.AotBlocks[0x4d7dc] = function(S)
        -- 0x0004d7dc OP_FP
        S.fpu.op_fp(14, 1, 15, 15, 17)
        -- 0x0004d7e0 FSD
        S.fpu.fsd(14, S.R2 + (16))
        -- 0x0004d7e4 JAL
        S.pc = 0x4d244
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7dc] = 3

EsoDoom.AotBlocks[0x4d7e8] = function(S)
        -- 0x0004d7e8 LW
        S.R14 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004d7ec LW
        S.R13 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004d7f0 SUB
        S.R12 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0004d7f4 JAL
        S.pc = 0x4d10c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7e8] = 4

EsoDoom.AotBlocks[0x4d7f8] = function(S)
        -- 0x0004d7f8 ADDI
        S.R11 = BitAnd((S.R0 + (-1054)), 0xFFFFFFFF)
        -- 0x0004d7fc SUB
        S.R15 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0004d800 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d804 SLL
        S.R27 = BitAnd((S.R11 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x0004d808 ADDI
        S.R26 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d80c JAL
        S.pc = 0x4d14c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7f8] = 6

EsoDoom.AotBlocks[0x4d810] = function(S)
        -- 0x0004d810 AUIPC
        S.R14 = 0x491810
        -- 0x0004d814 ADDI
        S.R14 = BitAnd((S.R14 + (-864)), 0xFFFFFFFF)
        -- 0x0004d818 FLD
        S.fpu.fld(15, S.R14 + (0))
        -- 0x0004d81c FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d820 JAL
        S.pc = 0x4d244
        return
end
EsoDoom.AotBlockInsnCounts[0x4d810] = 5

EsoDoom.AotBlocks[0x4d824] = function(S)
        -- 0x0004d824 LW
        S.R11 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d828 ADDI
        S.R13 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004d82c ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d830 ADDI
        S.R15 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004d834 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d838 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d83c ADDI
        S.R15 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x0004d840 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004d844 BNE
        if S.R14 ~= S.R13 then S.pc = 0x4d864 else S.pc = 0x4d848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d824] = 9

EsoDoom.AotBlocks[0x4d848] = function(S)
        -- 0x0004d848 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d84c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d850 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d854 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004d858 BEQ
        if S.R14 == S.R12 then S.pc = 0x4d848 else S.pc = 0x4d85c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d848] = 5

EsoDoom.AotBlocks[0x4d85c] = function(S)
        -- 0x0004d85c SUB
        S.R13 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0004d860 ADDI
        S.R31 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0004d864 ADDI
        S.R15 = BitAnd((S.R14 + (-49)), 0xFFFFFFFF)
        -- 0x0004d868 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d86c BGEU
        if S.R13 >= S.R15 then S.pc = 0x4d970 else S.pc = 0x4d870 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d85c] = 5

EsoDoom.AotBlocks[0x4d864] = function(S)
        -- 0x0004d864 ADDI
        S.R15 = BitAnd((S.R14 + (-49)), 0xFFFFFFFF)
        -- 0x0004d868 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d86c BGEU
        if S.R13 >= S.R15 then S.pc = 0x4d970 else S.pc = 0x4d870 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d864] = 3

EsoDoom.AotBlocks[0x4d870] = function(S)
        -- 0x0004d870 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x0004d874 ADDI
        S.R15 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0004d878 BEQ
        if S.R14 == S.R15 then S.pc = 0x4daf0 else S.pc = 0x4d87c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d870] = 3

EsoDoom.AotBlocks[0x4d87c] = function(S)
        -- 0x0004d87c OR
        S.R31 = BitAnd(EsoDoom.BitOr(S.R31, S.R20), 0xFFFFFFFF)
        -- 0x0004d880 BEQ
        if S.R31 == S.R0 then S.pc = 0x4ce9c else S.pc = 0x4d884 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d87c] = 2

EsoDoom.AotBlocks[0x4d884] = function(S)
        -- 0x0004d884 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d888 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004d88c SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004d890 JAL
        S.pc = 0x4ce54
        return
end
EsoDoom.AotBlockInsnCounts[0x4d884] = 4

EsoDoom.AotBlocks[0x4d894] = function(S)
        -- 0x0004d894 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004d898 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004d89c JAL
        S.pc = 0x4ce54
        return
end
EsoDoom.AotBlockInsnCounts[0x4d894] = 3

EsoDoom.AotBlocks[0x4d8a0] = function(S)
        -- 0x0004d8a0 LUI
        S.R12 = 0xfcb00000
        -- 0x0004d8a4 ADD
        S.R19 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004d8a8 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0004d8ac SW
        S.mem[(S.R2 + (36))] = S.R19
        -- 0x0004d8b0 FLD
        S.fpu.fld(10, S.R2 + (32))
        -- 0x0004d8b4 SW
        S.mem[(S.R2 + (52))] = S.R14
        -- 0x0004d8b8 FSD
        S.fpu.fsd(15, S.R2 + (40))
        -- 0x0004d8bc JAL
        S.R1 = 0x4d8c0
        S.pc = 0x58434
        return
end
EsoDoom.AotBlockInsnCounts[0x4d8a0] = 8

EsoDoom.AotBlocks[0x4d8c0] = function(S)
        -- 0x0004d8c0 FLD
        S.fpu.fld(15, S.R2 + (16))
        -- 0x0004d8c4 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0004d8c8 SW
        S.mem[(S.R2 + (20))] = S.R19
        -- 0x0004d8cc FLD
        S.fpu.fld(14, S.R2 + (16))
        -- 0x0004d8d0 LUI
        S.R13 = 0x7ff00000
        -- 0x0004d8d4 LUI
        S.R15 = 0x7ca00000
        -- 0x0004d8d8 FMADD
        S.fpu.fmadd(15, 7, 10, 15, 1, 14)
        -- 0x0004d8dc LW
        S.R14 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004d8e0 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d8e4 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004d8e8 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d8ec FLD
        S.fpu.fld(15, S.R2 + (40))
        -- 0x0004d8f0 AND
        S.R13 = EsoDoom.BitAnd(S.R13, S.R11)
        -- 0x0004d8f4 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d8f8 BLTU
        if S.R13 < S.R15 then S.pc = 0x4db24 else S.pc = 0x4d8fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d8c0] = 15

EsoDoom.AotBlocks[0x4d8fc] = function(S)
        -- 0x0004d8fc LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004d900 LUI
        S.R15 = 0x7ff00000
        -- 0x0004d904 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004d908 BNE
        if S.R15 ~= S.R14 then S.pc = 0x4d918 else S.pc = 0x4d90c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d8fc] = 4

EsoDoom.AotBlocks[0x4d90c] = function(S)
        -- 0x0004d90c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004d910 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004d914 BEQ
        if S.R15 == S.R14 then S.pc = 0x4d768 else S.pc = 0x4d918 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d90c] = 3

EsoDoom.AotBlocks[0x4d918] = function(S)
        -- 0x0004d918 LUI
        S.R19 = 0x7ff00000
        -- 0x0004d91c ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0004d920 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004d924 JAL
        S.pc = 0x4d318
        return
end
EsoDoom.AotBlockInsnCounts[0x4d918] = 4

EsoDoom.AotBlocks[0x4d928] = function(S)
        -- 0x0004d928 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004d92c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d930 AUIPC
        S.R11 = 0x67930
        -- 0x0004d934 ADDI
        S.R11 = BitAnd((S.R11 + (100)), 0xFFFFFFFF)
        -- 0x0004d938 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004d93c SW
        S.mem[(S.R2 + (0))] = S.R17
        -- 0x0004d940 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x0004d944 JAL
        S.R1 = 0x4d948
        S.pc = 0x541fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d928] = 8

EsoDoom.AotBlocks[0x4d948] = function(S)
        -- 0x0004d948 LW
        S.R17 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004d94c LW
        S.R28 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d950 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d954 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d824 else S.pc = 0x4d958 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d948] = 4

EsoDoom.AotBlocks[0x4d958] = function(S)
        -- 0x0004d958 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004d95c ADDI
        S.R14 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0004d960 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0004d964 BEQ
        if S.R13 == S.R14 then S.pc = 0x4dd14 else S.pc = 0x4d968 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d958] = 4

EsoDoom.AotBlocks[0x4d968] = function(S)
        -- 0x0004d968 BEQ
        if S.R20 == S.R0 then S.pc = 0x4d3d8 else S.pc = 0x4d96c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d968] = 1

EsoDoom.AotBlocks[0x4d96c] = function(S)
        -- 0x0004d96c JAL
        S.pc = 0x4d884
        return
end
EsoDoom.AotBlockInsnCounts[0x4d96c] = 1

EsoDoom.AotBlocks[0x4d970] = function(S)
        -- 0x0004d970 LW
        S.R17 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d974 ADDI
        S.R15 = BitAnd((S.R14 + (-48)), 0xFFFFFFFF)
        -- 0x0004d978 ADDI
        S.R30 = BitAnd((S.R31 + (1)), 0xFFFFFFFF)
        -- 0x0004d97c ADDI
        S.R29 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004d980 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d984 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d988 ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d98c ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d990 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004d994 ADDI
        S.R16 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d998 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d99c ADDI
        S.R13 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004d9a0 SW
        S.mem[(S.R2 + (76))] = S.R13
        -- 0x0004d9a4 LBU
        do local a = S.R29 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d9a8 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d9ac ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d9b0 BGEU
        if S.R12 >= S.R11 then S.pc = 0x4d43c else S.pc = 0x4d9b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d970] = 17

EsoDoom.AotBlocks[0x4d98c] = function(S)
        -- 0x0004d98c ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d990 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004d994 ADDI
        S.R16 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d998 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d99c ADDI
        S.R13 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004d9a0 SW
        S.mem[(S.R2 + (76))] = S.R13
        -- 0x0004d9a4 LBU
        do local a = S.R29 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d9a8 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d9ac ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d9b0 BGEU
        if S.R12 >= S.R11 then S.pc = 0x4d43c else S.pc = 0x4d9b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d98c] = 10

EsoDoom.AotBlocks[0x4d99c] = function(S)
        -- 0x0004d99c ADDI
        S.R13 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004d9a0 SW
        S.mem[(S.R2 + (76))] = S.R13
        -- 0x0004d9a4 LBU
        do local a = S.R29 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d9a8 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d9ac ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d9b0 BGEU
        if S.R12 >= S.R11 then S.pc = 0x4d43c else S.pc = 0x4d9b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d99c] = 6

EsoDoom.AotBlocks[0x4d9b4] = function(S)
        -- 0x0004d9b4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0004d9b8 ADDI
        S.R12 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0004d9bc BEQ
        if S.R13 == S.R12 then S.pc = 0x4ce8c else S.pc = 0x4d9c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d9b4] = 3

EsoDoom.AotBlocks[0x4d9c0] = function(S)
        -- 0x0004d9c0 ADDI
        S.R29 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004d9c4 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d9c8 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d9cc ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d9d0 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d9d4 JAL
        S.pc = 0x4d3c8
        return
end
EsoDoom.AotBlockInsnCounts[0x4d9c0] = 6

EsoDoom.AotBlocks[0x4d9d8] = function(S)
        -- 0x0004d9d8 SW
        S.mem[(S.R2 + (116))] = S.R25
        -- 0x0004d9dc JAL
        S.pc = 0x4cd74
        return
end
EsoDoom.AotBlockInsnCounts[0x4d9d8] = 2

EsoDoom.AotBlocks[0x4d9e0] = function(S)
        -- 0x0004d9e0 AUIPC
        S.R14 = 0x4919e0
        -- 0x0004d9e4 FLD
        S.fpu.fld(15, S.R14 + (-1320))
        -- 0x0004d9e8 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d9ec AUIPC
        S.R14 = 0x4919ec
        -- 0x0004d9f0 FLD
        S.fpu.fld(15, S.R14 + (-1340))
        -- 0x0004d9f4 JAL
        S.pc = 0x4d244
        return
end
EsoDoom.AotBlockInsnCounts[0x4d9e0] = 6

EsoDoom.AotBlocks[0x4d9f8] = function(S)
        -- 0x0004d9f8 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d9fc JAL
        S.pc = 0x4d4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4d9f8] = 2

EsoDoom.AotBlocks[0x4da00] = function(S)
        -- 0x0004da00 ADDI
        S.R16 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004da04 ADDI
        S.R15 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004da08 ADDI
        S.R14 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0004da0c ADDI
        S.R13 = BitAnd((S.R2 + (84)), 0xFFFFFFFF)
        -- 0x0004da10 AUIPC
        S.R12 = 0x47ca10
        -- 0x0004da14 ADDI
        S.R12 = BitAnd((S.R12 + (-1052)), 0xFFFFFFFF)
        -- 0x0004da18 ADDI
        S.R11 = BitAnd((S.R2 + (76)), 0xFFFFFFFF)
        -- 0x0004da1c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004da20 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0004da24 JAL
        S.R1 = 0x4da28
        S.pc = 0x56a24
        return
end
EsoDoom.AotBlockInsnCounts[0x4da00] = 10

EsoDoom.AotBlocks[0x4da28] = function(S)
        -- 0x0004da28 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0xf)
        -- 0x0004da2c SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004da30 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004da34 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004da38 BEQ
        if S.R15 == S.R0 then S.pc = 0x4ce54 else S.pc = 0x4da3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4da28] = 5

EsoDoom.AotBlocks[0x4da3c] = function(S)
        -- 0x0004da3c ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004da40 BNE
        if S.R15 ~= S.R13 then S.pc = 0x4dc2c else S.pc = 0x4da44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4da3c] = 2

EsoDoom.AotBlocks[0x4da44] = function(S)
        -- 0x0004da44 LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004da48 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004da4c SW
        S.mem[(S.R2 + (76))] = S.R6
        -- 0x0004da50 JAL
        S.pc = 0x4ce54
        return
end
EsoDoom.AotBlockInsnCounts[0x4da44] = 4

EsoDoom.AotBlocks[0x4da54] = function(S)
        -- 0x0004da54 OP_FP
        S.fpu.op_fp(10, 0, 15, 15, 17)
        -- 0x0004da58 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0004da5c FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004da60 JAL
        S.R1 = 0x4da64
        S.pc = 0x61384
        return
end
EsoDoom.AotBlockInsnCounts[0x4da54] = 4

EsoDoom.AotBlocks[0x4da64] = function(S)
        -- 0x0004da64 JAL
        S.R1 = 0x4da68
        S.pc = 0x613e8
        return
end
EsoDoom.AotBlockInsnCounts[0x4da64] = 1

EsoDoom.AotBlocks[0x4da68] = function(S)
        -- 0x0004da68 LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004da6c FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x0004da70 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x0004da74 SLLI
        S.R15 = BitAnd((S.R13 * 4096), 0xFFFFFFFF)
        -- 0x0004da78 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x0004da7c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004da80 OP_FP
        S.fpu.op_fp(15, 7, 15, 10, 5)
        -- 0x0004da84 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4daa8 else S.pc = 0x4da88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4da68] = 8

EsoDoom.AotBlocks[0x4da88] = function(S)
        -- 0x0004da88 AUIPC
        S.R15 = 0x491a88
        -- 0x0004da8c FLD
        S.fpu.fld(14, S.R15 + (-1448))
        -- 0x0004da90 OP_FP
        S.fpu.op_fp(15, 1, 15, 14, 81)
        -- 0x0004da94 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d318 else S.pc = 0x4da98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4da88] = 4

EsoDoom.AotBlocks[0x4da98] = function(S)
        -- 0x0004da98 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004da9c SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004daa0 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004daa4 JAL
        S.pc = 0x4d6f0
        return
end
EsoDoom.AotBlockInsnCounts[0x4da98] = 4

EsoDoom.AotBlocks[0x4daa0] = function(S)
        -- 0x0004daa0 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004daa4 JAL
        S.pc = 0x4d6f0
        return
end
EsoDoom.AotBlockInsnCounts[0x4daa0] = 2

EsoDoom.AotBlocks[0x4daa8] = function(S)
        -- 0x0004daa8 AUIPC
        S.R15 = 0x491aa8
        -- 0x0004daac FLD
        S.fpu.fld(14, S.R15 + (-1496))
        -- 0x0004dab0 OP_FP
        S.fpu.op_fp(15, 1, 15, 14, 81)
        -- 0x0004dab4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4da98 else S.pc = 0x4dab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4daa8] = 4

EsoDoom.AotBlocks[0x4dab8] = function(S)
        -- 0x0004dab8 AUIPC
        S.R15 = 0x491ab8
        -- 0x0004dabc FLD
        S.fpu.fld(14, S.R15 + (-1504))
        -- 0x0004dac0 OP_FP
        S.fpu.op_fp(15, 1, 14, 15, 81)
        -- 0x0004dac4 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d318 else S.pc = 0x4dac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dab8] = 4

EsoDoom.AotBlocks[0x4dac8] = function(S)
        -- 0x0004dac8 JAL
        S.pc = 0x4da98
        return
end
EsoDoom.AotBlockInsnCounts[0x4dac8] = 1

EsoDoom.AotBlocks[0x4dacc] = function(S)
        -- 0x0004dacc ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004dad0 BNE
        if S.R18 ~= S.R13 then S.pc = 0x4d9e0 else S.pc = 0x4dad4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dacc] = 2

EsoDoom.AotBlocks[0x4dad4] = function(S)
        -- 0x0004dad4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4d9e0 else S.pc = 0x4dad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dad4] = 1

EsoDoom.AotBlocks[0x4dad8] = function(S)
        -- 0x0004dad8 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004dadc LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004dae0 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004dae4 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004dae8 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004daec JAL
        S.pc = 0x4d6f0
        return
end
EsoDoom.AotBlockInsnCounts[0x4dad8] = 6

EsoDoom.AotBlocks[0x4daf0] = function(S)
        -- 0x0004daf0 ADDI
        S.R15 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0004daf4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004daf8 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dafc ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004db00 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004db04 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004db08 JAL
        S.pc = 0x4ce94
        return
end
EsoDoom.AotBlockInsnCounts[0x4daf0] = 7

EsoDoom.AotBlocks[0x4db0c] = function(S)
        -- 0x0004db0c LW
        S.R28 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004db10 LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0004db14 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004db18 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004db1c SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004db20 JAL
        S.pc = 0x4ceac
        return
end
EsoDoom.AotBlockInsnCounts[0x4db0c] = 6

EsoDoom.AotBlocks[0x4db24] = function(S)
        -- 0x0004db24 LUI
        S.R13 = 0x3500000
        -- 0x0004db28 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0004db2c ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004db30 JAL
        S.pc = 0x4d304
        return
end
EsoDoom.AotBlockInsnCounts[0x4db24] = 4

EsoDoom.AotBlocks[0x4db34] = function(S)
        -- 0x0004db34 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0004db38 AUIPC
        S.R10 = 0x47cb38
        -- 0x0004db3c ADDI
        S.R10 = BitAnd((S.R10 + (-320)), 0xFFFFFFFF)
        -- 0x0004db40 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004db44 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004db48 ADD
        S.R11 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0004db4c FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004db50 FLD
        S.fpu.fld(15, S.R11 + (0))
        -- 0x0004db54 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004db58 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004db5c LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004db60 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004db64 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d01c else S.pc = 0x4db68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4db34] = 13

EsoDoom.AotBlocks[0x4db68] = function(S)
        -- 0x0004db68 JAL
        S.pc = 0x4cf64
        return
end
EsoDoom.AotBlockInsnCounts[0x4db68] = 1

EsoDoom.AotBlocks[0x4db6c] = function(S)
        -- 0x0004db6c ADDI
        S.R10 = BitAnd((S.R2 + (76)), 0xFFFFFFFF)
        -- 0x0004db70 AUIPC
        S.R11 = 0x6ab70
        -- 0x0004db74 ADDI
        S.R11 = BitAnd((S.R11 + (-908)), 0xFFFFFFFF)
        -- 0x0004db78 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004db7c JAL
        S.R1 = 0x4db80
        S.pc = 0x572ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4db6c] = 5

EsoDoom.AotBlocks[0x4db80] = function(S)
        -- 0x0004db80 BEQ
        if S.R10 == S.R0 then S.pc = 0x4db0c else S.pc = 0x4db84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4db80] = 1

EsoDoom.AotBlocks[0x4db84] = function(S)
        -- 0x0004db84 LW
        S.R15 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004db88 ADDI
        S.R10 = BitAnd((S.R2 + (76)), 0xFFFFFFFF)
        -- 0x0004db8c AUIPC
        S.R11 = 0x6ab8c
        -- 0x0004db90 ADDI
        S.R11 = BitAnd((S.R11 + (-932)), 0xFFFFFFFF)
        -- 0x0004db94 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004db98 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004db9c JAL
        S.R1 = 0x4dba0
        S.pc = 0x572ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4db84] = 7

EsoDoom.AotBlocks[0x4dba0] = function(S)
        -- 0x0004dba0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4dbb0 else S.pc = 0x4dba4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dba0] = 1

EsoDoom.AotBlocks[0x4dba4] = function(S)
        -- 0x0004dba4 LW
        S.R15 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004dba8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004dbac SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004dbb0 AUIPC
        S.R15 = 0x491bb0
        -- 0x0004dbb4 FLD
        S.fpu.fld(15, S.R15 + (-1816))
        -- 0x0004dbb8 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004dbbc FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004dbc0 JAL
        S.pc = 0x4ce54
        return
end
EsoDoom.AotBlockInsnCounts[0x4dba4] = 8

EsoDoom.AotBlocks[0x4dbb0] = function(S)
        -- 0x0004dbb0 AUIPC
        S.R15 = 0x491bb0
        -- 0x0004dbb4 FLD
        S.fpu.fld(15, S.R15 + (-1816))
        -- 0x0004dbb8 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004dbbc FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004dbc0 JAL
        S.pc = 0x4ce54
        return
end
EsoDoom.AotBlockInsnCounts[0x4dbb0] = 5

EsoDoom.AotBlocks[0x4dbc4] = function(S)
        -- 0x0004dbc4 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004dbc8 SW
        S.mem[(S.R2 + (124))] = S.R23
        -- 0x0004dbcc ADDI
        S.R29 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004dbd0 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004dbd4 JAL
        S.pc = 0x4d360
        return
end
EsoDoom.AotBlockInsnCounts[0x4dbc4] = 5

EsoDoom.AotBlocks[0x4dbd8] = function(S)
        -- 0x0004dbd8 SLLI
        S.R14 = BitAnd((S.R25 * 8), 0xFFFFFFFF)
        -- 0x0004dbdc AUIPC
        S.R15 = 0x47cbdc
        -- 0x0004dbe0 ADDI
        S.R15 = BitAnd((S.R15 + (-484)), 0xFFFFFFFF)
        -- 0x0004dbe4 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004dbe8 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004dbec ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004dbf0 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004dbf4 FLD
        S.fpu.fld(15, S.R15 + (0))
        -- 0x0004dbf8 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004dbfc LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004dc00 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004dc04 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004dc08 JAL
        S.pc = 0x4ce54
        return
end
EsoDoom.AotBlockInsnCounts[0x4dbd8] = 13

EsoDoom.AotBlocks[0x4dc0c] = function(S)
        -- 0x0004dc0c AUIPC
        S.R14 = 0x491c0c
        -- 0x0004dc10 FLD
        S.fpu.fld(15, S.R14 + (-1908))
        -- 0x0004dc14 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004dc18 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004dc1c LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004dc20 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004dc24 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004dc28 JAL
        S.pc = 0x4ce54
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc0c] = 8

EsoDoom.AotBlocks[0x4dc2c] = function(S)
        -- 0x0004dc2c LW
        S.R12 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004dc30 BEQ
        if S.R12 == S.R0 then S.pc = 0x4dc5c else S.pc = 0x4dc34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc2c] = 2

EsoDoom.AotBlocks[0x4dc34] = function(S)
        -- 0x0004dc34 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004dc38 ADDI
        S.R11 = BitAnd((S.R0 + (53)), 0xFFFFFFFF)
        -- 0x0004dc3c ADDI
        S.R10 = BitAnd((S.R2 + (88)), 0xFFFFFFFF)
        -- 0x0004dc40 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0004dc44 JAL
        S.R1 = 0x4dc48
        S.pc = 0x587f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc34] = 5

EsoDoom.AotBlocks[0x4dc48] = function(S)
        -- 0x0004dc48 LW
        S.R11 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004dc4c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004dc50 JAL
        S.R1 = 0x4dc54
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc48] = 3

EsoDoom.AotBlocks[0x4dc54] = function(S)
        -- 0x0004dc54 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004dc58 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004dc5c ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0004dc60 BLTU
        if S.R13 < S.R15 then S.pc = 0x4e0f4 else S.pc = 0x4dc64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc54] = 4

EsoDoom.AotBlocks[0x4dc5c] = function(S)
        -- 0x0004dc5c ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0004dc60 BLTU
        if S.R13 < S.R15 then S.pc = 0x4e0f4 else S.pc = 0x4dc64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc5c] = 2

EsoDoom.AotBlocks[0x4dc64] = function(S)
        -- 0x0004dc64 AUIPC
        S.R13 = 0x47cc64
        -- 0x0004dc68 ADDI
        S.R13 = BitAnd((S.R13 + (-1692)), 0xFFFFFFFF)
        -- 0x0004dc6c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004dc70 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004dc74 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004dc78 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004dc7c JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc64] = 7

EsoDoom.AotBlocks[0x4dc94] = function(S)
        -- 0x0004dc94 LW
        S.R18 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004dc98 SLLI
        S.R13 = BitAnd((S.R13 * 1048576), 0xFFFFFFFF)
        -- 0x0004dc9c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R12)
        -- 0x0004dca0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004dca4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x100)
        -- 0x0004dca8 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004dcac BEQ
        if S.R14 == S.R0 then S.pc = 0x4dcbc else S.pc = 0x4dcb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc94] = 7

EsoDoom.AotBlocks[0x4dcb0] = function(S)
        -- 0x0004dcb0 LUI
        S.R14 = 0x80000000
        -- 0x0004dcb4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0004dcb8 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004dcbc SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 20), 0xFFFFFFFF)
        -- 0x0004dcc0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004dcc4 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004dcc8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x7ff)
        -- 0x0004dccc BNE
        if S.R14 ~= S.R0 then S.pc = 0x4ce54 else S.pc = 0x4dcd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dcb0] = 8

EsoDoom.AotBlocks[0x4dcbc] = function(S)
        -- 0x0004dcbc SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 20), 0xFFFFFFFF)
        -- 0x0004dcc0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004dcc4 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004dcc8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x7ff)
        -- 0x0004dccc BNE
        if S.R14 ~= S.R0 then S.pc = 0x4ce54 else S.pc = 0x4dcd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dcbc] = 5

EsoDoom.AotBlocks[0x4dcd0] = function(S)
        -- 0x0004dcd0 JAL
        S.R1 = 0x4dcd4
        S.pc = 0x54660
        return
end
EsoDoom.AotBlockInsnCounts[0x4dcd0] = 1

EsoDoom.AotBlocks[0x4dcd4] = function(S)
        -- 0x0004dcd4 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004dcd8 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0004dcdc JAL
        S.pc = 0x4ce54
        return
end
EsoDoom.AotBlockInsnCounts[0x4dcd4] = 3

EsoDoom.AotBlocks[0x4dd14] = function(S)
        -- 0x0004dd14 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dd18 ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dd1c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dd20 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dd24 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dd28 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dd2c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dd30 JAL
        S.pc = 0x4ce90
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd14] = 8

EsoDoom.AotBlocks[0x4dd34] = function(S)
        -- 0x0004dd34 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0004dd38 AUIPC
        S.R10 = 0x47cd38
        -- 0x0004dd3c ADDI
        S.R10 = BitAnd((S.R10 + (-832)), 0xFFFFFFFF)
        -- 0x0004dd40 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004dd44 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004dd48 ADD
        S.R11 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0004dd4c FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004dd50 FLD
        S.fpu.fld(15, S.R11 + (0))
        -- 0x0004dd54 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 13)
        -- 0x0004dd58 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004dd5c LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004dd60 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004dd64 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d01c else S.pc = 0x4dd68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd34] = 13

EsoDoom.AotBlocks[0x4dd68] = function(S)
        -- 0x0004dd68 JAL
        S.pc = 0x4d4e4
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd68] = 1

EsoDoom.AotBlocks[0x4dd6c] = function(S)
        -- 0x0004dd6c AUIPC
        S.R14 = 0x490d6c
        -- 0x0004dd70 FLD
        S.fpu.fld(15, S.R14 + (1844))
        -- 0x0004dd74 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004dd78 AUIPC
        S.R14 = 0x490d78
        -- 0x0004dd7c FLD
        S.fpu.fld(15, S.R14 + (1840))
        -- 0x0004dd80 JAL
        S.pc = 0x4d244
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd6c] = 6

EsoDoom.AotBlocks[0x4dd84] = function(S)
        -- 0x0004dd84 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004dd88 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004dd8c LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004dd90 BEQ
        if S.R15 == S.R0 then S.pc = 0x4ddec else S.pc = 0x4dd94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd84] = 4

EsoDoom.AotBlocks[0x4dd94] = function(S)
        -- 0x0004dd94 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004dd98 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004dd9c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R15, 20), 0xFFFFFFFF)
        -- 0x0004dda0 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x7ff)
        -- 0x0004dda4 ADDI
        S.R15 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x0004dda8 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x0004ddac BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ddec else S.pc = 0x4ddb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd94] = 7

EsoDoom.AotBlocks[0x4ddb0] = function(S)
        -- 0x0004ddb0 ADDI
        S.R16 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0004ddb4 BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ddd4 else S.pc = 0x4ddb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ddb0] = 2

EsoDoom.AotBlocks[0x4ddb8] = function(S)
        -- 0x0004ddb8 ADDI
        S.R16 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x0004ddbc ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ddc0 BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e06c else S.pc = 0x4ddc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ddb8] = 3

EsoDoom.AotBlocks[0x4ddc4] = function(S)
        -- 0x0004ddc4 ADDI
        S.R15 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x0004ddc8 LUI
        S.R19 = 0x3700000
        -- 0x0004ddcc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004ddd0 JAL
        S.pc = 0x4d020
        return
end
EsoDoom.AotBlockInsnCounts[0x4ddc4] = 4

EsoDoom.AotBlocks[0x4ddd4] = function(S)
        -- 0x0004ddd4 ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004ddd8 SLL
        S.R15 = BitAnd((S.R11 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x0004dddc LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004dde0 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004dde4 AND
        S.R18 = EsoDoom.BitAnd(S.R15, S.R11)
        -- 0x0004dde8 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004ddec OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x0004ddf0 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004ddf4 OP_FP
        S.fpu.op_fp(15, 2, 14, 15, 81)
        -- 0x0004ddf8 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d020 else S.pc = 0x4ddfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ddd4] = 10

EsoDoom.AotBlocks[0x4ddec] = function(S)
        -- 0x0004ddec OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x0004ddf0 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004ddf4 OP_FP
        S.fpu.op_fp(15, 2, 14, 15, 81)
        -- 0x0004ddf8 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d020 else S.pc = 0x4ddfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ddec] = 4

EsoDoom.AotBlocks[0x4ddfc] = function(S)
        -- 0x0004ddfc ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004de00 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004de04 LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004de08 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004de0c SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004de10 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004de14 JAL
        S.pc = 0x4ce54
        return
end
EsoDoom.AotBlockInsnCounts[0x4ddfc] = 7

EsoDoom.AotBlocks[0x4de18] = function(S)
        -- 0x0004de18 LUI
        S.R10 = 0x100000
        -- 0x0004de1c ADDI
        S.R13 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0004de20 AND
        S.R14 = EsoDoom.BitAnd(S.R13, S.R19)
        -- 0x0004de24 BEQ
        if S.R20 == S.R0 then S.pc = 0x4df74 else S.pc = 0x4de28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de18] = 4

EsoDoom.AotBlocks[0x4de28] = function(S)
        -- 0x0004de28 BEQ
        if S.R14 == S.R13 then S.pc = 0x4e00c else S.pc = 0x4de2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de28] = 1

EsoDoom.AotBlocks[0x4de2c] = function(S)
        -- 0x0004de2c BEQ
        if S.R27 == S.R0 then S.pc = 0x4e000 else S.pc = 0x4de30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de2c] = 1

EsoDoom.AotBlocks[0x4de30] = function(S)
        -- 0x0004de30 AND
        S.R15 = EsoDoom.BitAnd(S.R27, S.R19)
        -- 0x0004de34 BEQ
        if S.R15 == S.R0 then S.pc = 0x4de54 else S.pc = 0x4de38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de30] = 2

EsoDoom.AotBlocks[0x4de38] = function(S)
        -- 0x0004de38 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004de3c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004de40 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004de44 JAL
        S.R1 = 0x4de48
        S.pc = 0x4cbb8
        return
end
EsoDoom.AotBlockInsnCounts[0x4de38] = 4

EsoDoom.AotBlocks[0x4de48] = function(S)
        -- 0x0004de48 FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x0004de4c OP_FP
        S.fpu.op_fp(15, 7, 15, 10, 1)
        -- 0x0004de50 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004de54 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004de58 BEQ
        if S.R15 == S.R0 then S.pc = 0x4daa0 else S.pc = 0x4de5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de48] = 5

EsoDoom.AotBlocks[0x4de54] = function(S)
        -- 0x0004de54 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004de58 BEQ
        if S.R15 == S.R0 then S.pc = 0x4daa0 else S.pc = 0x4de5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de54] = 2

EsoDoom.AotBlocks[0x4de5c] = function(S)
        -- 0x0004de5c AUIPC
        S.R15 = 0x490e5c
        -- 0x0004de60 FLD
        S.fpu.fld(15, S.R15 + (1676))
        -- 0x0004de64 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004de68 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004de6c OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 9)
        -- 0x0004de70 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004de74 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004de78 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 20), 0xFFFFFFFF)
        -- 0x0004de7c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7ff)
        -- 0x0004de80 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4d6f0 else S.pc = 0x4de84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de5c] = 10

EsoDoom.AotBlocks[0x4de84] = function(S)
        -- 0x0004de84 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004de88 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004de8c JAL
        S.pc = 0x4d6f0
        return
end
EsoDoom.AotBlockInsnCounts[0x4de84] = 3

EsoDoom.AotBlocks[0x4de90] = function(S)
        -- 0x0004de90 LUI
        S.R15 = 0x3500000
        -- 0x0004de94 ADD
        S.R19 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004de98 JAL
        S.pc = 0x4d01c
        return
end
EsoDoom.AotBlockInsnCounts[0x4de90] = 3

EsoDoom.AotBlocks[0x4de9c] = function(S)
        -- 0x0004de9c ADDI
        S.R10 = BitAnd((S.R2 + (76)), 0xFFFFFFFF)
        -- 0x0004dea0 ADDI
        S.R12 = BitAnd((S.R2 + (88)), 0xFFFFFFFF)
        -- 0x0004dea4 AUIPC
        S.R11 = 0x47bea4
        -- 0x0004dea8 ADDI
        S.R11 = BitAnd((S.R11 + (1852)), 0xFFFFFFFF)
        -- 0x0004deac JAL
        S.R1 = 0x4deb0
        S.pc = 0x57334
        return
end
EsoDoom.AotBlockInsnCounts[0x4de9c] = 5

EsoDoom.AotBlocks[0x4deb0] = function(S)
        -- 0x0004deb0 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0004deb4 BNE
        if S.R10 ~= S.R15 then S.pc = 0x4d41c else S.pc = 0x4deb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4deb0] = 2

EsoDoom.AotBlocks[0x4deb8] = function(S)
        -- 0x0004deb8 LW
        S.R14 = S.mem[(S.R2 + (92))] or 0
        -- 0x0004debc LW
        S.R18 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004dec0 LUI
        S.R15 = 0x7ff00000
        -- 0x0004dec4 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004dec8 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004decc SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004ded0 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004ded4 JAL
        S.pc = 0x4ce54
        return
end
EsoDoom.AotBlockInsnCounts[0x4deb8] = 8

EsoDoom.AotBlocks[0x4ded8] = function(S)
        -- 0x0004ded8 LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0004dedc JAL
        S.pc = 0x4ceb4
        return
end
EsoDoom.AotBlockInsnCounts[0x4ded8] = 2

EsoDoom.AotBlocks[0x4dee0] = function(S)
        -- 0x0004dee0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x0004dee4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4de54 else S.pc = 0x4dee8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dee0] = 2

EsoDoom.AotBlocks[0x4dee8] = function(S)
        -- 0x0004dee8 SLLI
        S.R14 = BitAnd((S.R19 * 4096), 0xFFFFFFFF)
        -- 0x0004deec ADDI
        S.R15 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004def0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4de54 else S.pc = 0x4def4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dee8] = 3

EsoDoom.AotBlocks[0x4def4] = function(S)
        -- 0x0004def4 LUI
        S.R14 = 0x7ff00000
        -- 0x0004def8 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R19)
        -- 0x0004defc LUI
        S.R13 = 0x6b00000
        -- 0x0004df00 BGEU
        if S.R13 >= S.R14 then S.pc = 0x4de54 else S.pc = 0x4df04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4def4] = 4

EsoDoom.AotBlocks[0x4df04] = function(S)
        -- 0x0004df04 LW
        S.R13 = S.mem[(S.R24 + (20))] or 0
        -- 0x0004df08 BNE
        if S.R13 ~= S.R0 then S.pc = 0x4df18 else S.pc = 0x4df0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df04] = 2

EsoDoom.AotBlocks[0x4df0c] = function(S)
        -- 0x0004df0c LW
        S.R12 = S.mem[(S.R24 + (16))] or 0
        -- 0x0004df10 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004df14 BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4de54 else S.pc = 0x4df18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df0c] = 3

EsoDoom.AotBlocks[0x4df18] = function(S)
        -- 0x0004df18 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004df1c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004df20 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004df24 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0004df28 SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x0004df2c JAL
        S.R1 = 0x4df30
        S.pc = 0x5801c
        return
end
EsoDoom.AotBlockInsnCounts[0x4df18] = 6

EsoDoom.AotBlocks[0x4df30] = function(S)
        -- 0x0004df30 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004df34 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004df38 JAL
        S.R1 = 0x4df3c
        S.pc = 0x581a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4df30] = 3

EsoDoom.AotBlocks[0x4df3c] = function(S)
        -- 0x0004df3c BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4de54 else S.pc = 0x4df40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df3c] = 1

EsoDoom.AotBlocks[0x4df40] = function(S)
        -- 0x0004df40 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004df44 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004df48 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004df4c BEQ
        if S.R13 == S.R0 then S.pc = 0x4e08c else S.pc = 0x4df50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df40] = 4

EsoDoom.AotBlocks[0x4df50] = function(S)
        -- 0x0004df50 LUI
        S.R13 = 0xfff00000
        -- 0x0004df54 LUI
        S.R15 = 0x100000
        -- 0x0004df58 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0004df5c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004df60 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004df64 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004df68 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004df6c SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004df70 JAL
        S.pc = 0x4de5c
        return
end
EsoDoom.AotBlockInsnCounts[0x4df50] = 9

EsoDoom.AotBlocks[0x4df74] = function(S)
        -- 0x0004df74 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4dfb8 else S.pc = 0x4df78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df74] = 1

EsoDoom.AotBlocks[0x4df78] = function(S)
        -- 0x0004df78 BNE
        if S.R18 ~= S.R0 then S.pc = 0x4e05c else S.pc = 0x4df7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df78] = 1

EsoDoom.AotBlocks[0x4df7c] = function(S)
        -- 0x0004df7c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004df80 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e08c else S.pc = 0x4df84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df7c] = 2

EsoDoom.AotBlocks[0x4df84] = function(S)
        -- 0x0004df84 LUI
        S.R14 = 0x7ff00000
        -- 0x0004df88 AND
        S.R14 = EsoDoom.BitAnd(S.R19, S.R14)
        -- 0x0004df8c LUI
        S.R15 = 0x6b00000
        -- 0x0004df90 BLTU
        if S.R15 < S.R14 then S.pc = 0x4df50 else S.pc = 0x4df94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df84] = 4

EsoDoom.AotBlocks[0x4df94] = function(S)
        -- 0x0004df94 LUI
        S.R15 = 0x3700000
        -- 0x0004df98 BLTU
        if S.R15 < S.R14 then S.pc = 0x4de5c else S.pc = 0x4df9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df94] = 2

EsoDoom.AotBlocks[0x4df9c] = function(S)
        -- 0x0004df9c JAL
        S.pc = 0x4dad8
        return
end
EsoDoom.AotBlockInsnCounts[0x4df9c] = 1

EsoDoom.AotBlocks[0x4dfa8] = function(S)
        -- 0x0004dfa8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dfac AUIPC
        S.R28 = 0x47cfac
        -- 0x0004dfb0 ADDI
        S.R28 = BitAnd((S.R28 + (-1500)), 0xFFFFFFFF)
        -- 0x0004dfb4 JAL
        S.pc = 0x4cfc4
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfa8] = 4

EsoDoom.AotBlocks[0x4dfb8] = function(S)
        -- 0x0004dfb8 BNE
        if S.R27 ~= S.R0 then S.pc = 0x4e050 else S.pc = 0x4dfbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfb8] = 1

EsoDoom.AotBlocks[0x4dfbc] = function(S)
        -- 0x0004dfbc AND
        S.R15 = EsoDoom.BitAnd(S.R26, S.R18)
        -- 0x0004dfc0 BEQ
        if S.R15 == S.R0 then S.pc = 0x4de54 else S.pc = 0x4dfc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfbc] = 2

EsoDoom.AotBlocks[0x4dfc4] = function(S)
        -- 0x0004dfc4 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004dfc8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004dfcc ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004dfd0 JAL
        S.R1 = 0x4dfd4
        S.pc = 0x4cbb8
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfc4] = 4

EsoDoom.AotBlocks[0x4dfd4] = function(S)
        -- 0x0004dfd4 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004dfd8 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x0004dfdc OP_FP
        S.fpu.op_fp(14, 7, 14, 10, 5)
        -- 0x0004dfe0 OP_FP
        S.fpu.op_fp(15, 2, 14, 15, 81)
        -- 0x0004dfe4 FSD
        S.fpu.fsd(14, S.R2 + (0))
        -- 0x0004dfe8 BEQ
        if S.R15 == S.R0 then S.pc = 0x4de54 else S.pc = 0x4dfec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfd4] = 6

EsoDoom.AotBlocks[0x4dfec] = function(S)
        -- 0x0004dfec ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004dff0 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004dff4 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004dff8 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004dffc JAL
        S.pc = 0x4d6f0
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfec] = 5

EsoDoom.AotBlocks[0x4e000] = function(S)
        -- 0x0004e000 AND
        S.R15 = EsoDoom.BitAnd(S.R26, S.R18)
        -- 0x0004e004 BEQ
        if S.R15 == S.R0 then S.pc = 0x4de54 else S.pc = 0x4e008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e000] = 2

EsoDoom.AotBlocks[0x4e008] = function(S)
        -- 0x0004e008 JAL
        S.pc = 0x4de38
        return
end
EsoDoom.AotBlockInsnCounts[0x4e008] = 1

EsoDoom.AotBlocks[0x4e00c] = function(S)
        -- 0x0004e00c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e010 ADDI
        S.R14 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004e014 BEQ
        if S.R13 == S.R0 then S.pc = 0x4e0bc else S.pc = 0x4e018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e00c] = 3

EsoDoom.AotBlocks[0x4e018] = function(S)
        -- 0x0004e018 LUI
        S.R13 = 0x7ff00000
        -- 0x0004e01c AND
        S.R13 = EsoDoom.BitAnd(S.R19, S.R13)
        -- 0x0004e020 LUI
        S.R12 = 0x6a00000
        -- 0x0004e024 BLTU
        if S.R12 < S.R13 then S.pc = 0x4e128 else S.pc = 0x4e028 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e018] = 4

EsoDoom.AotBlocks[0x4e028] = function(S)
        -- 0x0004e028 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 20), 0xFFFFFFFF)
        -- 0x0004e02c ADDI
        S.R11 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x0004e030 SUB
        S.R11 = BitAnd((S.R11 - S.R12), 0xFFFFFFFF)
        -- 0x0004e034 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e038 SLL
        S.R12 = BitAnd((S.R12 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x0004e03c BEQ
        if S.R18 == S.R12 then S.pc = 0x4e114 else S.pc = 0x4e040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e028] = 6

EsoDoom.AotBlocks[0x4e040] = function(S)
        -- 0x0004e040 BEQ
        if S.R27 == S.R0 then S.pc = 0x4e15c else S.pc = 0x4e044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e040] = 1

EsoDoom.AotBlocks[0x4e044] = function(S)
        -- 0x0004e044 AND
        S.R15 = EsoDoom.BitAnd(S.R27, S.R15)
        -- 0x0004e048 BEQ
        if S.R15 == S.R0 then S.pc = 0x4de5c else S.pc = 0x4e04c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e044] = 2

EsoDoom.AotBlocks[0x4e04c] = function(S)
        -- 0x0004e04c JAL
        S.pc = 0x4de38
        return
end
EsoDoom.AotBlockInsnCounts[0x4e04c] = 1

EsoDoom.AotBlocks[0x4e050] = function(S)
        -- 0x0004e050 AND
        S.R15 = EsoDoom.BitAnd(S.R27, S.R15)
        -- 0x0004e054 BEQ
        if S.R15 == S.R0 then S.pc = 0x4de54 else S.pc = 0x4e058 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e050] = 2

EsoDoom.AotBlocks[0x4e058] = function(S)
        -- 0x0004e058 JAL
        S.pc = 0x4dfc4
        return
end
EsoDoom.AotBlockInsnCounts[0x4e058] = 1

EsoDoom.AotBlocks[0x4e05c] = function(S)
        -- 0x0004e05c BNE
        if S.R27 ~= S.R0 then S.pc = 0x4e050 else S.pc = 0x4e060 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e05c] = 1

EsoDoom.AotBlocks[0x4e060] = function(S)
        -- 0x0004e060 AND
        S.R14 = EsoDoom.BitAnd(S.R18, S.R26)
        -- 0x0004e064 BEQ
        if S.R14 == S.R0 then S.pc = 0x4de54 else S.pc = 0x4e068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e060] = 2

EsoDoom.AotBlocks[0x4e068] = function(S)
        -- 0x0004e068 JAL
        S.pc = 0x4dfc4
        return
end
EsoDoom.AotBlockInsnCounts[0x4e068] = 1

EsoDoom.AotBlocks[0x4e06c] = function(S)
        -- 0x0004e06c ADDI
        S.R15 = BitAnd((S.R0 + (75)), 0xFFFFFFFF)
        -- 0x0004e070 SUB
        S.R11 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x0004e074 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e078 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x0004e07c AND
        S.R19 = EsoDoom.BitAnd(S.R15, S.R10)
        -- 0x0004e080 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004e084 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004e088 JAL
        S.pc = 0x4ddec
        return
end
EsoDoom.AotBlockInsnCounts[0x4e06c] = 8

EsoDoom.AotBlocks[0x4e08c] = function(S)
        -- 0x0004e08c LUI
        S.R14 = 0x7ff00000
        -- 0x0004e090 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0004e094 LUI
        S.R13 = 0xfff00000
        -- 0x0004e098 LUI
        S.R14 = 0x100000
        -- 0x0004e09c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004e0a0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0004e0a4 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0004e0a8 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e0ac LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004e0b0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004e0b4 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004e0b8 JAL
        S.pc = 0x4d6f0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e08c] = 12

EsoDoom.AotBlocks[0x4e0bc] = function(S)
        -- 0x0004e0bc ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e0c0 BEQ
        if S.R18 == S.R13 then S.pc = 0x4e130 else S.pc = 0x4e0c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0bc] = 2

EsoDoom.AotBlocks[0x4e0c4] = function(S)
        -- 0x0004e0c4 BEQ
        if S.R27 == S.R0 then S.pc = 0x4e184 else S.pc = 0x4e0c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0c4] = 1

EsoDoom.AotBlocks[0x4e0c8] = function(S)
        -- 0x0004e0c8 AND
        S.R15 = EsoDoom.BitAnd(S.R27, S.R19)
        -- 0x0004e0cc BNE
        if S.R15 ~= S.R0 then S.pc = 0x4de38 else S.pc = 0x4e0d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0c8] = 2

EsoDoom.AotBlocks[0x4e0d0] = function(S)
        -- 0x0004e0d0 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004e0d4 JAL
        S.pc = 0x4d6f0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0d0] = 2

EsoDoom.AotBlocks[0x4e0d8] = function(S)
        -- 0x0004e0d8 ADDI
        S.R31 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004e0dc JAL
        S.pc = 0x4d99c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0d8] = 2

EsoDoom.AotBlocks[0x4e0e0] = function(S)
        -- 0x0004e0e0 BLT
        do local a = S.R5; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d47c else S.pc = 0x4e0e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0e0] = 1

EsoDoom.AotBlocks[0x4e0e4] = function(S)
        -- 0x0004e0e4 SLLI
        S.R13 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x0004e0e8 ADD
        S.R13 = BitAnd((S.R13 + S.R6), 0xFFFFFFFF)
        -- 0x0004e0ec SLLI
        S.R6 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0004e0f0 JAL
        S.pc = 0x4d47c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0e4] = 4

EsoDoom.AotBlocks[0x4e0f4] = function(S)
        -- 0x0004e0f4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x100)
        -- 0x0004e0f8 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004e0fc SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004e100 BEQ
        if S.R14 == S.R0 then S.pc = 0x4dcd0 else S.pc = 0x4e104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0f4] = 4

EsoDoom.AotBlocks[0x4e104] = function(S)
        -- 0x0004e104 LUI
        S.R19 = 0x80000000
        -- 0x0004e108 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004e10c SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004e110 JAL
        S.pc = 0x4dcd0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e104] = 4

EsoDoom.AotBlocks[0x4e114] = function(S)
        -- 0x0004e114 ADD
        S.R19 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0004e118 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e11c SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004e120 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004e124 JAL
        S.pc = 0x4de5c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e114] = 5

EsoDoom.AotBlocks[0x4e128] = function(S)
        -- 0x0004e128 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e12c BNE
        if S.R18 ~= S.R13 then S.pc = 0x4e040 else S.pc = 0x4e130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e128] = 2

EsoDoom.AotBlocks[0x4e130] = function(S)
        -- 0x0004e130 LUI
        S.R13 = 0x7ff00000
        -- 0x0004e134 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0004e138 LUI
        S.R14 = 0x7ff00000
        -- 0x0004e13c BEQ
        if S.R15 == S.R13 then S.pc = 0x4e168 else S.pc = 0x4e140 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e130] = 4

EsoDoom.AotBlocks[0x4e140] = function(S)
        -- 0x0004e140 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0004e144 LUI
        S.R14 = 0x100000
        -- 0x0004e148 ADD
        S.R19 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004e14c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e150 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004e154 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004e158 JAL
        S.pc = 0x4de54
        return
end
EsoDoom.AotBlockInsnCounts[0x4e140] = 7

EsoDoom.AotBlocks[0x4e15c] = function(S)
        -- 0x0004e15c AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R26)
        -- 0x0004e160 BEQ
        if S.R14 == S.R0 then S.pc = 0x4de5c else S.pc = 0x4e164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e15c] = 2

EsoDoom.AotBlocks[0x4e164] = function(S)
        -- 0x0004e164 JAL
        S.pc = 0x4de38
        return
end
EsoDoom.AotBlockInsnCounts[0x4e164] = 1

EsoDoom.AotBlocks[0x4e168] = function(S)
        -- 0x0004e168 AUIPC
        S.R14 = 0x491168
        -- 0x0004e16c FLD
        S.fpu.fld(15, S.R14 + (816))
        -- 0x0004e170 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004e174 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004e178 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004e17c SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004e180 JAL
        S.pc = 0x4d6f0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e168] = 7

EsoDoom.AotBlocks[0x4e184] = function(S)
        -- 0x0004e184 AND
        S.R14 = EsoDoom.BitAnd(S.R18, S.R26)
        -- 0x0004e188 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4de38 else S.pc = 0x4e18c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e184] = 2

EsoDoom.AotBlocks[0x4e18c] = function(S)
        -- 0x0004e18c LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004e190 JAL
        S.pc = 0x4d6f0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e18c] = 2

EsoDoom.AotBlocks[0x4e194] = function(S)
        -- 0x0004e194 ADDI
        S.R31 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004e198 JAL
        S.pc = 0x4d480
        return
end
EsoDoom.AotBlockInsnCounts[0x4e194] = 2

EsoDoom.AotBlocks[0x4e19c] = function(S)
        -- 0x0004e19c SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0004e1a0 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004e1a4 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0004e1a8 ADDI
        S.R13 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004e1ac ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e1b0 JAL
        S.pc = 0x4d98c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e19c] = 6

EsoDoom.AotBlocks[0x4e1b4] = function(S)
        -- 0x0004e1b4 AUIPC
        S.R13 = 0x4911b4
        -- 0x0004e1b8 ADDI
        S.R13 = BitAnd((S.R13 + (44)), 0xFFFFFFFF)
        -- 0x0004e1bc JAL
        S.pc = 0x4cc30
        return
end
EsoDoom.AotBlockInsnCounts[0x4e1b4] = 3

EsoDoom.AotBlocks[0x4e1c0] = function(S)
        -- 0x0004e1c0 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0004e1c4 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0004e1c8 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0004e1cc SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0004e1d0 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0004e1d4 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0004e1d8 ADDI
        S.R22 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004e1dc SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0004e1e0 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0004e1e4 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0004e1e8 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0004e1ec SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0004e1f0 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0004e1f4 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0004e1f8 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0004e1fc ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004e200 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004e204 ADDI
        S.R21 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004e208 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004e20c AUIPC
        S.R13 = 0x47c20c
        -- 0x0004e210 ADDI
        S.R13 = BitAnd((S.R13 + (1061)), 0xFFFFFFFF)
        -- 0x0004e214 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004e218 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e21c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0004e220 ADD
        S.R15 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004e224 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e228 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0004e22c BNE
        if S.R15 ~= S.R0 then S.pc = 0x4e214 else S.pc = 0x4e230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e1c0] = 28

EsoDoom.AotBlocks[0x4e214] = function(S)
        -- 0x0004e214 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004e218 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e21c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0004e220 ADD
        S.R15 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004e224 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e228 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0004e22c BNE
        if S.R15 ~= S.R0 then S.pc = 0x4e214 else S.pc = 0x4e230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e214] = 7

EsoDoom.AotBlocks[0x4e230] = function(S)
        -- 0x0004e230 ADDI
        S.R15 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0004e234 ANDI
        S.R18 = EsoDoom.BitAnd(S.R22, 0xffffffef)
        -- 0x0004e238 BEQ
        if S.R14 == S.R15 then S.pc = 0x4e3a8 else S.pc = 0x4e23c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e230] = 3

EsoDoom.AotBlocks[0x4e23c] = function(S)
        -- 0x0004e23c ADDI
        S.R15 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0004e240 BEQ
        if S.R14 == S.R15 then S.pc = 0x4e278 else S.pc = 0x4e244 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e23c] = 2

EsoDoom.AotBlocks[0x4e244] = function(S)
        -- 0x0004e244 BNE
        if S.R18 ~= S.R0 then S.pc = 0x4e284 else S.pc = 0x4e248 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e244] = 1

EsoDoom.AotBlocks[0x4e248] = function(S)
        -- 0x0004e248 ADDI
        S.R15 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004e24c BEQ
        if S.R14 == S.R15 then S.pc = 0x4e490 else S.pc = 0x4e250 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e248] = 2

EsoDoom.AotBlocks[0x4e250] = function(S)
        -- 0x0004e250 BEQ
        if S.R22 == S.R0 then S.pc = 0x4e478 else S.pc = 0x4e254 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e250] = 1

EsoDoom.AotBlocks[0x4e254] = function(S)
        -- 0x0004e254 LUI
        S.R23 = 0x8000000
        -- 0x0004e258 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e25c ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0004e260 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e264 ADDI
        S.R18 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004e268 LUI
        S.R15 = 0x80000000
        -- 0x0004e26c ADDI
        S.R27 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004e270 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e274 JAL
        S.pc = 0x4e2bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e254] = 9

EsoDoom.AotBlocks[0x4e268] = function(S)
        -- 0x0004e268 LUI
        S.R15 = 0x80000000
        -- 0x0004e26c ADDI
        S.R27 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004e270 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e274 JAL
        S.pc = 0x4e2bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e268] = 4

EsoDoom.AotBlocks[0x4e278] = function(S)
        -- 0x0004e278 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e27c ADDI
        S.R8 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0004e280 BEQ
        if S.R18 == S.R0 then S.pc = 0x4e420 else S.pc = 0x4e284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e278] = 3

EsoDoom.AotBlocks[0x4e284] = function(S)
        -- 0x0004e284 LUI
        S.R9 = 0x80000000
        -- 0x0004e288 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e28c ADDI
        S.R10 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e290 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e294 JAL
        S.R1 = 0x4e298
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x4e284] = 5

EsoDoom.AotBlocks[0x4e298] = function(S)
        -- 0x0004e298 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e29c ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e2a0 ADDI
        S.R10 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e2a4 JAL
        S.R1 = 0x4e2a8
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x4e298] = 4

EsoDoom.AotBlocks[0x4e2a8] = function(S)
        -- 0x0004e2a8 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e2ac ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e2b0 ADDI
        S.R27 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e2b4 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e2b8 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e2bc ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e2c0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e2c4 ADDI
        S.R24 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004e2c8 ADDI
        S.R25 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0004e2cc ADDI
        S.R9 = BitAnd((S.R14 + (-48)), 0xFFFFFFFF)
        -- 0x0004e2d0 BGEU
        if S.R24 >= S.R9 then S.pc = 0x4e2ec else S.pc = 0x4e2d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2a8] = 11

EsoDoom.AotBlocks[0x4e2bc] = function(S)
        -- 0x0004e2bc ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e2c0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e2c4 ADDI
        S.R24 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004e2c8 ADDI
        S.R25 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0004e2cc ADDI
        S.R9 = BitAnd((S.R14 + (-48)), 0xFFFFFFFF)
        -- 0x0004e2d0 BGEU
        if S.R24 >= S.R9 then S.pc = 0x4e2ec else S.pc = 0x4e2d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2bc] = 6

EsoDoom.AotBlocks[0x4e2cc] = function(S)
        -- 0x0004e2cc ADDI
        S.R9 = BitAnd((S.R14 + (-48)), 0xFFFFFFFF)
        -- 0x0004e2d0 BGEU
        if S.R24 >= S.R9 then S.pc = 0x4e2ec else S.pc = 0x4e2d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2cc] = 2

EsoDoom.AotBlocks[0x4e2d4] = function(S)
        -- 0x0004e2d4 ADDI
        S.R13 = BitAnd((S.R14 + (-65)), 0xFFFFFFFF)
        -- 0x0004e2d8 ADDI
        S.R9 = BitAnd((S.R14 + (-55)), 0xFFFFFFFF)
        -- 0x0004e2dc BGEU
        if S.R25 >= S.R13 then S.pc = 0x4e2ec else S.pc = 0x4e2e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2d4] = 3

EsoDoom.AotBlocks[0x4e2e0] = function(S)
        -- 0x0004e2e0 ADDI
        S.R13 = BitAnd((S.R14 + (-97)), 0xFFFFFFFF)
        -- 0x0004e2e4 BLTU
        if S.R25 < S.R13 then S.pc = 0x4e330 else S.pc = 0x4e2e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2e0] = 2

EsoDoom.AotBlocks[0x4e2e8] = function(S)
        -- 0x0004e2e8 ADDI
        S.R9 = BitAnd((S.R14 + (-87)), 0xFFFFFFFF)
        -- 0x0004e2ec BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e330 else S.pc = 0x4e2f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2e8] = 2

EsoDoom.AotBlocks[0x4e2ec] = function(S)
        -- 0x0004e2ec BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e330 else S.pc = 0x4e2f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2ec] = 1

EsoDoom.AotBlocks[0x4e2f0] = function(S)
        -- 0x0004e2f0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004e2f4 BEQ
        if S.R15 == S.R0 then S.pc = 0x4e314 else S.pc = 0x4e2f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2f0] = 2

EsoDoom.AotBlocks[0x4e2f8] = function(S)
        -- 0x0004e2f8 BLTU
        if S.R23 < S.R10 then S.pc = 0x4e314 else S.pc = 0x4e2fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2f8] = 1

EsoDoom.AotBlocks[0x4e2fc] = function(S)
        -- 0x0004e2fc BNE
        if S.R10 ~= S.R23 then S.pc = 0x4e31c else S.pc = 0x4e300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2fc] = 1

EsoDoom.AotBlocks[0x4e300] = function(S)
        -- 0x0004e300 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e304 BGE
        do local a = S.R18; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e31c else S.pc = 0x4e308 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e300] = 2

EsoDoom.AotBlocks[0x4e308] = function(S)
        -- 0x0004e308 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0004e30c LBU
        do local a = S.R8 + (-1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e310 JAL
        S.pc = 0x4e2cc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e308] = 3

EsoDoom.AotBlocks[0x4e314] = function(S)
        -- 0x0004e314 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e318 JAL
        S.pc = 0x4e308
        return
end
EsoDoom.AotBlockInsnCounts[0x4e314] = 2

EsoDoom.AotBlocks[0x4e31c] = function(S)
        -- 0x0004e31c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e320 JAL
        S.R1 = 0x4e324
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e31c] = 2

EsoDoom.AotBlocks[0x4e324] = function(S)
        -- 0x0004e324 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0004e328 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e32c JAL
        S.pc = 0x4e308
        return
end
EsoDoom.AotBlockInsnCounts[0x4e324] = 3

EsoDoom.AotBlocks[0x4e330] = function(S)
        -- 0x0004e330 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e334 BEQ
        if S.R15 == S.R14 then S.pc = 0x4e388 else S.pc = 0x4e338 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e330] = 2

EsoDoom.AotBlocks[0x4e338] = function(S)
        -- 0x0004e338 BEQ
        if S.R26 == S.R0 then S.pc = 0x4e340 else S.pc = 0x4e33c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e338] = 1

EsoDoom.AotBlocks[0x4e33c] = function(S)
        -- 0x0004e33c SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0004e340 BEQ
        if S.R21 == S.R0 then S.pc = 0x4e34c else S.pc = 0x4e344 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e33c] = 2

EsoDoom.AotBlocks[0x4e340] = function(S)
        -- 0x0004e340 BEQ
        if S.R21 == S.R0 then S.pc = 0x4e34c else S.pc = 0x4e344 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e340] = 1

EsoDoom.AotBlocks[0x4e344] = function(S)
        -- 0x0004e344 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4e418 else S.pc = 0x4e348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e344] = 1

EsoDoom.AotBlocks[0x4e348] = function(S)
        -- 0x0004e348 SW
        S.mem[(S.R21 + (0))] = S.R19
        -- 0x0004e34c LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004e350 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004e354 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004e358 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004e35c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004e360 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004e364 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004e368 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004e36c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004e370 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004e374 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004e378 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004e37c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004e380 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0004e384 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e348] = 16

EsoDoom.AotBlocks[0x4e34c] = function(S)
        -- 0x0004e34c LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004e350 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004e354 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004e358 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004e35c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004e360 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004e364 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004e368 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004e36c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004e370 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004e374 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004e378 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004e37c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004e380 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0004e384 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e34c] = 15

EsoDoom.AotBlocks[0x4e388] = function(S)
        -- 0x0004e388 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004e38c ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004e390 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0004e394 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0004e398 BEQ
        if S.R21 == S.R0 then S.pc = 0x4e34c else S.pc = 0x4e39c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e388] = 5

EsoDoom.AotBlocks[0x4e39c] = function(S)
        -- 0x0004e39c ADDI
        S.R19 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0004e3a0 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0004e3a4 JAL
        S.pc = 0x4e348
        return
end
EsoDoom.AotBlockInsnCounts[0x4e39c] = 3

EsoDoom.AotBlocks[0x4e3a8] = function(S)
        -- 0x0004e3a8 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e3ac ADDI
        S.R8 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0004e3b0 BNE
        if S.R18 ~= S.R0 then S.pc = 0x4e3e0 else S.pc = 0x4e3b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3a8] = 3

EsoDoom.AotBlocks[0x4e3b4] = function(S)
        -- 0x0004e3b4 ADDI
        S.R15 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004e3b8 BEQ
        if S.R14 == S.R15 then S.pc = 0x4e4c4 else S.pc = 0x4e3bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3b4] = 2

EsoDoom.AotBlocks[0x4e3bc] = function(S)
        -- 0x0004e3bc BNE
        if S.R22 ~= S.R0 then S.pc = 0x4e4ec else S.pc = 0x4e3c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3bc] = 1

EsoDoom.AotBlocks[0x4e3c0] = function(S)
        -- 0x0004e3c0 ADDI
        S.R22 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004e3c4 LUI
        S.R23 = 0xcccd000
        -- 0x0004e3c8 ADDI
        S.R23 = BitAnd((S.R23 + (-820)), 0xFFFFFFFF)
        -- 0x0004e3cc ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e3d0 ADDI
        S.R18 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004e3d4 ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e3d8 LUI
        S.R27 = 0x80000000
        -- 0x0004e3dc JAL
        S.pc = 0x4e2bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3c0] = 8

EsoDoom.AotBlocks[0x4e3e0] = function(S)
        -- 0x0004e3e0 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e3e4 LUI
        S.R10 = 0x80000000
        -- 0x0004e3e8 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e3ec JAL
        S.R1 = 0x4e3f0
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3e0] = 4

EsoDoom.AotBlocks[0x4e3f0] = function(S)
        -- 0x0004e3f0 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e3f4 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e3f8 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e3fc LUI
        S.R10 = 0x80000000
        -- 0x0004e400 JAL
        S.R1 = 0x4e404
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3f0] = 5

EsoDoom.AotBlocks[0x4e3fc] = function(S)
        -- 0x0004e3fc LUI
        S.R10 = 0x80000000
        -- 0x0004e400 JAL
        S.R1 = 0x4e404
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3fc] = 2

EsoDoom.AotBlocks[0x4e404] = function(S)
        -- 0x0004e404 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e408 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e40c ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e410 LUI
        S.R27 = 0x80000000
        -- 0x0004e414 JAL
        S.pc = 0x4e2bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e404] = 5

EsoDoom.AotBlocks[0x4e418] = function(S)
        -- 0x0004e418 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e41c JAL
        S.pc = 0x4e39c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e418] = 2

EsoDoom.AotBlocks[0x4e420] = function(S)
        -- 0x0004e420 ADDI
        S.R15 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004e424 BNE
        if S.R14 ~= S.R15 then S.pc = 0x4e250 else S.pc = 0x4e428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e420] = 2

EsoDoom.AotBlocks[0x4e428] = function(S)
        -- 0x0004e428 LBU
        do local a = S.R12 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e42c ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0004e430 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x0004e434 BNE
        if S.R15 ~= S.R13 then S.pc = 0x4e4b4 else S.pc = 0x4e438 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e428] = 4

EsoDoom.AotBlocks[0x4e438] = function(S)
        -- 0x0004e438 LBU
        do local a = S.R12 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e43c ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e440 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e444 ADDI
        S.R8 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0004e448 LUI
        S.R9 = 0x80000000
        -- 0x0004e44c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e450 ADDI
        S.R10 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e454 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e458 JAL
        S.R1 = 0x4e45c
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x4e438] = 9

EsoDoom.AotBlocks[0x4e448] = function(S)
        -- 0x0004e448 LUI
        S.R9 = 0x80000000
        -- 0x0004e44c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e450 ADDI
        S.R10 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e454 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e458 JAL
        S.R1 = 0x4e45c
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x4e448] = 5

EsoDoom.AotBlocks[0x4e45c] = function(S)
        -- 0x0004e45c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e460 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e464 ADDI
        S.R10 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e468 JAL
        S.R1 = 0x4e46c
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x4e45c] = 4

EsoDoom.AotBlocks[0x4e46c] = function(S)
        -- 0x0004e46c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e470 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e474 JAL
        S.pc = 0x4e268
        return
end
EsoDoom.AotBlockInsnCounts[0x4e46c] = 3

EsoDoom.AotBlocks[0x4e478] = function(S)
        -- 0x0004e478 ADDI
        S.R22 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004e47c LUI
        S.R23 = 0xcccd000
        -- 0x0004e480 ADDI
        S.R23 = BitAnd((S.R23 + (-820)), 0xFFFFFFFF)
        -- 0x0004e484 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e488 ADDI
        S.R18 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e48c JAL
        S.pc = 0x4e268
        return
end
EsoDoom.AotBlockInsnCounts[0x4e478] = 6

EsoDoom.AotBlocks[0x4e490] = function(S)
        -- 0x0004e490 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e494 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0004e498 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x0004e49c BNE
        if S.R15 ~= S.R13 then S.pc = 0x4e4b4 else S.pc = 0x4e4a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e490] = 4

EsoDoom.AotBlocks[0x4e4a0] = function(S)
        -- 0x0004e4a0 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e4a4 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e4a8 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e4ac ADDI
        S.R8 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x0004e4b0 JAL
        S.pc = 0x4e448
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4a0] = 5

EsoDoom.AotBlocks[0x4e4b4] = function(S)
        -- 0x0004e4b4 BNE
        if S.R22 ~= S.R0 then S.pc = 0x4e518 else S.pc = 0x4e4b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4b4] = 1

EsoDoom.AotBlocks[0x4e4b8] = function(S)
        -- 0x0004e4b8 ADDI
        S.R22 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004e4bc ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e4c0 JAL
        S.pc = 0x4e448
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4b8] = 3

EsoDoom.AotBlocks[0x4e4c4] = function(S)
        -- 0x0004e4c4 LBU
        do local a = S.R12 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e4c8 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0004e4cc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x0004e4d0 BEQ
        if S.R15 == S.R13 then S.pc = 0x4e504 else S.pc = 0x4e4d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4c4] = 4

EsoDoom.AotBlocks[0x4e4d4] = function(S)
        -- 0x0004e4d4 BEQ
        if S.R22 == S.R0 then S.pc = 0x4e524 else S.pc = 0x4e4d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4d4] = 1

EsoDoom.AotBlocks[0x4e4d8] = function(S)
        -- 0x0004e4d8 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e4dc ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e4e0 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e4e4 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e4e8 JAL
        S.pc = 0x4e3fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4d8] = 5

EsoDoom.AotBlocks[0x4e4e0] = function(S)
        -- 0x0004e4e0 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e4e4 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e4e8 JAL
        S.pc = 0x4e3fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4e0] = 3

EsoDoom.AotBlocks[0x4e4ec] = function(S)
        -- 0x0004e4ec ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e4f0 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e4f4 LUI
        S.R23 = 0x8000000
        -- 0x0004e4f8 ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e4fc LUI
        S.R27 = 0x80000000
        -- 0x0004e500 JAL
        S.pc = 0x4e2bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4ec] = 6

EsoDoom.AotBlocks[0x4e504] = function(S)
        -- 0x0004e504 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e508 LBU
        do local a = S.R12 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e50c ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e510 ADDI
        S.R8 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0004e514 JAL
        S.pc = 0x4e4e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e504] = 5

EsoDoom.AotBlocks[0x4e518] = function(S)
        -- 0x0004e518 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e51c ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e520 JAL
        S.pc = 0x4e448
        return
end
EsoDoom.AotBlockInsnCounts[0x4e518] = 3

EsoDoom.AotBlocks[0x4e524] = function(S)
        -- 0x0004e524 ADDI
        S.R22 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004e528 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e52c JAL
        S.pc = 0x4e4e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e524] = 3

EsoDoom.AotBlocks[0x4e530] = function(S)
        -- 0x0004e530 SLTIU
        S.R14 = (S.R13 < 0x25) and 1 or 0
        -- 0x0004e534 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e544 else S.pc = 0x4e538 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e530] = 2

EsoDoom.AotBlocks[0x4e538] = function(S)
        -- 0x0004e538 ADDI
        S.R15 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0004e53c BEQ
        if S.R15 == S.R0 then S.pc = 0x4e544 else S.pc = 0x4e540 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e538] = 2

EsoDoom.AotBlocks[0x4e540] = function(S)
        -- 0x0004e540 JAL
        S.pc = 0x4e1c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e540] = 1

EsoDoom.AotBlocks[0x4e544] = function(S)
        -- 0x0004e544 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004e548 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0004e54c JAL
        S.R1 = 0x4e550
        S.pc = 0x54660
        return
end
EsoDoom.AotBlockInsnCounts[0x4e544] = 3

EsoDoom.AotBlocks[0x4e550] = function(S)
        -- 0x0004e550 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e554 ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0004e558 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0004e55c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e560 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004e564 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e550] = 6

EsoDoom.AotBlocks[0x4e568] = function(S)
        -- 0x0004e568 SLTIU
        S.R15 = (S.R12 < 0x25) and 1 or 0
        -- 0x0004e56c BEQ
        if S.R15 == S.R0 then S.pc = 0x4e590 else S.pc = 0x4e570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e568] = 2

EsoDoom.AotBlocks[0x4e570] = function(S)
        -- 0x0004e570 ADDI
        S.R15 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0004e574 BEQ
        if S.R15 == S.R0 then S.pc = 0x4e590 else S.pc = 0x4e578 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e570] = 2

EsoDoom.AotBlocks[0x4e578] = function(S)
        -- 0x0004e578 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e57c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0004e580 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004e584 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004e588 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004e58c JAL
        S.pc = 0x4e1c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e578] = 6

EsoDoom.AotBlocks[0x4e590] = function(S)
        -- 0x0004e590 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004e594 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0004e598 JAL
        S.R1 = 0x4e59c
        S.pc = 0x54660
        return
end
EsoDoom.AotBlockInsnCounts[0x4e590] = 3

EsoDoom.AotBlocks[0x4e59c] = function(S)
        -- 0x0004e59c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e5a0 ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0004e5a4 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0004e5a8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e5ac ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004e5b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e59c] = 6

EsoDoom.AotBlocks[0x4e5b4] = function(S)
        -- 0x0004e5b4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4e5bc else S.pc = 0x4e5b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5b4] = 1

EsoDoom.AotBlocks[0x4e5b8] = function(S)
        -- 0x0004e5b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5b8] = 1

EsoDoom.AotBlocks[0x4e5bc] = function(S)
        -- 0x0004e5bc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004e5c0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0004e5c4 JAL
        S.R1 = 0x4e5c8
        S.pc = 0x54660
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5bc] = 3

EsoDoom.AotBlocks[0x4e5c8] = function(S)
        -- 0x0004e5c8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e5cc ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0004e5d0 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0004e5d4 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e5d8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004e5dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5c8] = 6

EsoDoom.AotBlocks[0x4e5e0] = function(S)
        -- 0x0004e5e0 ADDI
        S.R2 = BitAnd((S.R2 + (-416)), 0xFFFFFFFF)
        -- 0x0004e5e4 SW
        S.mem[(S.R2 + (412))] = S.R1
        -- 0x0004e5e8 SW
        S.mem[(S.R2 + (400))] = S.R18
        -- 0x0004e5ec SW
        S.mem[(S.R2 + (384))] = S.R22
        -- 0x0004e5f0 SW
        S.mem[(S.R2 + (364))] = S.R27
        -- 0x0004e5f4 ADDI
        S.R22 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004e5f8 ADDI
        S.R27 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004e5fc SW
        S.mem[(S.R2 + (24))] = S.R13
        -- 0x0004e600 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e604 JAL
        S.R1 = 0x4e608
        S.pc = 0x54354
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5e0] = 10

EsoDoom.AotBlocks[0x4e608] = function(S)
        -- 0x0004e608 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0004e60c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004e610 SW
        S.mem[(S.R2 + (52))] = S.R15
        -- 0x0004e614 JAL
        S.R1 = 0x4e618
        S.pc = 0x54aac
        return
end
EsoDoom.AotBlockInsnCounts[0x4e608] = 4

EsoDoom.AotBlocks[0x4e618] = function(S)
        -- 0x0004e618 SW
        S.mem[(S.R2 + (48))] = S.R10
        -- 0x0004e61c ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004e620 ADDI
        S.R10 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0004e624 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e628 JAL
        S.R1 = 0x4e62c
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4e618] = 5

EsoDoom.AotBlocks[0x4e62c] = function(S)
        -- 0x0004e62c BEQ
        if S.R18 == S.R0 then S.pc = 0x4e63c else S.pc = 0x4e630 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e62c] = 1

EsoDoom.AotBlocks[0x4e630] = function(S)
        -- 0x0004e630 LW
        S.R15 = S.mem[(S.R18 + (52))] or 0
        -- 0x0004e634 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4e63c else S.pc = 0x4e638 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e630] = 2

EsoDoom.AotBlocks[0x4e638] = function(S)
        -- 0x0004e638 JAL
        S.pc = 0x50468
        return
end
EsoDoom.AotBlockInsnCounts[0x4e638] = 1

EsoDoom.AotBlocks[0x4e63c] = function(S)
        -- 0x0004e63c LW
        S.R14 = S.mem[(S.R22 + (100))] or 0
        -- 0x0004e640 LH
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
        -- 0x0004e644 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004e648 BEQ
        if S.R13 == S.R0 then S.pc = 0x4ea1c else S.pc = 0x4e64c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e63c] = 4

EsoDoom.AotBlocks[0x4e64c] = function(S)
        -- 0x0004e64c SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0004e650 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e658 else S.pc = 0x4e654 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e64c] = 2

EsoDoom.AotBlocks[0x4e654] = function(S)
        -- 0x0004e654 JAL
        S.pc = 0x4fc58
        return
end
EsoDoom.AotBlockInsnCounts[0x4e654] = 1

EsoDoom.AotBlocks[0x4e658] = function(S)
        -- 0x0004e658 LUI
        S.R13 = 0xffffe000
        -- 0x0004e65c ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0004e660 LUI
        S.R12 = 0x2000
        -- 0x0004e664 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x0004e668 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0004e66c SW
        S.mem[(S.R22 + (100))] = S.R14
        -- 0x0004e670 SH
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
        -- 0x0004e674 SLLI
        S.R15 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0004e678 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e680 else S.pc = 0x4e67c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e658] = 9

EsoDoom.AotBlocks[0x4e674] = function(S)
        -- 0x0004e674 SLLI
        S.R15 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0004e678 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e680 else S.pc = 0x4e67c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e674] = 2

EsoDoom.AotBlocks[0x4e67c] = function(S)
        -- 0x0004e67c JAL
        S.pc = 0x51740
        return
end
EsoDoom.AotBlockInsnCounts[0x4e67c] = 1

EsoDoom.AotBlocks[0x4e680] = function(S)
        -- 0x0004e680 LH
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
        -- 0x0004e684 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0004e688 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e904 else S.pc = 0x4e68c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e680] = 3

EsoDoom.AotBlocks[0x4e684] = function(S)
        -- 0x0004e684 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0004e688 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e904 else S.pc = 0x4e68c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e684] = 2

EsoDoom.AotBlocks[0x4e68c] = function(S)
        -- 0x0004e68c LW
        S.R14 = S.mem[(S.R22 + (16))] or 0
        -- 0x0004e690 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e904 else S.pc = 0x4e694 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e68c] = 2

EsoDoom.AotBlocks[0x4e694] = function(S)
        -- 0x0004e694 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x1a)
        -- 0x0004e698 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004e69c BEQ
        if S.R14 == S.R13 then S.pc = 0x4e928 else S.pc = 0x4e6a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e694] = 3

EsoDoom.AotBlocks[0x4e6a0] = function(S)
        -- 0x0004e6a0 SW
        S.mem[(S.R2 + (380))] = S.R23
        -- 0x0004e6a4 ADDI
        S.R23 = BitAnd((S.R2 + (188)), 0xFFFFFFFF)
        -- 0x0004e6a8 SW
        S.mem[(S.R2 + (408))] = S.R8
        -- 0x0004e6ac SW
        S.mem[(S.R2 + (396))] = S.R19
        -- 0x0004e6b0 SW
        S.mem[(S.R2 + (392))] = S.R20
        -- 0x0004e6b4 SW
        S.mem[(S.R2 + (388))] = S.R21
        -- 0x0004e6b8 SW
        S.mem[(S.R2 + (404))] = S.R9
        -- 0x0004e6bc SW
        S.mem[(S.R2 + (376))] = S.R24
        -- 0x0004e6c0 SW
        S.mem[(S.R2 + (372))] = S.R25
        -- 0x0004e6c4 SW
        S.mem[(S.R2 + (368))] = S.R26
        -- 0x0004e6c8 SW
        S.mem[(S.R2 + (184))] = S.R0
        -- 0x0004e6cc SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x0004e6d0 SW
        S.mem[(S.R2 + (40))] = S.R0
        -- 0x0004e6d4 SW
        S.mem[(S.R2 + (44))] = S.R0
        -- 0x0004e6d8 SW
        S.mem[(S.R2 + (176))] = S.R23
        -- 0x0004e6dc ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004e6e0 SW
        S.mem[(S.R2 + (32))] = S.R0
        -- 0x0004e6e4 SW
        S.mem[(S.R2 + (60))] = S.R0
        -- 0x0004e6e8 SW
        S.mem[(S.R2 + (56))] = S.R0
        -- 0x0004e6ec SW
        S.mem[(S.R2 + (80))] = S.R0
        -- 0x0004e6f0 SW
        S.mem[(S.R2 + (76))] = S.R0
        -- 0x0004e6f4 SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0004e6f8 AUIPC
        S.R19 = 0x4916f8
        -- 0x0004e6fc ADDI
        S.R19 = BitAnd((S.R19 + (-1304)), 0xFFFFFFFF)
        -- 0x0004e700 ADDI
        S.R21 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x0004e704 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e708 SW
        S.mem[(S.R2 + (8))] = S.R22
        -- 0x0004e70c ADDI
        S.R24 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0004e710 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x0004e714 JAL
        S.R1 = 0x4e718
        S.pc = 0x54348
        return
end
EsoDoom.AotBlockInsnCounts[0x4e6a0] = 30

EsoDoom.AotBlocks[0x4e70c] = function(S)
        -- 0x0004e70c ADDI
        S.R24 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0004e710 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x0004e714 JAL
        S.R1 = 0x4e718
        S.pc = 0x54348
        return
end
EsoDoom.AotBlockInsnCounts[0x4e70c] = 3

EsoDoom.AotBlocks[0x4e718] = function(S)
        -- 0x0004e718 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e71c ADDI
        S.R14 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0004e720 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004e724 ADDI
        S.R11 = BitAnd((S.R2 + (136)), 0xFFFFFFFF)
        -- 0x0004e728 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004e72c JALR
        do local t = S.R9 + (0); S.R1 = 0x4e730; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e718] = 6

EsoDoom.AotBlocks[0x4e778] = function(S)
        -- 0x0004e778 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x0004e77c ADDI
        S.R15 = BitAnd((S.R24 + (-32)), 0xFFFFFFFF)
        -- 0x0004e780 BLTU
        if S.R26 < S.R15 then S.pc = 0x4e7cc else S.pc = 0x4e784 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e778] = 3

EsoDoom.AotBlocks[0x4e784] = function(S)
        -- 0x0004e784 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004e788 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0004e78c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004e790 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0004e794 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e784] = 5

EsoDoom.AotBlocks[0x4e7cc] = function(S)
        -- 0x0004e7cc ADDI
        S.R17 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e7d0 BEQ
        if S.R24 == S.R0 then S.pc = 0x4e9e0 else S.pc = 0x4e7d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e7cc] = 2

EsoDoom.AotBlocks[0x4e7d4] = function(S)
        -- 0x0004e7d4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e7d8 SB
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
        -- 0x0004e7dc SB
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
        -- 0x0004e7e0 ADDI
        S.R28 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004e7e4 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0004e7e8 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e7ec SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0004e7f0 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0004e7f4 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e7f8 ADDI
        S.R26 = BitAnd((S.R2 + (252)), 0xFFFFFFFF)
        -- 0x0004e7fc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004e800 ANDI
        S.R22 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0004e804 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004e808 BEQ
        if S.R22 == S.R0 then S.pc = 0x4ee48 else S.pc = 0x4e80c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e7d4] = 14

EsoDoom.AotBlocks[0x4e7fc] = function(S)
        -- 0x0004e7fc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004e800 ANDI
        S.R22 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0004e804 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004e808 BEQ
        if S.R22 == S.R0 then S.pc = 0x4ee48 else S.pc = 0x4e80c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e7fc] = 4

EsoDoom.AotBlocks[0x4e80c] = function(S)
        -- 0x0004e80c LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e810 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e87c else S.pc = 0x4e814 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e80c] = 2

EsoDoom.AotBlocks[0x4e814] = function(S)
        -- 0x0004e814 LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004e818 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e81c ADDI
        S.R11 = BitAnd((S.R2 + (127)), 0xFFFFFFFF)
        -- 0x0004e820 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004e824 ADDI
        S.R29 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004e828 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e82c SW
        S.mem[(S.R8 + (0))] = S.R11
        -- 0x0004e830 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0004e834 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004e838 SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004e83c ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e840 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004e844 BLT
        do local a = S.R11; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4eadc else S.pc = 0x4e848 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e814] = 13

EsoDoom.AotBlocks[0x4e81c] = function(S)
        -- 0x0004e81c ADDI
        S.R11 = BitAnd((S.R2 + (127)), 0xFFFFFFFF)
        -- 0x0004e820 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004e824 ADDI
        S.R29 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004e828 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e82c SW
        S.mem[(S.R8 + (0))] = S.R11
        -- 0x0004e830 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0004e834 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004e838 SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004e83c ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e840 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004e844 BLT
        do local a = S.R11; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4eadc else S.pc = 0x4e848 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e81c] = 11

EsoDoom.AotBlocks[0x4e848] = function(S)
        -- 0x0004e848 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e87c else S.pc = 0x4e84c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e848] = 1

EsoDoom.AotBlocks[0x4e84c] = function(S)
        -- 0x0004e84c LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004e850 ADDI
        S.R14 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0004e854 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0004e858 ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0004e85c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004e860 ADDI
        S.R29 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004e864 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004e868 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004e86c SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004e870 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e874 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004e878 BLT
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f814 else S.pc = 0x4e87c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e84c] = 12

EsoDoom.AotBlocks[0x4e850] = function(S)
        -- 0x0004e850 ADDI
        S.R14 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0004e854 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0004e858 ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0004e85c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004e860 ADDI
        S.R29 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004e864 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004e868 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004e86c SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004e870 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e874 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004e878 BLT
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f814 else S.pc = 0x4e87c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e850] = 11

EsoDoom.AotBlocks[0x4e87c] = function(S)
        -- 0x0004e87c ADDI
        S.R14 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x0004e880 BEQ
        if S.R22 == S.R14 then S.pc = 0x4f528 else S.pc = 0x4e884 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e87c] = 2

EsoDoom.AotBlocks[0x4e884] = function(S)
        -- 0x0004e884 SUB
        S.R9 = BitAnd((S.R9 - S.R13), 0xFFFFFFFF)
        -- 0x0004e888 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ee60 else S.pc = 0x4e88c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e884] = 2

EsoDoom.AotBlocks[0x4e88c] = function(S)
        -- 0x0004e88c ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x100)
        -- 0x0004e890 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4ef80 else S.pc = 0x4e894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e88c] = 2

EsoDoom.AotBlocks[0x4e894] = function(S)
        -- 0x0004e894 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004e898 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004e89c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004e8a0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004e8a4 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0004e8a8 SW
        S.mem[(S.R8 + (4))] = S.R13
        -- 0x0004e8ac ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e8b0 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004e8b4 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ebdc else S.pc = 0x4e8b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e894] = 9

EsoDoom.AotBlocks[0x4e8b8] = function(S)
        -- 0x0004e8b8 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004e8bc ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x4)
        -- 0x0004e8c0 BEQ
        if S.R6 == S.R0 then S.pc = 0x4e8cc else S.pc = 0x4e8c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8b8] = 3

EsoDoom.AotBlocks[0x4e8bc] = function(S)
        -- 0x0004e8bc ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x4)
        -- 0x0004e8c0 BEQ
        if S.R6 == S.R0 then S.pc = 0x4e8cc else S.pc = 0x4e8c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8bc] = 2

EsoDoom.AotBlocks[0x4e8c4] = function(S)
        -- 0x0004e8c4 SUB
        S.R9 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x0004e8c8 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ec14 else S.pc = 0x4e8cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8c4] = 2

EsoDoom.AotBlocks[0x4e8cc] = function(S)
        -- 0x0004e8cc BGE
        do local a = S.R17; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8d4 else S.pc = 0x4e8d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8cc] = 1

EsoDoom.AotBlocks[0x4e8d0] = function(S)
        -- 0x0004e8d0 ADDI
        S.R17 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004e8d4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e8d8 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0004e8dc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004e8e0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4f65c else S.pc = 0x4e8e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8d0] = 5

EsoDoom.AotBlocks[0x4e8d4] = function(S)
        -- 0x0004e8d4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e8d8 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0004e8dc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004e8e0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4f65c else S.pc = 0x4e8e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8d4] = 4

EsoDoom.AotBlocks[0x4e8e4] = function(S)
        -- 0x0004e8e4 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004e8e8 SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x0004e8ec BEQ
        if S.R15 == S.R0 then S.pc = 0x4e8fc else S.pc = 0x4e8f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8e4] = 3

EsoDoom.AotBlocks[0x4e8f0] = function(S)
        -- 0x0004e8f0 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004e8f4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004e8f8 JAL
        S.R1 = 0x4e8fc
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8f0] = 3

EsoDoom.AotBlocks[0x4e8fc] = function(S)
        -- 0x0004e8fc ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004e900 JAL
        S.pc = 0x4e70c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8fc] = 2

EsoDoom.AotBlocks[0x4e904] = function(S)
        -- 0x0004e904 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e908 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004e90c JAL
        S.R1 = 0x4e910
        S.pc = 0x53704
        return
end
EsoDoom.AotBlockInsnCounts[0x4e904] = 3

EsoDoom.AotBlocks[0x4e910] = function(S)
        -- 0x0004e910 BEQ
        if S.R10 == S.R0 then S.pc = 0x4e918 else S.pc = 0x4e914 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e910] = 1

EsoDoom.AotBlocks[0x4e914] = function(S)
        -- 0x0004e914 JAL
        S.pc = 0x51770
        return
end
EsoDoom.AotBlockInsnCounts[0x4e914] = 1

EsoDoom.AotBlocks[0x4e918] = function(S)
        -- 0x0004e918 LH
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
        -- 0x0004e91c ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004e920 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x1a)
        -- 0x0004e924 BNE
        if S.R14 ~= S.R13 then S.pc = 0x4e6a0 else S.pc = 0x4e928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e918] = 4

EsoDoom.AotBlocks[0x4e928] = function(S)
        -- 0x0004e928 LH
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
        -- 0x0004e92c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4e6a0 else S.pc = 0x4e930 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e928] = 2

EsoDoom.AotBlocks[0x4e930] = function(S)
        -- 0x0004e930 LW
        S.R14 = S.mem[(S.R22 + (100))] or 0
        -- 0x0004e934 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004e938 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4e948 else S.pc = 0x4e93c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e930] = 3

EsoDoom.AotBlocks[0x4e93c] = function(S)
        -- 0x0004e93c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0004e940 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4e948 else S.pc = 0x4e944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e93c] = 2

EsoDoom.AotBlocks[0x4e944] = function(S)
        -- 0x0004e944 JAL
        S.pc = 0x50a44
        return
end
EsoDoom.AotBlockInsnCounts[0x4e944] = 1

EsoDoom.AotBlocks[0x4e948] = function(S)
        -- 0x0004e948 LW
        S.R13 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004e94c ADDI
        S.R12 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0004e950 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e954 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004e958 JAL
        S.R1 = 0x4e95c
        S.pc = 0x5187c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e948] = 5

EsoDoom.AotBlocks[0x4e95c] = function(S)
        -- 0x0004e95c LW
        S.R1 = S.mem[(S.R2 + (412))] or 0
        -- 0x0004e960 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004e964 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e968 LW
        S.R18 = S.mem[(S.R2 + (400))] or 0
        -- 0x0004e96c LW
        S.R22 = S.mem[(S.R2 + (384))] or 0
        -- 0x0004e970 LW
        S.R27 = S.mem[(S.R2 + (364))] or 0
        -- 0x0004e974 ADDI
        S.R2 = BitAnd((S.R2 + (416)), 0xFFFFFFFF)
        -- 0x0004e978 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e95c] = 8

EsoDoom.AotBlocks[0x4e9e0] = function(S)
        -- 0x0004e9e0 LW
        S.R15 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004e9e4 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004e9e8 BEQ
        if S.R15 == S.R0 then S.pc = 0x4e9f0 else S.pc = 0x4e9ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e9e0] = 3

EsoDoom.AotBlocks[0x4e9ec] = function(S)
        -- 0x0004e9ec JAL
        S.pc = 0x509c4
        return
end
EsoDoom.AotBlockInsnCounts[0x4e9ec] = 1

EsoDoom.AotBlocks[0x4e9f0] = function(S)
        -- 0x0004e9f0 LH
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
        -- 0x0004e9f4 SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x0004e9f8 JAL
        S.pc = 0x4f68c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e9f0] = 3

EsoDoom.AotBlocks[0x4ea1c] = function(S)
        -- 0x0004ea1c ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0004ea20 BEQ
        if S.R13 == S.R0 then S.pc = 0x4ecf0 else S.pc = 0x4ea24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea1c] = 2

EsoDoom.AotBlocks[0x4ea24] = function(S)
        -- 0x0004ea24 SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0004ea28 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e658 else S.pc = 0x4ea2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea24] = 2

EsoDoom.AotBlocks[0x4ea2c] = function(S)
        -- 0x0004ea2c SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0004ea30 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e684 else S.pc = 0x4ea34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea2c] = 2

EsoDoom.AotBlocks[0x4ea34] = function(S)
        -- 0x0004ea34 LHU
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
        -- 0x0004ea38 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0004ea3c BEQ
        if S.R15 == S.R0 then S.pc = 0x4ea44 else S.pc = 0x4ea40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea34] = 3

EsoDoom.AotBlocks[0x4ea40] = function(S)
        -- 0x0004ea40 JAL
        S.pc = 0x51428
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea40] = 1

EsoDoom.AotBlocks[0x4ea44] = function(S)
        -- 0x0004ea44 LW
        S.R10 = S.mem[(S.R22 + (88))] or 0
        -- 0x0004ea48 JAL
        S.R1 = 0x4ea4c
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea44] = 2

EsoDoom.AotBlocks[0x4ea4c] = function(S)
        -- 0x0004ea4c JAL
        S.pc = 0x51428
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea4c] = 1

EsoDoom.AotBlocks[0x4eadc] = function(S)
        -- 0x0004eadc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004eae0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004eae4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004eae8 SW
        S.mem[(S.R2 + (92))] = S.R13
        -- 0x0004eaec SW
        S.mem[(S.R2 + (88))] = S.R28
        -- 0x0004eaf0 SW
        S.mem[(S.R2 + (84))] = S.R16
        -- 0x0004eaf4 SW
        S.mem[(S.R2 + (72))] = S.R6
        -- 0x0004eaf8 SW
        S.mem[(S.R2 + (68))] = S.R14
        -- 0x0004eafc SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004eb00 JAL
        S.R1 = 0x4eb04
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x4eadc] = 10

EsoDoom.AotBlocks[0x4eb04] = function(S)
        -- 0x0004eb04 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x4eb08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb04] = 1

EsoDoom.AotBlocks[0x4eb08] = function(S)
        -- 0x0004eb08 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004eb0c LW
        S.R13 = S.mem[(S.R2 + (92))] or 0
        -- 0x0004eb10 LW
        S.R28 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004eb14 LW
        S.R16 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004eb18 LW
        S.R6 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004eb1c LW
        S.R14 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004eb20 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004eb24 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004eb28 JAL
        S.pc = 0x4e848
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb08] = 9

EsoDoom.AotBlocks[0x4eb2c] = function(S)
        -- 0x0004eb2c LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004eb30 BLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4facc else S.pc = 0x4eb34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb2c] = 2

EsoDoom.AotBlocks[0x4eb34] = function(S)
        -- 0x0004eb34 LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004eb38 AUIPC
        S.R13 = 0x67b38
        -- 0x0004eb3c ADDI
        S.R13 = BitAnd((S.R13 + (1984)), 0xFFFFFFFF)
        -- 0x0004eb40 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x0004eb44 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004eb48 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004eb4c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004eb50 SW
        S.mem[(S.R8 + (4))] = S.R13
        -- 0x0004eb54 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004eb58 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x0004eb5c ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004eb60 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004eb64 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4eb6c else S.pc = 0x4eb68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb34] = 13

EsoDoom.AotBlocks[0x4eb68] = function(S)
        -- 0x0004eb68 JAL
        S.pc = 0x51054
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb68] = 1

EsoDoom.AotBlocks[0x4eb6c] = function(S)
        -- 0x0004eb6c LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004eb70 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004eb74 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4eb7c else S.pc = 0x4eb78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb6c] = 3

EsoDoom.AotBlocks[0x4eb78] = function(S)
        -- 0x0004eb78 JAL
        S.pc = 0x50888
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb78] = 1

EsoDoom.AotBlocks[0x4eb7c] = function(S)
        -- 0x0004eb7c LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004eb80 LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004eb84 LW
        S.R14 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004eb88 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004eb8c ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004eb90 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0004eb94 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0004eb98 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004eb9c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004eba0 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004eba4 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004eba8 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ebb0 else S.pc = 0x4ebac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb7c] = 12

EsoDoom.AotBlocks[0x4ebac] = function(S)
        -- 0x0004ebac JAL
        S.pc = 0x508c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ebac] = 1

EsoDoom.AotBlocks[0x4ebb0] = function(S)
        -- 0x0004ebb0 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ebb8 else S.pc = 0x4ebb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ebb0] = 1

EsoDoom.AotBlocks[0x4ebb4] = function(S)
        -- 0x0004ebb4 JAL
        S.pc = 0x512ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4ebb4] = 1

EsoDoom.AotBlocks[0x4ebb8] = function(S)
        -- 0x0004ebb8 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004ebbc ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004ebc0 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004ebc4 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004ebc8 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0004ebcc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ebd0 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0004ebd4 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ebd8 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8b8 else S.pc = 0x4ebdc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ebb8] = 9

EsoDoom.AotBlocks[0x4ebdc] = function(S)
        -- 0x0004ebdc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ebe0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004ebe4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004ebe8 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x0004ebec SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x0004ebf0 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004ebf4 JAL
        S.R1 = 0x4ebf8
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x4ebdc] = 7

EsoDoom.AotBlocks[0x4ebf8] = function(S)
        -- 0x0004ebf8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x4ebfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ebf8] = 1

EsoDoom.AotBlocks[0x4ebfc] = function(S)
        -- 0x0004ebfc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004ec00 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004ec04 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004ec08 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004ec0c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004ec10 JAL
        S.pc = 0x4e8bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4ebfc] = 6

EsoDoom.AotBlocks[0x4ec14] = function(S)
        -- 0x0004ec14 ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004ec18 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004ec1c AUIPC
        S.R30 = 0x47cc1c
        -- 0x0004ec20 ADDI
        S.R30 = BitAnd((S.R30 + (-876)), 0xFFFFFFFF)
        -- 0x0004ec24 BGE
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4eca4 else S.pc = 0x4ec28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec14] = 5

EsoDoom.AotBlocks[0x4ec28] = function(S)
        -- 0x0004ec28 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ec2c ADDI
        S.R26 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ec30 ADDI
        S.R25 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004ec34 ADDI
        S.R8 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004ec38 AUIPC
        S.R22 = 0x47cc38
        -- 0x0004ec3c ADDI
        S.R22 = BitAnd((S.R22 + (-904)), 0xFFFFFFFF)
        -- 0x0004ec40 JAL
        S.pc = 0x4ec4c
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec28] = 7

EsoDoom.AotBlocks[0x4ec44] = function(S)
        -- 0x0004ec44 ADDI
        S.R9 = BitAnd((S.R9 + (-16)), 0xFFFFFFFF)
        -- 0x0004ec48 BGE
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ec94 else S.pc = 0x4ec4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec44] = 2

EsoDoom.AotBlocks[0x4ec4c] = function(S)
        -- 0x0004ec4c ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004ec50 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004ec54 SW
        S.mem[(S.R14 + (0))] = S.R22
        -- 0x0004ec58 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x0004ec5c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ec60 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004ec64 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x0004ec68 BGE
        do local a = S.R26; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ec44 else S.pc = 0x4ec6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec4c] = 8

EsoDoom.AotBlocks[0x4ec6c] = function(S)
        -- 0x0004ec6c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ec70 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004ec74 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004ec78 JAL
        S.R1 = 0x4ec7c
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec6c] = 4

EsoDoom.AotBlocks[0x4ec7c] = function(S)
        -- 0x0004ec7c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x4ec80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec7c] = 1

EsoDoom.AotBlocks[0x4ec80] = function(S)
        -- 0x0004ec80 ADDI
        S.R9 = BitAnd((S.R9 + (-16)), 0xFFFFFFFF)
        -- 0x0004ec84 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004ec88 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004ec8c ADDI
        S.R14 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004ec90 BLT
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ec4c else S.pc = 0x4ec94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec80] = 5

EsoDoom.AotBlocks[0x4ec94] = function(S)
        -- 0x0004ec94 ADDI
        S.R28 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ec98 ADDI
        S.R17 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0004ec9c ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004eca0 ADDI
        S.R30 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004eca4 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0004eca8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004ecac SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ecb0 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004ecb4 SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x0004ecb8 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0004ecbc ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ecc0 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8cc else S.pc = 0x4ecc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec94] = 12

EsoDoom.AotBlocks[0x4eca4] = function(S)
        -- 0x0004eca4 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0004eca8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004ecac SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ecb0 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004ecb4 SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x0004ecb8 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0004ecbc ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ecc0 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8cc else S.pc = 0x4ecc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eca4] = 8

EsoDoom.AotBlocks[0x4ecc4] = function(S)
        -- 0x0004ecc4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ecc8 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004eccc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004ecd0 SW
        S.mem[(S.R2 + (36))] = S.R28
        -- 0x0004ecd4 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004ecd8 JAL
        S.R1 = 0x4ecdc
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x4ecc4] = 6

EsoDoom.AotBlocks[0x4ecdc] = function(S)
        -- 0x0004ecdc BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x4ece0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ecdc] = 1

EsoDoom.AotBlocks[0x4ece0] = function(S)
        -- 0x0004ece0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004ece4 LW
        S.R28 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004ece8 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004ecec JAL
        S.pc = 0x4e8cc
        return
end
EsoDoom.AotBlockInsnCounts[0x4ece0] = 4

EsoDoom.AotBlocks[0x4ecf0] = function(S)
        -- 0x0004ecf0 LW
        S.R10 = S.mem[(S.R22 + (88))] or 0
        -- 0x0004ecf4 JAL
        S.R1 = 0x4ecf8
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x4ecf0] = 2

EsoDoom.AotBlocks[0x4ecf8] = function(S)
        -- 0x0004ecf8 LH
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
        -- 0x0004ecfc LW
        S.R14 = S.mem[(S.R22 + (100))] or 0
        -- 0x0004ed00 SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0004ed04 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4e674 else S.pc = 0x4ed08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ecf8] = 4

EsoDoom.AotBlocks[0x4ed08] = function(S)
        -- 0x0004ed08 JAL
        S.pc = 0x4e658
        return
end
EsoDoom.AotBlockInsnCounts[0x4ed08] = 1

EsoDoom.AotBlocks[0x4eda4] = function(S)
        -- 0x0004eda4 BNE
        if S.R16 ~= S.R0 then S.pc = 0x4edac else S.pc = 0x4eda8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eda4] = 1

EsoDoom.AotBlocks[0x4eda8] = function(S)
        -- 0x0004eda8 JAL
        S.pc = 0x51848
        return
end
EsoDoom.AotBlockInsnCounts[0x4eda8] = 1

EsoDoom.AotBlocks[0x4edac] = function(S)
        -- 0x0004edac LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004edb0 LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004edb4 ANDI
        S.R22 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0004edb8 ADDI
        S.R28 = BitAnd((S.R28 + (2)), 0xFFFFFFFF)
        -- 0x0004edbc ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004edc0 ADDI
        S.R11 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004edc4 BEQ
        if S.R22 == S.R0 then S.pc = 0x4f6ec else S.pc = 0x4edc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4edac] = 7

EsoDoom.AotBlocks[0x4edc8] = function(S)
        -- 0x0004edc8 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0004edcc SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0004edd0 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004edd4 BEQ
        if S.R30 == S.R0 then S.pc = 0x4e850 else S.pc = 0x4edd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4edc8] = 4

EsoDoom.AotBlocks[0x4edd8] = function(S)
        -- 0x0004edd8 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004eddc JAL
        S.pc = 0x4e81c
        return
end
EsoDoom.AotBlockInsnCounts[0x4edd8] = 2

EsoDoom.AotBlocks[0x4ee48] = function(S)
        -- 0x0004ee48 SUB
        S.R14 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x0004ee4c BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f9dc else S.pc = 0x4ee50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ee48] = 2

EsoDoom.AotBlocks[0x4ee50] = function(S)
        -- 0x0004ee50 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ee54 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4e814 else S.pc = 0x4ee58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ee50] = 2

EsoDoom.AotBlocks[0x4ee58] = function(S)
        -- 0x0004ee58 SUB
        S.R9 = BitAnd((S.R9 - S.R13), 0xFFFFFFFF)
        -- 0x0004ee5c BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e88c else S.pc = 0x4ee60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ee58] = 2

EsoDoom.AotBlocks[0x4ee60] = function(S)
        -- 0x0004ee60 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004ee64 AUIPC
        S.R22 = 0x47ce64
        -- 0x0004ee68 ADDI
        S.R22 = BitAnd((S.R22 + (-1476)), 0xFFFFFFFF)
        -- 0x0004ee6c BGE
        do local a = S.R20; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ef10 else S.pc = 0x4ee70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ee60] = 4

EsoDoom.AotBlocks[0x4ee70] = function(S)
        -- 0x0004ee70 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ee74 ADDI
        S.R29 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ee78 ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004ee7c SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004ee80 ADDI
        S.R25 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004ee84 SW
        S.mem[(S.R2 + (68))] = S.R16
        -- 0x0004ee88 SW
        S.mem[(S.R2 + (72))] = S.R28
        -- 0x0004ee8c AUIPC
        S.R9 = 0x47ce8c
        -- 0x0004ee90 ADDI
        S.R9 = BitAnd((S.R9 + (-1516)), 0xFFFFFFFF)
        -- 0x0004ee94 ADDI
        S.R22 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004ee98 JAL
        S.pc = 0x4eea4
        return
end
EsoDoom.AotBlockInsnCounts[0x4ee70] = 11

EsoDoom.AotBlocks[0x4ee9c] = function(S)
        -- 0x0004ee9c ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004eea0 BGE
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4eef0 else S.pc = 0x4eea4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ee9c] = 2

EsoDoom.AotBlocks[0x4eea4] = function(S)
        -- 0x0004eea4 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004eea8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004eeac SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x0004eeb0 SW
        S.mem[(S.R15 + (4))] = S.R20
        -- 0x0004eeb4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004eeb8 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004eebc ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004eec0 BGE
        do local a = S.R29; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ee9c else S.pc = 0x4eec4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eea4] = 8

EsoDoom.AotBlocks[0x4eec4] = function(S)
        -- 0x0004eec4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004eec8 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004eecc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004eed0 JAL
        S.R1 = 0x4eed4
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x4eec4] = 4

EsoDoom.AotBlocks[0x4eed4] = function(S)
        -- 0x0004eed4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x4eed8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eed4] = 1

EsoDoom.AotBlocks[0x4eed8] = function(S)
        -- 0x0004eed8 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004eedc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004eee0 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004eee4 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004eee8 ADDI
        S.R29 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004eeec BLT
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4eea4 else S.pc = 0x4eef0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eed8] = 6

EsoDoom.AotBlocks[0x4eef0] = function(S)
        -- 0x0004eef0 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004eef4 LW
        S.R16 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004eef8 LW
        S.R28 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004eefc ADDI
        S.R13 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004ef00 ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0004ef04 ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004ef08 ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ef0c ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004ef10 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0004ef14 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004ef18 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x0004ef1c SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0004ef20 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ef24 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004ef28 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ef2c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004ef30 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e88c else S.pc = 0x4ef34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eef0] = 17

EsoDoom.AotBlocks[0x4ef10] = function(S)
        -- 0x0004ef10 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0004ef14 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004ef18 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x0004ef1c SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0004ef20 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ef24 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004ef28 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ef2c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004ef30 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e88c else S.pc = 0x4ef34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef10] = 9

EsoDoom.AotBlocks[0x4ef34] = function(S)
        -- 0x0004ef34 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ef38 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004ef3c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004ef40 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x0004ef44 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0004ef48 SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x0004ef4c SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0004ef50 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004ef54 JAL
        S.R1 = 0x4ef58
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef34] = 9

EsoDoom.AotBlocks[0x4ef58] = function(S)
        -- 0x0004ef58 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x4ef5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef58] = 1

EsoDoom.AotBlocks[0x4ef5c] = function(S)
        -- 0x0004ef5c LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004ef60 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004ef64 LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004ef68 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x100)
        -- 0x0004ef6c LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004ef70 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004ef74 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004ef78 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004ef7c BEQ
        if S.R14 == S.R0 then S.pc = 0x4e894 else S.pc = 0x4ef80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef5c] = 9

EsoDoom.AotBlocks[0x4ef80] = function(S)
        -- 0x0004ef80 ADDI
        S.R14 = BitAnd((S.R0 + (101)), 0xFFFFFFFF)
        -- 0x0004ef84 BGE
        do local a = S.R14; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f70c else S.pc = 0x4ef88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef80] = 2

EsoDoom.AotBlocks[0x4ef88] = function(S)
        -- 0x0004ef88 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x0004ef8c FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x0004ef90 OP_FP
        S.fpu.op_fp(14, 2, 14, 15, 81)
        -- 0x0004ef94 BEQ
        if S.R14 == S.R0 then S.pc = 0x4eb2c else S.pc = 0x4ef98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef88] = 4

EsoDoom.AotBlocks[0x4ef98] = function(S)
        -- 0x0004ef98 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004ef9c AUIPC
        S.R14 = 0x67f9c
        -- 0x0004efa0 ADDI
        S.R14 = BitAnd((S.R14 + (860)), 0xFFFFFFFF)
        -- 0x0004efa4 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0004efa8 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004efac ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004efb0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004efb4 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004efb8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004efbc SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004efc0 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004efc4 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004efc8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4efd0 else S.pc = 0x4efcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef98] = 13

EsoDoom.AotBlocks[0x4efcc] = function(S)
        -- 0x0004efcc JAL
        S.pc = 0x5047c
        return
end
EsoDoom.AotBlockInsnCounts[0x4efcc] = 1

EsoDoom.AotBlocks[0x4efd0] = function(S)
        -- 0x0004efd0 LW
        S.R15 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004efd4 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004efd8 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fc68 else S.pc = 0x4efdc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4efd0] = 3

EsoDoom.AotBlocks[0x4efdc] = function(S)
        -- 0x0004efdc LW
        S.R14 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004efe0 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004efe4 LW
        S.R13 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004efe8 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0004efec ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004eff0 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004eff4 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x0004eff8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004effc SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004f000 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f004 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004f008 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f010 else S.pc = 0x4f00c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4efdc] = 12

EsoDoom.AotBlocks[0x4f00c] = function(S)
        -- 0x0004f00c JAL
        S.pc = 0x50124
        return
end
EsoDoom.AotBlockInsnCounts[0x4f00c] = 1

EsoDoom.AotBlocks[0x4f010] = function(S)
        -- 0x0004f010 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004f014 ADDI
        S.R9 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004f018 BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8bc else S.pc = 0x4f01c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f010] = 3

EsoDoom.AotBlocks[0x4f01c] = function(S)
        -- 0x0004f01c ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f020 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f024 BLT
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f02c else S.pc = 0x4f028 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f01c] = 3

EsoDoom.AotBlocks[0x4f028] = function(S)
        -- 0x0004f028 JAL
        S.pc = 0x51678
        return
end
EsoDoom.AotBlockInsnCounts[0x4f028] = 1

EsoDoom.AotBlocks[0x4f02c] = function(S)
        -- 0x0004f02c ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004f030 ADDI
        S.R25 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004f034 ADDI
        S.R26 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f038 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004f03c ADDI
        S.R9 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004f040 AUIPC
        S.R8 = 0x47d040
        -- 0x0004f044 ADDI
        S.R8 = BitAnd((S.R8 + (-1952)), 0xFFFFFFFF)
        -- 0x0004f048 ADDI
        S.R22 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004f04c JAL
        S.pc = 0x4f05c
        return
end
EsoDoom.AotBlockInsnCounts[0x4f02c] = 9

EsoDoom.AotBlocks[0x4f050] = function(S)
        -- 0x0004f050 ADDI
        S.R25 = BitAnd((S.R25 + (-16)), 0xFFFFFFFF)
        -- 0x0004f054 BLT
        do local a = S.R24; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f05c else S.pc = 0x4f058 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f050] = 2

EsoDoom.AotBlocks[0x4f058] = function(S)
        -- 0x0004f058 JAL
        S.pc = 0x50604
        return
end
EsoDoom.AotBlockInsnCounts[0x4f058] = 1

EsoDoom.AotBlocks[0x4f05c] = function(S)
        -- 0x0004f05c ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004f060 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004f064 SW
        S.mem[(S.R14 + (0))] = S.R8
        -- 0x0004f068 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x0004f06c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f070 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004f074 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x0004f078 BGE
        do local a = S.R26; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f050 else S.pc = 0x4f07c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f05c] = 8

EsoDoom.AotBlocks[0x4f07c] = function(S)
        -- 0x0004f07c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f080 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f084 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f088 JAL
        S.R1 = 0x4f08c
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x4f07c] = 4

EsoDoom.AotBlocks[0x4f08c] = function(S)
        -- 0x0004f08c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x4f090 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f08c] = 1

EsoDoom.AotBlocks[0x4f090] = function(S)
        -- 0x0004f090 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f094 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f098 ADDI
        S.R14 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f09c JAL
        S.pc = 0x4f050
        return
end
EsoDoom.AotBlockInsnCounts[0x4f090] = 4

EsoDoom.AotBlocks[0x4f100] = function(S)
        -- 0x0004f100 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004f104 LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004f108 LW
        S.R16 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004f10c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f114 else S.pc = 0x4f110 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f100] = 4

EsoDoom.AotBlocks[0x4f110] = function(S)
        -- 0x0004f110 JAL
        S.pc = 0x515e8
        return
end
EsoDoom.AotBlockInsnCounts[0x4f110] = 1

EsoDoom.AotBlocks[0x4f114] = function(S)
        -- 0x0004f114 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004f118 SUB
        S.R13 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x0004f11c XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0004f120 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0004f124 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x0004f128 BEQ
        if S.R14 == S.R0 then S.pc = 0x4f130 else S.pc = 0x4f12c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f114] = 6

EsoDoom.AotBlocks[0x4f12c] = function(S)
        -- 0x0004f12c ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0004f130 SW
        S.mem[(S.R2 + (24))] = S.R22
        -- 0x0004f134 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f138 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0004f13c SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0004f140 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0004f144 ADDI
        S.R24 = BitAnd((S.R0 + (115)), 0xFFFFFFFF)
        -- 0x0004f148 JAL
        S.pc = 0x4e7fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4f12c] = 8

EsoDoom.AotBlocks[0x4f130] = function(S)
        -- 0x0004f130 SW
        S.mem[(S.R2 + (24))] = S.R22
        -- 0x0004f134 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f138 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0004f13c SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0004f140 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0004f144 ADDI
        S.R24 = BitAnd((S.R0 + (115)), 0xFFFFFFFF)
        -- 0x0004f148 JAL
        S.pc = 0x4e7fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4f130] = 7

EsoDoom.AotBlocks[0x4f1d4] = function(S)
        -- 0x0004f1d4 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0004f1d8 BEQ
        if S.R30 == S.R0 then S.pc = 0x4eda4 else S.pc = 0x4f1dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f1d4] = 2

EsoDoom.AotBlocks[0x4f1d8] = function(S)
        -- 0x0004f1d8 BEQ
        if S.R30 == S.R0 then S.pc = 0x4eda4 else S.pc = 0x4f1dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f1d8] = 1

EsoDoom.AotBlocks[0x4f1dc] = function(S)
        -- 0x0004f1dc ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0004f1e0 JAL
        S.pc = 0x4eda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4f1dc] = 2

EsoDoom.AotBlocks[0x4f4f8] = function(S)
        -- 0x0004f4f8 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004f4fc ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f500 ADDI
        S.R28 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f504 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f508 ADDI
        S.R26 = BitAnd((S.R2 + (352)), 0xFFFFFFFF)
        -- 0x0004f50c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0004f510 JAL
        S.pc = 0x4f1d8
        return
end
EsoDoom.AotBlockInsnCounts[0x4f4f8] = 7

EsoDoom.AotBlocks[0x4f528] = function(S)
        -- 0x0004f528 SUB
        S.R29 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x0004f52c BGE
        do local a = S.R0; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e884 else S.pc = 0x4f530 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f528] = 2

EsoDoom.AotBlocks[0x4f530] = function(S)
        -- 0x0004f530 ADDI
        S.R30 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f534 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f538 AUIPC
        S.R22 = 0x47c538
        -- 0x0004f53c ADDI
        S.R22 = BitAnd((S.R22 + (872)), 0xFFFFFFFF)
        -- 0x0004f540 BGE
        do local a = S.R30; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f5f0 else S.pc = 0x4f544 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f530] = 5

EsoDoom.AotBlocks[0x4f544] = function(S)
        -- 0x0004f544 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004f548 SW
        S.mem[(S.R2 + (72))] = S.R9
        -- 0x0004f54c ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f550 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004f554 ADDI
        S.R8 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004f558 SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0004f55c ADDI
        S.R25 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004f560 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0004f564 AUIPC
        S.R9 = 0x47c564
        -- 0x0004f568 ADDI
        S.R9 = BitAnd((S.R9 + (828)), 0xFFFFFFFF)
        -- 0x0004f56c ADDI
        S.R22 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004f570 JAL
        S.pc = 0x4f57c
        return
end
EsoDoom.AotBlockInsnCounts[0x4f544] = 12

EsoDoom.AotBlocks[0x4f574] = function(S)
        -- 0x0004f574 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004f578 BGE
        do local a = S.R30; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f5cc else S.pc = 0x4f57c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f574] = 2

EsoDoom.AotBlocks[0x4f57c] = function(S)
        -- 0x0004f57c ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004f580 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f584 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x0004f588 SW
        S.mem[(S.R15 + (4))] = S.R30
        -- 0x0004f58c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f590 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004f594 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004f598 BGE
        do local a = S.R5; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f574 else S.pc = 0x4f59c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f57c] = 8

EsoDoom.AotBlocks[0x4f59c] = function(S)
        -- 0x0004f59c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f5a0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f5a4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f5a8 JAL
        S.R1 = 0x4f5ac
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x4f59c] = 4

EsoDoom.AotBlocks[0x4f5ac] = function(S)
        -- 0x0004f5ac BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x4f5b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5ac] = 1

EsoDoom.AotBlocks[0x4f5b0] = function(S)
        -- 0x0004f5b0 ADDI
        S.R30 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f5b4 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004f5b8 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f5bc LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f5c0 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f5c4 ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f5c8 BLT
        do local a = S.R30; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f57c else S.pc = 0x4f5cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5b0] = 7

EsoDoom.AotBlocks[0x4f5cc] = function(S)
        -- 0x0004f5cc ADDI
        S.R13 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004f5d0 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004f5d4 ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004f5d8 LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004f5dc LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004f5e0 LW
        S.R9 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004f5e4 ADDI
        S.R29 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004f5e8 ADDI
        S.R16 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0004f5ec ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004f5f0 ADD
        S.R12 = BitAnd((S.R12 + S.R29), 0xFFFFFFFF)
        -- 0x0004f5f4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f5f8 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x0004f5fc SW
        S.mem[(S.R8 + (4))] = S.R29
        -- 0x0004f600 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f604 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004f608 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f60c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004f610 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e884 else S.pc = 0x4f614 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5cc] = 18

EsoDoom.AotBlocks[0x4f5f0] = function(S)
        -- 0x0004f5f0 ADD
        S.R12 = BitAnd((S.R12 + S.R29), 0xFFFFFFFF)
        -- 0x0004f5f4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f5f8 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x0004f5fc SW
        S.mem[(S.R8 + (4))] = S.R29
        -- 0x0004f600 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f604 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004f608 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f60c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004f610 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e884 else S.pc = 0x4f614 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5f0] = 9

EsoDoom.AotBlocks[0x4f614] = function(S)
        -- 0x0004f614 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f618 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f61c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f620 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x0004f624 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0004f628 SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x0004f62c SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0004f630 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004f634 JAL
        S.R1 = 0x4f638
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x4f614] = 9

EsoDoom.AotBlocks[0x4f638] = function(S)
        -- 0x0004f638 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x4f63c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f638] = 1

EsoDoom.AotBlocks[0x4f63c] = function(S)
        -- 0x0004f63c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f640 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004f644 LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004f648 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004f64c LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004f650 LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004f654 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f658 JAL
        S.pc = 0x4e884
        return
end
EsoDoom.AotBlockInsnCounts[0x4f63c] = 8

EsoDoom.AotBlocks[0x4f65c] = function(S)
        -- 0x0004f65c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f660 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f664 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f668 JAL
        S.R1 = 0x4f66c
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x4f65c] = 4

EsoDoom.AotBlocks[0x4f66c] = function(S)
        -- 0x0004f66c BEQ
        if S.R10 == S.R0 then S.pc = 0x4e8e4 else S.pc = 0x4f670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f66c] = 1

EsoDoom.AotBlocks[0x4f670] = function(S)
        -- 0x0004f670 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f674 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004f678 BEQ
        if S.R15 == S.R0 then S.pc = 0x4f688 else S.pc = 0x4f67c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f670] = 3

EsoDoom.AotBlocks[0x4f674] = function(S)
        -- 0x0004f674 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004f678 BEQ
        if S.R15 == S.R0 then S.pc = 0x4f688 else S.pc = 0x4f67c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f674] = 2

EsoDoom.AotBlocks[0x4f67c] = function(S)
        -- 0x0004f67c LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004f680 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f684 JAL
        S.R1 = 0x4f688
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x4f67c] = 3

EsoDoom.AotBlocks[0x4f688] = function(S)
        -- 0x0004f688 LH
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
        -- 0x0004f68c LW
        S.R14 = S.mem[(S.R22 + (100))] or 0
        -- 0x0004f690 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004f694 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4f6a0 else S.pc = 0x4f698 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f688] = 4

EsoDoom.AotBlocks[0x4f68c] = function(S)
        -- 0x0004f68c LW
        S.R14 = S.mem[(S.R22 + (100))] or 0
        -- 0x0004f690 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004f694 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4f6a0 else S.pc = 0x4f698 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f68c] = 3

EsoDoom.AotBlocks[0x4f698] = function(S)
        -- 0x0004f698 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0004f69c BEQ
        if S.R14 == S.R0 then S.pc = 0x503d0 else S.pc = 0x4f6a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f698] = 2

EsoDoom.AotBlocks[0x4f6a0] = function(S)
        -- 0x0004f6a0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x0004f6a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x4f6ac else S.pc = 0x4f6a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f6a0] = 2

EsoDoom.AotBlocks[0x4f6a8] = function(S)
        -- 0x0004f6a8 JAL
        S.pc = 0x51404
        return
end
EsoDoom.AotBlockInsnCounts[0x4f6a8] = 1

EsoDoom.AotBlocks[0x4f6ac] = function(S)
        -- 0x0004f6ac LW
        S.R8 = S.mem[(S.R2 + (408))] or 0
        -- 0x0004f6b0 LW
        S.R9 = S.mem[(S.R2 + (404))] or 0
        -- 0x0004f6b4 LW
        S.R19 = S.mem[(S.R2 + (396))] or 0
        -- 0x0004f6b8 LW
        S.R20 = S.mem[(S.R2 + (392))] or 0
        -- 0x0004f6bc LW
        S.R21 = S.mem[(S.R2 + (388))] or 0
        -- 0x0004f6c0 LW
        S.R23 = S.mem[(S.R2 + (380))] or 0
        -- 0x0004f6c4 LW
        S.R24 = S.mem[(S.R2 + (376))] or 0
        -- 0x0004f6c8 LW
        S.R25 = S.mem[(S.R2 + (372))] or 0
        -- 0x0004f6cc LW
        S.R26 = S.mem[(S.R2 + (368))] or 0
        -- 0x0004f6d0 LW
        S.R1 = S.mem[(S.R2 + (412))] or 0
        -- 0x0004f6d4 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004f6d8 LW
        S.R18 = S.mem[(S.R2 + (400))] or 0
        -- 0x0004f6dc LW
        S.R22 = S.mem[(S.R2 + (384))] or 0
        -- 0x0004f6e0 LW
        S.R27 = S.mem[(S.R2 + (364))] or 0
        -- 0x0004f6e4 ADDI
        S.R2 = BitAnd((S.R2 + (416)), 0xFFFFFFFF)
        -- 0x0004f6e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f6ac] = 16

EsoDoom.AotBlocks[0x4f6d0] = function(S)
        -- 0x0004f6d0 LW
        S.R1 = S.mem[(S.R2 + (412))] or 0
        -- 0x0004f6d4 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004f6d8 LW
        S.R18 = S.mem[(S.R2 + (400))] or 0
        -- 0x0004f6dc LW
        S.R22 = S.mem[(S.R2 + (384))] or 0
        -- 0x0004f6e0 LW
        S.R27 = S.mem[(S.R2 + (364))] or 0
        -- 0x0004f6e4 ADDI
        S.R2 = BitAnd((S.R2 + (416)), 0xFFFFFFFF)
        -- 0x0004f6e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f6d0] = 7

EsoDoom.AotBlocks[0x4f6ec] = function(S)
        -- 0x0004f6ec SUB
        S.R14 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x0004f6f0 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0004f6f4 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0004f6f8 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f6fc BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f8e0 else S.pc = 0x4f700 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f6ec] = 5

EsoDoom.AotBlocks[0x4f700] = function(S)
        -- 0x0004f700 BEQ
        if S.R30 == S.R0 then S.pc = 0x4e850 else S.pc = 0x4f704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f700] = 1

EsoDoom.AotBlocks[0x4f704] = function(S)
        -- 0x0004f704 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004f708 JAL
        S.pc = 0x4e81c
        return
end
EsoDoom.AotBlockInsnCounts[0x4f704] = 2

EsoDoom.AotBlocks[0x4f70c] = function(S)
        -- 0x0004f70c LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f710 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004f714 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004f718 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0004f71c ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004f720 ADDI
        S.R11 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004f724 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f9e4 else S.pc = 0x4f728 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f70c] = 7

EsoDoom.AotBlocks[0x4f728] = function(S)
        -- 0x0004f728 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004f72c SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004f730 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0004f734 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f738 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f73c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f740 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50308 else S.pc = 0x4f744 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f728] = 7

EsoDoom.AotBlocks[0x4f744] = function(S)
        -- 0x0004f744 LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004f748 LW
        S.R14 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004f74c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004f750 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0004f754 SW
        S.mem[(S.R11 + (0))] = S.R14
        -- 0x0004f758 SW
        S.mem[(S.R11 + (4))] = S.R15
        -- 0x0004f75c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f760 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f764 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f768 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004f76c BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50344 else S.pc = 0x4f770 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f744] = 11

EsoDoom.AotBlocks[0x4f770] = function(S)
        -- 0x0004f770 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x0004f774 FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x0004f778 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004f77c OP_FP
        S.fpu.op_fp(14, 2, 14, 15, 81)
        -- 0x0004f780 ADDI
        S.R8 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004f784 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4fa40 else S.pc = 0x4f788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f770] = 6

EsoDoom.AotBlocks[0x4f788] = function(S)
        -- 0x0004f788 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004f78c ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x0004f790 ADDI
        S.R15 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0004f794 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f798 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f79c SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0004f7a0 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x0004f7a4 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f7a8 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50060 else S.pc = 0x4f7ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f788] = 9

EsoDoom.AotBlocks[0x4f7ac] = function(S)
        -- 0x0004f7ac ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004f7b0 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004f7b4 ADDI
        S.R15 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x0004f7b8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004f7bc ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004f7c0 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0004f7c4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f7c8 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f7cc SW
        S.mem[(S.R11 + (4))] = S.R14
        -- 0x0004f7d0 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f7d4 ADDI
        S.R8 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004f7d8 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8bc else S.pc = 0x4f7dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f7ac] = 12

EsoDoom.AotBlocks[0x4f7b0] = function(S)
        -- 0x0004f7b0 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004f7b4 ADDI
        S.R15 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x0004f7b8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004f7bc ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004f7c0 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0004f7c4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f7c8 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f7cc SW
        S.mem[(S.R11 + (4))] = S.R14
        -- 0x0004f7d0 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f7d4 ADDI
        S.R8 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004f7d8 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8bc else S.pc = 0x4f7dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f7b0] = 11

EsoDoom.AotBlocks[0x4f7dc] = function(S)
        -- 0x0004f7dc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f7e0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f7e4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f7e8 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x0004f7ec SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x0004f7f0 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004f7f4 JAL
        S.R1 = 0x4f7f8
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x4f7dc] = 7

EsoDoom.AotBlocks[0x4f7f8] = function(S)
        -- 0x0004f7f8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x4f7fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f7f8] = 1

EsoDoom.AotBlocks[0x4f7fc] = function(S)
        -- 0x0004f7fc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f800 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004f804 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004f808 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004f80c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f810 JAL
        S.pc = 0x4e8bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4f7fc] = 6

EsoDoom.AotBlocks[0x4f814] = function(S)
        -- 0x0004f814 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f818 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f81c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f820 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x0004f824 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0004f828 SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x0004f82c SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0004f830 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004f834 JAL
        S.R1 = 0x4f838
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x4f814] = 9

EsoDoom.AotBlocks[0x4f838] = function(S)
        -- 0x0004f838 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x4f83c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f838] = 1

EsoDoom.AotBlocks[0x4f83c] = function(S)
        -- 0x0004f83c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f840 LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004f844 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004f848 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004f84c LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004f850 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004f854 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f858 JAL
        S.pc = 0x4e87c
        return
end
EsoDoom.AotBlockInsnCounts[0x4f83c] = 8

EsoDoom.AotBlocks[0x4f8e0] = function(S)
        -- 0x0004f8e0 ADDI
        S.R22 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004f8e4 ADDI
        S.R29 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f8e8 AUIPC
        S.R30 = 0x47c8e8
        -- 0x0004f8ec ADDI
        S.R30 = BitAnd((S.R30 + (-56)), 0xFFFFFFFF)
        -- 0x0004f8f0 BGE
        do local a = S.R29; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f9a0 else S.pc = 0x4f8f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f8e0] = 5

EsoDoom.AotBlocks[0x4f8e4] = function(S)
        -- 0x0004f8e4 ADDI
        S.R29 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f8e8 AUIPC
        S.R30 = 0x47c8e8
        -- 0x0004f8ec ADDI
        S.R30 = BitAnd((S.R30 + (-56)), 0xFFFFFFFF)
        -- 0x0004f8f0 BGE
        do local a = S.R29; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f9a0 else S.pc = 0x4f8f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f8e4] = 4

EsoDoom.AotBlocks[0x4f8f4] = function(S)
        -- 0x0004f8f4 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004f8f8 SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0004f8fc ADDI
        S.R7 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f900 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004f904 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004f908 SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0004f90c SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x0004f910 ADDI
        S.R25 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004f914 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x0004f918 AUIPC
        S.R9 = 0x47c918
        -- 0x0004f91c ADDI
        S.R9 = BitAnd((S.R9 + (-104)), 0xFFFFFFFF)
        -- 0x0004f920 JAL
        S.pc = 0x4f92c
        return
end
EsoDoom.AotBlockInsnCounts[0x4f8f4] = 12

EsoDoom.AotBlocks[0x4f924] = function(S)
        -- 0x0004f924 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004f928 BGE
        do local a = S.R29; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f97c else S.pc = 0x4f92c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f924] = 2

EsoDoom.AotBlocks[0x4f92c] = function(S)
        -- 0x0004f92c ADDI
        S.R10 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x0004f930 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f934 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x0004f938 SW
        S.mem[(S.R15 + (4))] = S.R29
        -- 0x0004f93c SW
        S.mem[(S.R2 + (184))] = S.R10
        -- 0x0004f940 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004f944 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004f948 BGE
        do local a = S.R7; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f924 else S.pc = 0x4f94c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f92c] = 8

EsoDoom.AotBlocks[0x4f94c] = function(S)
        -- 0x0004f94c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f950 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f954 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f958 JAL
        S.R1 = 0x4f95c
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x4f94c] = 4

EsoDoom.AotBlocks[0x4f95c] = function(S)
        -- 0x0004f95c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x4f960 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f95c] = 1

EsoDoom.AotBlocks[0x4f960] = function(S)
        -- 0x0004f960 ADDI
        S.R29 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f964 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004f968 LW
        S.R10 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f96c LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f970 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f974 ADDI
        S.R7 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f978 BLT
        do local a = S.R29; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f92c else S.pc = 0x4f97c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f960] = 7

EsoDoom.AotBlocks[0x4f97c] = function(S)
        -- 0x0004f97c ADDI
        S.R30 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004f980 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004f984 LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004f988 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004f98c LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004f990 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004f994 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004f998 ADDI
        S.R28 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0004f99c ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004f9a0 ADD
        S.R12 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0004f9a4 ADDI
        S.R29 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f9a8 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004f9ac SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f9b0 SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004f9b4 SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x0004f9b8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f9bc BLT
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x503e0 else S.pc = 0x4f9c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f97c] = 17

EsoDoom.AotBlocks[0x4f9a0] = function(S)
        -- 0x0004f9a0 ADD
        S.R12 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0004f9a4 ADDI
        S.R29 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f9a8 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004f9ac SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f9b0 SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004f9b4 SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x0004f9b8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f9bc BLT
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x503e0 else S.pc = 0x4f9c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9a0] = 8

EsoDoom.AotBlocks[0x4f9c0] = function(S)
        -- 0x0004f9c0 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004f9c4 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004f9c8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4fc88 else S.pc = 0x4f9cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9c0] = 3

EsoDoom.AotBlocks[0x4f9cc] = function(S)
        -- 0x0004f9cc BNE
        if S.R22 ~= S.R0 then S.pc = 0x4f9d4 else S.pc = 0x4f9d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9cc] = 1

EsoDoom.AotBlocks[0x4f9d0] = function(S)
        -- 0x0004f9d0 JAL
        S.pc = 0x4e884
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9d0] = 1

EsoDoom.AotBlocks[0x4f9d4] = function(S)
        -- 0x0004f9d4 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f9d8 JAL
        S.pc = 0x4e850
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9d4] = 2

EsoDoom.AotBlocks[0x4f9dc] = function(S)
        -- 0x0004f9dc LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f9e0 JAL
        S.pc = 0x4f8e4
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9dc] = 2

EsoDoom.AotBlocks[0x4f9e4] = function(S)
        -- 0x0004f9e4 AND
        S.R10 = EsoDoom.BitAnd(S.R6, S.R14)
        -- 0x0004f9e8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f728 else S.pc = 0x4f9ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9e4] = 2

EsoDoom.AotBlocks[0x4f9ec] = function(S)
        -- 0x0004f9ec SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0004f9f0 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004f9f4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f9f8 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f9fc ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004fa00 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f7b0 else S.pc = 0x4fa04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9ec] = 6

EsoDoom.AotBlocks[0x4fa04] = function(S)
        -- 0x0004fa04 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004fa08 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004fa0c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004fa10 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x0004fa14 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x0004fa18 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004fa1c JAL
        S.R1 = 0x4fa20
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa04] = 7

EsoDoom.AotBlocks[0x4fa20] = function(S)
        -- 0x0004fa20 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x4fa24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa20] = 1

EsoDoom.AotBlocks[0x4fa24] = function(S)
        -- 0x0004fa24 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004fa28 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fa2c LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004fa30 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004fa34 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004fa38 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004fa3c JAL
        S.pc = 0x4f7b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa24] = 7

EsoDoom.AotBlocks[0x4fa40] = function(S)
        -- 0x0004fa40 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004fa44 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004fa48 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f7b0 else S.pc = 0x4fa4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa40] = 3

EsoDoom.AotBlocks[0x4fa4c] = function(S)
        -- 0x0004fa4c ADDI
        S.R15 = BitAnd((S.R0 + (17)), 0xFFFFFFFF)
        -- 0x0004fa50 AUIPC
        S.R22 = 0x47ca50
        -- 0x0004fa54 ADDI
        S.R22 = BitAnd((S.R22 + (-432)), 0xFFFFFFFF)
        -- 0x0004fa58 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50040 else S.pc = 0x4fa5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa4c] = 4

EsoDoom.AotBlocks[0x4fa5c] = function(S)
        -- 0x0004fa5c ADDI
        S.R25 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004fa60 ADDI
        S.R9 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004fa64 ADDI
        S.R24 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004fa68 ADDI
        S.R26 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004fa6c SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x0004fa70 AUIPC
        S.R8 = 0x47ca70
        -- 0x0004fa74 ADDI
        S.R8 = BitAnd((S.R8 + (-464)), 0xFFFFFFFF)
        -- 0x0004fa78 ADDI
        S.R22 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004fa7c JAL
        S.pc = 0x4fa88
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa5c] = 9

EsoDoom.AotBlocks[0x4fa80] = function(S)
        -- 0x0004fa80 ADDI
        S.R25 = BitAnd((S.R25 + (-16)), 0xFFFFFFFF)
        -- 0x0004fa84 BGE
        do local a = S.R9; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5002c else S.pc = 0x4fa88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa80] = 2

EsoDoom.AotBlocks[0x4fa88] = function(S)
        -- 0x0004fa88 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004fa8c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004fa90 SW
        S.mem[(S.R11 + (0))] = S.R8
        -- 0x0004fa94 SW
        S.mem[(S.R11 + (4))] = S.R9
        -- 0x0004fa98 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004fa9c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004faa0 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004faa4 BGE
        do local a = S.R24; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fa80 else S.pc = 0x4faa8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa88] = 8

EsoDoom.AotBlocks[0x4faa8] = function(S)
        -- 0x0004faa8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004faac ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004fab0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004fab4 JAL
        S.R1 = 0x4fab8
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x4faa8] = 4

EsoDoom.AotBlocks[0x4fab8] = function(S)
        -- 0x0004fab8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x4fabc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fab8] = 1

EsoDoom.AotBlocks[0x4fabc] = function(S)
        -- 0x0004fabc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004fac0 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fac4 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004fac8 JAL
        S.pc = 0x4fa80
        return
end
EsoDoom.AotBlockInsnCounts[0x4fabc] = 4

EsoDoom.AotBlocks[0x4facc] = function(S)
        -- 0x0004facc LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004fad0 ADDI
        S.R9 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004fad4 BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fadc else S.pc = 0x4fad8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4facc] = 3

EsoDoom.AotBlocks[0x4fad8] = function(S)
        -- 0x0004fad8 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004fadc BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb0c else S.pc = 0x4fae0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fad8] = 2

EsoDoom.AotBlocks[0x4fadc] = function(S)
        -- 0x0004fadc BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb0c else S.pc = 0x4fae0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fadc] = 1

EsoDoom.AotBlocks[0x4fae0] = function(S)
        -- 0x0004fae0 LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fae4 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0004fae8 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0004faec ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004faf0 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0004faf4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004faf8 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x0004fafc ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004fb00 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004fb04 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb0c else S.pc = 0x4fb08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fae0] = 10

EsoDoom.AotBlocks[0x4fb08] = function(S)
        -- 0x0004fb08 JAL
        S.pc = 0x510fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb08] = 1

EsoDoom.AotBlocks[0x4fb0c] = function(S)
        -- 0x0004fb0c XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R9, 0xffffffff), 0xFFFFFFFF)
        -- 0x0004fb10 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0004fb14 AND
        S.R9 = EsoDoom.BitAnd(S.R9, S.R14)
        -- 0x0004fb18 SUB
        S.R9 = BitAnd((S.R16 - S.R9), 0xFFFFFFFF)
        -- 0x0004fb1c BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50670 else S.pc = 0x4fb20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb0c] = 5

EsoDoom.AotBlocks[0x4fb20] = function(S)
        -- 0x0004fb20 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x400)
        -- 0x0004fb24 ADD
        S.R22 = BitAnd((S.R26 + S.R16), 0xFFFFFFFF)
        -- 0x0004fb28 BEQ
        if S.R14 == S.R0 then S.pc = 0x4fb30 else S.pc = 0x4fb2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb20] = 3

EsoDoom.AotBlocks[0x4fb2c] = function(S)
        -- 0x0004fb2c JAL
        S.pc = 0x50de0
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb2c] = 1

EsoDoom.AotBlocks[0x4fb30] = function(S)
        -- 0x0004fb30 LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004fb34 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004fb38 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4fb44 else S.pc = 0x4fb3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb30] = 3

EsoDoom.AotBlocks[0x4fb3c] = function(S)
        -- 0x0004fb3c ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x0004fb40 BEQ
        if S.R14 == S.R0 then S.pc = 0x50904 else S.pc = 0x4fb44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb3c] = 2

EsoDoom.AotBlocks[0x4fb44] = function(S)
        -- 0x0004fb44 LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fb48 LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004fb4c LW
        S.R13 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004fb50 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004fb54 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0004fb58 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x0004fb5c SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0004fb60 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004fb64 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x0004fb68 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004fb6c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004fb70 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb78 else S.pc = 0x4fb74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb44] = 12

EsoDoom.AotBlocks[0x4fb74] = function(S)
        -- 0x0004fb74 JAL
        S.pc = 0x51148
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb74] = 1

EsoDoom.AotBlocks[0x4fb78] = function(S)
        -- 0x0004fb78 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004fb7c ADD
        S.R15 = BitAnd((S.R26 + S.R14), 0xFFFFFFFF)
        -- 0x0004fb80 SUB
        S.R24 = BitAnd((S.R15 - S.R22), 0xFFFFFFFF)
        -- 0x0004fb84 SUB
        S.R9 = BitAnd((S.R14 - S.R9), 0xFFFFFFFF)
        -- 0x0004fb88 BGE
        do local a = S.R9; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb90 else S.pc = 0x4fb8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb78] = 5

EsoDoom.AotBlocks[0x4fb8c] = function(S)
        -- 0x0004fb8c ADDI
        S.R24 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004fb90 BGE
        do local a = S.R0; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fbc0 else S.pc = 0x4fb94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb8c] = 2

EsoDoom.AotBlocks[0x4fb90] = function(S)
        -- 0x0004fb90 BGE
        do local a = S.R0; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fbc0 else S.pc = 0x4fb94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb90] = 1

EsoDoom.AotBlocks[0x4fb94] = function(S)
        -- 0x0004fb94 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fb98 ADD
        S.R12 = BitAnd((S.R12 + S.R24), 0xFFFFFFFF)
        -- 0x0004fb9c SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x0004fba0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004fba4 SW
        S.mem[(S.R8 + (4))] = S.R24
        -- 0x0004fba8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004fbac SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004fbb0 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004fbb4 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004fbb8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fbc0 else S.pc = 0x4fbbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb94] = 10

EsoDoom.AotBlocks[0x4fbbc] = function(S)
        -- 0x0004fbbc JAL
        S.pc = 0x51240
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbbc] = 1

EsoDoom.AotBlocks[0x4fbc0] = function(S)
        -- 0x0004fbc0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R24, 0xffffffff), 0xFFFFFFFF)
        -- 0x0004fbc4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0004fbc8 AND
        S.R24 = EsoDoom.BitAnd(S.R24, S.R15)
        -- 0x0004fbcc SUB
        S.R9 = BitAnd((S.R9 - S.R24), 0xFFFFFFFF)
        -- 0x0004fbd0 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4fbd8 else S.pc = 0x4fbd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbc0] = 5

EsoDoom.AotBlocks[0x4fbd4] = function(S)
        -- 0x0004fbd4 JAL
        S.pc = 0x4e8bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbd4] = 1

EsoDoom.AotBlocks[0x4fbd8] = function(S)
        -- 0x0004fbd8 ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004fbdc LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fbe0 BLT
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4fbe8 else S.pc = 0x4fbe4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbd8] = 3

EsoDoom.AotBlocks[0x4fbe4] = function(S)
        -- 0x0004fbe4 JAL
        S.pc = 0x51678
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbe4] = 1

EsoDoom.AotBlocks[0x4fbe8] = function(S)
        -- 0x0004fbe8 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004fbec ADDI
        S.R25 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004fbf0 ADDI
        S.R26 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004fbf4 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004fbf8 ADDI
        S.R9 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004fbfc AUIPC
        S.R8 = 0x47cbfc
        -- 0x0004fc00 ADDI
        S.R8 = BitAnd((S.R8 + (-860)), 0xFFFFFFFF)
        -- 0x0004fc04 ADDI
        S.R22 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004fc08 JAL
        S.pc = 0x4fc14
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbe8] = 9

EsoDoom.AotBlocks[0x4fc0c] = function(S)
        -- 0x0004fc0c ADDI
        S.R25 = BitAnd((S.R25 + (-16)), 0xFFFFFFFF)
        -- 0x0004fc10 BGE
        do local a = S.R24; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50604 else S.pc = 0x4fc14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc0c] = 2

EsoDoom.AotBlocks[0x4fc14] = function(S)
        -- 0x0004fc14 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004fc18 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004fc1c SW
        S.mem[(S.R14 + (0))] = S.R8
        -- 0x0004fc20 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x0004fc24 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004fc28 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004fc2c ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x0004fc30 BGE
        do local a = S.R26; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fc0c else S.pc = 0x4fc34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc14] = 8

EsoDoom.AotBlocks[0x4fc34] = function(S)
        -- 0x0004fc34 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004fc38 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004fc3c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004fc40 JAL
        S.R1 = 0x4fc44
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc34] = 4

EsoDoom.AotBlocks[0x4fc44] = function(S)
        -- 0x0004fc44 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x4fc48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc44] = 1

EsoDoom.AotBlocks[0x4fc48] = function(S)
        -- 0x0004fc48 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004fc4c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fc50 ADDI
        S.R14 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004fc54 JAL
        S.pc = 0x4fc0c
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc48] = 4

EsoDoom.AotBlocks[0x4fc58] = function(S)
        -- 0x0004fc58 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0004fc5c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4fc64 else S.pc = 0x4fc60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc58] = 2

EsoDoom.AotBlocks[0x4fc60] = function(S)
        -- 0x0004fc60 JAL
        S.pc = 0x4e684
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc60] = 1

EsoDoom.AotBlocks[0x4fc64] = function(S)
        -- 0x0004fc64 JAL
        S.pc = 0x51428
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc64] = 1

EsoDoom.AotBlocks[0x4fc68] = function(S)
        -- 0x0004fc68 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x0004fc6c BNE
        if S.R15 ~= S.R0 then S.pc = 0x4fc74 else S.pc = 0x4fc70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc68] = 2

EsoDoom.AotBlocks[0x4fc70] = function(S)
        -- 0x0004fc70 JAL
        S.pc = 0x4e8bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc70] = 1

EsoDoom.AotBlocks[0x4fc74] = function(S)
        -- 0x0004fc74 JAL
        S.pc = 0x4efdc
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc74] = 1

EsoDoom.AotBlocks[0x4fc88] = function(S)
        -- 0x0004fc88 ADDI
        S.R14 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004fc8c ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004fc90 JAL
        S.pc = 0x4e81c
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc88] = 3

EsoDoom.AotBlocks[0x4ffe0] = function(S)
        -- 0x0004ffe0 ADDI
        S.R26 = BitAnd((S.R2 + (352)), 0xFFFFFFFF)
        -- 0x0004ffe4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x0004ffe8 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004ffec LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004fff0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0004fff4 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x0004fff8 SB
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
        -- 0x0004fffc SLLI
        S.R15 = BitAnd((S.R12 * 268435456), 0xFFFFFFFF)
        -- 0x00050000 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00050004 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x00050008 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005000c BNE
        if S.R15 ~= S.R0 then S.pc = 0x4ffe4 else S.pc = 0x50010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ffe0] = 12

EsoDoom.AotBlocks[0x4ffe4] = function(S)
        -- 0x0004ffe4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x0004ffe8 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004ffec LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004fff0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0004fff4 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x0004fff8 SB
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
        -- 0x0004fffc SLLI
        S.R15 = BitAnd((S.R12 * 268435456), 0xFFFFFFFF)
        -- 0x00050000 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00050004 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x00050008 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005000c BNE
        if S.R15 ~= S.R0 then S.pc = 0x4ffe4 else S.pc = 0x50010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ffe4] = 11

EsoDoom.AotBlocks[0x50000] = function(S)
        -- 0x00050000 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00050004 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x00050008 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005000c BNE
        if S.R15 ~= S.R0 then S.pc = 0x4ffe4 else S.pc = 0x50010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50000] = 4

EsoDoom.AotBlocks[0x50004] = function(S)
        -- 0x00050004 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x00050008 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005000c BNE
        if S.R15 ~= S.R0 then S.pc = 0x4ffe4 else S.pc = 0x50010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50004] = 3

EsoDoom.AotBlocks[0x50008] = function(S)
        -- 0x00050008 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005000c BNE
        if S.R15 ~= S.R0 then S.pc = 0x4ffe4 else S.pc = 0x50010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50008] = 2

EsoDoom.AotBlocks[0x5000c] = function(S)
        -- 0x0005000c BNE
        if S.R15 ~= S.R0 then S.pc = 0x4ffe4 else S.pc = 0x50010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5000c] = 1

EsoDoom.AotBlocks[0x50010] = function(S)
        -- 0x00050010 ADDI
        S.R15 = BitAnd((S.R2 + (352)), 0xFFFFFFFF)
        -- 0x00050014 SUB
        S.R13 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x00050018 ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005001c BGE
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f1d4 else S.pc = 0x50020 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50010] = 4

EsoDoom.AotBlocks[0x50014] = function(S)
        -- 0x00050014 SUB
        S.R13 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x00050018 ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005001c BGE
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f1d4 else S.pc = 0x50020 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50014] = 3

EsoDoom.AotBlocks[0x5001c] = function(S)
        -- 0x0005001c BGE
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f1d4 else S.pc = 0x50020 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5001c] = 1

EsoDoom.AotBlocks[0x50020] = function(S)
        -- 0x00050020 ADDI
        S.R28 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00050024 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00050028 JAL
        S.pc = 0x4f1d8
        return
end
EsoDoom.AotBlockInsnCounts[0x50020] = 3

EsoDoom.AotBlocks[0x50024] = function(S)
        -- 0x00050024 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00050028 JAL
        S.pc = 0x4f1d8
        return
end
EsoDoom.AotBlockInsnCounts[0x50024] = 2

EsoDoom.AotBlocks[0x5002c] = function(S)
        -- 0x0005002c LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050030 ADDI
        S.R28 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00050034 ADDI
        S.R17 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00050038 ADDI
        S.R22 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005003c ADDI
        S.R8 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00050040 ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x00050044 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00050048 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005004c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00050050 SW
        S.mem[(S.R11 + (0))] = S.R22
        -- 0x00050054 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x00050058 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005005c BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f7ac else S.pc = 0x50060 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5002c] = 13

EsoDoom.AotBlocks[0x50040] = function(S)
        -- 0x00050040 ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x00050044 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00050048 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005004c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00050050 SW
        S.mem[(S.R11 + (0))] = S.R22
        -- 0x00050054 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x00050058 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005005c BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f7ac else S.pc = 0x50060 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50040] = 8

EsoDoom.AotBlocks[0x50060] = function(S)
        -- 0x00050060 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050064 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050068 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005006c SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00050070 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00050074 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00050078 JAL
        S.R1 = 0x5007c
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x50060] = 7

EsoDoom.AotBlocks[0x5007c] = function(S)
        -- 0x0005007c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x50080 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5007c] = 1

EsoDoom.AotBlocks[0x50080] = function(S)
        -- 0x00050080 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050084 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050088 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005008c LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050090 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050094 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050098 JAL
        S.pc = 0x4f7b0
        return
end
EsoDoom.AotBlockInsnCounts[0x50080] = 7

EsoDoom.AotBlocks[0x500a8] = function(S)
        -- 0x000500a8 ADDI
        S.R17 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000500ac AUIPC
        S.R11 = 0x6a0ac
        -- 0x000500b0 ADDI
        S.R11 = BitAnd((S.R11 + (1900)), 0xFFFFFFFF)
        -- 0x000500b4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x20)
        -- 0x000500b8 BEQ
        if S.R15 == S.R0 then S.pc = 0x502dc else S.pc = 0x500bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x500a8] = 5

EsoDoom.AotBlocks[0x500b4] = function(S)
        -- 0x000500b4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x20)
        -- 0x000500b8 BEQ
        if S.R15 == S.R0 then S.pc = 0x502dc else S.pc = 0x500bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x500b4] = 2

EsoDoom.AotBlocks[0x500bc] = function(S)
        -- 0x000500bc LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x000500c0 ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x000500c4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffff8)
        -- 0x000500c8 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000500cc LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x000500d0 ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000500d4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x000500d8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000500dc BEQ
        if S.R15 == S.R0 then S.pc = 0x500e4 else S.pc = 0x500e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x500bc] = 9

EsoDoom.AotBlocks[0x500d4] = function(S)
        -- 0x000500d4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x000500d8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000500dc BEQ
        if S.R15 == S.R0 then S.pc = 0x500e4 else S.pc = 0x500e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x500d4] = 3

EsoDoom.AotBlocks[0x500e0] = function(S)
        -- 0x000500e0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5043c else S.pc = 0x500e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x500e0] = 1

EsoDoom.AotBlocks[0x500e4] = function(S)
        -- 0x000500e4 SB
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
        -- 0x000500e8 BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50390 else S.pc = 0x500ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x500e4] = 2

EsoDoom.AotBlocks[0x500ec] = function(S)
        -- 0x000500ec ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffb7f)
        -- 0x000500f0 BNE
        if S.R9 ~= S.R0 then S.pc = 0x50474 else S.pc = 0x500f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x500ec] = 2

EsoDoom.AotBlocks[0x500f4] = function(S)
        -- 0x000500f4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x50474 else S.pc = 0x500f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x500f4] = 1

EsoDoom.AotBlocks[0x500f8] = function(S)
        -- 0x000500f8 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x000500fc ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050100 JAL
        S.pc = 0x4f4f8
        return
end
EsoDoom.AotBlockInsnCounts[0x500f8] = 3

EsoDoom.AotBlocks[0x50114] = function(S)
        -- 0x00050114 LBU
        do local a = S.R27 + (1); local m = a % 4
          S.R24 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050118 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x200), 0xFFFFFFFF)
        -- 0x0005011c ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x00050120 JAL
        S.pc = 0x4e778
        return
end
EsoDoom.AotBlockInsnCounts[0x50114] = 4

EsoDoom.AotBlocks[0x50124] = function(S)
        -- 0x00050124 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050128 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005012c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050130 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00050134 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00050138 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0005013c JAL
        S.R1 = 0x50140
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x50124] = 7

EsoDoom.AotBlocks[0x50134] = function(S)
        -- 0x00050134 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00050138 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0005013c JAL
        S.R1 = 0x50140
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x50134] = 3

EsoDoom.AotBlocks[0x50140] = function(S)
        -- 0x00050140 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x50144 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50140] = 1

EsoDoom.AotBlocks[0x50144] = function(S)
        -- 0x00050144 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050148 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005014c LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050150 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050154 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050158 JAL
        S.pc = 0x4f010
        return
end
EsoDoom.AotBlockInsnCounts[0x50144] = 6

EsoDoom.AotBlocks[0x501d0] = function(S)
        -- 0x000501d0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000501d4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000501d8 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000501dc ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000501e0 SW
        S.mem[(S.R2 + (28))] = S.R9
        -- 0x000501e4 ADDI
        S.R22 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000501e8 JAL
        S.R1 = 0x501ec
        S.pc = 0x61ae0
        return
end
EsoDoom.AotBlockInsnCounts[0x501d0] = 7

EsoDoom.AotBlocks[0x501ec] = function(S)
        -- 0x000501ec ADDI
        S.R25 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000501f0 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000501f4 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000501f8 BNE
        if S.R22 ~= S.R0 then S.pc = 0x50200 else S.pc = 0x501fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x501ec] = 4

EsoDoom.AotBlocks[0x501fc] = function(S)
        -- 0x000501fc JAL
        S.pc = 0x5121c
        return
end
EsoDoom.AotBlockInsnCounts[0x501fc] = 1

EsoDoom.AotBlocks[0x50200] = function(S)
        -- 0x00050200 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00050204 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050208 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005020c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050210 JAL
        S.R1 = 0x50214
        S.pc = 0x6218c
        return
end
EsoDoom.AotBlockInsnCounts[0x50200] = 5

EsoDoom.AotBlocks[0x50214] = function(S)
        -- 0x00050214 ADDI
        S.R15 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x00050218 SB
        do local a = S.R25 + (-1)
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
        -- 0x0005021c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00050220 ADDI
        S.R26 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x00050224 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00050228 BEQ
        if S.R15 == S.R0 then S.pc = 0x501d0 else S.pc = 0x5022c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50214] = 6

EsoDoom.AotBlocks[0x5022c] = function(S)
        -- 0x0005022c LW
        S.R15 = S.mem[(S.R2 + (56))] or 0
        -- 0x00050230 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050234 ADDI
        S.R14 = BitAnd((S.R15 + (-255)), 0xFFFFFFFF)
        -- 0x00050238 BEQ
        if S.R14 == S.R0 then S.pc = 0x501d0 else S.pc = 0x5023c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5022c] = 4

EsoDoom.AotBlocks[0x5023c] = function(S)
        -- 0x0005023c BNE
        if S.R15 ~= S.R8 then S.pc = 0x501d0 else S.pc = 0x50240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5023c] = 1

EsoDoom.AotBlocks[0x50240] = function(S)
        -- 0x00050240 BNE
        if S.R18 ~= S.R0 then S.pc = 0x509e0 else S.pc = 0x50244 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50240] = 1

EsoDoom.AotBlocks[0x50244] = function(S)
        -- 0x00050244 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00050248 BLTU
        if S.R15 < S.R9 then S.pc = 0x509e0 else S.pc = 0x5024c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50244] = 2

EsoDoom.AotBlocks[0x5024c] = function(S)
        -- 0x0005024c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00050250 ADDI
        S.R15 = BitAnd((S.R2 + (352)), 0xFFFFFFFF)
        -- 0x00050254 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x00050258 SUB
        S.R13 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x0005025c SW
        S.mem[(S.R2 + (32))] = S.R8
        -- 0x00050260 LW
        S.R6 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050264 LW
        S.R8 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050268 LW
        S.R18 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005026c ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00050270 BLT
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5086c else S.pc = 0x50274 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5024c] = 10

EsoDoom.AotBlocks[0x50274] = function(S)
        -- 0x00050274 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050278 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005027c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00050280 JAL
        S.pc = 0x4f1d8
        return
end
EsoDoom.AotBlockInsnCounts[0x50274] = 4

EsoDoom.AotBlocks[0x502dc] = function(S)
        -- 0x000502dc LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x000502e0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x10)
        -- 0x000502e4 ADDI
        S.R10 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x000502e8 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x000502ec BNE
        if S.R15 ~= S.R0 then S.pc = 0x50388 else S.pc = 0x502f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x502dc] = 5

EsoDoom.AotBlocks[0x502f0] = function(S)
        -- 0x000502f0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x40)
        -- 0x000502f4 BEQ
        if S.R15 == S.R0 then S.pc = 0x50380 else S.pc = 0x502f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x502f0] = 2

EsoDoom.AotBlocks[0x502f8] = function(S)
        -- 0x000502f8 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000502fc SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00050300 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050304 JAL
        S.pc = 0x500d4
        return
end
EsoDoom.AotBlockInsnCounts[0x502f8] = 4

EsoDoom.AotBlocks[0x50308] = function(S)
        -- 0x00050308 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005030c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050310 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050314 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00050318 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x0005031c SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00050320 JAL
        S.R1 = 0x50324
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x50308] = 7

EsoDoom.AotBlocks[0x50324] = function(S)
        -- 0x00050324 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x50328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50324] = 1

EsoDoom.AotBlocks[0x50328] = function(S)
        -- 0x00050328 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005032c LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050330 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050334 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050338 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005033c ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050340 JAL
        S.pc = 0x4f744
        return
end
EsoDoom.AotBlockInsnCounts[0x50328] = 7

EsoDoom.AotBlocks[0x50344] = function(S)
        -- 0x00050344 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050348 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005034c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050350 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00050354 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00050358 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0005035c JAL
        S.R1 = 0x50360
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x50344] = 7

EsoDoom.AotBlocks[0x50360] = function(S)
        -- 0x00050360 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x50364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50360] = 1

EsoDoom.AotBlocks[0x50364] = function(S)
        -- 0x00050364 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050368 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005036c LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050370 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050374 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050378 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005037c JAL
        S.pc = 0x4f770
        return
end
EsoDoom.AotBlockInsnCounts[0x50364] = 7

EsoDoom.AotBlocks[0x50380] = function(S)
        -- 0x00050380 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x200)
        -- 0x00050384 BNE
        if S.R15 ~= S.R0 then S.pc = 0x50964 else S.pc = 0x50388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50380] = 2

EsoDoom.AotBlocks[0x50388] = function(S)
        -- 0x00050388 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005038c JAL
        S.pc = 0x500d4
        return
end
EsoDoom.AotBlockInsnCounts[0x50388] = 2

EsoDoom.AotBlocks[0x50390] = function(S)
        -- 0x00050390 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffbff)
        -- 0x00050394 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x00050398 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005039c ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000503a0 JAL
        S.pc = 0x4ffe0
        return
end
EsoDoom.AotBlockInsnCounts[0x50390] = 5

EsoDoom.AotBlocks[0x503d0] = function(S)
        -- 0x000503d0 LW
        S.R10 = S.mem[(S.R22 + (88))] or 0
        -- 0x000503d4 JAL
        S.R1 = 0x503d8
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x503d0] = 2

EsoDoom.AotBlocks[0x503d8] = function(S)
        -- 0x000503d8 LH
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
        -- 0x000503dc JAL
        S.pc = 0x4f6a0
        return
end
EsoDoom.AotBlockInsnCounts[0x503d8] = 2

EsoDoom.AotBlocks[0x503e0] = function(S)
        -- 0x000503e0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000503e4 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000503e8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000503ec SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x000503f0 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x000503f4 SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x000503f8 SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x000503fc SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x00050400 JAL
        S.R1 = 0x50404
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x503e0] = 9

EsoDoom.AotBlocks[0x50404] = function(S)
        -- 0x00050404 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x50408 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50404] = 1

EsoDoom.AotBlocks[0x50408] = function(S)
        -- 0x00050408 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005040c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050410 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050414 LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x00050418 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005041c LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x00050420 LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x00050424 BEQ
        if S.R14 == S.R0 then S.pc = 0x50704 else S.pc = 0x50428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50408] = 8

EsoDoom.AotBlocks[0x50428] = function(S)
        -- 0x00050428 ADDI
        S.R14 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005042c LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050430 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050434 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050438 JAL
        S.pc = 0x4e81c
        return
end
EsoDoom.AotBlockInsnCounts[0x50428] = 5

EsoDoom.AotBlocks[0x5043c] = function(S)
        -- 0x0005043c ADDI
        S.R15 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00050440 SB
        do local a = S.R2 + (129)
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
        -- 0x00050444 SB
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
        -- 0x00050448 SB
        do local a = S.R2 + (128)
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
        -- 0x0005044c BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50dc8 else S.pc = 0x50450 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5043c] = 5

EsoDoom.AotBlocks[0x50450] = function(S)
        -- 0x00050450 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffb7f)
        -- 0x00050454 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x2), 0xFFFFFFFF)
        -- 0x00050458 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005045c LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050460 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x00050464 JAL
        S.pc = 0x4ffe0
        return
end
EsoDoom.AotBlockInsnCounts[0x50450] = 6

EsoDoom.AotBlocks[0x5045c] = function(S)
        -- 0x0005045c LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050460 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x00050464 JAL
        S.pc = 0x4ffe0
        return
end
EsoDoom.AotBlockInsnCounts[0x5045c] = 3

EsoDoom.AotBlocks[0x50468] = function(S)
        -- 0x00050468 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005046c JAL
        S.R1 = 0x50470
        S.pc = 0x52280
        return
end
EsoDoom.AotBlockInsnCounts[0x50468] = 2

EsoDoom.AotBlocks[0x5046c] = function(S)
        -- 0x0005046c JAL
        S.R1 = 0x50470
        S.pc = 0x52280
        return
end
EsoDoom.AotBlockInsnCounts[0x5046c] = 1

EsoDoom.AotBlocks[0x50470] = function(S)
        -- 0x00050470 JAL
        S.pc = 0x4e63c
        return
end
EsoDoom.AotBlockInsnCounts[0x50470] = 1

EsoDoom.AotBlocks[0x50474] = function(S)
        -- 0x00050474 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050478 JAL
        S.pc = 0x5045c
        return
end
EsoDoom.AotBlockInsnCounts[0x50474] = 2

EsoDoom.AotBlocks[0x5047c] = function(S)
        -- 0x0005047c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050480 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050484 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050488 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x0005048c SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00050490 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00050494 JAL
        S.R1 = 0x50498
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x5047c] = 7

EsoDoom.AotBlocks[0x50498] = function(S)
        -- 0x00050498 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f670 else S.pc = 0x5049c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50498] = 1

EsoDoom.AotBlocks[0x5049c] = function(S)
        -- 0x0005049c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000504a0 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x000504a4 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000504a8 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000504ac ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000504b0 JAL
        S.pc = 0x4efd0
        return
end
EsoDoom.AotBlockInsnCounts[0x5049c] = 6

EsoDoom.AotBlocks[0x504f4] = function(S)
        -- 0x000504f4 ADDI
        S.R13 = BitAnd((S.R2 + (168)), 0xFFFFFFFF)
        -- 0x000504f8 ADDI
        S.R11 = BitAnd((S.R2 + (252)), 0xFFFFFFFF)
        -- 0x000504fc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050500 JAL
        S.R1 = 0x50504
        S.pc = 0x588f4
        return
end
EsoDoom.AotBlockInsnCounts[0x504f4] = 4

EsoDoom.AotBlocks[0x50500] = function(S)
        -- 0x00050500 JAL
        S.R1 = 0x50504
        S.pc = 0x588f4
        return
end
EsoDoom.AotBlockInsnCounts[0x50500] = 1

EsoDoom.AotBlocks[0x50504] = function(S)
        -- 0x00050504 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00050508 BEQ
        if S.R10 == S.R15 then S.pc = 0x51458 else S.pc = 0x5050c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50504] = 2

EsoDoom.AotBlocks[0x50508] = function(S)
        -- 0x00050508 BEQ
        if S.R10 == S.R15 then S.pc = 0x51458 else S.pc = 0x5050c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50508] = 1

EsoDoom.AotBlocks[0x5050c] = function(S)
        -- 0x0005050c ADD
        S.R15 = BitAnd((S.R22 + S.R10), 0xFFFFFFFF)
        -- 0x00050510 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50534 else S.pc = 0x50514 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5050c] = 2

EsoDoom.AotBlocks[0x50514] = function(S)
        -- 0x00050514 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x00050518 BNE
        if S.R15 ~= S.R9 then S.pc = 0x50520 else S.pc = 0x5051c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50514] = 2

EsoDoom.AotBlocks[0x5051c] = function(S)
        -- 0x0005051c JAL
        S.pc = 0x51560
        return
end
EsoDoom.AotBlockInsnCounts[0x5051c] = 1

EsoDoom.AotBlocks[0x50520] = function(S)
        -- 0x00050520 ADDI
        S.R22 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00050524 LW
        S.R15 = S.mem[(S.R2 + (140))] or 0
        -- 0x00050528 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0005052c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00050530 BNE
        if S.R12 ~= S.R0 then S.pc = 0x504f4 else S.pc = 0x50534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50520] = 5

EsoDoom.AotBlocks[0x50534] = function(S)
        -- 0x00050534 ADDI
        S.R13 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00050538 LW
        S.R17 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005053c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00050540 LW
        S.R22 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050544 ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00050548 BEQ
        if S.R13 == S.R0 then S.pc = 0x51094 else S.pc = 0x5054c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50534] = 6

EsoDoom.AotBlocks[0x50548] = function(S)
        -- 0x00050548 BEQ
        if S.R13 == S.R0 then S.pc = 0x51094 else S.pc = 0x5054c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50548] = 1

EsoDoom.AotBlocks[0x5054c] = function(S)
        -- 0x0005054c ADDI
        S.R15 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00050550 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x512e0 else S.pc = 0x50554 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5054c] = 2

EsoDoom.AotBlocks[0x50554] = function(S)
        -- 0x00050554 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00050558 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005055c SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x00050560 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00050564 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x00050568 JAL
        S.R1 = 0x5056c
        S.pc = 0x4bce0
        return
end
EsoDoom.AotBlockInsnCounts[0x50554] = 6

EsoDoom.AotBlocks[0x5056c] = function(S)
        -- 0x0005056c LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x00050570 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00050574 LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050578 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005057c BEQ
        if S.R10 == S.R0 then S.pc = 0x51458 else S.pc = 0x50580 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5056c] = 5

EsoDoom.AotBlocks[0x50580] = function(S)
        -- 0x00050580 SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x00050584 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00050588 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005058c ADDI
        S.R10 = BitAnd((S.R2 + (168)), 0xFFFFFFFF)
        -- 0x00050590 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00050594 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00050598 SW
        S.mem[(S.R2 + (24))] = S.R13
        -- 0x0005059c JAL
        S.R1 = 0x505a0
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x50580] = 8

EsoDoom.AotBlocks[0x50584] = function(S)
        -- 0x00050584 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00050588 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005058c ADDI
        S.R10 = BitAnd((S.R2 + (168)), 0xFFFFFFFF)
        -- 0x00050590 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00050594 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00050598 SW
        S.mem[(S.R2 + (24))] = S.R13
        -- 0x0005059c JAL
        S.R1 = 0x505a0
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x50584] = 7

EsoDoom.AotBlocks[0x505a0] = function(S)
        -- 0x000505a0 LW
        S.R13 = S.mem[(S.R2 + (24))] or 0
        -- 0x000505a4 ADDI
        S.R14 = BitAnd((S.R2 + (168)), 0xFFFFFFFF)
        -- 0x000505a8 ADDI
        S.R12 = BitAnd((S.R2 + (140)), 0xFFFFFFFF)
        -- 0x000505ac ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000505b0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000505b4 JAL
        S.R1 = 0x505b8
        S.pc = 0x58988
        return
end
EsoDoom.AotBlockInsnCounts[0x505a0] = 6

EsoDoom.AotBlocks[0x505b8] = function(S)
        -- 0x000505b8 LW
        S.R13 = S.mem[(S.R2 + (24))] or 0
        -- 0x000505bc LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000505c0 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000505c4 BEQ
        if S.R13 == S.R10 then S.pc = 0x505cc else S.pc = 0x505c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x505b8] = 4

EsoDoom.AotBlocks[0x505c8] = function(S)
        -- 0x000505c8 JAL
        S.pc = 0x51818
        return
end
EsoDoom.AotBlockInsnCounts[0x505c8] = 1

EsoDoom.AotBlocks[0x505cc] = function(S)
        -- 0x000505cc ADD
        S.R14 = BitAnd((S.R26 + S.R13), 0xFFFFFFFF)
        -- 0x000505d0 SB
        do local a = S.R14 + (0)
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
        -- 0x000505d4 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000505d8 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x000505dc SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x000505e0 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x000505e4 BEQ
        if S.R14 == S.R0 then S.pc = 0x505ec else S.pc = 0x505e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x505cc] = 7

EsoDoom.AotBlocks[0x505e8] = function(S)
        -- 0x000505e8 ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x000505ec SW
        S.mem[(S.R2 + (24))] = S.R22
        -- 0x000505f0 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000505f4 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x000505f8 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x000505fc ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050600 JAL
        S.pc = 0x4e7fc
        return
end
EsoDoom.AotBlockInsnCounts[0x505e8] = 7

EsoDoom.AotBlocks[0x505ec] = function(S)
        -- 0x000505ec SW
        S.mem[(S.R2 + (24))] = S.R22
        -- 0x000505f0 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000505f4 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x000505f8 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x000505fc ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050600 JAL
        S.pc = 0x4e7fc
        return
end
EsoDoom.AotBlockInsnCounts[0x505ec] = 6

EsoDoom.AotBlocks[0x50604] = function(S)
        -- 0x00050604 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050608 ADDI
        S.R6 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005060c ADDI
        S.R28 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00050610 ADDI
        S.R9 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00050614 ADDI
        S.R22 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050618 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005061c ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00050620 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00050624 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050628 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005062c SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x00050630 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00050634 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050638 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50640 else S.pc = 0x5063c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50604] = 14

EsoDoom.AotBlocks[0x50608] = function(S)
        -- 0x00050608 ADDI
        S.R6 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005060c ADDI
        S.R28 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00050610 ADDI
        S.R9 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00050614 ADDI
        S.R22 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050618 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005061c ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00050620 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00050624 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050628 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005062c SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x00050630 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00050634 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050638 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50640 else S.pc = 0x5063c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50608] = 13

EsoDoom.AotBlocks[0x5061c] = function(S)
        -- 0x0005061c ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00050620 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00050624 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050628 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005062c SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x00050630 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00050634 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050638 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50640 else S.pc = 0x5063c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5061c] = 8

EsoDoom.AotBlocks[0x5063c] = function(S)
        -- 0x0005063c JAL
        S.pc = 0x4e8b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5063c] = 1

EsoDoom.AotBlocks[0x50640] = function(S)
        -- 0x00050640 JAL
        S.pc = 0x4ebdc
        return
end
EsoDoom.AotBlockInsnCounts[0x50640] = 1

EsoDoom.AotBlocks[0x50670] = function(S)
        -- 0x00050670 ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00050674 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050678 AUIPC
        S.R22 = 0x47c678
        -- 0x0005067c ADDI
        S.R22 = BitAnd((S.R22 + (552)), 0xFFFFFFFF)
        -- 0x00050680 BGE
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50804 else S.pc = 0x50684 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50670] = 5

EsoDoom.AotBlocks[0x50684] = function(S)
        -- 0x00050684 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050688 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005068c ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00050690 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050694 ADDI
        S.R25 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00050698 SW
        S.mem[(S.R2 + (64))] = S.R6
        -- 0x0005069c SW
        S.mem[(S.R2 + (68))] = S.R16
        -- 0x000506a0 SW
        S.mem[(S.R2 + (72))] = S.R28
        -- 0x000506a4 AUIPC
        S.R9 = 0x47c6a4
        -- 0x000506a8 ADDI
        S.R9 = BitAnd((S.R9 + (508)), 0xFFFFFFFF)
        -- 0x000506ac JAL
        S.pc = 0x506b8
        return
end
EsoDoom.AotBlockInsnCounts[0x50684] = 11

EsoDoom.AotBlocks[0x506b0] = function(S)
        -- 0x000506b0 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x000506b4 BGE
        do local a = S.R24; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x507e8 else S.pc = 0x506b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x506b0] = 2

EsoDoom.AotBlocks[0x506b8] = function(S)
        -- 0x000506b8 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x000506bc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000506c0 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x000506c4 SW
        S.mem[(S.R15 + (4))] = S.R24
        -- 0x000506c8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x000506cc SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x000506d0 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000506d4 BGE
        do local a = S.R13; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x506b0 else S.pc = 0x506d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x506b8] = 8

EsoDoom.AotBlocks[0x506d8] = function(S)
        -- 0x000506d8 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000506dc ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000506e0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000506e4 JAL
        S.R1 = 0x506e8
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x506d8] = 4

EsoDoom.AotBlocks[0x506e8] = function(S)
        -- 0x000506e8 BEQ
        if S.R10 == S.R0 then S.pc = 0x506f0 else S.pc = 0x506ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x506e8] = 1

EsoDoom.AotBlocks[0x506ec] = function(S)
        -- 0x000506ec JAL
        S.pc = 0x4f674
        return
end
EsoDoom.AotBlockInsnCounts[0x506ec] = 1

EsoDoom.AotBlocks[0x506f0] = function(S)
        -- 0x000506f0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000506f4 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x000506f8 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000506fc ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050700 JAL
        S.pc = 0x506b0
        return
end
EsoDoom.AotBlockInsnCounts[0x506f0] = 5

EsoDoom.AotBlocks[0x50700] = function(S)
        -- 0x00050700 JAL
        S.pc = 0x506b0
        return
end
EsoDoom.AotBlockInsnCounts[0x50700] = 1

EsoDoom.AotBlocks[0x50704] = function(S)
        -- 0x00050704 BEQ
        if S.R22 == S.R0 then S.pc = 0x50920 else S.pc = 0x50708 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50704] = 1

EsoDoom.AotBlocks[0x50708] = function(S)
        -- 0x00050708 LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005070c ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050710 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050714 JAL
        S.pc = 0x4e850
        return
end
EsoDoom.AotBlockInsnCounts[0x50708] = 4

EsoDoom.AotBlocks[0x507e8] = function(S)
        -- 0x000507e8 LW
        S.R6 = S.mem[(S.R2 + (64))] or 0
        -- 0x000507ec LW
        S.R16 = S.mem[(S.R2 + (68))] or 0
        -- 0x000507f0 LW
        S.R28 = S.mem[(S.R2 + (72))] or 0
        -- 0x000507f4 ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000507f8 ADDI
        S.R17 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000507fc ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050800 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00050804 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00050808 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005080c SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x00050810 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00050814 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050818 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005081c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050820 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00050824 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb20 else S.pc = 0x50828 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x507e8] = 16

EsoDoom.AotBlocks[0x50804] = function(S)
        -- 0x00050804 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00050808 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005080c SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x00050810 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00050814 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050818 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005081c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050820 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00050824 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb20 else S.pc = 0x50828 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50804] = 9

EsoDoom.AotBlocks[0x50808] = function(S)
        -- 0x00050808 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005080c SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x00050810 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00050814 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050818 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005081c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050820 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00050824 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb20 else S.pc = 0x50828 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50808] = 8

EsoDoom.AotBlocks[0x50828] = function(S)
        -- 0x00050828 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005082c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050830 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050834 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x00050838 SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x0005083c SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x00050840 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x00050844 JAL
        S.R1 = 0x50848
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x50828] = 8

EsoDoom.AotBlocks[0x50848] = function(S)
        -- 0x00050848 BEQ
        if S.R10 == S.R0 then S.pc = 0x50850 else S.pc = 0x5084c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50848] = 1

EsoDoom.AotBlocks[0x5084c] = function(S)
        -- 0x0005084c JAL
        S.pc = 0x4f670
        return
end
EsoDoom.AotBlockInsnCounts[0x5084c] = 1

EsoDoom.AotBlocks[0x50850] = function(S)
        -- 0x00050850 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050854 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x00050858 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005085c LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x00050860 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050864 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050868 JAL
        S.pc = 0x4fb20
        return
end
EsoDoom.AotBlockInsnCounts[0x50850] = 7

EsoDoom.AotBlocks[0x5086c] = function(S)
        -- 0x0005086c ADDI
        S.R28 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00050870 JAL
        S.pc = 0x50274
        return
end
EsoDoom.AotBlockInsnCounts[0x5086c] = 2

EsoDoom.AotBlocks[0x50888] = function(S)
        -- 0x00050888 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x0005088c BNE
        if S.R14 ~= S.R0 then S.pc = 0x50894 else S.pc = 0x50890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50888] = 2

EsoDoom.AotBlocks[0x50890] = function(S)
        -- 0x00050890 JAL
        S.pc = 0x4e8bc
        return
end
EsoDoom.AotBlockInsnCounts[0x50890] = 1

EsoDoom.AotBlocks[0x50894] = function(S)
        -- 0x00050894 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050898 LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005089c LW
        S.R14 = S.mem[(S.R2 + (52))] or 0
        -- 0x000508a0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000508a4 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000508a8 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x000508ac SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x000508b0 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x000508b4 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x000508b8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000508bc BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51140 else S.pc = 0x508c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50894] = 11

EsoDoom.AotBlocks[0x508c0] = function(S)
        -- 0x000508c0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000508c4 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000508c8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000508cc SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x000508d0 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x000508d4 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000508d8 JAL
        S.R1 = 0x508dc
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x508c0] = 7

EsoDoom.AotBlocks[0x508dc] = function(S)
        -- 0x000508dc BEQ
        if S.R10 == S.R0 then S.pc = 0x508e4 else S.pc = 0x508e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x508dc] = 1

EsoDoom.AotBlocks[0x508e0] = function(S)
        -- 0x000508e0 JAL
        S.pc = 0x4f670
        return
end
EsoDoom.AotBlockInsnCounts[0x508e0] = 1

EsoDoom.AotBlocks[0x508e4] = function(S)
        -- 0x000508e4 LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x000508e8 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000508ec LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x000508f0 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x000508f4 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000508f8 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000508fc ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050900 JAL
        S.pc = 0x4ebb0
        return
end
EsoDoom.AotBlockInsnCounts[0x508e4] = 8

EsoDoom.AotBlocks[0x50904] = function(S)
        -- 0x00050904 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00050908 ADD
        S.R15 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x0005090c SUB
        S.R24 = BitAnd((S.R15 - S.R22), 0xFFFFFFFF)
        -- 0x00050910 SUB
        S.R9 = BitAnd((S.R14 - S.R9), 0xFFFFFFFF)
        -- 0x00050914 BGE
        do local a = S.R9; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fbc0 else S.pc = 0x50918 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50904] = 5

EsoDoom.AotBlocks[0x50918] = function(S)
        -- 0x00050918 ADDI
        S.R24 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005091c JAL
        S.pc = 0x4fbc0
        return
end
EsoDoom.AotBlockInsnCounts[0x50918] = 2

EsoDoom.AotBlocks[0x50920] = function(S)
        -- 0x00050920 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050924 JAL
        S.pc = 0x4e884
        return
end
EsoDoom.AotBlockInsnCounts[0x50920] = 2

EsoDoom.AotBlocks[0x50964] = function(S)
        -- 0x00050964 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x00050968 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005096c JAL
        S.pc = 0x500d4
        return
end
EsoDoom.AotBlockInsnCounts[0x50964] = 3

EsoDoom.AotBlocks[0x5096c] = function(S)
        -- 0x0005096c JAL
        S.pc = 0x500d4
        return
end
EsoDoom.AotBlockInsnCounts[0x5096c] = 1

EsoDoom.AotBlocks[0x509c4] = function(S)
        -- 0x000509c4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000509c8 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000509cc ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000509d0 JAL
        S.R1 = 0x509d4
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x509c4] = 4

EsoDoom.AotBlocks[0x509d4] = function(S)
        -- 0x000509d4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x509dc else S.pc = 0x509d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x509d4] = 1

EsoDoom.AotBlocks[0x509d8] = function(S)
        -- 0x000509d8 JAL
        S.pc = 0x4e9f0
        return
end
EsoDoom.AotBlockInsnCounts[0x509d8] = 1

EsoDoom.AotBlocks[0x509dc] = function(S)
        -- 0x000509dc JAL
        S.pc = 0x4f688
        return
end
EsoDoom.AotBlockInsnCounts[0x509dc] = 1

EsoDoom.AotBlocks[0x509e0] = function(S)
        -- 0x000509e0 LW
        S.R12 = S.mem[(S.R2 + (80))] or 0
        -- 0x000509e4 LW
        S.R11 = S.mem[(S.R2 + (76))] or 0
        -- 0x000509e8 SUB
        S.R8 = BitAnd((S.R26 - S.R12), 0xFFFFFFFF)
        -- 0x000509ec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000509f0 JAL
        S.R1 = 0x509f4
        S.pc = 0x542a0
        return
end
EsoDoom.AotBlockInsnCounts[0x509e0] = 5

EsoDoom.AotBlocks[0x509f4] = function(S)
        -- 0x000509f4 LW
        S.R14 = S.mem[(S.R2 + (56))] or 0
        -- 0x000509f8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000509fc ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050a00 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050a04 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00050a08 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050a0c SLTU
        S.R15 = (S.R0 < S.R15) and 1 or 0
        -- 0x00050a10 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00050a14 SW
        S.mem[(S.R2 + (56))] = S.R15
        -- 0x00050a18 JAL
        S.R1 = 0x50a1c
        S.pc = 0x61ae0
        return
end
EsoDoom.AotBlockInsnCounts[0x509f4] = 10

EsoDoom.AotBlocks[0x50a1c] = function(S)
        -- 0x00050a1c ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00050a20 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050a24 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00050a28 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00050a2c JAL
        S.R1 = 0x50a30
        S.pc = 0x6218c
        return
end
EsoDoom.AotBlockInsnCounts[0x50a1c] = 5

EsoDoom.AotBlocks[0x50a30] = function(S)
        -- 0x00050a30 ADDI
        S.R15 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x00050a34 ADDI
        S.R26 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00050a38 SB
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
        -- 0x00050a3c ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00050a40 JAL
        S.pc = 0x5022c
        return
end
EsoDoom.AotBlockInsnCounts[0x50a30] = 5

EsoDoom.AotBlocks[0x50a44] = function(S)
        -- 0x00050a44 LW
        S.R10 = S.mem[(S.R22 + (88))] or 0
        -- 0x00050a48 JAL
        S.R1 = 0x50a4c
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x50a44] = 2

EsoDoom.AotBlocks[0x50a4c] = function(S)
        -- 0x00050a4c JAL
        S.pc = 0x4e948
        return
end
EsoDoom.AotBlockInsnCounts[0x50a4c] = 1

EsoDoom.AotBlocks[0x50cfc] = function(S)
        -- 0x00050cfc LW
        S.R12 = S.mem[(S.R2 + (32))] or 0
        -- 0x00050d00 LW
        S.R13 = S.mem[(S.R2 + (60))] or 0
        -- 0x00050d04 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00050d08 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00050d0c BGE
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51434 else S.pc = 0x50d10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50cfc] = 5

EsoDoom.AotBlocks[0x50d10] = function(S)
        -- 0x00050d10 LW
        S.R14 = S.mem[(S.R2 + (48))] or 0
        -- 0x00050d14 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00050d18 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x00050d1c SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00050d20 ANDI
        S.R6 = EsoDoom.BitAnd(S.R15, 0xfffffbff)
        -- 0x00050d24 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x00050d28 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x100), 0xFFFFFFFF)
        -- 0x00050d2c ANDI
        S.R16 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x00050d30 BEQ
        if S.R29 == S.R0 then S.pc = 0x513f0 else S.pc = 0x50d34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50d10] = 9

EsoDoom.AotBlocks[0x50d18] = function(S)
        -- 0x00050d18 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x00050d1c SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00050d20 ANDI
        S.R6 = EsoDoom.BitAnd(S.R15, 0xfffffbff)
        -- 0x00050d24 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x00050d28 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x100), 0xFFFFFFFF)
        -- 0x00050d2c ANDI
        S.R16 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x00050d30 BEQ
        if S.R29 == S.R0 then S.pc = 0x513f0 else S.pc = 0x50d34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50d18] = 7

EsoDoom.AotBlocks[0x50d34] = function(S)
        -- 0x00050d34 ADDI
        S.R30 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x00050d38 LW
        S.R9 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050d3c SB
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
        -- 0x00050d40 ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x00050d44 JAL
        S.pc = 0x4eda4
        return
end
EsoDoom.AotBlockInsnCounts[0x50d34] = 5

EsoDoom.AotBlocks[0x50dc8] = function(S)
        -- 0x00050dc8 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffbff)
        -- 0x00050dcc ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x2), 0xFFFFFFFF)
        -- 0x00050dd0 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x00050dd4 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00050dd8 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050ddc JAL
        S.pc = 0x4ffe0
        return
end
EsoDoom.AotBlockInsnCounts[0x50dc8] = 6

EsoDoom.AotBlocks[0x50de0] = function(S)
        -- 0x00050de0 LW
        S.R25 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050de4 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050de8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R25, S.R15), 0xFFFFFFFF)
        -- 0x00050dec BEQ
        if S.R14 == S.R0 then S.pc = 0x5180c else S.pc = 0x50df0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50de0] = 4

EsoDoom.AotBlocks[0x50df0] = function(S)
        -- 0x00050df0 LW
        S.R13 = S.mem[(S.R2 + (32))] or 0
        -- 0x00050df4 SW
        S.mem[(S.R2 + (68))] = S.R26
        -- 0x00050df8 SW
        S.mem[(S.R2 + (88))] = S.R27
        -- 0x00050dfc ADD
        S.R9 = BitAnd((S.R26 + S.R13), 0xFFFFFFFF)
        -- 0x00050e00 LW
        S.R27 = S.mem[(S.R2 + (56))] or 0
        -- 0x00050e04 LW
        S.R26 = S.mem[(S.R2 + (80))] or 0
        -- 0x00050e08 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050e0c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050e10 ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00050e14 AUIPC
        S.R13 = 0x47ce14
        -- 0x00050e18 ADDI
        S.R13 = BitAnd((S.R13 + (-1396)), 0xFFFFFFFF)
        -- 0x00050e1c SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x00050e20 SW
        S.mem[(S.R2 + (72))] = S.R6
        -- 0x00050e24 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00050e28 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x00050e2c SW
        S.mem[(S.R2 + (28))] = S.R18
        -- 0x00050e30 BLT
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50ec4 else S.pc = 0x50e34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50df0] = 17

EsoDoom.AotBlocks[0x50e30] = function(S)
        -- 0x00050e30 BLT
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50ec4 else S.pc = 0x50e34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e30] = 1

EsoDoom.AotBlocks[0x50e34] = function(S)
        -- 0x00050e34 ADDI
        S.R27 = BitAnd((S.R27 + (-1)), 0xFFFFFFFF)
        -- 0x00050e38 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x00050e3c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050e40 LW
        S.R10 = S.mem[(S.R2 + (76))] or 0
        -- 0x00050e44 ADD
        S.R12 = BitAnd((S.R12 + S.R26), 0xFFFFFFFF)
        -- 0x00050e48 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00050e4c SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x00050e50 SW
        S.mem[(S.R11 + (4))] = S.R26
        -- 0x00050e54 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050e58 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00050e5c ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00050e60 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50f78 else S.pc = 0x50e64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e34] = 12

EsoDoom.AotBlocks[0x50e3c] = function(S)
        -- 0x00050e3c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050e40 LW
        S.R10 = S.mem[(S.R2 + (76))] or 0
        -- 0x00050e44 ADD
        S.R12 = BitAnd((S.R12 + S.R26), 0xFFFFFFFF)
        -- 0x00050e48 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00050e4c SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x00050e50 SW
        S.mem[(S.R11 + (4))] = S.R26
        -- 0x00050e54 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050e58 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00050e5c ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00050e60 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50f78 else S.pc = 0x50e64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e3c] = 10

EsoDoom.AotBlocks[0x50e64] = function(S)
        -- 0x00050e64 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050e68 SUB
        S.R18 = BitAnd((S.R9 - S.R22), 0xFFFFFFFF)
        -- 0x00050e6c ADDI
        S.R30 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00050e70 BGE
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50e78 else S.pc = 0x50e74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e64] = 4

EsoDoom.AotBlocks[0x50e74] = function(S)
        -- 0x00050e74 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00050e78 BGE
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50ea4 else S.pc = 0x50e7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e74] = 2

EsoDoom.AotBlocks[0x50e78] = function(S)
        -- 0x00050e78 BGE
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50ea4 else S.pc = 0x50e7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e78] = 1

EsoDoom.AotBlocks[0x50e7c] = function(S)
        -- 0x00050e7c LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050e80 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x00050e84 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050e88 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00050e8c SW
        S.mem[(S.R11 + (0))] = S.R22
        -- 0x00050e90 SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x00050e94 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x00050e98 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50fe4 else S.pc = 0x50e9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e7c] = 8

EsoDoom.AotBlocks[0x50e9c] = function(S)
        -- 0x00050e9c LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050ea0 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00050ea4 XORI
        S.R31 = BitAnd(EsoDoom.BitXor(S.R18, 0xffffffff), 0xFFFFFFFF)
        -- 0x00050ea8 SRAI
        S.R31 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00050eac AND
        S.R15 = EsoDoom.BitAnd(S.R18, S.R31)
        -- 0x00050eb0 SUB
        S.R18 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00050eb4 BLT
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50efc else S.pc = 0x50eb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e9c] = 7

EsoDoom.AotBlocks[0x50ea4] = function(S)
        -- 0x00050ea4 XORI
        S.R31 = BitAnd(EsoDoom.BitXor(S.R18, 0xffffffff), 0xFFFFFFFF)
        -- 0x00050ea8 SRAI
        S.R31 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00050eac AND
        S.R15 = EsoDoom.BitAnd(S.R18, S.R31)
        -- 0x00050eb0 SUB
        S.R18 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00050eb4 BLT
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50efc else S.pc = 0x50eb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50ea4] = 5

EsoDoom.AotBlocks[0x50eb8] = function(S)
        -- 0x00050eb8 ADD
        S.R22 = BitAnd((S.R22 + S.R10), 0xFFFFFFFF)
        -- 0x00050ebc BLT
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50e30 else S.pc = 0x50ec0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50eb8] = 2

EsoDoom.AotBlocks[0x50ec0] = function(S)
        -- 0x00050ec0 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50ecc else S.pc = 0x50ec4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50ec0] = 1

EsoDoom.AotBlocks[0x50ec4] = function(S)
        -- 0x00050ec4 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00050ec8 JAL
        S.pc = 0x50e3c
        return
end
EsoDoom.AotBlockInsnCounts[0x50ec4] = 2

EsoDoom.AotBlocks[0x50ec8] = function(S)
        -- 0x00050ec8 JAL
        S.pc = 0x50e3c
        return
end
EsoDoom.AotBlockInsnCounts[0x50ec8] = 1

EsoDoom.AotBlocks[0x50ecc] = function(S)
        -- 0x00050ecc SW
        S.mem[(S.R2 + (56))] = S.R27
        -- 0x00050ed0 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050ed4 LW
        S.R26 = S.mem[(S.R2 + (68))] or 0
        -- 0x00050ed8 LW
        S.R6 = S.mem[(S.R2 + (72))] or 0
        -- 0x00050edc LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x00050ee0 LW
        S.R27 = S.mem[(S.R2 + (88))] or 0
        -- 0x00050ee4 LW
        S.R18 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050ee8 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00050eec BLTU
        if S.R30 < S.R22 then S.pc = 0x50ef4 else S.pc = 0x50ef0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50ecc] = 9

EsoDoom.AotBlocks[0x50ee4] = function(S)
        -- 0x00050ee4 LW
        S.R18 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050ee8 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00050eec BLTU
        if S.R30 < S.R22 then S.pc = 0x50ef4 else S.pc = 0x50ef0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50ee4] = 3

EsoDoom.AotBlocks[0x50eec] = function(S)
        -- 0x00050eec BLTU
        if S.R30 < S.R22 then S.pc = 0x50ef4 else S.pc = 0x50ef0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50eec] = 1

EsoDoom.AotBlocks[0x50ef0] = function(S)
        -- 0x00050ef0 JAL
        S.pc = 0x4fb30
        return
end
EsoDoom.AotBlockInsnCounts[0x50ef0] = 1

EsoDoom.AotBlocks[0x50ef4] = function(S)
        -- 0x00050ef4 ADDI
        S.R22 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x00050ef8 JAL
        S.pc = 0x4fb30
        return
end
EsoDoom.AotBlockInsnCounts[0x50ef4] = 2

EsoDoom.AotBlocks[0x50efc] = function(S)
        -- 0x00050efc LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050f00 AUIPC
        S.R31 = 0x47cf00
        -- 0x00050f04 ADDI
        S.R31 = BitAnd((S.R31 + (-1632)), 0xFFFFFFFF)
        -- 0x00050f08 BGE
        do local a = S.R24; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50fbc else S.pc = 0x50f0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50efc] = 4

EsoDoom.AotBlocks[0x50f0c] = function(S)
        -- 0x00050f0c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00050f10 SW
        S.mem[(S.R2 + (36))] = S.R30
        -- 0x00050f14 ADDI
        S.R8 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050f18 ADDI
        S.R18 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00050f1c JAL
        S.pc = 0x50f28
        return
end
EsoDoom.AotBlockInsnCounts[0x50f0c] = 5

EsoDoom.AotBlocks[0x50f20] = function(S)
        -- 0x00050f20 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x00050f24 BGE
        do local a = S.R24; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50fa4 else S.pc = 0x50f28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50f20] = 2

EsoDoom.AotBlocks[0x50f28] = function(S)
        -- 0x00050f28 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00050f2c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00050f30 SW
        S.mem[(S.R11 + (0))] = S.R13
        -- 0x00050f34 SW
        S.mem[(S.R11 + (4))] = S.R24
        -- 0x00050f38 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050f3c SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x00050f40 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00050f44 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50f20 else S.pc = 0x50f48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50f28] = 8

EsoDoom.AotBlocks[0x50f48] = function(S)
        -- 0x00050f48 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050f4c LW
        S.R10 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050f50 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050f54 JAL
        S.R1 = 0x50f58
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x50f48] = 4

EsoDoom.AotBlocks[0x50f58] = function(S)
        -- 0x00050f58 BNE
        if S.R10 ~= S.R0 then S.pc = 0x510f0 else S.pc = 0x50f5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50f58] = 1

EsoDoom.AotBlocks[0x50f5c] = function(S)
        -- 0x00050f5c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050f60 LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050f64 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050f68 AUIPC
        S.R13 = 0x47cf68
        -- 0x00050f6c ADDI
        S.R13 = BitAnd((S.R13 + (-1736)), 0xFFFFFFFF)
        -- 0x00050f70 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050f74 JAL
        S.pc = 0x50f20
        return
end
EsoDoom.AotBlockInsnCounts[0x50f5c] = 7

EsoDoom.AotBlocks[0x50f78] = function(S)
        -- 0x00050f78 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050f7c LW
        S.R10 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050f80 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050f84 JAL
        S.R1 = 0x50f88
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x50f78] = 4

EsoDoom.AotBlocks[0x50f88] = function(S)
        -- 0x00050f88 BNE
        if S.R10 ~= S.R0 then S.pc = 0x510f0 else S.pc = 0x50f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50f88] = 1

EsoDoom.AotBlocks[0x50f8c] = function(S)
        -- 0x00050f8c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050f90 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050f94 AUIPC
        S.R13 = 0x47cf94
        -- 0x00050f98 ADDI
        S.R13 = BitAnd((S.R13 + (-1780)), 0xFFFFFFFF)
        -- 0x00050f9c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050fa0 JAL
        S.pc = 0x50e64
        return
end
EsoDoom.AotBlockInsnCounts[0x50f8c] = 6

EsoDoom.AotBlocks[0x50fa4] = function(S)
        -- 0x00050fa4 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050fa8 LW
        S.R30 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050fac ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050fb0 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00050fb4 AUIPC
        S.R31 = 0x47cfb4
        -- 0x00050fb8 ADDI
        S.R31 = BitAnd((S.R31 + (-1812)), 0xFFFFFFFF)
        -- 0x00050fbc ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x00050fc0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00050fc4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050fc8 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x00050fcc SW
        S.mem[(S.R11 + (0))] = S.R31
        -- 0x00050fd0 SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x00050fd4 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x510b8 else S.pc = 0x50fd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50fa4] = 13

EsoDoom.AotBlocks[0x50fbc] = function(S)
        -- 0x00050fbc ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x00050fc0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00050fc4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050fc8 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x00050fcc SW
        S.mem[(S.R11 + (0))] = S.R31
        -- 0x00050fd0 SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x00050fd4 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x510b8 else S.pc = 0x50fd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50fbc] = 7

EsoDoom.AotBlocks[0x50fd8] = function(S)
        -- 0x00050fd8 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050fdc ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00050fe0 JAL
        S.pc = 0x50eb8
        return
end
EsoDoom.AotBlockInsnCounts[0x50fd8] = 3

EsoDoom.AotBlocks[0x50fe4] = function(S)
        -- 0x00050fe4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050fe8 LW
        S.R10 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050fec ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050ff0 SW
        S.mem[(S.R2 + (36))] = S.R30
        -- 0x00050ff4 JAL
        S.R1 = 0x50ff8
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x50fe4] = 5

EsoDoom.AotBlocks[0x50ff8] = function(S)
        -- 0x00050ff8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x510f0 else S.pc = 0x50ffc end
        return
end
EsoDoom.AotBlockInsnCounts[0x50ff8] = 1

EsoDoom.AotBlocks[0x50ffc] = function(S)
        -- 0x00050ffc LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00051000 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00051004 LW
        S.R30 = S.mem[(S.R2 + (36))] or 0
        -- 0x00051008 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005100c AUIPC
        S.R13 = 0x47d00c
        -- 0x00051010 ADDI
        S.R13 = BitAnd((S.R13 + (-1900)), 0xFFFFFFFF)
        -- 0x00051014 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00051018 JAL
        S.pc = 0x50ea4
        return
end
EsoDoom.AotBlockInsnCounts[0x50ffc] = 8

EsoDoom.AotBlocks[0x51054] = function(S)
        -- 0x00051054 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051058 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005105c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051060 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00051064 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00051068 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0005106c JAL
        S.R1 = 0x51070
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x51054] = 7

EsoDoom.AotBlocks[0x51070] = function(S)
        -- 0x00051070 BEQ
        if S.R10 == S.R0 then S.pc = 0x51078 else S.pc = 0x51074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51070] = 1

EsoDoom.AotBlocks[0x51074] = function(S)
        -- 0x00051074 JAL
        S.pc = 0x4f670
        return
end
EsoDoom.AotBlockInsnCounts[0x51074] = 1

EsoDoom.AotBlocks[0x51078] = function(S)
        -- 0x00051078 LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005107c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00051080 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x00051084 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00051088 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005108c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00051090 JAL
        S.pc = 0x4eb6c
        return
end
EsoDoom.AotBlockInsnCounts[0x51078] = 7

EsoDoom.AotBlocks[0x51094] = function(S)
        -- 0x00051094 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00051098 SW
        S.mem[(S.R2 + (24))] = S.R22
        -- 0x0005109c ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000510a0 SLTU
        S.R28 = (S.R0 < S.R28) and 1 or 0
        -- 0x000510a4 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x000510a8 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x000510ac ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000510b0 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x000510b4 JAL
        S.pc = 0x4e7fc
        return
end
EsoDoom.AotBlockInsnCounts[0x51094] = 9

EsoDoom.AotBlocks[0x510b8] = function(S)
        -- 0x000510b8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000510bc LW
        S.R10 = S.mem[(S.R2 + (28))] or 0
        -- 0x000510c0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000510c4 SW
        S.mem[(S.R2 + (36))] = S.R30
        -- 0x000510c8 JAL
        S.R1 = 0x510cc
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x510b8] = 5

EsoDoom.AotBlocks[0x510cc] = function(S)
        -- 0x000510cc BNE
        if S.R10 ~= S.R0 then S.pc = 0x510f0 else S.pc = 0x510d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x510cc] = 1

EsoDoom.AotBlocks[0x510d0] = function(S)
        -- 0x000510d0 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000510d4 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000510d8 LW
        S.R30 = S.mem[(S.R2 + (36))] or 0
        -- 0x000510dc ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000510e0 AUIPC
        S.R13 = 0x47c0e0
        -- 0x000510e4 ADDI
        S.R13 = BitAnd((S.R13 + (1984)), 0xFFFFFFFF)
        -- 0x000510e8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000510ec JAL
        S.pc = 0x50eb8
        return
end
EsoDoom.AotBlockInsnCounts[0x510d0] = 8

EsoDoom.AotBlocks[0x510f0] = function(S)
        -- 0x000510f0 LW
        S.R18 = S.mem[(S.R2 + (28))] or 0
        -- 0x000510f4 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x000510f8 JAL
        S.pc = 0x4f674
        return
end
EsoDoom.AotBlockInsnCounts[0x510f0] = 3

EsoDoom.AotBlocks[0x510fc] = function(S)
        -- 0x000510fc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051100 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00051104 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051108 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0005110c SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x00051110 SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x00051114 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x00051118 JAL
        S.R1 = 0x5111c
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x510fc] = 8

EsoDoom.AotBlocks[0x5111c] = function(S)
        -- 0x0005111c BEQ
        if S.R10 == S.R0 then S.pc = 0x51124 else S.pc = 0x51120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5111c] = 1

EsoDoom.AotBlocks[0x51120] = function(S)
        -- 0x00051120 JAL
        S.pc = 0x4f670
        return
end
EsoDoom.AotBlockInsnCounts[0x51120] = 1

EsoDoom.AotBlocks[0x51124] = function(S)
        -- 0x00051124 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00051128 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005112c LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x00051130 LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x00051134 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x00051138 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005113c JAL
        S.pc = 0x4fb0c
        return
end
EsoDoom.AotBlockInsnCounts[0x51124] = 7

EsoDoom.AotBlocks[0x51140] = function(S)
        -- 0x00051140 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00051144 JAL
        S.pc = 0x4ebb8
        return
end
EsoDoom.AotBlockInsnCounts[0x51140] = 2

EsoDoom.AotBlocks[0x51148] = function(S)
        -- 0x00051148 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005114c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00051150 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051154 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00051158 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x0005115c SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00051160 JAL
        S.R1 = 0x51164
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x51148] = 7

EsoDoom.AotBlocks[0x51164] = function(S)
        -- 0x00051164 BEQ
        if S.R10 == S.R0 then S.pc = 0x5116c else S.pc = 0x51168 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51164] = 1

EsoDoom.AotBlocks[0x51168] = function(S)
        -- 0x00051168 JAL
        S.pc = 0x4f670
        return
end
EsoDoom.AotBlockInsnCounts[0x51168] = 1

EsoDoom.AotBlocks[0x5116c] = function(S)
        -- 0x0005116c LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x00051170 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00051174 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x00051178 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005117c LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051180 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00051184 JAL
        S.pc = 0x4fb78
        return
end
EsoDoom.AotBlockInsnCounts[0x5116c] = 7

EsoDoom.AotBlocks[0x5121c] = function(S)
        -- 0x0005121c LW
        S.R14 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051220 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00051224 BGEU
        if S.R15 >= S.R14 then S.pc = 0x5122c else S.pc = 0x51228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5121c] = 3

EsoDoom.AotBlocks[0x51228] = function(S)
        -- 0x00051228 JAL
        S.pc = 0x50200
        return
end
EsoDoom.AotBlockInsnCounts[0x51228] = 1

EsoDoom.AotBlocks[0x5122c] = function(S)
        -- 0x0005122c JAL
        S.pc = 0x5024c
        return
end
EsoDoom.AotBlockInsnCounts[0x5122c] = 1

EsoDoom.AotBlocks[0x51240] = function(S)
        -- 0x00051240 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051244 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00051248 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005124c SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00051250 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00051254 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00051258 JAL
        S.R1 = 0x5125c
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x51240] = 7

EsoDoom.AotBlocks[0x5125c] = function(S)
        -- 0x0005125c BEQ
        if S.R10 == S.R0 then S.pc = 0x51264 else S.pc = 0x51260 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5125c] = 1

EsoDoom.AotBlocks[0x51260] = function(S)
        -- 0x00051260 JAL
        S.pc = 0x4f670
        return
end
EsoDoom.AotBlockInsnCounts[0x51260] = 1

EsoDoom.AotBlocks[0x51264] = function(S)
        -- 0x00051264 LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x00051268 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005126c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00051270 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x00051274 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00051278 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005127c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00051280 SUB
        S.R9 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x00051284 JAL
        S.pc = 0x4fbc0
        return
end
EsoDoom.AotBlockInsnCounts[0x51264] = 9

EsoDoom.AotBlocks[0x512e0] = function(S)
        -- 0x000512e0 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x000512e4 ADDI
        S.R26 = BitAnd((S.R2 + (252)), 0xFFFFFFFF)
        -- 0x000512e8 JAL
        S.pc = 0x50584
        return
end
EsoDoom.AotBlockInsnCounts[0x512e0] = 3

EsoDoom.AotBlocks[0x512ec] = function(S)
        -- 0x000512ec ADDI
        S.R14 = BitAnd((S.R0 + (-16)), 0xFFFFFFFF)
        -- 0x000512f0 SUB
        S.R9 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x000512f4 AUIPC
        S.R22 = 0x47c2f4
        -- 0x000512f8 ADDI
        S.R22 = BitAnd((S.R22 + (1452)), 0xFFFFFFFF)
        -- 0x000512fc BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51390 else S.pc = 0x51300 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x512ec] = 5

EsoDoom.AotBlocks[0x51300] = function(S)
        -- 0x00051300 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00051304 ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00051308 ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005130c ADDI
        S.R25 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00051310 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00051314 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00051318 AUIPC
        S.R9 = 0x47c318
        -- 0x0005131c ADDI
        S.R9 = BitAnd((S.R9 + (1416)), 0xFFFFFFFF)
        -- 0x00051320 ADDI
        S.R22 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00051324 JAL
        S.pc = 0x51330
        return
end
EsoDoom.AotBlockInsnCounts[0x51300] = 10

EsoDoom.AotBlocks[0x51328] = function(S)
        -- 0x00051328 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0005132c BGE
        do local a = S.R24; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51378 else S.pc = 0x51330 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51328] = 2

EsoDoom.AotBlocks[0x51330] = function(S)
        -- 0x00051330 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00051334 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00051338 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x0005133c SW
        S.mem[(S.R15 + (4))] = S.R24
        -- 0x00051340 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00051344 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00051348 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0005134c BGE
        do local a = S.R25; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51328 else S.pc = 0x51350 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51330] = 8

EsoDoom.AotBlocks[0x51350] = function(S)
        -- 0x00051350 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051354 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00051358 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005135c JAL
        S.R1 = 0x51360
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x51350] = 4

EsoDoom.AotBlocks[0x51360] = function(S)
        -- 0x00051360 BEQ
        if S.R10 == S.R0 then S.pc = 0x51368 else S.pc = 0x51364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51360] = 1

EsoDoom.AotBlocks[0x51364] = function(S)
        -- 0x00051364 JAL
        S.pc = 0x4f670
        return
end
EsoDoom.AotBlockInsnCounts[0x51364] = 1

EsoDoom.AotBlocks[0x51368] = function(S)
        -- 0x00051368 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005136c LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00051370 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00051374 JAL
        S.pc = 0x51328
        return
end
EsoDoom.AotBlockInsnCounts[0x51368] = 4

EsoDoom.AotBlocks[0x51378] = function(S)
        -- 0x00051378 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005137c LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00051380 ADDI
        S.R28 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00051384 ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051388 ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005138c ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00051390 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00051394 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00051398 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005139c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x000513a0 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x000513a4 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x000513a8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000513ac BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51140 else S.pc = 0x513b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51378] = 14

EsoDoom.AotBlocks[0x51390] = function(S)
        -- 0x00051390 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00051394 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00051398 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005139c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x000513a0 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x000513a4 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x000513a8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000513ac BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51140 else S.pc = 0x513b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51390] = 8

EsoDoom.AotBlocks[0x513b0] = function(S)
        -- 0x000513b0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000513b4 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000513b8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000513bc SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x000513c0 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x000513c4 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000513c8 JAL
        S.R1 = 0x513cc
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x513b0] = 7

EsoDoom.AotBlocks[0x513cc] = function(S)
        -- 0x000513cc BEQ
        if S.R10 == S.R0 then S.pc = 0x513d4 else S.pc = 0x513d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x513cc] = 1

EsoDoom.AotBlocks[0x513d0] = function(S)
        -- 0x000513d0 JAL
        S.pc = 0x4f670
        return
end
EsoDoom.AotBlockInsnCounts[0x513d0] = 1

EsoDoom.AotBlocks[0x513d4] = function(S)
        -- 0x000513d4 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000513d8 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x000513dc LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x000513e0 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000513e4 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000513e8 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000513ec JAL
        S.pc = 0x4ebb8
        return
end
EsoDoom.AotBlockInsnCounts[0x513d4] = 7

EsoDoom.AotBlocks[0x513f0] = function(S)
        -- 0x000513f0 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000513f4 LW
        S.R9 = S.mem[(S.R2 + (28))] or 0
        -- 0x000513f8 BEQ
        if S.R30 == S.R0 then S.pc = 0x51400 else S.pc = 0x513fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x513f0] = 3

EsoDoom.AotBlocks[0x513fc] = function(S)
        -- 0x000513fc JAL
        S.pc = 0x4f1dc
        return
end
EsoDoom.AotBlockInsnCounts[0x513fc] = 1

EsoDoom.AotBlocks[0x51400] = function(S)
        -- 0x00051400 JAL
        S.pc = 0x4eda4
        return
end
EsoDoom.AotBlockInsnCounts[0x51400] = 1

EsoDoom.AotBlocks[0x51404] = function(S)
        -- 0x00051404 LW
        S.R8 = S.mem[(S.R2 + (408))] or 0
        -- 0x00051408 LW
        S.R9 = S.mem[(S.R2 + (404))] or 0
        -- 0x0005140c LW
        S.R19 = S.mem[(S.R2 + (396))] or 0
        -- 0x00051410 LW
        S.R20 = S.mem[(S.R2 + (392))] or 0
        -- 0x00051414 LW
        S.R21 = S.mem[(S.R2 + (388))] or 0
        -- 0x00051418 LW
        S.R23 = S.mem[(S.R2 + (380))] or 0
        -- 0x0005141c LW
        S.R24 = S.mem[(S.R2 + (376))] or 0
        -- 0x00051420 LW
        S.R25 = S.mem[(S.R2 + (372))] or 0
        -- 0x00051424 LW
        S.R26 = S.mem[(S.R2 + (368))] or 0
        -- 0x00051428 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005142c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00051430 JAL
        S.pc = 0x4f6d0
        return
end
EsoDoom.AotBlockInsnCounts[0x51404] = 12

EsoDoom.AotBlocks[0x51428] = function(S)
        -- 0x00051428 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005142c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00051430 JAL
        S.pc = 0x4f6d0
        return
end
EsoDoom.AotBlockInsnCounts[0x51428] = 3

EsoDoom.AotBlocks[0x51434] = function(S)
        -- 0x00051434 AND
        S.R14 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00051438 BEQ
        if S.R14 == S.R0 then S.pc = 0x50d18 else S.pc = 0x5143c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51434] = 2

EsoDoom.AotBlocks[0x5143c] = function(S)
        -- 0x0005143c JAL
        S.pc = 0x50d10
        return
end
EsoDoom.AotBlockInsnCounts[0x5143c] = 1

EsoDoom.AotBlocks[0x51458] = function(S)
        -- 0x00051458 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005145c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00051460 LHU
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
        -- 0x00051464 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00051468 SH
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
        -- 0x0005146c JAL
        S.pc = 0x4f674
        return
end
EsoDoom.AotBlockInsnCounts[0x51458] = 6

EsoDoom.AotBlocks[0x51560] = function(S)
        -- 0x00051560 LW
        S.R17 = S.mem[(S.R2 + (16))] or 0
        -- 0x00051564 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00051568 LW
        S.R22 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005156c ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00051570 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051574 JAL
        S.pc = 0x50548
        return
end
EsoDoom.AotBlockInsnCounts[0x51560] = 6

EsoDoom.AotBlocks[0x515e8] = function(S)
        -- 0x000515e8 SW
        S.mem[(S.R2 + (24))] = S.R22
        -- 0x000515ec BEQ
        if S.R14 == S.R0 then S.pc = 0x51684 else S.pc = 0x515f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x515e8] = 2

EsoDoom.AotBlocks[0x515f0] = function(S)
        -- 0x000515f0 ADDI
        S.R28 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000515f4 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000515f8 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x000515fc ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051600 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x00051604 ADDI
        S.R24 = BitAnd((S.R0 + (115)), 0xFFFFFFFF)
        -- 0x00051608 JAL
        S.pc = 0x4e7fc
        return
end
EsoDoom.AotBlockInsnCounts[0x515f0] = 7

EsoDoom.AotBlocks[0x51678] = function(S)
        -- 0x00051678 AUIPC
        S.R22 = 0x47c678
        -- 0x0005167c ADDI
        S.R22 = BitAnd((S.R22 + (552)), 0xFFFFFFFF)
        -- 0x00051680 JAL
        S.pc = 0x5061c
        return
end
EsoDoom.AotBlockInsnCounts[0x51678] = 3

EsoDoom.AotBlocks[0x51684] = function(S)
        -- 0x00051684 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051688 ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005168c SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x00051690 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x00051694 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051698 ADDI
        S.R24 = BitAnd((S.R0 + (115)), 0xFFFFFFFF)
        -- 0x0005169c JAL
        S.pc = 0x4e7fc
        return
end
EsoDoom.AotBlockInsnCounts[0x51684] = 7

EsoDoom.AotBlocks[0x51740] = function(S)
        -- 0x00051740 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00051744 BNE
        if S.R14 ~= S.R0 then S.pc = 0x51428 else S.pc = 0x51748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51740] = 2

EsoDoom.AotBlocks[0x51748] = function(S)
        -- 0x00051748 JAL
        S.pc = 0x4ea34
        return
end
EsoDoom.AotBlockInsnCounts[0x51748] = 1

EsoDoom.AotBlocks[0x51770] = function(S)
        -- 0x00051770 LW
        S.R15 = S.mem[(S.R22 + (100))] or 0
        -- 0x00051774 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00051778 BNE
        if S.R15 ~= S.R0 then S.pc = 0x51428 else S.pc = 0x5177c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51770] = 3

EsoDoom.AotBlocks[0x5177c] = function(S)
        -- 0x0005177c JAL
        S.pc = 0x4ea34
        return
end
EsoDoom.AotBlockInsnCounts[0x5177c] = 1

EsoDoom.AotBlocks[0x517cc] = function(S)
        -- 0x000517cc JAL
        S.pc = 0x50cfc
        return
end
EsoDoom.AotBlockInsnCounts[0x517cc] = 1

EsoDoom.AotBlocks[0x5180c] = function(S)
        -- 0x0005180c LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x00051810 ADD
        S.R30 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x00051814 JAL
        S.pc = 0x50eec
        return
end
EsoDoom.AotBlockInsnCounts[0x5180c] = 3

EsoDoom.AotBlocks[0x51818] = function(S)
        -- 0x00051818 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005181c LHU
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
        -- 0x00051820 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00051824 SH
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
        -- 0x00051828 JAL
        S.pc = 0x4f674
        return
end
EsoDoom.AotBlockInsnCounts[0x51818] = 5

EsoDoom.AotBlocks[0x51848] = function(S)
        -- 0x00051848 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0005184c SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x00051850 JAL
        S.pc = 0x4e7fc
        return
end
EsoDoom.AotBlockInsnCounts[0x51848] = 3

