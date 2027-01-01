-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x25b70] = function(S)
        -- 0x00025b70 BEQ
        if S.R10 == S.R0 then S.pc = 0x2543c else S.pc = 0x25b74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25b70] = 1

EsoDoom.AotBlocks[0x25b74] = function(S)
        -- 0x00025b74 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025b78 LUI
        S.R15 = 0x69000
        -- 0x00025b7c ADDI
        S.R15 = BitAnd((S.R15 + (1360)), 0xFFFFFFFF)
        -- 0x00025b80 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025b84 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025b88 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25b74] = 6

EsoDoom.AotBlocks[0x25b8c] = function(S)
        -- 0x00025b8c LW
        S.R12 = S.mem[(S.R10 + (104))] or 0
        -- 0x00025b90 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00025b94 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00025b98 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 17), 0xFFFFFFFF)
        -- 0x00025b9c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025ba0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00025ba4 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025ba8 JAL
        S.R1 = 0x25bac
        S.pc = 0x2511c
        return
end
EsoDoom.AotBlockInsnCounts[0x25b8c] = 8

EsoDoom.AotBlocks[0x25bac] = function(S)
        -- 0x00025bac BEQ
        if S.R10 == S.R0 then S.pc = 0x2543c else S.pc = 0x25bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25bac] = 1

EsoDoom.AotBlocks[0x25bb0] = function(S)
        -- 0x00025bb0 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025bb4 LUI
        S.R15 = 0x69000
        -- 0x00025bb8 ADDI
        S.R15 = BitAnd((S.R15 + (1392)), 0xFFFFFFFF)
        -- 0x00025bbc LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025bc0 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025bc4 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25bb0] = 6

EsoDoom.AotBlocks[0x25bc8] = function(S)
        -- 0x00025bc8 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00025bcc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025bd0 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00025bd4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025bd8 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025bdc JAL
        S.R1 = 0x25be0
        S.pc = 0x2511c
        return
end
EsoDoom.AotBlockInsnCounts[0x25bc8] = 6

EsoDoom.AotBlocks[0x25be0] = function(S)
        -- 0x00025be0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2543c else S.pc = 0x25be4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25be0] = 1

EsoDoom.AotBlocks[0x25be4] = function(S)
        -- 0x00025be4 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025be8 LUI
        S.R15 = 0x69000
        -- 0x00025bec ADDI
        S.R15 = BitAnd((S.R15 + (1416)), 0xFFFFFFFF)
        -- 0x00025bf0 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025bf4 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025bf8 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25be4] = 6

EsoDoom.AotBlocks[0x25bfc] = function(S)
        -- 0x00025bfc SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00025c00 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025c04 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00025c08 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025c0c SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025c10 JAL
        S.R1 = 0x25c14
        S.pc = 0x2511c
        return
end
EsoDoom.AotBlockInsnCounts[0x25bfc] = 6

EsoDoom.AotBlocks[0x25c14] = function(S)
        -- 0x00025c14 BEQ
        if S.R10 == S.R0 then S.pc = 0x2543c else S.pc = 0x25c18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25c14] = 1

EsoDoom.AotBlocks[0x25c18] = function(S)
        -- 0x00025c18 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025c1c LUI
        S.R15 = 0x69000
        -- 0x00025c20 ADDI
        S.R15 = BitAnd((S.R15 + (1448)), 0xFFFFFFFF)
        -- 0x00025c24 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025c28 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025c2c JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25c18] = 6

EsoDoom.AotBlocks[0x25c30] = function(S)
        -- 0x00025c30 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00025c34 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025c38 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00025c3c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025c40 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025c44 JAL
        S.R1 = 0x25c48
        S.pc = 0x2511c
        return
end
EsoDoom.AotBlockInsnCounts[0x25c30] = 6

EsoDoom.AotBlocks[0x25c48] = function(S)
        -- 0x00025c48 BEQ
        if S.R10 == S.R0 then S.pc = 0x2543c else S.pc = 0x25c4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25c48] = 1

EsoDoom.AotBlocks[0x25c4c] = function(S)
        -- 0x00025c4c LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025c50 LUI
        S.R15 = 0x69000
        -- 0x00025c54 ADDI
        S.R15 = BitAnd((S.R15 + (1480)), 0xFFFFFFFF)
        -- 0x00025c58 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025c5c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025c60 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25c4c] = 6

EsoDoom.AotBlocks[0x25c64] = function(S)
        -- 0x00025c64 LW
        S.R12 = S.mem[(S.R10 + (104))] or 0
        -- 0x00025c68 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00025c6c ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00025c70 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 17), 0xFFFFFFFF)
        -- 0x00025c74 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025c78 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00025c7c SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025c80 JAL
        S.R1 = 0x25c84
        S.pc = 0x2511c
        return
end
EsoDoom.AotBlockInsnCounts[0x25c64] = 8

EsoDoom.AotBlocks[0x25c84] = function(S)
        -- 0x00025c84 BEQ
        if S.R10 == S.R0 then S.pc = 0x2543c else S.pc = 0x25c88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25c84] = 1

EsoDoom.AotBlocks[0x25c88] = function(S)
        -- 0x00025c88 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025c8c LUI
        S.R15 = 0x69000
        -- 0x00025c90 ADDI
        S.R15 = BitAnd((S.R15 + (1504)), 0xFFFFFFFF)
        -- 0x00025c94 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025c98 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025c9c JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25c88] = 6

EsoDoom.AotBlocks[0x25ca0] = function(S)
        -- 0x00025ca0 LW
        S.R12 = S.mem[(S.R10 + (104))] or 0
        -- 0x00025ca4 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00025ca8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00025cac SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 17), 0xFFFFFFFF)
        -- 0x00025cb0 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025cb4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00025cb8 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025cbc JAL
        S.R1 = 0x25cc0
        S.pc = 0x2511c
        return
end
EsoDoom.AotBlockInsnCounts[0x25ca0] = 8

EsoDoom.AotBlocks[0x25cb4] = function(S)
        -- 0x00025cb4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00025cb8 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025cbc JAL
        S.R1 = 0x25cc0
        S.pc = 0x2511c
        return
end
EsoDoom.AotBlockInsnCounts[0x25cb4] = 3

EsoDoom.AotBlocks[0x25cc0] = function(S)
        -- 0x00025cc0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2543c else S.pc = 0x25cc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25cc0] = 1

EsoDoom.AotBlocks[0x25cc4] = function(S)
        -- 0x00025cc4 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025cc8 LUI
        S.R15 = 0x69000
        -- 0x00025ccc ADDI
        S.R15 = BitAnd((S.R15 + (1528)), 0xFFFFFFFF)
        -- 0x00025cd0 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025cd4 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025cd8 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25cc4] = 6

EsoDoom.AotBlocks[0x25cdc] = function(S)
        -- 0x00025cdc BEQ
        if S.R11 == S.R12 then S.pc = 0x2543c else S.pc = 0x25ce0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25cdc] = 1

EsoDoom.AotBlocks[0x25ce0] = function(S)
        -- 0x00025ce0 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00025ce4 LUI
        S.R15 = 0x490000
        -- 0x00025ce8 LW
        S.R15 = S.mem[(S.R15 + (-588))] or 0
        -- 0x00025cec ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x00025cf0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x25808 else S.pc = 0x25cf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ce0] = 5

EsoDoom.AotBlocks[0x25cf4] = function(S)
        -- 0x00025cf4 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00025cf8 JAL
        S.pc = 0x25808
        return
end
EsoDoom.AotBlockInsnCounts[0x25cf4] = 2

EsoDoom.AotBlocks[0x25cfc] = function(S)
        -- 0x00025cfc SW
        S.mem[(S.R13 + (40))] = S.R12
        -- 0x00025d00 SW
        S.mem[(S.R11 + (108))] = S.R12
        -- 0x00025d04 LUI
        S.R15 = 0x69000
        -- 0x00025d08 ADDI
        S.R15 = BitAnd((S.R15 + (948)), 0xFFFFFFFF)
        -- 0x00025d0c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025d10 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25cfc] = 6

EsoDoom.AotBlocks[0x25d04] = function(S)
        -- 0x00025d04 LUI
        S.R15 = 0x69000
        -- 0x00025d08 ADDI
        S.R15 = BitAnd((S.R15 + (948)), 0xFFFFFFFF)
        -- 0x00025d0c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025d10 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25d04] = 4

EsoDoom.AotBlocks[0x25d14] = function(S)
        -- 0x00025d14 LW
        S.R15 = S.mem[(S.R13 + (148))] or 0
        -- 0x00025d18 BEQ
        if S.R15 == S.R0 then S.pc = 0x259b8 else S.pc = 0x25d1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25d14] = 2

EsoDoom.AotBlocks[0x25d1c] = function(S)
        -- 0x00025d1c ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00025d20 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00025d24 JAL
        S.pc = 0x259b8
        return
end
EsoDoom.AotBlockInsnCounts[0x25d1c] = 3

EsoDoom.AotBlocks[0x25d28] = function(S)
        -- 0x00025d28 LW
        S.R15 = S.mem[(S.R13 + (148))] or 0
        -- 0x00025d2c BEQ
        if S.R15 == S.R0 then S.pc = 0x25a14 else S.pc = 0x25d30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25d28] = 2

EsoDoom.AotBlocks[0x25d30] = function(S)
        -- 0x00025d30 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00025d34 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00025d38 JAL
        S.pc = 0x25a14
        return
end
EsoDoom.AotBlockInsnCounts[0x25d30] = 3

EsoDoom.AotBlocks[0x25d3c] = function(S)
        -- 0x00025d3c LW
        S.R15 = S.mem[(S.R13 + (136))] or 0
        -- 0x00025d40 BEQ
        if S.R15 == S.R0 then S.pc = 0x25a68 else S.pc = 0x25d44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25d3c] = 2

EsoDoom.AotBlocks[0x25d44] = function(S)
        -- 0x00025d44 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00025d48 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00025d4c JAL
        S.pc = 0x25a68
        return
end
EsoDoom.AotBlockInsnCounts[0x25d44] = 3

EsoDoom.AotBlocks[0x25d50] = function(S)
        -- 0x00025d50 LW
        S.R15 = S.mem[(S.R13 + (136))] or 0
        -- 0x00025d54 BEQ
        if S.R15 == S.R0 then S.pc = 0x25ac4 else S.pc = 0x25d58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25d50] = 2

EsoDoom.AotBlocks[0x25d58] = function(S)
        -- 0x00025d58 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00025d5c SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00025d60 JAL
        S.pc = 0x25ac4
        return
end
EsoDoom.AotBlockInsnCounts[0x25d58] = 3

EsoDoom.AotBlocks[0x25d64] = function(S)
        -- 0x00025d64 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025d68 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00025d6c JAL
        S.pc = 0x2589c
        return
end
EsoDoom.AotBlockInsnCounts[0x25d64] = 3

EsoDoom.AotBlocks[0x25d70] = function(S)
        -- 0x00025d70 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025d74 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00025d78 JAL
        S.pc = 0x25834
        return
end
EsoDoom.AotBlockInsnCounts[0x25d70] = 3

EsoDoom.AotBlocks[0x25d7c] = function(S)
        -- 0x00025d7c LW
        S.R13 = S.mem[(S.R11 + (88))] or 0
        -- 0x00025d80 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00025d84 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00025d88 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00025d8c ADDI
        S.R14 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x00025d90 LW
        S.R15 = S.mem[(S.R11 + (104))] or 0
        -- 0x00025d94 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00025d98 BEQ
        if S.R13 == S.R14 then S.pc = 0x25f20 else S.pc = 0x25d9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25d7c] = 8

EsoDoom.AotBlocks[0x25d9c] = function(S)
        -- 0x00025d9c LUI
        S.R14 = 0xfeffc000
        -- 0x00025da0 ADDI
        S.R14 = BitAnd((S.R14 + (-517)), 0xFFFFFFFF)
        -- 0x00025da4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00025da8 LW
        S.R13 = S.mem[(S.R8 + (68))] or 0
        -- 0x00025dac LUI
        S.R14 = 0x100000
        -- 0x00025db0 ADDI
        S.R14 = BitAnd((S.R14 + (1024)), 0xFFFFFFFF)
        -- 0x00025db4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00025db8 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00025dbc SW
        S.mem[(S.R8 + (104))] = S.R14
        -- 0x00025dc0 SW
        S.mem[(S.R8 + (68))] = S.R13
        -- 0x00025dc4 LW
        S.R14 = S.mem[(S.R8 + (132))] or 0
        -- 0x00025dc8 BEQ
        if S.R10 == S.R0 then S.pc = 0x25f30 else S.pc = 0x25dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x25d9c] = 12

EsoDoom.AotBlocks[0x25da8] = function(S)
        -- 0x00025da8 LW
        S.R13 = S.mem[(S.R8 + (68))] or 0
        -- 0x00025dac LUI
        S.R14 = 0x100000
        -- 0x00025db0 ADDI
        S.R14 = BitAnd((S.R14 + (1024)), 0xFFFFFFFF)
        -- 0x00025db4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00025db8 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00025dbc SW
        S.mem[(S.R8 + (104))] = S.R14
        -- 0x00025dc0 SW
        S.mem[(S.R8 + (68))] = S.R13
        -- 0x00025dc4 LW
        S.R14 = S.mem[(S.R8 + (132))] or 0
        -- 0x00025dc8 BEQ
        if S.R10 == S.R0 then S.pc = 0x25f30 else S.pc = 0x25dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x25da8] = 9

EsoDoom.AotBlocks[0x25dcc] = function(S)
        -- 0x00025dcc LW
        S.R13 = S.mem[(S.R10 + (132))] or 0
        -- 0x00025dd0 BEQ
        if S.R13 == S.R0 then S.pc = 0x25f08 else S.pc = 0x25dd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25dcc] = 2

EsoDoom.AotBlocks[0x25dd4] = function(S)
        -- 0x00025dd4 SLLI
        S.R12 = BitAnd((S.R15 * 512), 0xFFFFFFFF)
        -- 0x00025dd8 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25de8 else S.pc = 0x25ddc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25dd4] = 2

EsoDoom.AotBlocks[0x25ddc] = function(S)
        -- 0x00025ddc LW
        S.R12 = S.mem[(S.R13 + (212))] or 0
        -- 0x00025de0 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00025de4 SW
        S.mem[(S.R13 + (212))] = S.R12
        -- 0x00025de8 BEQ
        if S.R14 == S.R0 then S.pc = 0x25e64 else S.pc = 0x25dec end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ddc] = 4

EsoDoom.AotBlocks[0x25de8] = function(S)
        -- 0x00025de8 BEQ
        if S.R14 == S.R0 then S.pc = 0x25e64 else S.pc = 0x25dec end
        return
end
EsoDoom.AotBlockInsnCounts[0x25de8] = 1

EsoDoom.AotBlocks[0x25dec] = function(S)
        -- 0x00025dec LUI
        S.R11 = 0x498000
        -- 0x00025df0 ADDI
        S.R11 = BitAnd((S.R11 + (-172)), 0xFFFFFFFF)
        -- 0x00025df4 SUB
        S.R12 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00025df8 LUI
        S.R10 = 0x38e39000
        -- 0x00025dfc SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 5), 0xFFFFFFFF)
        -- 0x00025e00 ADDI
        S.R10 = BitAnd((S.R10 + (-455)), 0xFFFFFFFF)
        -- 0x00025e04 MUL
        do local a = S.R12; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00025e08 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00025e0c ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00025e10 LW
        S.R12 = S.mem[(S.R13 + (104))] or 0
        -- 0x00025e14 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00025e18 SW
        S.mem[(S.R13 + (104))] = S.R12
        -- 0x00025e1c LUI
        S.R13 = 0x100000
        -- 0x00025e20 ADDI
        S.R13 = BitAnd((S.R13 + (1024)), 0xFFFFFFFF)
        -- 0x00025e24 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x00025e28 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00025e2c SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00025e30 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025e34 SW
        S.mem[(S.R14 + (4))] = S.R15
        -- 0x00025e38 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00025e3c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00025e40 JAL
        S.R1 = 0x25e44
        S.pc = 0x2bea0
        return
end
EsoDoom.AotBlockInsnCounts[0x25dec] = 22

EsoDoom.AotBlocks[0x25e1c] = function(S)
        -- 0x00025e1c LUI
        S.R13 = 0x100000
        -- 0x00025e20 ADDI
        S.R13 = BitAnd((S.R13 + (1024)), 0xFFFFFFFF)
        -- 0x00025e24 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x00025e28 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00025e2c SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00025e30 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025e34 SW
        S.mem[(S.R14 + (4))] = S.R15
        -- 0x00025e38 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00025e3c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00025e40 JAL
        S.R1 = 0x25e44
        S.pc = 0x2bea0
        return
end
EsoDoom.AotBlockInsnCounts[0x25e1c] = 10

EsoDoom.AotBlocks[0x25e44] = function(S)
        -- 0x00025e44 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00025e48 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00025e4c LW
        S.R13 = S.mem[(S.R8 + (132))] or 0
        -- 0x00025e50 SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00025e54 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00025e58 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00025e5c ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00025e60 BEQ
        if S.R13 == S.R15 then S.pc = 0x25f98 else S.pc = 0x25e64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25e44] = 8

EsoDoom.AotBlocks[0x25e64] = function(S)
        -- 0x00025e64 LW
        S.R14 = S.mem[(S.R8 + (92))] or 0
        -- 0x00025e68 LW
        S.R13 = S.mem[(S.R8 + (108))] or 0
        -- 0x00025e6c LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x00025e70 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00025e74 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25e80 else S.pc = 0x25e78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25e64] = 5

EsoDoom.AotBlocks[0x25e78] = function(S)
        -- 0x00025e78 LW
        S.R11 = S.mem[(S.R14 + (52))] or 0
        -- 0x00025e7c BNE
        if S.R11 ~= S.R0 then S.pc = 0x25e84 else S.pc = 0x25e80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25e78] = 2

EsoDoom.AotBlocks[0x25e80] = function(S)
        -- 0x00025e80 LW
        S.R11 = S.mem[(S.R14 + (48))] or 0
        -- 0x00025e84 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00025e88 JAL
        S.R1 = 0x25e8c
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x25e80] = 3

EsoDoom.AotBlocks[0x25e84] = function(S)
        -- 0x00025e84 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00025e88 JAL
        S.R1 = 0x25e8c
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x25e84] = 2

EsoDoom.AotBlocks[0x25e8c] = function(S)
        -- 0x00025e8c JAL
        S.R1 = 0x25e90
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x25e8c] = 1

EsoDoom.AotBlocks[0x25e90] = function(S)
        -- 0x00025e90 LW
        S.R15 = S.mem[(S.R8 + (96))] or 0
        -- 0x00025e94 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00025e98 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00025e9c BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x25ea4 else S.pc = 0x25ea0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25e90] = 4

EsoDoom.AotBlocks[0x25ea0] = function(S)
        -- 0x00025ea0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025ea4 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x00025ea8 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00025eac ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00025eb0 BEQ
        if S.R14 == S.R15 then S.pc = 0x25ef8 else S.pc = 0x25eb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ea0] = 5

EsoDoom.AotBlocks[0x25ea4] = function(S)
        -- 0x00025ea4 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x00025ea8 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00025eac ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00025eb0 BEQ
        if S.R14 == S.R15 then S.pc = 0x25ef8 else S.pc = 0x25eb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ea4] = 4

EsoDoom.AotBlocks[0x25eb4] = function(S)
        -- 0x00025eb4 LW
        S.R15 = S.mem[(S.R8 + (88))] or 0
        -- 0x00025eb8 ADDI
        S.R14 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00025ebc BEQ
        if S.R15 == S.R14 then S.pc = 0x25fb4 else S.pc = 0x25ec0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25eb4] = 3

EsoDoom.AotBlocks[0x25ec0] = function(S)
        -- 0x00025ec0 BLTU
        if S.R14 < S.R15 then S.pc = 0x25fbc else S.pc = 0x25ec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ec0] = 1

EsoDoom.AotBlocks[0x25ec4] = function(S)
        -- 0x00025ec4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025ec8 BEQ
        if S.R15 == S.R14 then S.pc = 0x25fc4 else S.pc = 0x25ecc end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ec4] = 2

EsoDoom.AotBlocks[0x25ecc] = function(S)
        -- 0x00025ecc ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00025ed0 BNE
        if S.R15 ~= S.R14 then S.pc = 0x25ef8 else S.pc = 0x25ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ecc] = 2

EsoDoom.AotBlocks[0x25ed4] = function(S)
        -- 0x00025ed4 ADDI
        S.R13 = BitAnd((S.R0 + (77)), 0xFFFFFFFF)
        -- 0x00025ed8 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00025edc LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00025ee0 LUI
        S.R12 = 0x80000000
        -- 0x00025ee4 JAL
        S.R1 = 0x25ee8
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x25ed4] = 5

EsoDoom.AotBlocks[0x25ed8] = function(S)
        -- 0x00025ed8 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00025edc LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00025ee0 LUI
        S.R12 = 0x80000000
        -- 0x00025ee4 JAL
        S.R1 = 0x25ee8
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x25ed8] = 4

EsoDoom.AotBlocks[0x25ee8] = function(S)
        -- 0x00025ee8 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00025eec LUI
        S.R14 = 0x20000
        -- 0x00025ef0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00025ef4 SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x00025ef8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025efc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00025f00 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00025f04 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ee8] = 8

EsoDoom.AotBlocks[0x25ef8] = function(S)
        -- 0x00025ef8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025efc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00025f00 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00025f04 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ef8] = 4

EsoDoom.AotBlocks[0x25f08] = function(S)
        -- 0x00025f08 LW
        S.R13 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00025f0c BEQ
        if S.R13 == S.R0 then S.pc = 0x25fa8 else S.pc = 0x25f10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25f08] = 2

EsoDoom.AotBlocks[0x25f10] = function(S)
        -- 0x00025f10 BEQ
        if S.R14 == S.R0 then S.pc = 0x25e64 else S.pc = 0x25f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25f10] = 1

EsoDoom.AotBlocks[0x25f14] = function(S)
        -- 0x00025f14 LUI
        S.R11 = 0x498000
        -- 0x00025f18 ADDI
        S.R11 = BitAnd((S.R11 + (-172)), 0xFFFFFFFF)
        -- 0x00025f1c JAL
        S.pc = 0x25e1c
        return
end
EsoDoom.AotBlockInsnCounts[0x25f14] = 3

EsoDoom.AotBlocks[0x25f20] = function(S)
        -- 0x00025f20 LUI
        S.R14 = 0xfeffc000
        -- 0x00025f24 ADDI
        S.R14 = BitAnd((S.R14 + (-5)), 0xFFFFFFFF)
        -- 0x00025f28 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00025f2c JAL
        S.pc = 0x25da8
        return
end
EsoDoom.AotBlockInsnCounts[0x25f20] = 4

EsoDoom.AotBlocks[0x25f30] = function(S)
        -- 0x00025f30 LW
        S.R13 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00025f34 BNE
        if S.R13 ~= S.R0 then S.pc = 0x25f60 else S.pc = 0x25f38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25f30] = 2

EsoDoom.AotBlocks[0x25f38] = function(S)
        -- 0x00025f38 SLLI
        S.R13 = BitAnd((S.R15 * 512), 0xFFFFFFFF)
        -- 0x00025f3c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25f60 else S.pc = 0x25f40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25f38] = 2

EsoDoom.AotBlocks[0x25f40] = function(S)
        -- 0x00025f40 LUI
        S.R11 = 0x498000
        -- 0x00025f44 ADDI
        S.R11 = BitAnd((S.R11 + (-172)), 0xFFFFFFFF)
        -- 0x00025f48 LW
        S.R13 = S.mem[(S.R11 + (212))] or 0
        -- 0x00025f4c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00025f50 SW
        S.mem[(S.R11 + (212))] = S.R13
        -- 0x00025f54 BEQ
        if S.R14 == S.R0 then S.pc = 0x25e64 else S.pc = 0x25f58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25f40] = 6

EsoDoom.AotBlocks[0x25f58] = function(S)
        -- 0x00025f58 BEQ
        if S.R10 == S.R0 then S.pc = 0x25f6c else S.pc = 0x25f5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25f58] = 1

EsoDoom.AotBlocks[0x25f5c] = function(S)
        -- 0x00025f5c JAL
        S.pc = 0x25e1c
        return
end
EsoDoom.AotBlockInsnCounts[0x25f5c] = 1

EsoDoom.AotBlocks[0x25f60] = function(S)
        -- 0x00025f60 BEQ
        if S.R14 == S.R0 then S.pc = 0x25e64 else S.pc = 0x25f64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25f60] = 1

EsoDoom.AotBlocks[0x25f64] = function(S)
        -- 0x00025f64 LUI
        S.R11 = 0x498000
        -- 0x00025f68 ADDI
        S.R11 = BitAnd((S.R11 + (-172)), 0xFFFFFFFF)
        -- 0x00025f6c SUB
        S.R13 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00025f70 LUI
        S.R12 = 0x38e39000
        -- 0x00025f74 ADDI
        S.R12 = BitAnd((S.R12 + (-455)), 0xFFFFFFFF)
        -- 0x00025f78 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 5), 0xFFFFFFFF)
        -- 0x00025f7c MUL
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00025f80 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00025f84 ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00025f88 LW
        S.R12 = S.mem[(S.R13 + (104))] or 0
        -- 0x00025f8c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00025f90 SW
        S.mem[(S.R13 + (104))] = S.R12
        -- 0x00025f94 JAL
        S.pc = 0x25e1c
        return
end
EsoDoom.AotBlockInsnCounts[0x25f64] = 13

EsoDoom.AotBlocks[0x25f6c] = function(S)
        -- 0x00025f6c SUB
        S.R13 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00025f70 LUI
        S.R12 = 0x38e39000
        -- 0x00025f74 ADDI
        S.R12 = BitAnd((S.R12 + (-455)), 0xFFFFFFFF)
        -- 0x00025f78 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 5), 0xFFFFFFFF)
        -- 0x00025f7c MUL
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00025f80 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00025f84 ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00025f88 LW
        S.R12 = S.mem[(S.R13 + (104))] or 0
        -- 0x00025f8c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00025f90 SW
        S.mem[(S.R13 + (104))] = S.R12
        -- 0x00025f94 JAL
        S.pc = 0x25e1c
        return
end
EsoDoom.AotBlockInsnCounts[0x25f6c] = 11

EsoDoom.AotBlocks[0x25f98] = function(S)
        -- 0x00025f98 LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x00025f9c BEQ
        if S.R15 == S.R0 then S.pc = 0x25e64 else S.pc = 0x25fa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25f98] = 2

EsoDoom.AotBlocks[0x25fa0] = function(S)
        -- 0x00025fa0 JAL
        S.R1 = 0x25fa4
        S.pc = 0x109b4
        return
end
EsoDoom.AotBlockInsnCounts[0x25fa0] = 1

EsoDoom.AotBlocks[0x25fa4] = function(S)
        -- 0x00025fa4 JAL
        S.pc = 0x25e64
        return
end
EsoDoom.AotBlockInsnCounts[0x25fa4] = 1

EsoDoom.AotBlocks[0x25fa8] = function(S)
        -- 0x00025fa8 SLLI
        S.R13 = BitAnd((S.R15 * 512), 0xFFFFFFFF)
        -- 0x00025fac BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x25f40 else S.pc = 0x25fb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25fa8] = 2

EsoDoom.AotBlocks[0x25fb0] = function(S)
        -- 0x00025fb0 JAL
        S.pc = 0x25f10
        return
end
EsoDoom.AotBlockInsnCounts[0x25fb0] = 1

EsoDoom.AotBlocks[0x25fb4] = function(S)
        -- 0x00025fb4 ADDI
        S.R13 = BitAnd((S.R0 + (73)), 0xFFFFFFFF)
        -- 0x00025fb8 JAL
        S.pc = 0x25ed8
        return
end
EsoDoom.AotBlockInsnCounts[0x25fb4] = 2

EsoDoom.AotBlocks[0x25fbc] = function(S)
        -- 0x00025fbc ADDI
        S.R14 = BitAnd((S.R0 + (23)), 0xFFFFFFFF)
        -- 0x00025fc0 BNE
        if S.R15 ~= S.R14 then S.pc = 0x25ef8 else S.pc = 0x25fc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25fbc] = 2

EsoDoom.AotBlocks[0x25fc4] = function(S)
        -- 0x00025fc4 ADDI
        S.R13 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00025fc8 JAL
        S.pc = 0x25ed8
        return
end
EsoDoom.AotBlockInsnCounts[0x25fc4] = 2

EsoDoom.AotBlocks[0x25fcc] = function(S)
        -- 0x00025fcc LW
        S.R6 = S.mem[(S.R10 + (104))] or 0
        -- 0x00025fd0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x4)
        -- 0x00025fd4 BEQ
        if S.R15 == S.R0 then S.pc = 0x262d4 else S.pc = 0x25fd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25fcc] = 3

EsoDoom.AotBlocks[0x25fd8] = function(S)
        -- 0x00025fd8 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025fdc LW
        S.R13 = S.mem[(S.R10 + (108))] or 0
        -- 0x00025fe0 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x262d4 else S.pc = 0x25fe4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25fd8] = 3

EsoDoom.AotBlocks[0x25fe4] = function(S)
        -- 0x00025fe4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00025fe8 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00025fec SLLI
        S.R15 = BitAnd((S.R6 * 128), 0xFFFFFFFF)
        -- 0x00025ff0 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26000 else S.pc = 0x25ff4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25fe4] = 4

EsoDoom.AotBlocks[0x25ff4] = function(S)
        -- 0x00025ff4 SW
        S.mem[(S.R10 + (80))] = S.R0
        -- 0x00025ff8 SW
        S.mem[(S.R10 + (76))] = S.R0
        -- 0x00025ffc SW
        S.mem[(S.R10 + (72))] = S.R0
        -- 0x00026000 LW
        S.R16 = S.mem[(S.R10 + (132))] or 0
        -- 0x00026004 ADDI
        S.R17 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00026008 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002600c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026010 BEQ
        if S.R16 == S.R0 then S.pc = 0x26320 else S.pc = 0x26014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ff4] = 8

EsoDoom.AotBlocks[0x26000] = function(S)
        -- 0x00026000 LW
        S.R16 = S.mem[(S.R10 + (132))] or 0
        -- 0x00026004 ADDI
        S.R17 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00026008 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002600c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026010 BEQ
        if S.R16 == S.R0 then S.pc = 0x26320 else S.pc = 0x26014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26000] = 5

EsoDoom.AotBlocks[0x26014] = function(S)
        -- 0x00026014 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00026018 BEQ
        if S.R13 == S.R0 then S.pc = 0x262d8 else S.pc = 0x2601c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26014] = 2

EsoDoom.AotBlocks[0x2601c] = function(S)
        -- 0x0002601c BEQ
        if S.R28 == S.R0 then S.pc = 0x26184 else S.pc = 0x26020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2601c] = 1

EsoDoom.AotBlocks[0x26020] = function(S)
        -- 0x00026020 SLLI
        S.R13 = BitAnd((S.R6 * 524288), 0xFFFFFFFF)
        -- 0x00026024 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26184 else S.pc = 0x26028 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26020] = 2

EsoDoom.AotBlocks[0x26028] = function(S)
        -- 0x00026028 BEQ
        if S.R17 == S.R0 then S.pc = 0x26040 else S.pc = 0x2602c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26028] = 1

EsoDoom.AotBlocks[0x2602c] = function(S)
        -- 0x0002602c LW
        S.R13 = S.mem[(S.R17 + (132))] or 0
        -- 0x00026030 BEQ
        if S.R13 == S.R0 then S.pc = 0x26040 else S.pc = 0x26034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2602c] = 2

EsoDoom.AotBlocks[0x26034] = function(S)
        -- 0x00026034 LW
        S.R12 = S.mem[(S.R13 + (120))] or 0
        -- 0x00026038 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0002603c BEQ
        if S.R12 == S.R13 then S.pc = 0x26180 else S.pc = 0x26040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26034] = 3

EsoDoom.AotBlocks[0x26040] = function(S)
        -- 0x00026040 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00026044 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00026048 LW
        S.R11 = S.mem[(S.R28 + (16))] or 0
        -- 0x0002604c LW
        S.R10 = S.mem[(S.R28 + (12))] or 0
        -- 0x00026050 SW
        S.mem[(S.R2 + (20))] = S.R17
        -- 0x00026054 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x00026058 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0002605c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00026060 SW
        S.mem[(S.R2 + (24))] = S.R28
        -- 0x00026064 JAL
        S.R1 = 0x26068
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x26040] = 10

EsoDoom.AotBlocks[0x26068] = function(S)
        -- 0x00026068 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002606c LUI
        S.R12 = 0xc8000
        -- 0x00026070 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00026074 MUL
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00026078 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002607c LW
        S.R6 = S.mem[(S.R15 + (92))] or 0
        -- 0x00026080 ADDI
        S.R11 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00026084 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026088 LW
        S.R10 = S.mem[(S.R6 + (72))] or 0
        -- 0x0002608c LW
        S.R17 = S.mem[(S.R2 + (20))] or 0
        -- 0x00026090 DIV
        do local a = S.R12; local b = S.R10; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R12 = r end
        -- 0x00026094 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26100 else S.pc = 0x26098 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26068] = 12

EsoDoom.AotBlocks[0x26098] = function(S)
        -- 0x00026098 LW
        S.R11 = S.mem[(S.R15 + (108))] or 0
        -- 0x0002609c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26100 else S.pc = 0x260a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26098] = 2

EsoDoom.AotBlocks[0x260a0] = function(S)
        -- 0x000260a0 LW
        S.R28 = S.mem[(S.R2 + (24))] or 0
        -- 0x000260a4 LW
        S.R11 = S.mem[(S.R15 + (20))] or 0
        -- 0x000260a8 LUI
        S.R10 = 0x400000
        -- 0x000260ac LW
        S.R6 = S.mem[(S.R28 + (20))] or 0
        -- 0x000260b0 SUB
        S.R11 = BitAnd((S.R11 - S.R6), 0xFFFFFFFF)
        -- 0x000260b4 BGE
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26100 else S.pc = 0x260b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x260a0] = 6

EsoDoom.AotBlocks[0x260b8] = function(S)
        -- 0x000260b8 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000260bc SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x000260c0 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x000260c4 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x000260c8 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x000260cc SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000260d0 JAL
        S.R1 = 0x260d4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x260b8] = 7

EsoDoom.AotBlocks[0x260d4] = function(S)
        -- 0x000260d4 ANDI
        S.R11 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x000260d8 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000260dc LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x000260e0 LW
        S.R16 = S.mem[(S.R2 + (16))] or 0
        -- 0x000260e4 LW
        S.R14 = S.mem[(S.R2 + (20))] or 0
        -- 0x000260e8 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x000260ec LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000260f0 BEQ
        if S.R11 == S.R0 then S.pc = 0x26100 else S.pc = 0x260f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x260d4] = 8

EsoDoom.AotBlocks[0x260f4] = function(S)
        -- 0x000260f4 LUI
        S.R11 = 0x80000000
        -- 0x000260f8 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x000260fc ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00026100 LW
        S.R11 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00026104 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 19), 0xFFFFFFFF)
        -- 0x00026108 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0002610c ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00026110 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00026114 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00026118 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0002611c SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x00026120 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x00026124 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00026128 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0002612c SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00026130 JAL
        S.R1 = 0x26134
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x260f4] = 16

EsoDoom.AotBlocks[0x26100] = function(S)
        -- 0x00026100 LW
        S.R11 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00026104 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 19), 0xFFFFFFFF)
        -- 0x00026108 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0002610c ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00026110 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00026114 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00026118 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0002611c SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x00026120 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x00026124 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00026128 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0002612c SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00026130 JAL
        S.R1 = 0x26134
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x26100] = 13

EsoDoom.AotBlocks[0x26134] = function(S)
        -- 0x00026134 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00026138 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002613c LUI
        S.R11 = 0x6e000
        -- 0x00026140 LW
        S.R6 = S.mem[(S.R15 + (72))] or 0
        -- 0x00026144 ADDI
        S.R11 = BitAnd((S.R11 + (-1292)), 0xFFFFFFFF)
        -- 0x00026148 ADD
        S.R13 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x0002614c LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x00026150 ADD
        S.R13 = BitAnd((S.R6 + S.R10), 0xFFFFFFFF)
        -- 0x00026154 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00026158 SW
        S.mem[(S.R15 + (72))] = S.R13
        -- 0x0002615c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00026160 JAL
        S.R1 = 0x26164
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x26134] = 12

EsoDoom.AotBlocks[0x26164] = function(S)
        -- 0x00026164 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00026168 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002616c LW
        S.R14 = S.mem[(S.R2 + (20))] or 0
        -- 0x00026170 LW
        S.R13 = S.mem[(S.R15 + (76))] or 0
        -- 0x00026174 LW
        S.R16 = S.mem[(S.R2 + (16))] or 0
        -- 0x00026178 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0002617c SW
        S.mem[(S.R15 + (76))] = S.R13
        -- 0x00026180 BEQ
        if S.R16 == S.R0 then S.pc = 0x2622c else S.pc = 0x26184 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26164] = 8

EsoDoom.AotBlocks[0x26180] = function(S)
        -- 0x00026180 BEQ
        if S.R16 == S.R0 then S.pc = 0x2622c else S.pc = 0x26184 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26180] = 1

EsoDoom.AotBlocks[0x26184] = function(S)
        -- 0x00026184 LW
        S.R12 = S.mem[(S.R15 + (52))] or 0
        -- 0x00026188 ADDI
        S.R13 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x0002618c LW
        S.R12 = S.mem[(S.R12 + (0))] or 0
        -- 0x00026190 LH
        do local a = S.R12 + (14); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R12 = h end
        -- 0x00026194 BEQ
        if S.R12 == S.R13 then S.pc = 0x26330 else S.pc = 0x26198 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26184] = 5

EsoDoom.AotBlocks[0x26198] = function(S)
        -- 0x00026198 ADDI
        S.R13 = BitAnd((S.R0 + (999)), 0xFFFFFFFF)
        -- 0x0002619c BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x261b4 else S.pc = 0x261a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26198] = 2

EsoDoom.AotBlocks[0x261a0] = function(S)
        -- 0x000261a0 LW
        S.R13 = S.mem[(S.R16 + (204))] or 0
        -- 0x000261a4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x2)
        -- 0x000261a8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x262ec else S.pc = 0x261ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x261a0] = 3

EsoDoom.AotBlocks[0x261ac] = function(S)
        -- 0x000261ac LW
        S.R13 = S.mem[(S.R16 + (52))] or 0
        -- 0x000261b0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x262ec else S.pc = 0x261b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x261ac] = 2

EsoDoom.AotBlocks[0x261b4] = function(S)
        -- 0x000261b4 LW
        S.R13 = S.mem[(S.R16 + (48))] or 0
        -- 0x000261b8 BEQ
        if S.R13 == S.R0 then S.pc = 0x261e4 else S.pc = 0x261bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x261b4] = 2

EsoDoom.AotBlocks[0x261bc] = function(S)
        -- 0x000261bc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000261c0 BEQ
        if S.R13 == S.R12 then S.pc = 0x263c8 else S.pc = 0x261c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x261bc] = 2

EsoDoom.AotBlocks[0x261c4] = function(S)
        -- 0x000261c4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000261c8 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000261cc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x000261d0 LW
        S.R12 = S.mem[(S.R16 + (44))] or 0
        -- 0x000261d4 BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26354 else S.pc = 0x261d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x261c4] = 5

EsoDoom.AotBlocks[0x261d0] = function(S)
        -- 0x000261d0 LW
        S.R12 = S.mem[(S.R16 + (44))] or 0
        -- 0x000261d4 BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26354 else S.pc = 0x261d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x261d0] = 2

EsoDoom.AotBlocks[0x261d8] = function(S)
        -- 0x000261d8 SUB
        S.R12 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x000261dc SW
        S.mem[(S.R16 + (44))] = S.R12
        -- 0x000261e0 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x000261e4 LW
        S.R13 = S.mem[(S.R16 + (40))] or 0
        -- 0x000261e8 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x000261ec BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26300 else S.pc = 0x261f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x261d8] = 6

EsoDoom.AotBlocks[0x261dc] = function(S)
        -- 0x000261dc SW
        S.mem[(S.R16 + (44))] = S.R12
        -- 0x000261e0 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x000261e4 LW
        S.R13 = S.mem[(S.R16 + (40))] or 0
        -- 0x000261e8 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x000261ec BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26300 else S.pc = 0x261f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x261dc] = 5

EsoDoom.AotBlocks[0x261e4] = function(S)
        -- 0x000261e4 LW
        S.R13 = S.mem[(S.R16 + (40))] or 0
        -- 0x000261e8 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x000261ec BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26300 else S.pc = 0x261f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x261e4] = 3

EsoDoom.AotBlocks[0x261f0] = function(S)
        -- 0x000261f0 SW
        S.mem[(S.R16 + (40))] = S.R13
        -- 0x000261f4 LW
        S.R13 = S.mem[(S.R16 + (228))] or 0
        -- 0x000261f8 SW
        S.mem[(S.R16 + (236))] = S.R17
        -- 0x000261fc ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00026200 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00026204 BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x262f8 else S.pc = 0x26208 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x261f0] = 6

EsoDoom.AotBlocks[0x26204] = function(S)
        -- 0x00026204 BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x262f8 else S.pc = 0x26208 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26204] = 1

EsoDoom.AotBlocks[0x26208] = function(S)
        -- 0x00026208 SW
        S.mem[(S.R16 + (228))] = S.R13
        -- 0x0002620c LW
        S.R11 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00026210 LUI
        S.R12 = 0x498000
        -- 0x00026214 ADDI
        S.R12 = BitAnd((S.R12 + (-172)), 0xFFFFFFFF)
        -- 0x00026218 SLLI
        S.R13 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0002621c ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00026220 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00026224 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00026228 BEQ
        if S.R16 == S.R13 then S.pc = 0x26384 else S.pc = 0x2622c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26208] = 9

EsoDoom.AotBlocks[0x2622c] = function(S)
        -- 0x0002622c LW
        S.R13 = S.mem[(S.R15 + (108))] or 0
        -- 0x00026230 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00026234 SW
        S.mem[(S.R15 + (108))] = S.R13
        -- 0x00026238 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26340 else S.pc = 0x2623c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2622c] = 4

EsoDoom.AotBlocks[0x26230] = function(S)
        -- 0x00026230 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00026234 SW
        S.mem[(S.R15 + (108))] = S.R13
        -- 0x00026238 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26340 else S.pc = 0x2623c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26230] = 3

EsoDoom.AotBlocks[0x2623c] = function(S)
        -- 0x0002623c SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00026240 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00026244 JAL
        S.R1 = 0x26248
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2623c] = 3

EsoDoom.AotBlocks[0x26248] = function(S)
        -- 0x00026248 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002624c LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026250 LW
        S.R14 = S.mem[(S.R15 + (92))] or 0
        -- 0x00026254 LW
        S.R13 = S.mem[(S.R14 + (32))] or 0
        -- 0x00026258 BGE
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26268 else S.pc = 0x2625c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26248] = 5

EsoDoom.AotBlocks[0x2625c] = function(S)
        -- 0x0002625c LW
        S.R13 = S.mem[(S.R15 + (104))] or 0
        -- 0x00026260 SLLI
        S.R12 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x00026264 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26364 else S.pc = 0x26268 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2625c] = 3

EsoDoom.AotBlocks[0x26268] = function(S)
        -- 0x00026268 LW
        S.R14 = S.mem[(S.R15 + (128))] or 0
        -- 0x0002626c SW
        S.mem[(S.R15 + (124))] = S.R0
        -- 0x00026270 BNE
        if S.R14 ~= S.R0 then S.pc = 0x262e0 else S.pc = 0x26274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26268] = 3

EsoDoom.AotBlocks[0x26274] = function(S)
        -- 0x00026274 BEQ
        if S.R17 == S.R0 then S.pc = 0x262ec else S.pc = 0x26278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26274] = 1

EsoDoom.AotBlocks[0x26278] = function(S)
        -- 0x00026278 BEQ
        if S.R15 == S.R17 then S.pc = 0x262ec else S.pc = 0x2627c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26278] = 1

EsoDoom.AotBlocks[0x2627c] = function(S)
        -- 0x0002627c LW
        S.R13 = S.mem[(S.R17 + (88))] or 0
        -- 0x00026280 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00026284 BEQ
        if S.R13 == S.R14 then S.pc = 0x262ec else S.pc = 0x26288 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2627c] = 3

EsoDoom.AotBlocks[0x26288] = function(S)
        -- 0x00026288 LW
        S.R11 = S.mem[(S.R15 + (92))] or 0
        -- 0x0002628c LUI
        S.R13 = 0x488000
        -- 0x00026290 LW
        S.R10 = S.mem[(S.R15 + (100))] or 0
        -- 0x00026294 LW
        S.R12 = S.mem[(S.R11 + (4))] or 0
        -- 0x00026298 ADDI
        S.R13 = BitAnd((S.R13 + (-1456)), 0xFFFFFFFF)
        -- 0x0002629c ADDI
        S.R16 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x000262a0 SLLI
        S.R14 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x000262a4 SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x000262a8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000262ac SW
        S.mem[(S.R15 + (120))] = S.R17
        -- 0x000262b0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000262b4 SW
        S.mem[(S.R15 + (128))] = S.R16
        -- 0x000262b8 BNE
        if S.R10 ~= S.R14 then S.pc = 0x262ec else S.pc = 0x262bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x26288] = 13

EsoDoom.AotBlocks[0x262bc] = function(S)
        -- 0x000262bc LW
        S.R11 = S.mem[(S.R11 + (12))] or 0
        -- 0x000262c0 BEQ
        if S.R11 == S.R0 then S.pc = 0x262ec else S.pc = 0x262c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x262bc] = 2

EsoDoom.AotBlocks[0x262c4] = function(S)
        -- 0x000262c4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000262c8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000262cc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000262d0 JAL
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x262c4] = 4

EsoDoom.AotBlocks[0x262d4] = function(S)
        -- 0x000262d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x262d4] = 1

EsoDoom.AotBlocks[0x262d8] = function(S)
        -- 0x000262d8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x000262dc JAL
        S.pc = 0x2601c
        return
end
EsoDoom.AotBlockInsnCounts[0x262d8] = 2

EsoDoom.AotBlocks[0x262e0] = function(S)
        -- 0x000262e0 LW
        S.R13 = S.mem[(S.R15 + (88))] or 0
        -- 0x000262e4 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000262e8 BEQ
        if S.R13 == S.R14 then S.pc = 0x26274 else S.pc = 0x262ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x262e0] = 3

EsoDoom.AotBlocks[0x262ec] = function(S)
        -- 0x000262ec LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000262f0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000262f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x262ec] = 3

EsoDoom.AotBlocks[0x262f8] = function(S)
        -- 0x000262f8 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000262fc JAL
        S.pc = 0x26208
        return
end
EsoDoom.AotBlockInsnCounts[0x262f8] = 2

EsoDoom.AotBlocks[0x26300] = function(S)
        -- 0x00026300 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026304 SW
        S.mem[(S.R16 + (40))] = S.R13
        -- 0x00026308 LW
        S.R13 = S.mem[(S.R16 + (228))] or 0
        -- 0x0002630c SW
        S.mem[(S.R16 + (236))] = S.R17
        -- 0x00026310 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00026314 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00026318 BGE
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26208 else S.pc = 0x2631c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26300] = 7

EsoDoom.AotBlocks[0x2631c] = function(S)
        -- 0x0002631c JAL
        S.pc = 0x262f8
        return
end
EsoDoom.AotBlockInsnCounts[0x2631c] = 1

EsoDoom.AotBlocks[0x26320] = function(S)
        -- 0x00026320 BEQ
        if S.R11 == S.R0 then S.pc = 0x26230 else S.pc = 0x26324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26320] = 1

EsoDoom.AotBlocks[0x26324] = function(S)
        -- 0x00026324 SLLI
        S.R12 = BitAnd((S.R6 * 524288), 0xFFFFFFFF)
        -- 0x00026328 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26028 else S.pc = 0x2632c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26324] = 2

EsoDoom.AotBlocks[0x2632c] = function(S)
        -- 0x0002632c JAL
        S.pc = 0x26230
        return
end
EsoDoom.AotBlockInsnCounts[0x2632c] = 1

EsoDoom.AotBlocks[0x26330] = function(S)
        -- 0x00026330 LW
        S.R13 = S.mem[(S.R15 + (108))] or 0
        -- 0x00026334 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26198 else S.pc = 0x26338 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26330] = 2

EsoDoom.AotBlocks[0x26338] = function(S)
        -- 0x00026338 ADDI
        S.R14 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0002633c JAL
        S.pc = 0x26198
        return
end
EsoDoom.AotBlockInsnCounts[0x26338] = 2

EsoDoom.AotBlocks[0x26340] = function(S)
        -- 0x00026340 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00026344 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00026348 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0002634c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00026350 JAL
        S.pc = 0x25d7c
        return
end
EsoDoom.AotBlockInsnCounts[0x26340] = 5

EsoDoom.AotBlocks[0x26354] = function(S)
        -- 0x00026354 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00026358 SW
        S.mem[(S.R16 + (48))] = S.R0
        -- 0x0002635c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026360 JAL
        S.pc = 0x261dc
        return
end
EsoDoom.AotBlockInsnCounts[0x26354] = 4

EsoDoom.AotBlocks[0x26364] = function(S)
        -- 0x00026364 LW
        S.R11 = S.mem[(S.R14 + (28))] or 0
        -- 0x00026368 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x40), 0xFFFFFFFF)
        -- 0x0002636c SW
        S.mem[(S.R15 + (104))] = S.R13
        -- 0x00026370 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00026374 JAL
        S.R1 = 0x26378
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x26364] = 5

EsoDoom.AotBlocks[0x26378] = function(S)
        -- 0x00026378 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002637c LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026380 JAL
        S.pc = 0x26268
        return
end
EsoDoom.AotBlockInsnCounts[0x26378] = 3

EsoDoom.AotBlocks[0x26384] = function(S)
        -- 0x00026384 ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00026388 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0002638c BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26394 else S.pc = 0x26390 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26384] = 3

EsoDoom.AotBlocks[0x26390] = function(S)
        -- 0x00026390 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00026394 ADDI
        S.R12 = BitAnd((S.R12 + (20)), 0xFFFFFFFF)
        -- 0x00026398 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002639c ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000263a0 ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x000263a4 SW
        S.mem[(S.R2 + (16))] = S.R17
        -- 0x000263a8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000263ac SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000263b0 JAL
        S.R1 = 0x263b4
        S.pc = 0x1b904
        return
end
EsoDoom.AotBlockInsnCounts[0x26390] = 9

EsoDoom.AotBlocks[0x26394] = function(S)
        -- 0x00026394 ADDI
        S.R12 = BitAnd((S.R12 + (20)), 0xFFFFFFFF)
        -- 0x00026398 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002639c ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000263a0 ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x000263a4 SW
        S.mem[(S.R2 + (16))] = S.R17
        -- 0x000263a8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000263ac SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000263b0 JAL
        S.R1 = 0x263b4
        S.pc = 0x1b904
        return
end
EsoDoom.AotBlockInsnCounts[0x26394] = 8

EsoDoom.AotBlocks[0x263b4] = function(S)
        -- 0x000263b4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000263b8 LW
        S.R17 = S.mem[(S.R2 + (16))] or 0
        -- 0x000263bc LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x000263c0 LW
        S.R13 = S.mem[(S.R15 + (108))] or 0
        -- 0x000263c4 JAL
        S.pc = 0x26230
        return
end
EsoDoom.AotBlockInsnCounts[0x263b4] = 5

EsoDoom.AotBlocks[0x263c8] = function(S)
        -- 0x000263c8 LUI
        S.R13 = 0x55555000
        -- 0x000263cc ADDI
        S.R13 = BitAnd((S.R13 + (1366)), 0xFFFFFFFF)
        -- 0x000263d0 MULH
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R13 = math.floor(p / 0x100000000) end
        -- 0x000263d4 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000263d8 SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x000263dc JAL
        S.pc = 0x261d0
        return
end
EsoDoom.AotBlockInsnCounts[0x263c8] = 6

EsoDoom.AotBlocks[0x263e0] = function(S)
        -- 0x000263e0 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x000263e4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000263e8 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x000263ec BNE
        if S.R15 ~= S.R0 then S.pc = 0x2640c else S.pc = 0x263f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x263e0] = 4

EsoDoom.AotBlocks[0x263f0] = function(S)
        -- 0x000263f0 LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x000263f4 LW
        S.R14 = S.mem[(S.R10 + (20))] or 0
        -- 0x000263f8 LH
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
        -- 0x000263fc BEQ
        if S.R13 == S.R14 then S.pc = 0x26410 else S.pc = 0x26400 end
        return
end
EsoDoom.AotBlockInsnCounts[0x263f0] = 4

EsoDoom.AotBlocks[0x26400] = function(S)
        -- 0x00026400 LW
        S.R13 = S.mem[(S.R10 + (28))] or 0
        -- 0x00026404 SH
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
        -- 0x00026408 SW
        S.mem[(S.R10 + (16))] = S.R13
        -- 0x0002640c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26400] = 4

EsoDoom.AotBlocks[0x26404] = function(S)
        -- 0x00026404 SH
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
        -- 0x00026408 SW
        S.mem[(S.R10 + (16))] = S.R13
        -- 0x0002640c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26404] = 3

EsoDoom.AotBlocks[0x2640c] = function(S)
        -- 0x0002640c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2640c] = 1

EsoDoom.AotBlocks[0x26410] = function(S)
        -- 0x00026410 LW
        S.R13 = S.mem[(S.R10 + (24))] or 0
        -- 0x00026414 LW
        S.R14 = S.mem[(S.R10 + (32))] or 0
        -- 0x00026418 SH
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
        -- 0x0002641c SW
        S.mem[(S.R10 + (16))] = S.R14
        -- 0x00026420 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26410] = 5

EsoDoom.AotBlocks[0x26424] = function(S)
        -- 0x00026424 LW
        S.R15 = S.mem[(S.R10 + (24))] or 0
        -- 0x00026428 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002642c BEQ
        if S.R15 == S.R14 then S.pc = 0x26468 else S.pc = 0x26430 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26424] = 3

EsoDoom.AotBlocks[0x26430] = function(S)
        -- 0x00026430 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026434 BEQ
        if S.R15 == S.R13 then S.pc = 0x2643c else S.pc = 0x26438 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26430] = 2

EsoDoom.AotBlocks[0x26438] = function(S)
        -- 0x00026438 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26438] = 1

EsoDoom.AotBlocks[0x2643c] = function(S)
        -- 0x0002643c LW
        S.R13 = S.mem[(S.R10 + (12))] or 0
        -- 0x00026440 LW
        S.R11 = S.mem[(S.R10 + (20))] or 0
        -- 0x00026444 LH
        do local a = S.R13 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R12 = h end
        -- 0x00026448 ADDI
        S.R15 = BitAnd((S.R12 + (8)), 0xFFFFFFFF)
        -- 0x0002644c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00026450 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00026454 SH
        do local a = S.R13 + (12)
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
        -- 0x00026458 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26464 else S.pc = 0x2645c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2643c] = 8

EsoDoom.AotBlocks[0x2645c] = function(S)
        -- 0x0002645c SH
        do local a = S.R13 + (12)
          local v = S.R12; local m = a % 4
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
        -- 0x00026460 SW
        S.mem[(S.R10 + (24))] = S.R14
        -- 0x00026464 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2645c] = 3

EsoDoom.AotBlocks[0x26464] = function(S)
        -- 0x00026464 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26464] = 1

EsoDoom.AotBlocks[0x26468] = function(S)
        -- 0x00026468 LW
        S.R14 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002646c LW
        S.R12 = S.mem[(S.R10 + (16))] or 0
        -- 0x00026470 LH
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
          S.R13 = h end
        -- 0x00026474 ADDI
        S.R15 = BitAnd((S.R13 + (-8)), 0xFFFFFFFF)
        -- 0x00026478 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002647c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00026480 SH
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
        -- 0x00026484 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26464 else S.pc = 0x26488 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26468] = 8

EsoDoom.AotBlocks[0x26488] = function(S)
        -- 0x00026488 SH
        do local a = S.R14 + (12)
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
        -- 0x0002648c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026490 SW
        S.mem[(S.R10 + (24))] = S.R15
        -- 0x00026494 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26488] = 4

EsoDoom.AotBlocks[0x26498] = function(S)
        -- 0x00026498 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x0002649c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000264a0 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x000264a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x264ac else S.pc = 0x264a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26498] = 4

EsoDoom.AotBlocks[0x264a8] = function(S)
        -- 0x000264a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x264a8] = 1

EsoDoom.AotBlocks[0x264ac] = function(S)
        -- 0x000264ac ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000264b0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000264b4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000264b8 JAL
        S.R1 = 0x264bc
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x264ac] = 4

EsoDoom.AotBlocks[0x264bc] = function(S)
        -- 0x000264bc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000264c0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x000264c4 SLLI
        S.R10 = BitAnd((S.R10 * 16), 0xFFFFFFFF)
        -- 0x000264c8 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x000264cc LW
        S.R14 = S.mem[(S.R15 + (24))] or 0
        -- 0x000264d0 LH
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
          S.R13 = h end
        -- 0x000264d4 SUB
        S.R13 = BitAnd((S.R13 - S.R10), 0xFFFFFFFF)
        -- 0x000264d8 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x264e4 else S.pc = 0x264dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x264bc] = 8

EsoDoom.AotBlocks[0x264dc] = function(S)
        -- 0x000264dc LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x000264e0 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x000264e4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000264e8 SH
        do local a = S.R12 + (12)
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
        -- 0x000264ec ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000264f0 SW
        S.mem[(S.R15 + (16))] = S.R14
        -- 0x000264f4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000264f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x264dc] = 8

EsoDoom.AotBlocks[0x264e4] = function(S)
        -- 0x000264e4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000264e8 SH
        do local a = S.R12 + (12)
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
        -- 0x000264ec ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000264f0 SW
        S.mem[(S.R15 + (16))] = S.R14
        -- 0x000264f4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000264f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x264e4] = 6

EsoDoom.AotBlocks[0x264fc] = function(S)
        -- 0x000264fc LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x00026500 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00026504 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00026508 BNE
        if S.R15 ~= S.R0 then S.pc = 0x26580 else S.pc = 0x2650c end
        return
end
EsoDoom.AotBlockInsnCounts[0x264fc] = 4

EsoDoom.AotBlocks[0x2650c] = function(S)
        -- 0x0002650c LW
        S.R14 = S.mem[(S.R10 + (12))] or 0
        -- 0x00026510 LW
        S.R13 = S.mem[(S.R10 + (20))] or 0
        -- 0x00026514 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00026518 LH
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
          S.R12 = h end
        -- 0x0002651c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00026520 BEQ
        if S.R12 == S.R13 then S.pc = 0x26550 else S.pc = 0x26524 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2650c] = 6

EsoDoom.AotBlocks[0x26524] = function(S)
        -- 0x00026524 SH
        do local a = S.R14 + (12)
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
        -- 0x00026528 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0002652c JAL
        S.R1 = 0x26530
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x26524] = 3

EsoDoom.AotBlocks[0x26530] = function(S)
        -- 0x00026530 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026534 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026538 LW
        S.R14 = S.mem[(S.R15 + (28))] or 0
        -- 0x0002653c AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R14)
        -- 0x00026540 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00026544 SW
        S.mem[(S.R15 + (16))] = S.R10
        -- 0x00026548 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002654c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26530] = 8

EsoDoom.AotBlocks[0x26550] = function(S)
        -- 0x00026550 LW
        S.R13 = S.mem[(S.R10 + (24))] or 0
        -- 0x00026554 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00026558 SH
        do local a = S.R14 + (12)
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
        -- 0x0002655c JAL
        S.R1 = 0x26560
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x26550] = 4

EsoDoom.AotBlocks[0x26560] = function(S)
        -- 0x00026560 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026564 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026568 LW
        S.R14 = S.mem[(S.R15 + (32))] or 0
        -- 0x0002656c AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R14)
        -- 0x00026570 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00026574 SW
        S.mem[(S.R15 + (16))] = S.R10
        -- 0x00026578 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002657c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26560] = 8

EsoDoom.AotBlocks[0x26580] = function(S)
        -- 0x00026580 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26580] = 1

EsoDoom.AotBlocks[0x26584] = function(S)
        -- 0x00026584 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00026588 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002658c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00026590 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00026594 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026598 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002659c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000265a0 SH
        do local a = S.R10 + (14)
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
        -- 0x000265a4 ADDI
        S.R10 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x000265a8 JAL
        S.R1 = 0x265ac
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x26584] = 10

EsoDoom.AotBlocks[0x265ac] = function(S)
        -- 0x000265ac ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000265b0 JAL
        S.R1 = 0x265b4
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x265ac] = 2

EsoDoom.AotBlocks[0x265b4] = function(S)
        -- 0x000265b4 LH
        do local a = S.R9 + (12); local m = a % 4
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
        -- 0x000265b8 LUI
        S.R15 = 0x26000
        -- 0x000265bc ADDI
        S.R15 = BitAnd((S.R15 + (1176)), 0xFFFFFFFF)
        -- 0x000265c0 SW
        S.mem[(S.R8 + (12))] = S.R9
        -- 0x000265c4 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x000265c8 SW
        S.mem[(S.R8 + (20))] = S.R11
        -- 0x000265cc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000265d0 JAL
        S.R1 = 0x265d4
        S.pc = 0x35b6c
        return
end
EsoDoom.AotBlockInsnCounts[0x265b4] = 8

EsoDoom.AotBlocks[0x265d4] = function(S)
        -- 0x000265d4 ADDI
        S.R10 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x000265d8 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000265dc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000265e0 SW
        S.mem[(S.R8 + (24))] = S.R10
        -- 0x000265e4 SW
        S.mem[(S.R8 + (16))] = S.R15
        -- 0x000265e8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000265ec LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000265f0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000265f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x265d4] = 9

EsoDoom.AotBlocks[0x265f8] = function(S)
        -- 0x000265f8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000265fc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00026600 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00026604 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00026608 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002660c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026610 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00026614 SH
        do local a = S.R10 + (14)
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
        -- 0x00026618 ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0002661c JAL
        S.R1 = 0x26620
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x265f8] = 10

EsoDoom.AotBlocks[0x26620] = function(S)
        -- 0x00026620 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026624 JAL
        S.R1 = 0x26628
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x26620] = 2

EsoDoom.AotBlocks[0x26628] = function(S)
        -- 0x00026628 LH
        do local a = S.R9 + (12); local m = a % 4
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
        -- 0x0002662c LUI
        S.R15 = 0x26000
        -- 0x00026630 ADDI
        S.R15 = BitAnd((S.R15 + (1276)), 0xFFFFFFFF)
        -- 0x00026634 SW
        S.mem[(S.R8 + (12))] = S.R9
        -- 0x00026638 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x0002663c SW
        S.mem[(S.R8 + (20))] = S.R11
        -- 0x00026640 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00026644 JAL
        S.R1 = 0x26648
        S.pc = 0x35b6c
        return
end
EsoDoom.AotBlockInsnCounts[0x26628] = 8

EsoDoom.AotBlocks[0x26648] = function(S)
        -- 0x00026648 ADDI
        S.R15 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0002664c SW
        S.mem[(S.R8 + (28))] = S.R15
        -- 0x00026650 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00026654 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00026658 SW
        S.mem[(S.R8 + (24))] = S.R10
        -- 0x0002665c JAL
        S.R1 = 0x26660
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x26648] = 6

EsoDoom.AotBlocks[0x26660] = function(S)
        -- 0x00026660 LW
        S.R15 = S.mem[(S.R8 + (28))] or 0
        -- 0x00026664 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026668 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002666c AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00026670 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00026674 SW
        S.mem[(S.R8 + (16))] = S.R10
        -- 0x00026678 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002667c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00026680 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26660] = 9

EsoDoom.AotBlocks[0x26684] = function(S)
        -- 0x00026684 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00026688 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002668c SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00026690 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026694 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00026698 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002669c ADDI
        S.R19 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000266a0 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000266a4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000266a8 ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x000266ac SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000266b0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000266b4 JAL
        S.R1 = 0x266b8
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x26684] = 13

EsoDoom.AotBlocks[0x266b8] = function(S)
        -- 0x000266b8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000266bc JAL
        S.R1 = 0x266c0
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x266b8] = 2

EsoDoom.AotBlocks[0x266c0] = function(S)
        -- 0x000266c0 LH
        do local a = S.R9 + (12); local m = a % 4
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
        -- 0x000266c4 LUI
        S.R15 = 0x26000
        -- 0x000266c8 ADDI
        S.R15 = BitAnd((S.R15 + (992)), 0xFFFFFFFF)
        -- 0x000266cc ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000266d0 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x000266d4 SW
        S.mem[(S.R8 + (28))] = S.R18
        -- 0x000266d8 SW
        S.mem[(S.R8 + (12))] = S.R9
        -- 0x000266dc SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x000266e0 SW
        S.mem[(S.R8 + (24))] = S.R11
        -- 0x000266e4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000266e8 JAL
        S.R1 = 0x266ec
        S.pc = 0x35b6c
        return
end
EsoDoom.AotBlockInsnCounts[0x266c0] = 11

EsoDoom.AotBlocks[0x266ec] = function(S)
        -- 0x000266ec LW
        S.R15 = S.mem[(S.R8 + (24))] or 0
        -- 0x000266f0 BNE
        if S.R10 ~= S.R15 then S.pc = 0x266f8 else S.pc = 0x266f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x266ec] = 2

EsoDoom.AotBlocks[0x266f4] = function(S)
        -- 0x000266f4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000266f8 SW
        S.mem[(S.R8 + (20))] = S.R10
        -- 0x000266fc SH
        do local a = S.R9 + (14)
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
        -- 0x00026700 BEQ
        if S.R19 == S.R0 then S.pc = 0x26728 else S.pc = 0x26704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x266f4] = 4

EsoDoom.AotBlocks[0x266f8] = function(S)
        -- 0x000266f8 SW
        S.mem[(S.R8 + (20))] = S.R10
        -- 0x000266fc SH
        do local a = S.R9 + (14)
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
        -- 0x00026700 BEQ
        if S.R19 == S.R0 then S.pc = 0x26728 else S.pc = 0x26704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x266f8] = 3

EsoDoom.AotBlocks[0x26704] = function(S)
        -- 0x00026704 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026708 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002670c SW
        S.mem[(S.R8 + (16))] = S.R10
        -- 0x00026710 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00026714 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00026718 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002671c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026720 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026724 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26704] = 9

EsoDoom.AotBlocks[0x26728] = function(S)
        -- 0x00026728 JAL
        S.R1 = 0x2672c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x26728] = 1

EsoDoom.AotBlocks[0x2672c] = function(S)
        -- 0x0002672c ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7)
        -- 0x00026730 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00026734 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026738 SW
        S.mem[(S.R8 + (16))] = S.R10
        -- 0x0002673c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00026740 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00026744 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00026748 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002674c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026750 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2672c] = 10

EsoDoom.AotBlocks[0x26754] = function(S)
        -- 0x00026754 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00026758 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0002675c LUI
        S.R22 = 0x26000
        -- 0x00026760 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00026764 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00026768 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002676c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00026770 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00026774 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00026778 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002677c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00026780 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026784 ADDI
        S.R22 = BitAnd((S.R22 + (992)), 0xFFFFFFFF)
        -- 0x00026788 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002678c ADDI
        S.R20 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00026790 ADDI
        S.R23 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00026794 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00026798 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002679c JAL
        S.R1 = 0x267a0
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x26754] = 19

EsoDoom.AotBlocks[0x26794] = function(S)
        -- 0x00026794 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00026798 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002679c JAL
        S.R1 = 0x267a0
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x26794] = 3

EsoDoom.AotBlocks[0x267a0] = function(S)
        -- 0x000267a0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000267a4 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26830 else S.pc = 0x267a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x267a0] = 2

EsoDoom.AotBlocks[0x267a8] = function(S)
        -- 0x000267a8 MUL
        do local a = S.R8; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000267ac LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000267b0 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000267b4 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x000267b8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x26794 else S.pc = 0x267bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x267a8] = 5

EsoDoom.AotBlocks[0x267bc] = function(S)
        -- 0x000267bc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000267c0 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000267c4 ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x000267c8 JAL
        S.R1 = 0x267cc
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x267bc] = 4

EsoDoom.AotBlocks[0x267cc] = function(S)
        -- 0x000267cc ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000267d0 JAL
        S.R1 = 0x267d4
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x267cc] = 2

EsoDoom.AotBlocks[0x267d4] = function(S)
        -- 0x000267d4 LH
        do local a = S.R9 + (12); local m = a % 4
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
        -- 0x000267d8 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000267dc SW
        S.mem[(S.R18 + (32))] = S.R15
        -- 0x000267e0 SW
        S.mem[(S.R18 + (12))] = S.R9
        -- 0x000267e4 SW
        S.mem[(S.R18 + (28))] = S.R23
        -- 0x000267e8 SW
        S.mem[(S.R18 + (8))] = S.R22
        -- 0x000267ec SW
        S.mem[(S.R18 + (24))] = S.R11
        -- 0x000267f0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000267f4 JAL
        S.R1 = 0x267f8
        S.pc = 0x35b6c
        return
end
EsoDoom.AotBlockInsnCounts[0x267d4] = 9

EsoDoom.AotBlocks[0x267f8] = function(S)
        -- 0x000267f8 LW
        S.R15 = S.mem[(S.R18 + (24))] or 0
        -- 0x000267fc BNE
        if S.R10 ~= S.R15 then S.pc = 0x26804 else S.pc = 0x26800 end
        return
end
EsoDoom.AotBlockInsnCounts[0x267f8] = 2

EsoDoom.AotBlocks[0x26800] = function(S)
        -- 0x00026800 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026804 SW
        S.mem[(S.R18 + (20))] = S.R10
        -- 0x00026808 SH
        do local a = S.R9 + (14)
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
        -- 0x0002680c JAL
        S.R1 = 0x26810
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x26800] = 4

EsoDoom.AotBlocks[0x26804] = function(S)
        -- 0x00026804 SW
        S.mem[(S.R18 + (20))] = S.R10
        -- 0x00026808 SH
        do local a = S.R9 + (14)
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
        -- 0x0002680c JAL
        S.R1 = 0x26810
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x26804] = 3

EsoDoom.AotBlocks[0x26808] = function(S)
        -- 0x00026808 SH
        do local a = S.R9 + (14)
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
        -- 0x0002680c JAL
        S.R1 = 0x26810
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x26808] = 2

EsoDoom.AotBlocks[0x26810] = function(S)
        -- 0x00026810 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7)
        -- 0x00026814 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00026818 SW
        S.mem[(S.R18 + (16))] = S.R10
        -- 0x0002681c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00026820 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00026824 JAL
        S.R1 = 0x26828
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x26810] = 6

EsoDoom.AotBlocks[0x26828] = function(S)
        -- 0x00026828 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002682c BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x267a8 else S.pc = 0x26830 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26828] = 2

EsoDoom.AotBlocks[0x26830] = function(S)
        -- 0x00026830 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00026834 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00026838 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002683c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00026840 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026844 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00026848 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002684c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00026850 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026854 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00026858 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26830] = 11

EsoDoom.AotBlocks[0x2685c] = function(S)
        -- 0x0002685c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00026860 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00026864 LW
        S.R13 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00026868 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002686c BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26920 else S.pc = 0x26870 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2685c] = 5

EsoDoom.AotBlocks[0x26870] = function(S)
        -- 0x00026870 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00026874 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00026878 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0002687c LW
        S.R8 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00026880 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00026884 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00026888 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002688c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026890 JAL
        S.pc = 0x268a0
        return
end
EsoDoom.AotBlockInsnCounts[0x26870] = 9

EsoDoom.AotBlocks[0x26894] = function(S)
        -- 0x00026894 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00026898 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x0002689c BGE
        do local a = S.R18; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2690c else S.pc = 0x268a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26894] = 3

EsoDoom.AotBlocks[0x268a0] = function(S)
        -- 0x000268a0 LH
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
          S.R14 = h end
        -- 0x000268a4 LH
        do local a = S.R20 + (20); local m = a % 4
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
        -- 0x000268a8 BNE
        if S.R14 ~= S.R15 then S.pc = 0x26894 else S.pc = 0x268ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x268a0] = 3

EsoDoom.AotBlocks[0x268ac] = function(S)
        -- 0x000268ac LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x000268b0 LH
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
          S.R19 = h end
        -- 0x000268b4 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x268fc else S.pc = 0x268b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x268ac] = 3

EsoDoom.AotBlocks[0x268b8] = function(S)
        -- 0x000268b8 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000268bc LW
        S.R15 = S.mem[(S.R8 + (84))] or 0
        -- 0x000268c0 SLLI
        S.R14 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x000268c4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000268c8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000268cc LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x000268d0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000268d4 JAL
        S.R1 = 0x268d8
        S.pc = 0x3582c
        return
end
EsoDoom.AotBlockInsnCounts[0x268b8] = 8

EsoDoom.AotBlocks[0x268bc] = function(S)
        -- 0x000268bc LW
        S.R15 = S.mem[(S.R8 + (84))] or 0
        -- 0x000268c0 SLLI
        S.R14 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x000268c4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000268c8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000268cc LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x000268d0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000268d4 JAL
        S.R1 = 0x268d8
        S.pc = 0x3582c
        return
end
EsoDoom.AotBlockInsnCounts[0x268bc] = 7

EsoDoom.AotBlocks[0x268d8] = function(S)
        -- 0x000268d8 BEQ
        if S.R10 == S.R0 then S.pc = 0x268e8 else S.pc = 0x268dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x268d8] = 1

EsoDoom.AotBlocks[0x268dc] = function(S)
        -- 0x000268dc LH
        do local a = S.R10 + (12); local m = a % 4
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
        -- 0x000268e0 BGE
        do local a = S.R15; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x268e8 else S.pc = 0x268e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x268dc] = 2

EsoDoom.AotBlocks[0x268e4] = function(S)
        -- 0x000268e4 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000268e8 LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x000268ec BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x268bc else S.pc = 0x268f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x268e4] = 3

EsoDoom.AotBlocks[0x268e8] = function(S)
        -- 0x000268e8 LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x000268ec BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x268bc else S.pc = 0x268f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x268e8] = 2

EsoDoom.AotBlocks[0x268f0] = function(S)
        -- 0x000268f0 LW
        S.R13 = S.mem[(S.R3 + (-188))] or 0
        -- 0x000268f4 SLLI
        S.R19 = BitAnd((S.R19 * 65536), 0xFFFFFFFF)
        -- 0x000268f8 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x000268fc SH
        do local a = S.R8 + (12)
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
        -- 0x00026900 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00026904 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00026908 BLT
        do local a = S.R18; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x268a0 else S.pc = 0x2690c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x268f0] = 7

EsoDoom.AotBlocks[0x268fc] = function(S)
        -- 0x000268fc SH
        do local a = S.R8 + (12)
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
        -- 0x00026900 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00026904 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00026908 BLT
        do local a = S.R18; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x268a0 else S.pc = 0x2690c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x268fc] = 4

EsoDoom.AotBlocks[0x2690c] = function(S)
        -- 0x0002690c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00026910 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00026914 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00026918 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002691c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00026920 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026924 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00026928 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002692c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2690c] = 9

EsoDoom.AotBlocks[0x26920] = function(S)
        -- 0x00026920 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026924 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00026928 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002692c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26920] = 4

EsoDoom.AotBlocks[0x26930] = function(S)
        -- 0x00026930 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00026934 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00026938 LW
        S.R13 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0002693c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00026940 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x269a8 else S.pc = 0x26944 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26930] = 5

EsoDoom.AotBlocks[0x26944] = function(S)
        -- 0x00026944 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00026948 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002694c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00026950 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00026954 LW
        S.R8 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00026958 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002695c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026960 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026964 JAL
        S.pc = 0x26974
        return
end
EsoDoom.AotBlockInsnCounts[0x26944] = 9

EsoDoom.AotBlocks[0x26968] = function(S)
        -- 0x00026968 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0002696c ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00026970 BGE
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26998 else S.pc = 0x26974 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26968] = 3

EsoDoom.AotBlocks[0x26974] = function(S)
        -- 0x00026974 LH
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
          S.R14 = h end
        -- 0x00026978 LH
        do local a = S.R21 + (20); local m = a % 4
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
        -- 0x0002697c BNE
        if S.R14 ~= S.R15 then S.pc = 0x26968 else S.pc = 0x26980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26974] = 3

EsoDoom.AotBlocks[0x26980] = function(S)
        -- 0x00026980 BEQ
        if S.R19 == S.R0 then S.pc = 0x269b8 else S.pc = 0x26984 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26980] = 1

EsoDoom.AotBlocks[0x26984] = function(S)
        -- 0x00026984 ADDI
        S.R15 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00026988 SH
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
        -- 0x0002698c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00026990 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00026994 BLT
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26974 else S.pc = 0x26998 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26984] = 5

EsoDoom.AotBlocks[0x2698c] = function(S)
        -- 0x0002698c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00026990 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00026994 BLT
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26974 else S.pc = 0x26998 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2698c] = 3

EsoDoom.AotBlocks[0x26998] = function(S)
        -- 0x00026998 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002699c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000269a0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000269a4 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x000269a8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000269ac LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x000269b0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000269b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26998] = 8

EsoDoom.AotBlocks[0x269a8] = function(S)
        -- 0x000269a8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000269ac LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x000269b0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000269b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x269a8] = 4

EsoDoom.AotBlocks[0x269b8] = function(S)
        -- 0x000269b8 LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x000269bc BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26a10 else S.pc = 0x269c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x269b8] = 2

EsoDoom.AotBlocks[0x269c0] = function(S)
        -- 0x000269c0 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x000269c4 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000269c8 LW
        S.R15 = S.mem[(S.R8 + (84))] or 0
        -- 0x000269cc SLLI
        S.R14 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x000269d0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000269d4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000269d8 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x000269dc ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x000269e0 JAL
        S.R1 = 0x269e4
        S.pc = 0x3582c
        return
end
EsoDoom.AotBlockInsnCounts[0x269c0] = 9

EsoDoom.AotBlocks[0x269c8] = function(S)
        -- 0x000269c8 LW
        S.R15 = S.mem[(S.R8 + (84))] or 0
        -- 0x000269cc SLLI
        S.R14 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x000269d0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000269d4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000269d8 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x000269dc ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x000269e0 JAL
        S.R1 = 0x269e4
        S.pc = 0x3582c
        return
end
EsoDoom.AotBlockInsnCounts[0x269c8] = 7

EsoDoom.AotBlocks[0x269e4] = function(S)
        -- 0x000269e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x269f4 else S.pc = 0x269e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x269e4] = 1

EsoDoom.AotBlocks[0x269e8] = function(S)
        -- 0x000269e8 LH
        do local a = S.R10 + (12); local m = a % 4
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
        -- 0x000269ec BGE
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x269f4 else S.pc = 0x269f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x269e8] = 2

EsoDoom.AotBlocks[0x269f0] = function(S)
        -- 0x000269f0 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000269f4 LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x000269f8 BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x269c8 else S.pc = 0x269fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x269f0] = 3

EsoDoom.AotBlocks[0x269f4] = function(S)
        -- 0x000269f4 LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x000269f8 BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x269c8 else S.pc = 0x269fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x269f4] = 2

EsoDoom.AotBlocks[0x269fc] = function(S)
        -- 0x000269fc ADDI
        S.R15 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00026a00 LW
        S.R13 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00026a04 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00026a08 SH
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
        -- 0x00026a0c JAL
        S.pc = 0x2698c
        return
end
EsoDoom.AotBlockInsnCounts[0x269fc] = 5

EsoDoom.AotBlocks[0x26a10] = function(S)
        -- 0x00026a10 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026a14 SH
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
        -- 0x00026a18 JAL
        S.pc = 0x2698c
        return
end
EsoDoom.AotBlockInsnCounts[0x26a10] = 3

EsoDoom.AotBlocks[0x26a1c] = function(S)
        -- 0x00026a1c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00026a20 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00026a24 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026a28 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026a2c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00026a30 ADDI
        S.R10 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x00026a34 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00026a38 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00026a3c JAL
        S.R1 = 0x26a40
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x26a1c] = 9

EsoDoom.AotBlocks[0x26a40] = function(S)
        -- 0x00026a40 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026a44 JAL
        S.R1 = 0x26a48
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x26a40] = 2

EsoDoom.AotBlocks[0x26a48] = function(S)
        -- 0x00026a48 LH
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
          S.R11 = h end
        -- 0x00026a4c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00026a50 SW
        S.mem[(S.R9 + (12))] = S.R8
        -- 0x00026a54 JAL
        S.R1 = 0x26a58
        S.pc = 0x35b6c
        return
end
EsoDoom.AotBlockInsnCounts[0x26a48] = 4

EsoDoom.AotBlocks[0x26a58] = function(S)
        -- 0x00026a58 LH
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
        -- 0x00026a5c LUI
        S.R15 = 0x26000
        -- 0x00026a60 ADDI
        S.R15 = BitAnd((S.R15 + (1060)), 0xFFFFFFFF)
        -- 0x00026a64 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00026a68 SW
        S.mem[(S.R9 + (16))] = S.R10
        -- 0x00026a6c SW
        S.mem[(S.R9 + (20))] = S.R13
        -- 0x00026a70 SW
        S.mem[(S.R9 + (8))] = S.R15
        -- 0x00026a74 SW
        S.mem[(S.R9 + (24))] = S.R14
        -- 0x00026a78 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026a7c SH
        do local a = S.R8 + (14)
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
        -- 0x00026a80 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00026a84 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00026a88 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00026a8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26a58] = 14

EsoDoom.AotBlocks[0x26a90] = function(S)
        -- 0x00026a90 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00026a94 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00026a98 BEQ
        if S.R15 == S.R0 then S.pc = 0x26b10 else S.pc = 0x26a9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26a90] = 3

EsoDoom.AotBlocks[0x26a9c] = function(S)
        -- 0x00026a9c LW
        S.R12 = S.mem[(S.R3 + (-328))] or 0
        -- 0x00026aa0 LW
        S.R11 = S.mem[(S.R3 + (-336))] or 0
        -- 0x00026aa4 LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x00026aa8 LW
        S.R13 = S.mem[(S.R12 + (64))] or 0
        -- 0x00026aac LW
        S.R14 = S.mem[(S.R10 + (64))] or 0
        -- 0x00026ab0 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00026ab4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00026ab8 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26b08 else S.pc = 0x26abc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26a9c] = 8

EsoDoom.AotBlocks[0x26abc] = function(S)
        -- 0x00026abc BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26b10 else S.pc = 0x26ac0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26abc] = 1

EsoDoom.AotBlocks[0x26ac0] = function(S)
        -- 0x00026ac0 LW
        S.R13 = S.mem[(S.R3 + (-340))] or 0
        -- 0x00026ac4 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x00026ac8 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00026acc BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26b18 else S.pc = 0x26ad0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ac0] = 4

EsoDoom.AotBlocks[0x26ad0] = function(S)
        -- 0x00026ad0 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26b10 else S.pc = 0x26ad4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ad0] = 1

EsoDoom.AotBlocks[0x26ad4] = function(S)
        -- 0x00026ad4 BEQ
        if S.R12 == S.R10 then S.pc = 0x26b10 else S.pc = 0x26ad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ad4] = 1

EsoDoom.AotBlocks[0x26ad8] = function(S)
        -- 0x00026ad8 LW
        S.R15 = S.mem[(S.R12 + (132))] or 0
        -- 0x00026adc BEQ
        if S.R15 == S.R0 then S.pc = 0x26b20 else S.pc = 0x26ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ad8] = 2

EsoDoom.AotBlocks[0x26ae0] = function(S)
        -- 0x00026ae0 LUI
        S.R13 = 0x2000
        -- 0x00026ae4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00026ae8 ADDI
        S.R13 = BitAnd((S.R13 + (1808)), 0xFFFFFFFF)
        -- 0x00026aec ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00026af0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00026af4 JAL
        S.R1 = 0x26af8
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x26ae0] = 6

EsoDoom.AotBlocks[0x26af8] = function(S)
        -- 0x00026af8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026afc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026b00 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00026b04 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26af8] = 4

EsoDoom.AotBlocks[0x26b08] = function(S)
        -- 0x00026b08 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00026b0c BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26ac0 else S.pc = 0x26b10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26b08] = 2

EsoDoom.AotBlocks[0x26b10] = function(S)
        -- 0x00026b10 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026b14 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26b10] = 2

EsoDoom.AotBlocks[0x26b18] = function(S)
        -- 0x00026b18 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00026b1c JAL
        S.pc = 0x26ad0
        return
end
EsoDoom.AotBlockInsnCounts[0x26b18] = 2

EsoDoom.AotBlocks[0x26b20] = function(S)
        -- 0x00026b20 LW
        S.R14 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00026b24 ADDI
        S.R15 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00026b28 BEQ
        if S.R14 == S.R15 then S.pc = 0x26ae0 else S.pc = 0x26b2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26b20] = 3

EsoDoom.AotBlocks[0x26b2c] = function(S)
        -- 0x00026b2c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026b30 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26b2c] = 2

EsoDoom.AotBlocks[0x26b34] = function(S)
        -- 0x00026b34 LUI
        S.R15 = 0x499000
        -- 0x00026b38 ADDI
        S.R15 = BitAnd((S.R15 + (-604)), 0xFFFFFFFF)
        -- 0x00026b3c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00026b40 LW
        S.R14 = S.mem[(S.R10 + (36))] or 0
        -- 0x00026b44 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26b6c else S.pc = 0x26b48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26b34] = 5

EsoDoom.AotBlocks[0x26b48] = function(S)
        -- 0x00026b48 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x00026b4c LW
        S.R14 = S.mem[(S.R10 + (40))] or 0
        -- 0x00026b50 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26b6c else S.pc = 0x26b54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26b48] = 3

EsoDoom.AotBlocks[0x26b54] = function(S)
        -- 0x00026b54 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00026b58 LW
        S.R14 = S.mem[(S.R10 + (32))] or 0
        -- 0x00026b5c BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26b6c else S.pc = 0x26b60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26b54] = 3

EsoDoom.AotBlocks[0x26b60] = function(S)
        -- 0x00026b60 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x00026b64 LW
        S.R14 = S.mem[(S.R10 + (28))] or 0
        -- 0x00026b68 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26b74 else S.pc = 0x26b6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26b60] = 3

EsoDoom.AotBlocks[0x26b6c] = function(S)
        -- 0x00026b6c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026b70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26b6c] = 2

EsoDoom.AotBlocks[0x26b74] = function(S)
        -- 0x00026b74 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00026b78 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026b7c SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00026b80 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00026b84 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00026b88 JAL
        S.R1 = 0x26b8c
        S.pc = 0x2860c
        return
end
EsoDoom.AotBlockInsnCounts[0x26b74] = 6

EsoDoom.AotBlocks[0x26b8c] = function(S)
        -- 0x00026b8c ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00026b90 BEQ
        if S.R10 == S.R13 then S.pc = 0x26ba4 else S.pc = 0x26b94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26b8c] = 2

EsoDoom.AotBlocks[0x26b94] = function(S)
        -- 0x00026b94 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026b98 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026b9c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026ba0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26b94] = 4

EsoDoom.AotBlocks[0x26b98] = function(S)
        -- 0x00026b98 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026b9c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026ba0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26b98] = 3

EsoDoom.AotBlocks[0x26ba4] = function(S)
        -- 0x00026ba4 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026ba8 LW
        S.R13 = S.mem[(S.R14 + (52))] or 0
        -- 0x00026bac BEQ
        if S.R13 == S.R0 then S.pc = 0x26ca4 else S.pc = 0x26bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ba4] = 3

EsoDoom.AotBlocks[0x26bb0] = function(S)
        -- 0x00026bb0 LW
        S.R13 = S.mem[(S.R3 + (-328))] or 0
        -- 0x00026bb4 LW
        S.R12 = S.mem[(S.R13 + (104))] or 0
        -- 0x00026bb8 SLLI
        S.R11 = BitAnd((S.R12 * 32768), 0xFFFFFFFF)
        -- 0x00026bbc BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26bd4 else S.pc = 0x26bc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26bb0] = 4

EsoDoom.AotBlocks[0x26bc0] = function(S)
        -- 0x00026bc0 LH
        do local a = S.R14 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R12 = h end
        -- 0x00026bc4 ANDI
        S.R11 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00026bc8 BNE
        if S.R11 ~= S.R0 then S.pc = 0x26ca4 else S.pc = 0x26bcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x26bc0] = 3

EsoDoom.AotBlocks[0x26bcc] = function(S)
        -- 0x00026bcc LW
        S.R13 = S.mem[(S.R13 + (132))] or 0
        -- 0x00026bd0 BEQ
        if S.R13 == S.R0 then S.pc = 0x26c9c else S.pc = 0x26bd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26bcc] = 2

EsoDoom.AotBlocks[0x26bd4] = function(S)
        -- 0x00026bd4 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00026bd8 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00026bdc JAL
        S.R1 = 0x26be0
        S.pc = 0x2894c
        return
end
EsoDoom.AotBlockInsnCounts[0x26bd4] = 3

EsoDoom.AotBlocks[0x26be0] = function(S)
        -- 0x00026be0 LW
        S.R12 = S.mem[(S.R3 + (-304))] or 0
        -- 0x00026be4 LW
        S.R11 = S.mem[(S.R3 + (-352))] or 0
        -- 0x00026be8 LUI
        S.R15 = 0x499000
        -- 0x00026bec LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026bf0 ADDI
        S.R15 = BitAnd((S.R15 + (-604)), 0xFFFFFFFF)
        -- 0x00026bf4 BGE
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26c00 else S.pc = 0x26bf8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26be0] = 6

EsoDoom.AotBlocks[0x26bf8] = function(S)
        -- 0x00026bf8 SW
        S.mem[(S.R3 + (-352))] = S.R12
        -- 0x00026bfc SW
        S.mem[(S.R3 + (-360))] = S.R14
        -- 0x00026c00 LW
        S.R12 = S.mem[(S.R3 + (-308))] or 0
        -- 0x00026c04 LW
        S.R11 = S.mem[(S.R3 + (-348))] or 0
        -- 0x00026c08 BGE
        do local a = S.R11; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26c10 else S.pc = 0x26c0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26bf8] = 5

EsoDoom.AotBlocks[0x26c00] = function(S)
        -- 0x00026c00 LW
        S.R12 = S.mem[(S.R3 + (-308))] or 0
        -- 0x00026c04 LW
        S.R11 = S.mem[(S.R3 + (-348))] or 0
        -- 0x00026c08 BGE
        do local a = S.R11; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26c10 else S.pc = 0x26c0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c00] = 3

EsoDoom.AotBlocks[0x26c08] = function(S)
        -- 0x00026c08 BGE
        do local a = S.R11; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26c10 else S.pc = 0x26c0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c08] = 1

EsoDoom.AotBlocks[0x26c0c] = function(S)
        -- 0x00026c0c SW
        S.mem[(S.R3 + (-348))] = S.R12
        -- 0x00026c10 LW
        S.R12 = S.mem[(S.R3 + (-316))] or 0
        -- 0x00026c14 LW
        S.R11 = S.mem[(S.R3 + (-356))] or 0
        -- 0x00026c18 BGE
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26c20 else S.pc = 0x26c1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c0c] = 4

EsoDoom.AotBlocks[0x26c10] = function(S)
        -- 0x00026c10 LW
        S.R12 = S.mem[(S.R3 + (-316))] or 0
        -- 0x00026c14 LW
        S.R11 = S.mem[(S.R3 + (-356))] or 0
        -- 0x00026c18 BGE
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26c20 else S.pc = 0x26c1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c10] = 3

EsoDoom.AotBlocks[0x26c1c] = function(S)
        -- 0x00026c1c SW
        S.mem[(S.R3 + (-356))] = S.R12
        -- 0x00026c20 LH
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
        -- 0x00026c24 BEQ
        if S.R13 == S.R0 then S.pc = 0x26b94 else S.pc = 0x26c28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c1c] = 3

EsoDoom.AotBlocks[0x26c20] = function(S)
        -- 0x00026c20 LH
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
        -- 0x00026c24 BEQ
        if S.R13 == S.R0 then S.pc = 0x26b94 else S.pc = 0x26c28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c20] = 2

EsoDoom.AotBlocks[0x26c28] = function(S)
        -- 0x00026c28 LW
        S.R12 = S.mem[(S.R3 + (-364))] or 0
        -- 0x00026c2c LUI
        S.R13 = 0x499000
        -- 0x00026c30 ADDI
        S.R13 = BitAnd((S.R13 + (-684)), 0xFFFFFFFF)
        -- 0x00026c34 SLLI
        S.R11 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00026c38 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00026c3c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00026c40 SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x00026c44 SW
        S.mem[(S.R3 + (-364))] = S.R12
        -- 0x00026c48 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00026c4c BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26b94 else S.pc = 0x26c50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c28] = 10

EsoDoom.AotBlocks[0x26c50] = function(S)
        -- 0x00026c50 LW
        S.R11 = S.mem[(S.R3 + (-444))] or 0
        -- 0x00026c54 BEQ
        if S.R11 == S.R0 then S.pc = 0x26cbc else S.pc = 0x26c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c50] = 2

EsoDoom.AotBlocks[0x26c58] = function(S)
        -- 0x00026c58 LW
        S.R13 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00026c5c ADDI
        S.R10 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x00026c60 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00026c64 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 6), 0xFFFFFFFF)
        -- 0x00026c68 SLLI
        S.R13 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00026c6c SUB
        S.R14 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00026c70 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00026c74 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00026c78 BEQ
        if S.R12 == S.R10 then S.pc = 0x26d14 else S.pc = 0x26c7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c58] = 9

EsoDoom.AotBlocks[0x26c6c] = function(S)
        -- 0x00026c6c SUB
        S.R14 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00026c70 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00026c74 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00026c78 BEQ
        if S.R12 == S.R10 then S.pc = 0x26d14 else S.pc = 0x26c7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c6c] = 4

EsoDoom.AotBlocks[0x26c7c] = function(S)
        -- 0x00026c7c BLT
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26cac else S.pc = 0x26c80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c7c] = 1

EsoDoom.AotBlocks[0x26c80] = function(S)
        -- 0x00026c80 ADDI
        S.R13 = BitAnd((S.R12 + (-9)), 0xFFFFFFFF)
        -- 0x00026c84 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00026c88 BLTU
        if S.R11 < S.R13 then S.pc = 0x26cfc else S.pc = 0x26c8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c80] = 3

EsoDoom.AotBlocks[0x26c8c] = function(S)
        -- 0x00026c8c SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00026c90 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00026c94 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x00026c98 JAL
        S.pc = 0x26b94
        return
end
EsoDoom.AotBlockInsnCounts[0x26c8c] = 4

EsoDoom.AotBlocks[0x26c9c] = function(S)
        -- 0x00026c9c ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x00026ca0 BEQ
        if S.R12 == S.R0 then S.pc = 0x26bd4 else S.pc = 0x26ca4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c9c] = 2

EsoDoom.AotBlocks[0x26ca4] = function(S)
        -- 0x00026ca4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026ca8 JAL
        S.pc = 0x26b98
        return
end
EsoDoom.AotBlockInsnCounts[0x26ca4] = 2

EsoDoom.AotBlocks[0x26cac] = function(S)
        -- 0x00026cac ADDI
        S.R15 = BitAnd((S.R0 + (14)), 0xFFFFFFFF)
        -- 0x00026cb0 BNE
        if S.R12 ~= S.R15 then S.pc = 0x26cfc else S.pc = 0x26cb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26cac] = 2

EsoDoom.AotBlocks[0x26cb4] = function(S)
        -- 0x00026cb4 SW
        S.mem[(S.R3 + (-440))] = S.R14
        -- 0x00026cb8 JAL
        S.pc = 0x26b94
        return
end
EsoDoom.AotBlockInsnCounts[0x26cb4] = 2

EsoDoom.AotBlocks[0x26cbc] = function(S)
        -- 0x00026cbc LUI
        S.R10 = 0x69000
        -- 0x00026cc0 ADDI
        S.R10 = BitAnd((S.R10 + (1596)), 0xFFFFFFFF)
        -- 0x00026cc4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026cc8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00026ccc SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00026cd0 LUI
        S.R8 = 0x499000
        -- 0x00026cd4 JAL
        S.R1 = 0x26cd8
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x26cbc] = 7

EsoDoom.AotBlocks[0x26cd8] = function(S)
        -- 0x00026cd8 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026cdc ADDI
        S.R15 = BitAnd((S.R8 + (-604)), 0xFFFFFFFF)
        -- 0x00026ce0 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26d1c else S.pc = 0x26ce4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26cd8] = 3

EsoDoom.AotBlocks[0x26ce4] = function(S)
        -- 0x00026ce4 LUI
        S.R11 = 0x1c0a000
        -- 0x00026ce8 ADDI
        S.R11 = BitAnd((S.R11 + (-872)), 0xFFFFFFFF)
        -- 0x00026cec LW
        S.R12 = S.mem[(S.R3 + (-364))] or 0
        -- 0x00026cf0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00026cf4 SW
        S.mem[(S.R3 + (-444))] = S.R11
        -- 0x00026cf8 JAL
        S.pc = 0x26c58
        return
end
EsoDoom.AotBlockInsnCounts[0x26ce4] = 6

EsoDoom.AotBlocks[0x26cfc] = function(S)
        -- 0x00026cfc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00026d00 LUI
        S.R11 = 0x69000
        -- 0x00026d04 ADDI
        S.R11 = BitAnd((S.R11 + (1608)), 0xFFFFFFFF)
        -- 0x00026d08 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00026d0c JAL
        S.R1 = 0x26d10
        S.pc = 0x523dc
        return
end
EsoDoom.AotBlockInsnCounts[0x26cfc] = 5

EsoDoom.AotBlocks[0x26d00] = function(S)
        -- 0x00026d00 LUI
        S.R11 = 0x69000
        -- 0x00026d04 ADDI
        S.R11 = BitAnd((S.R11 + (1608)), 0xFFFFFFFF)
        -- 0x00026d08 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00026d0c JAL
        S.R1 = 0x26d10
        S.pc = 0x523dc
        return
end
EsoDoom.AotBlockInsnCounts[0x26d00] = 4

EsoDoom.AotBlocks[0x26d04] = function(S)
        -- 0x00026d04 ADDI
        S.R11 = BitAnd((S.R11 + (1608)), 0xFFFFFFFF)
        -- 0x00026d08 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00026d0c JAL
        S.R1 = 0x26d10
        S.pc = 0x523dc
        return
end
EsoDoom.AotBlockInsnCounts[0x26d04] = 3

EsoDoom.AotBlocks[0x26d10] = function(S)
        -- 0x00026d10 JAL
        S.pc = 0x26b94
        return
end
EsoDoom.AotBlockInsnCounts[0x26d10] = 1

EsoDoom.AotBlocks[0x26d14] = function(S)
        -- 0x00026d14 SW
        S.mem[(S.R3 + (-436))] = S.R14
        -- 0x00026d18 JAL
        S.pc = 0x26b94
        return
end
EsoDoom.AotBlockInsnCounts[0x26d14] = 2

EsoDoom.AotBlocks[0x26d1c] = function(S)
        -- 0x00026d1c LW
        S.R11 = S.mem[(S.R3 + (-616))] or 0
        -- 0x00026d20 ADDI
        S.R12 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00026d24 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00026d28 ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x00026d2c LW
        S.R10 = S.mem[(S.R11 + (0))] or 0
        -- 0x00026d30 ADDI
        S.R11 = BitAnd((S.R3 + (-444)), 0xFFFFFFFF)
        -- 0x00026d34 JAL
        S.R1 = 0x26d38
        S.pc = 0x1f1f4
        return
end
EsoDoom.AotBlockInsnCounts[0x26d1c] = 7

EsoDoom.AotBlocks[0x26d38] = function(S)
        -- 0x00026d38 ADDI
        S.R15 = BitAnd((S.R8 + (-604)), 0xFFFFFFFF)
        -- 0x00026d3c LW
        S.R11 = S.mem[(S.R3 + (-444))] or 0
        -- 0x00026d40 LW
        S.R12 = S.mem[(S.R3 + (-364))] or 0
        -- 0x00026d44 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026d48 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00026d4c JAL
        S.pc = 0x26c58
        return
end
EsoDoom.AotBlockInsnCounts[0x26d38] = 6

EsoDoom.AotBlocks[0x26d50] = function(S)
        -- 0x00026d50 LW
        S.R13 = S.mem[(S.R10 + (104))] or 0
        -- 0x00026d54 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x7)
        -- 0x00026d58 BEQ
        if S.R15 == S.R0 then S.pc = 0x26e14 else S.pc = 0x26d5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d50] = 3

EsoDoom.AotBlocks[0x26d5c] = function(S)
        -- 0x00026d5c LW
        S.R11 = S.mem[(S.R3 + (-328))] or 0
        -- 0x00026d60 LW
        S.R17 = S.mem[(S.R3 + (-336))] or 0
        -- 0x00026d64 LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x00026d68 LW
        S.R12 = S.mem[(S.R11 + (64))] or 0
        -- 0x00026d6c LW
        S.R14 = S.mem[(S.R10 + (64))] or 0
        -- 0x00026d70 SUB
        S.R15 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x00026d74 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00026d78 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26e20 else S.pc = 0x26d7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d5c] = 8

EsoDoom.AotBlocks[0x26d6c] = function(S)
        -- 0x00026d6c LW
        S.R14 = S.mem[(S.R10 + (64))] or 0
        -- 0x00026d70 SUB
        S.R15 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x00026d74 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00026d78 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26e20 else S.pc = 0x26d7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d6c] = 4

EsoDoom.AotBlocks[0x26d7c] = function(S)
        -- 0x00026d7c BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26e14 else S.pc = 0x26d80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d7c] = 1

EsoDoom.AotBlocks[0x26d80] = function(S)
        -- 0x00026d80 LW
        S.R12 = S.mem[(S.R3 + (-340))] or 0
        -- 0x00026d84 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x00026d88 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00026d8c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26e2c else S.pc = 0x26d90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d80] = 4

EsoDoom.AotBlocks[0x26d90] = function(S)
        -- 0x00026d90 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26e14 else S.pc = 0x26d94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d90] = 1

EsoDoom.AotBlocks[0x26d94] = function(S)
        -- 0x00026d94 BEQ
        if S.R11 == S.R10 then S.pc = 0x26e14 else S.pc = 0x26d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d94] = 1

EsoDoom.AotBlocks[0x26d98] = function(S)
        -- 0x00026d98 LW
        S.R14 = S.mem[(S.R11 + (104))] or 0
        -- 0x00026d9c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00026da0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00026da4 SLLI
        S.R12 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00026da8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026dac BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26e78 else S.pc = 0x26db0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d98] = 6

EsoDoom.AotBlocks[0x26db0] = function(S)
        -- 0x00026db0 SLLI
        S.R12 = BitAnd((S.R14 * 32768), 0xFFFFFFFF)
        -- 0x00026db4 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26e48 else S.pc = 0x26db8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26db0] = 2

EsoDoom.AotBlocks[0x26db8] = function(S)
        -- 0x00026db8 LW
        S.R10 = S.mem[(S.R10 + (20))] or 0
        -- 0x00026dbc LW
        S.R12 = S.mem[(S.R15 + (68))] or 0
        -- 0x00026dc0 LW
        S.R14 = S.mem[(S.R11 + (20))] or 0
        -- 0x00026dc4 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00026dc8 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26e34 else S.pc = 0x26dcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26db8] = 5

EsoDoom.AotBlocks[0x26dcc] = function(S)
        -- 0x00026dcc LW
        S.R12 = S.mem[(S.R11 + (68))] or 0
        -- 0x00026dd0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00026dd4 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26e34 else S.pc = 0x26dd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26dcc] = 3

EsoDoom.AotBlocks[0x26dd8] = function(S)
        -- 0x00026dd8 LW
        S.R14 = S.mem[(S.R11 + (120))] or 0
        -- 0x00026ddc BEQ
        if S.R14 == S.R0 then S.pc = 0x26dfc else S.pc = 0x26de0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26dd8] = 2

EsoDoom.AotBlocks[0x26de0] = function(S)
        -- 0x00026de0 LW
        S.R12 = S.mem[(S.R14 + (88))] or 0
        -- 0x00026de4 LW
        S.R11 = S.mem[(S.R15 + (88))] or 0
        -- 0x00026de8 BEQ
        if S.R12 == S.R11 then S.pc = 0x26f48 else S.pc = 0x26dec end
        return
end
EsoDoom.AotBlockInsnCounts[0x26de0] = 3

EsoDoom.AotBlocks[0x26dec] = function(S)
        -- 0x00026dec ADDI
        S.R10 = BitAnd((S.R0 + (17)), 0xFFFFFFFF)
        -- 0x00026df0 BEQ
        if S.R12 == S.R10 then S.pc = 0x26f58 else S.pc = 0x26df4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26dec] = 2

EsoDoom.AotBlocks[0x26df4] = function(S)
        -- 0x00026df4 ADDI
        S.R10 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00026df8 BEQ
        if S.R12 == S.R10 then S.pc = 0x26f6c else S.pc = 0x26dfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x26df4] = 2

EsoDoom.AotBlocks[0x26dfc] = function(S)
        -- 0x00026dfc ANDI
        S.R14 = EsoDoom.BitAnd(S.R13, 0x4)
        -- 0x00026e00 BNE
        if S.R14 ~= S.R0 then S.pc = 0x26ef8 else S.pc = 0x26e04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26dfc] = 2

EsoDoom.AotBlocks[0x26e00] = function(S)
        -- 0x00026e00 BNE
        if S.R14 ~= S.R0 then S.pc = 0x26ef8 else S.pc = 0x26e04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e00] = 1

EsoDoom.AotBlocks[0x26e04] = function(S)
        -- 0x00026e04 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00026e08 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00026e0c XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00026e10 JAL
        S.pc = 0x26e38
        return
end
EsoDoom.AotBlockInsnCounts[0x26e04] = 4

EsoDoom.AotBlocks[0x26e14] = function(S)
        -- 0x00026e14 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026e18 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00026e1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e14] = 3

EsoDoom.AotBlocks[0x26e20] = function(S)
        -- 0x00026e20 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00026e24 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26d80 else S.pc = 0x26e28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e20] = 2

EsoDoom.AotBlocks[0x26e28] = function(S)
        -- 0x00026e28 JAL
        S.pc = 0x26e14
        return
end
EsoDoom.AotBlockInsnCounts[0x26e28] = 1

EsoDoom.AotBlocks[0x26e2c] = function(S)
        -- 0x00026e2c SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00026e30 JAL
        S.pc = 0x26d90
        return
end
EsoDoom.AotBlockInsnCounts[0x26e2c] = 2

EsoDoom.AotBlocks[0x26e34] = function(S)
        -- 0x00026e34 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026e38 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026e3c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00026e40 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026e44 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e34] = 5

EsoDoom.AotBlocks[0x26e38] = function(S)
        -- 0x00026e38 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026e3c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00026e40 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026e44 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e38] = 4

EsoDoom.AotBlocks[0x26e48] = function(S)
        -- 0x00026e48 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00026e4c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00026e50 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x00026e54 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00026e58 BEQ
        if S.R13 == S.R0 then S.pc = 0x26e38 else S.pc = 0x26e5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e48] = 5

EsoDoom.AotBlocks[0x26e5c] = function(S)
        -- 0x00026e5c LW
        S.R13 = S.mem[(S.R3 + (-332))] or 0
        -- 0x00026e60 SLLI
        S.R12 = BitAnd((S.R13 * 1048576), 0xFFFFFFFF)
        -- 0x00026e64 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26e38 else S.pc = 0x26e68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e5c] = 3

EsoDoom.AotBlocks[0x26e68] = function(S)
        -- 0x00026e68 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00026e6c JAL
        S.R1 = 0x26e70
        S.pc = 0x2538c
        return
end
EsoDoom.AotBlockInsnCounts[0x26e68] = 2

EsoDoom.AotBlocks[0x26e6c] = function(S)
        -- 0x00026e6c JAL
        S.R1 = 0x26e70
        S.pc = 0x2538c
        return
end
EsoDoom.AotBlockInsnCounts[0x26e6c] = 1

EsoDoom.AotBlocks[0x26e70] = function(S)
        -- 0x00026e70 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026e74 JAL
        S.pc = 0x26e38
        return
end
EsoDoom.AotBlockInsnCounts[0x26e70] = 2

EsoDoom.AotBlocks[0x26e78] = function(S)
        -- 0x00026e78 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00026e7c JAL
        S.R1 = 0x26e80
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x26e78] = 2

EsoDoom.AotBlocks[0x26e80] = function(S)
        -- 0x00026e80 LUI
        S.R14 = 0x80000000
        -- 0x00026e84 ADDI
        S.R14 = BitAnd((S.R14 + (7)), 0xFFFFFFFF)
        -- 0x00026e88 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R14)
        -- 0x00026e8c LW
        S.R12 = S.mem[(S.R3 + (-328))] or 0
        -- 0x00026e90 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026e94 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26ea4 else S.pc = 0x26e98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e80] = 6

EsoDoom.AotBlocks[0x26e98] = function(S)
        -- 0x00026e98 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x00026e9c ORI
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, 0xfffffff8), 0xFFFFFFFF)
        -- 0x00026ea0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00026ea4 LW
        S.R14 = S.mem[(S.R12 + (92))] or 0
        -- 0x00026ea8 ADDI
        S.R13 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00026eac ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00026eb0 LW
        S.R15 = S.mem[(S.R14 + (76))] or 0
        -- 0x00026eb4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00026eb8 MUL
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00026ebc JAL
        S.R1 = 0x26ec0
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x26e98] = 10

EsoDoom.AotBlocks[0x26ea4] = function(S)
        -- 0x00026ea4 LW
        S.R14 = S.mem[(S.R12 + (92))] or 0
        -- 0x00026ea8 ADDI
        S.R13 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00026eac ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00026eb0 LW
        S.R15 = S.mem[(S.R14 + (76))] or 0
        -- 0x00026eb4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00026eb8 MUL
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00026ebc JAL
        S.R1 = 0x26ec0
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x26ea4] = 7

EsoDoom.AotBlocks[0x26ec0] = function(S)
        -- 0x00026ec0 LW
        S.R10 = S.mem[(S.R3 + (-328))] or 0
        -- 0x00026ec4 LUI
        S.R14 = 0xff000000
        -- 0x00026ec8 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00026ecc LW
        S.R13 = S.mem[(S.R10 + (92))] or 0
        -- 0x00026ed0 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00026ed4 SW
        S.mem[(S.R10 + (80))] = S.R0
        -- 0x00026ed8 LW
        S.R11 = S.mem[(S.R13 + (4))] or 0
        -- 0x00026edc AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00026ee0 SW
        S.mem[(S.R10 + (76))] = S.R0
        -- 0x00026ee4 SW
        S.mem[(S.R10 + (72))] = S.R0
        -- 0x00026ee8 SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x00026eec JAL
        S.R1 = 0x26ef0
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x26ec0] = 12

EsoDoom.AotBlocks[0x26ef0] = function(S)
        -- 0x00026ef0 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026ef4 JAL
        S.pc = 0x26e38
        return
end
EsoDoom.AotBlockInsnCounts[0x26ef0] = 2

EsoDoom.AotBlocks[0x26ef8] = function(S)
        -- 0x00026ef8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00026efc JAL
        S.R1 = 0x26f00
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x26ef8] = 2

EsoDoom.AotBlocks[0x26f00] = function(S)
        -- 0x00026f00 LUI
        S.R14 = 0x80000000
        -- 0x00026f04 ADDI
        S.R14 = BitAnd((S.R14 + (7)), 0xFFFFFFFF)
        -- 0x00026f08 AND
        S.R14 = EsoDoom.BitAnd(S.R10, S.R14)
        -- 0x00026f0c LW
        S.R11 = S.mem[(S.R3 + (-328))] or 0
        -- 0x00026f10 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026f14 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26f24 else S.pc = 0x26f18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26f00] = 6

EsoDoom.AotBlocks[0x26f18] = function(S)
        -- 0x00026f18 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00026f1c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0xfffffff8), 0xFFFFFFFF)
        -- 0x00026f20 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00026f24 LW
        S.R13 = S.mem[(S.R11 + (92))] or 0
        -- 0x00026f28 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00026f2c LW
        S.R12 = S.mem[(S.R11 + (120))] or 0
        -- 0x00026f30 LW
        S.R13 = S.mem[(S.R13 + (76))] or 0
        -- 0x00026f34 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00026f38 MUL
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00026f3c JAL
        S.R1 = 0x26f40
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x26f18] = 10

EsoDoom.AotBlocks[0x26f24] = function(S)
        -- 0x00026f24 LW
        S.R13 = S.mem[(S.R11 + (92))] or 0
        -- 0x00026f28 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00026f2c LW
        S.R12 = S.mem[(S.R11 + (120))] or 0
        -- 0x00026f30 LW
        S.R13 = S.mem[(S.R13 + (76))] or 0
        -- 0x00026f34 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00026f38 MUL
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00026f3c JAL
        S.R1 = 0x26f40
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x26f24] = 7

EsoDoom.AotBlocks[0x26f40] = function(S)
        -- 0x00026f40 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026f44 JAL
        S.pc = 0x26e38
        return
end
EsoDoom.AotBlockInsnCounts[0x26f40] = 2

EsoDoom.AotBlocks[0x26f48] = function(S)
        -- 0x00026f48 BEQ
        if S.R14 == S.R15 then S.pc = 0x26e34 else S.pc = 0x26f4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26f48] = 1

EsoDoom.AotBlocks[0x26f4c] = function(S)
        -- 0x00026f4c BEQ
        if S.R12 == S.R0 then S.pc = 0x26dfc else S.pc = 0x26f50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26f4c] = 1

EsoDoom.AotBlocks[0x26f50] = function(S)
        -- 0x00026f50 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026f54 JAL
        S.pc = 0x26e38
        return
end
EsoDoom.AotBlockInsnCounts[0x26f50] = 2

EsoDoom.AotBlocks[0x26f58] = function(S)
        -- 0x00026f58 ADDI
        S.R12 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00026f5c BNE
        if S.R11 ~= S.R12 then S.pc = 0x26dfc else S.pc = 0x26f60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26f58] = 2

EsoDoom.AotBlocks[0x26f60] = function(S)
        -- 0x00026f60 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00026f64 SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x00026f68 JAL
        S.pc = 0x26e38
        return
end
EsoDoom.AotBlockInsnCounts[0x26f60] = 3

EsoDoom.AotBlocks[0x26f6c] = function(S)
        -- 0x00026f6c ADDI
        S.R12 = BitAnd((S.R0 + (17)), 0xFFFFFFFF)
        -- 0x00026f70 BNE
        if S.R11 ~= S.R12 then S.pc = 0x26dfc else S.pc = 0x26f74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26f6c] = 2

EsoDoom.AotBlocks[0x26f74] = function(S)
        -- 0x00026f74 JAL
        S.pc = 0x26f60
        return
end
EsoDoom.AotBlockInsnCounts[0x26f74] = 1

EsoDoom.AotBlocks[0x26f78] = function(S)
        -- 0x00026f78 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x00026f7c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00026f80 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00026f84 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00026f88 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026f8c BEQ
        if S.R15 == S.R0 then S.pc = 0x27050 else S.pc = 0x26f90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26f78] = 6

EsoDoom.AotBlocks[0x26f90] = function(S)
        -- 0x00026f90 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x00026f94 LHU
        do local a = S.R12 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00026f98 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00026f9c BNE
        if S.R15 ~= S.R0 then S.pc = 0x26fd0 else S.pc = 0x26fa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26f90] = 4

EsoDoom.AotBlocks[0x26fa0] = function(S)
        -- 0x00026fa0 LW
        S.R15 = S.mem[(S.R3 + (-384))] or 0
        -- 0x00026fa4 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00026fa8 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00026fac LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00026fb0 JAL
        S.R1 = 0x26fb4
        S.pc = 0x28574
        return
end
EsoDoom.AotBlockInsnCounts[0x26fa0] = 5

EsoDoom.AotBlocks[0x26fa8] = function(S)
        -- 0x00026fa8 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00026fac LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00026fb0 JAL
        S.R1 = 0x26fb4
        S.pc = 0x28574
        return
end
EsoDoom.AotBlockInsnCounts[0x26fa8] = 3

EsoDoom.AotBlocks[0x26fb4] = function(S)
        -- 0x00026fb4 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026fb8 BEQ
        if S.R10 == S.R0 then S.pc = 0x26ff0 else S.pc = 0x26fbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x26fb4] = 2

EsoDoom.AotBlocks[0x26fbc] = function(S)
        -- 0x00026fbc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026fc0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026fc4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00026fc8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026fcc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26fbc] = 5

EsoDoom.AotBlocks[0x26fc0] = function(S)
        -- 0x00026fc0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026fc4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00026fc8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026fcc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26fc0] = 4

EsoDoom.AotBlocks[0x26fd0] = function(S)
        -- 0x00026fd0 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00026fd4 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00026fd8 JAL
        S.R1 = 0x26fdc
        S.pc = 0x2894c
        return
end
EsoDoom.AotBlockInsnCounts[0x26fd0] = 3

EsoDoom.AotBlocks[0x26fdc] = function(S)
        -- 0x00026fdc LW
        S.R14 = S.mem[(S.R3 + (-384))] or 0
        -- 0x00026fe0 LW
        S.R13 = S.mem[(S.R3 + (-312))] or 0
        -- 0x00026fe4 LW
        S.R15 = S.mem[(S.R14 + (68))] or 0
        -- 0x00026fe8 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026fec BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27010 else S.pc = 0x26ff0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26fdc] = 5

EsoDoom.AotBlocks[0x26ff0] = function(S)
        -- 0x00026ff0 LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x00026ff4 LW
        S.R15 = S.mem[(S.R3 + (-368))] or 0
        -- 0x00026ff8 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27038 else S.pc = 0x26ffc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ff0] = 3

EsoDoom.AotBlocks[0x26ffc] = function(S)
        -- 0x00026ffc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027000 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027004 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027008 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002700c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ffc] = 5

EsoDoom.AotBlocks[0x27004] = function(S)
        -- 0x00027004 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027008 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002700c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27004] = 3

EsoDoom.AotBlocks[0x27010] = function(S)
        -- 0x00027010 LW
        S.R13 = S.mem[(S.R14 + (20))] or 0
        -- 0x00027014 LW
        S.R14 = S.mem[(S.R3 + (-304))] or 0
        -- 0x00027018 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002701c BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26ff0 else S.pc = 0x27020 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27010] = 4

EsoDoom.AotBlocks[0x27020] = function(S)
        -- 0x00027020 LW
        S.R15 = S.mem[(S.R3 + (-308))] or 0
        -- 0x00027024 LUI
        S.R14 = 0x180000
        -- 0x00027028 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0002702c BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26ff0 else S.pc = 0x27030 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27020] = 4

EsoDoom.AotBlocks[0x27030] = function(S)
        -- 0x00027030 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027034 JAL
        S.pc = 0x26fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x27030] = 2

EsoDoom.AotBlocks[0x27038] = function(S)
        -- 0x00027038 LW
        S.R17 = S.mem[(S.R3 + (-376))] or 0
        -- 0x0002703c SW
        S.mem[(S.R3 + (-368))] = S.R13
        -- 0x00027040 SW
        S.mem[(S.R3 + (-376))] = S.R12
        -- 0x00027044 SW
        S.mem[(S.R3 + (-380))] = S.R17
        -- 0x00027048 SW
        S.mem[(S.R3 + (-372))] = S.R15
        -- 0x0002704c JAL
        S.pc = 0x26ffc
        return
end
EsoDoom.AotBlockInsnCounts[0x27038] = 6

EsoDoom.AotBlocks[0x27050] = function(S)
        -- 0x00027050 LUI
        S.R10 = 0x69000
        -- 0x00027054 ADDI
        S.R10 = BitAnd((S.R10 + (1684)), 0xFFFFFFFF)
        -- 0x00027058 JAL
        S.R1 = 0x2705c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x27050] = 3

EsoDoom.AotBlocks[0x2705c] = function(S)
        -- 0x0002705c JAL
        S.pc = 0x26f90
        return
end
EsoDoom.AotBlockInsnCounts[0x2705c] = 1

EsoDoom.AotBlocks[0x27060] = function(S)
        -- 0x00027060 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x00027064 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00027068 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002706c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00027070 LW
        S.R8 = S.mem[(S.R10 + (8))] or 0
        -- 0x00027074 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027078 BEQ
        if S.R14 == S.R0 then S.pc = 0x2709c else S.pc = 0x2707c end
        return
end
EsoDoom.AotBlockInsnCounts[0x27060] = 7

EsoDoom.AotBlocks[0x2707c] = function(S)
        -- 0x0002707c LHU
        do local a = S.R8 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00027080 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00027084 BNE
        if S.R14 ~= S.R0 then S.pc = 0x270fc else S.pc = 0x27088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2707c] = 3

EsoDoom.AotBlocks[0x27088] = function(S)
        -- 0x00027088 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002708c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027090 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027094 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00027098 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27088] = 5

EsoDoom.AotBlocks[0x2709c] = function(S)
        -- 0x0002709c LW
        S.R14 = S.mem[(S.R3 + (-400))] or 0
        -- 0x000270a0 BEQ
        if S.R14 == S.R8 then S.pc = 0x270e8 else S.pc = 0x270a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2709c] = 2

EsoDoom.AotBlocks[0x270a4] = function(S)
        -- 0x000270a4 LW
        S.R14 = S.mem[(S.R8 + (104))] or 0
        -- 0x000270a8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x000270ac BEQ
        if S.R14 == S.R0 then S.pc = 0x270e8 else S.pc = 0x270b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x270a4] = 3

EsoDoom.AotBlocks[0x270b0] = function(S)
        -- 0x000270b0 LW
        S.R11 = S.mem[(S.R10 + (0))] or 0
        -- 0x000270b4 LW
        S.R10 = S.mem[(S.R3 + (-412))] or 0
        -- 0x000270b8 JAL
        S.R1 = 0x270bc
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x270b0] = 3

EsoDoom.AotBlocks[0x270bc] = function(S)
        -- 0x000270bc LW
        S.R13 = S.mem[(S.R8 + (68))] or 0
        -- 0x000270c0 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x000270c4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000270c8 LW
        S.R10 = S.mem[(S.R3 + (-404))] or 0
        -- 0x000270cc ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000270d0 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x000270d4 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x000270d8 JAL
        S.R1 = 0x270dc
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x270bc] = 8

EsoDoom.AotBlocks[0x270dc] = function(S)
        -- 0x000270dc LW
        S.R12 = S.mem[(S.R3 + (-152))] or 0
        -- 0x000270e0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000270e4 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x271c0 else S.pc = 0x270e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x270dc] = 3

EsoDoom.AotBlocks[0x270e8] = function(S)
        -- 0x000270e8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000270ec LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000270f0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000270f4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000270f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x270e8] = 5

EsoDoom.AotBlocks[0x270fc] = function(S)
        -- 0x000270fc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027100 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00027104 JAL
        S.R1 = 0x27108
        S.pc = 0x2894c
        return
end
EsoDoom.AotBlockInsnCounts[0x270fc] = 3

EsoDoom.AotBlocks[0x27108] = function(S)
        -- 0x00027108 LW
        S.R11 = S.mem[(S.R3 + (-308))] or 0
        -- 0x0002710c LW
        S.R12 = S.mem[(S.R3 + (-304))] or 0
        -- 0x00027110 BGE
        do local a = S.R11; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27088 else S.pc = 0x27114 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27108] = 3

EsoDoom.AotBlocks[0x27114] = function(S)
        -- 0x00027114 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027118 LW
        S.R10 = S.mem[(S.R3 + (-412))] or 0
        -- 0x0002711c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00027120 JAL
        S.R1 = 0x27124
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x27114] = 4

EsoDoom.AotBlocks[0x27124] = function(S)
        -- 0x00027124 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x00027128 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002712c BEQ
        if S.R15 == S.R0 then S.pc = 0x27140 else S.pc = 0x27130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27124] = 3

EsoDoom.AotBlocks[0x27130] = function(S)
        -- 0x00027130 LW
        S.R12 = S.mem[(S.R8 + (48))] or 0
        -- 0x00027134 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00027138 LW
        S.R16 = S.mem[(S.R12 + (0))] or 0
        -- 0x0002713c BEQ
        if S.R16 == S.R10 then S.pc = 0x2722c else S.pc = 0x27140 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27130] = 4

EsoDoom.AotBlocks[0x27140] = function(S)
        -- 0x00027140 LW
        S.R15 = S.mem[(S.R3 + (-404))] or 0
        -- 0x00027144 LW
        S.R10 = S.mem[(S.R3 + (-308))] or 0
        -- 0x00027148 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0002714c SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00027150 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00027154 JAL
        S.R1 = 0x27158
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x27140] = 6

EsoDoom.AotBlocks[0x27158] = function(S)
        -- 0x00027158 LW
        S.R15 = S.mem[(S.R3 + (-152))] or 0
        -- 0x0002715c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027160 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027164 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2720c else S.pc = 0x27168 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27158] = 4

EsoDoom.AotBlocks[0x27168] = function(S)
        -- 0x00027168 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x0002716c BEQ
        if S.R15 == S.R0 then S.pc = 0x27180 else S.pc = 0x27170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27168] = 2

EsoDoom.AotBlocks[0x27170] = function(S)
        -- 0x00027170 LW
        S.R12 = S.mem[(S.R8 + (48))] or 0
        -- 0x00027174 LW
        S.R12 = S.mem[(S.R12 + (4))] or 0
        -- 0x00027178 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002717c BEQ
        if S.R12 == S.R15 then S.pc = 0x27224 else S.pc = 0x27180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27170] = 4

EsoDoom.AotBlocks[0x27174] = function(S)
        -- 0x00027174 LW
        S.R12 = S.mem[(S.R12 + (4))] or 0
        -- 0x00027178 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002717c BEQ
        if S.R12 == S.R15 then S.pc = 0x27224 else S.pc = 0x27180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27174] = 3

EsoDoom.AotBlocks[0x27180] = function(S)
        -- 0x00027180 LW
        S.R10 = S.mem[(S.R3 + (-304))] or 0
        -- 0x00027184 LW
        S.R15 = S.mem[(S.R3 + (-404))] or 0
        -- 0x00027188 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0002718c SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00027190 JAL
        S.R1 = 0x27194
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x27180] = 5

EsoDoom.AotBlocks[0x27194] = function(S)
        -- 0x00027194 LW
        S.R15 = S.mem[(S.R3 + (-148))] or 0
        -- 0x00027198 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002719c BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x271a8 else S.pc = 0x271a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27194] = 3

EsoDoom.AotBlocks[0x271a0] = function(S)
        -- 0x000271a0 SW
        S.mem[(S.R3 + (-148))] = S.R10
        -- 0x000271a4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000271a8 LW
        S.R10 = S.mem[(S.R3 + (-152))] or 0
        -- 0x000271ac LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000271b0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000271b4 SLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x000271b8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000271bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x271a0] = 8

EsoDoom.AotBlocks[0x271a8] = function(S)
        -- 0x000271a8 LW
        S.R10 = S.mem[(S.R3 + (-152))] or 0
        -- 0x000271ac LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000271b0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000271b4 SLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x000271b8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000271bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x271a8] = 6

EsoDoom.AotBlocks[0x271c0] = function(S)
        -- 0x000271c0 LW
        S.R14 = S.mem[(S.R3 + (-404))] or 0
        -- 0x000271c4 LW
        S.R10 = S.mem[(S.R8 + (20))] or 0
        -- 0x000271c8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000271cc SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000271d0 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x000271d4 JAL
        S.R1 = 0x271d8
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x271c0] = 6

EsoDoom.AotBlocks[0x271d8] = function(S)
        -- 0x000271d8 LW
        S.R14 = S.mem[(S.R3 + (-148))] or 0
        -- 0x000271dc BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x270e8 else S.pc = 0x271e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x271d8] = 2

EsoDoom.AotBlocks[0x271e0] = function(S)
        -- 0x000271e0 LW
        S.R13 = S.mem[(S.R3 + (-152))] or 0
        -- 0x000271e4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000271e8 BLT
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27214 else S.pc = 0x271ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x271e0] = 3

EsoDoom.AotBlocks[0x271ec] = function(S)
        -- 0x000271ec BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2721c else S.pc = 0x271f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x271ec] = 1

EsoDoom.AotBlocks[0x271f0] = function(S)
        -- 0x000271f0 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000271f4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x000271f8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000271fc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00027200 SW
        S.mem[(S.R3 + (-416))] = S.R15
        -- 0x00027204 SW
        S.mem[(S.R3 + (-396))] = S.R8
        -- 0x00027208 JAL
        S.pc = 0x27088
        return
end
EsoDoom.AotBlockInsnCounts[0x271f0] = 7

EsoDoom.AotBlocks[0x2720c] = function(S)
        -- 0x0002720c SW
        S.mem[(S.R3 + (-152))] = S.R10
        -- 0x00027210 JAL
        S.pc = 0x27168
        return
end
EsoDoom.AotBlockInsnCounts[0x2720c] = 2

EsoDoom.AotBlocks[0x27214] = function(S)
        -- 0x00027214 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027218 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x271f0 else S.pc = 0x2721c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27214] = 2

EsoDoom.AotBlocks[0x2721c] = function(S)
        -- 0x0002721c ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00027220 JAL
        S.pc = 0x271f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2721c] = 2

EsoDoom.AotBlocks[0x27224] = function(S)
        -- 0x00027224 LW
        S.R15 = S.mem[(S.R3 + (-148))] or 0
        -- 0x00027228 JAL
        S.pc = 0x271a8
        return
end
EsoDoom.AotBlockInsnCounts[0x27224] = 2

EsoDoom.AotBlocks[0x2722c] = function(S)
        -- 0x0002722c JAL
        S.pc = 0x27174
        return
end
EsoDoom.AotBlockInsnCounts[0x2722c] = 1

EsoDoom.AotBlocks[0x27230] = function(S)
        -- 0x00027230 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x00027234 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00027238 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002723c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00027240 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00027244 LW
        S.R8 = S.mem[(S.R10 + (8))] or 0
        -- 0x00027248 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002724c BEQ
        if S.R15 == S.R0 then S.pc = 0x27354 else S.pc = 0x27250 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27230] = 8

EsoDoom.AotBlocks[0x27250] = function(S)
        -- 0x00027250 LH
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
        -- 0x00027254 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00027258 BNE
        if S.R15 ~= S.R0 then S.pc = 0x27430 else S.pc = 0x2725c end
        return
end
EsoDoom.AotBlockInsnCounts[0x27250] = 3

EsoDoom.AotBlocks[0x2725c] = function(S)
        -- 0x0002725c LHU
        do local a = S.R8 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00027260 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00027264 BNE
        if S.R15 ~= S.R0 then S.pc = 0x273bc else S.pc = 0x27268 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2725c] = 3

EsoDoom.AotBlocks[0x27268] = function(S)
        -- 0x00027268 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002726c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00027270 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00027274 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00027278 LW
        S.R11 = S.mem[(S.R3 + (-412))] or 0
        -- 0x0002727c LW
        S.R9 = S.mem[(S.R9 + (0))] or 0
        -- 0x00027280 LUI
        S.R10 = 0x40000
        -- 0x00027284 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00027288 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0002728c JAL
        S.R1 = 0x27290
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x27268] = 10

EsoDoom.AotBlocks[0x27278] = function(S)
        -- 0x00027278 LW
        S.R11 = S.mem[(S.R3 + (-412))] or 0
        -- 0x0002727c LW
        S.R9 = S.mem[(S.R9 + (0))] or 0
        -- 0x00027280 LUI
        S.R10 = 0x40000
        -- 0x00027284 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00027288 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0002728c JAL
        S.R1 = 0x27290
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x27278] = 6

EsoDoom.AotBlocks[0x27290] = function(S)
        -- 0x00027290 ADDI
        S.R19 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027294 SUB
        S.R18 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00027298 LUI
        S.R9 = 0x499000
        -- 0x0002729c ADDI
        S.R9 = BitAnd((S.R9 + (-588)), 0xFFFFFFFF)
        -- 0x000272a0 LW
        S.R10 = S.mem[(S.R9 + (8))] or 0
        -- 0x000272a4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000272a8 LW
        S.R20 = S.mem[(S.R9 + (0))] or 0
        -- 0x000272ac JAL
        S.R1 = 0x272b0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x27290] = 8

EsoDoom.AotBlocks[0x272b0] = function(S)
        -- 0x000272b0 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000272b4 LW
        S.R10 = S.mem[(S.R9 + (12))] or 0
        -- 0x000272b8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000272bc LW
        S.R9 = S.mem[(S.R9 + (4))] or 0
        -- 0x000272c0 JAL
        S.R1 = 0x272c4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x272b0] = 5

EsoDoom.AotBlocks[0x272c4] = function(S)
        -- 0x000272c4 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x000272c8 LW
        S.R11 = S.mem[(S.R3 + (-412))] or 0
        -- 0x000272cc ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000272d0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000272d4 LW
        S.R18 = S.mem[(S.R3 + (-416))] or 0
        -- 0x000272d8 JAL
        S.R1 = 0x272dc
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x272c4] = 6

EsoDoom.AotBlocks[0x272dc] = function(S)
        -- 0x000272dc ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000272e0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000272e4 JAL
        S.R1 = 0x272e8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x272dc] = 3

EsoDoom.AotBlocks[0x272e8] = function(S)
        -- 0x000272e8 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x000272ec LW
        S.R15 = S.mem[(S.R8 + (48))] or 0
        -- 0x000272f0 LW
        S.R12 = S.mem[(S.R3 + (-404))] or 0
        -- 0x000272f4 LW
        S.R13 = S.mem[(S.R3 + (400))] or 0
        -- 0x000272f8 LH
        do local a = S.R15 + (10); local m = a % 4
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
        -- 0x000272fc ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00027300 BNE
        if S.R14 ~= S.R13 then S.pc = 0x2731c else S.pc = 0x27304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x272e8] = 7

EsoDoom.AotBlocks[0x27304] = function(S)
        -- 0x00027304 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00027308 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27568 else S.pc = 0x2730c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27304] = 2

EsoDoom.AotBlocks[0x2730c] = function(S)
        -- 0x0002730c LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x00027310 BEQ
        if S.R15 == S.R0 then S.pc = 0x2731c else S.pc = 0x27314 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2730c] = 2

EsoDoom.AotBlocks[0x27314] = function(S)
        -- 0x00027314 LH
        do local a = S.R15 + (10); local m = a % 4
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
        -- 0x00027318 BEQ
        if S.R14 == S.R15 then S.pc = 0x27568 else S.pc = 0x2731c end
        return
end
EsoDoom.AotBlockInsnCounts[0x27314] = 2

EsoDoom.AotBlocks[0x2731c] = function(S)
        -- 0x0002731c ADD
        S.R11 = BitAnd((S.R9 + S.R22), 0xFFFFFFFF)
        -- 0x00027320 ADD
        S.R10 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x00027324 JAL
        S.R1 = 0x27328
        S.pc = 0x2b064
        return
end
EsoDoom.AotBlockInsnCounts[0x2731c] = 3

EsoDoom.AotBlocks[0x27328] = function(S)
        -- 0x00027328 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002732c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027330 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027334 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027338 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002733c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027340 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027344 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00027348 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002734c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027350 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27328] = 11

EsoDoom.AotBlocks[0x27330] = function(S)
        -- 0x00027330 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027334 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027338 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002733c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027340 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027344 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00027348 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002734c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027350 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27330] = 9

EsoDoom.AotBlocks[0x27354] = function(S)
        -- 0x00027354 LW
        S.R15 = S.mem[(S.R3 + (-400))] or 0
        -- 0x00027358 BEQ
        if S.R15 == S.R8 then S.pc = 0x273a4 else S.pc = 0x2735c end
        return
end
EsoDoom.AotBlockInsnCounts[0x27354] = 2

EsoDoom.AotBlocks[0x2735c] = function(S)
        -- 0x0002735c LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00027360 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00027364 BEQ
        if S.R15 == S.R0 then S.pc = 0x273a4 else S.pc = 0x27368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2735c] = 3

EsoDoom.AotBlocks[0x27368] = function(S)
        -- 0x00027368 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002736c LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x00027370 LW
        S.R10 = S.mem[(S.R3 + (-412))] or 0
        -- 0x00027374 JAL
        S.R1 = 0x27378
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x27368] = 4

EsoDoom.AotBlocks[0x27378] = function(S)
        -- 0x00027378 LW
        S.R12 = S.mem[(S.R8 + (68))] or 0
        -- 0x0002737c LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x00027380 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027384 LW
        S.R10 = S.mem[(S.R3 + (-404))] or 0
        -- 0x00027388 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0002738c SW
        S.mem[(S.R2 + (4))] = S.R11
        -- 0x00027390 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00027394 JAL
        S.R1 = 0x27398
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x27378] = 8

EsoDoom.AotBlocks[0x27398] = function(S)
        -- 0x00027398 LW
        S.R12 = S.mem[(S.R3 + (-416))] or 0
        -- 0x0002739c BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27480 else S.pc = 0x273a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27398] = 2

EsoDoom.AotBlocks[0x273a0] = function(S)
        -- 0x000273a0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000273a4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000273a8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000273ac LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000273b0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000273b4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000273b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x273a0] = 7

EsoDoom.AotBlocks[0x273a4] = function(S)
        -- 0x000273a4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000273a8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000273ac LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000273b0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000273b4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000273b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x273a4] = 6

EsoDoom.AotBlocks[0x273bc] = function(S)
        -- 0x000273bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000273c0 JAL
        S.R1 = 0x273c4
        S.pc = 0x2894c
        return
end
EsoDoom.AotBlockInsnCounts[0x273bc] = 2

EsoDoom.AotBlocks[0x273c4] = function(S)
        -- 0x000273c4 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x000273c8 LW
        S.R10 = S.mem[(S.R3 + (-412))] or 0
        -- 0x000273cc ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000273d0 JAL
        S.R1 = 0x273d4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x273c4] = 4

EsoDoom.AotBlocks[0x273d4] = function(S)
        -- 0x000273d4 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x000273d8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000273dc BEQ
        if S.R15 == S.R0 then S.pc = 0x27574 else S.pc = 0x273e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x273d4] = 3

EsoDoom.AotBlocks[0x273e0] = function(S)
        -- 0x000273e0 LW
        S.R14 = S.mem[(S.R8 + (48))] or 0
        -- 0x000273e4 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000273e8 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x000273ec BNE
        if S.R12 ~= S.R13 then S.pc = 0x2744c else S.pc = 0x273f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x273e0] = 4

EsoDoom.AotBlocks[0x273f0] = function(S)
        -- 0x000273f0 LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x000273f4 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x000273f8 BEQ
        if S.R14 == S.R15 then S.pc = 0x273a0 else S.pc = 0x273fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x273f0] = 3

EsoDoom.AotBlocks[0x273fc] = function(S)
        -- 0x000273fc LW
        S.R10 = S.mem[(S.R3 + (-304))] or 0
        -- 0x00027400 LW
        S.R15 = S.mem[(S.R3 + (-404))] or 0
        -- 0x00027404 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x00027408 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0002740c JAL
        S.R1 = 0x27410
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x273fc] = 5

EsoDoom.AotBlocks[0x27410] = function(S)
        -- 0x00027410 LW
        S.R13 = S.mem[(S.R3 + (-416))] or 0
        -- 0x00027414 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00027418 BGE
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x273a0 else S.pc = 0x2741c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27410] = 3

EsoDoom.AotBlocks[0x2741c] = function(S)
        -- 0x0002741c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00027420 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00027424 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00027428 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0002742c JAL
        S.pc = 0x27278
        return
end
EsoDoom.AotBlockInsnCounts[0x2741c] = 5

EsoDoom.AotBlocks[0x27430] = function(S)
        -- 0x00027430 LW
        S.R10 = S.mem[(S.R3 + (-400))] or 0
        -- 0x00027434 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027438 JAL
        S.R1 = 0x2743c
        S.pc = 0x36128
        return
end
EsoDoom.AotBlockInsnCounts[0x27430] = 3

EsoDoom.AotBlocks[0x2743c] = function(S)
        -- 0x0002743c LHU
        do local a = S.R8 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00027440 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00027444 BEQ
        if S.R15 == S.R0 then S.pc = 0x27268 else S.pc = 0x27448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2743c] = 3

EsoDoom.AotBlocks[0x27448] = function(S)
        -- 0x00027448 JAL
        S.pc = 0x273bc
        return
end
EsoDoom.AotBlockInsnCounts[0x27448] = 1

EsoDoom.AotBlocks[0x2744c] = function(S)
        -- 0x0002744c LW
        S.R10 = S.mem[(S.R3 + (-308))] or 0
        -- 0x00027450 LW
        S.R15 = S.mem[(S.R3 + (-404))] or 0
        -- 0x00027454 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x00027458 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0002745c SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00027460 JAL
        S.R1 = 0x27464
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x2744c] = 6

EsoDoom.AotBlocks[0x27464] = function(S)
        -- 0x00027464 LW
        S.R13 = S.mem[(S.R3 + (-416))] or 0
        -- 0x00027468 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002746c BLT
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2741c else S.pc = 0x27470 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27464] = 3

EsoDoom.AotBlocks[0x27470] = function(S)
        -- 0x00027470 LW
        S.R14 = S.mem[(S.R8 + (48))] or 0
        -- 0x00027474 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x00027478 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002747c JAL
        S.pc = 0x273f0
        return
end
EsoDoom.AotBlockInsnCounts[0x27470] = 4

EsoDoom.AotBlocks[0x27480] = function(S)
        -- 0x00027480 LW
        S.R12 = S.mem[(S.R3 + (-404))] or 0
        -- 0x00027484 LW
        S.R10 = S.mem[(S.R8 + (20))] or 0
        -- 0x00027488 LW
        S.R11 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002748c SUB
        S.R10 = BitAnd((S.R10 - S.R12), 0xFFFFFFFF)
        -- 0x00027490 JAL
        S.R1 = 0x27494
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x27480] = 5

EsoDoom.AotBlocks[0x27494] = function(S)
        -- 0x00027494 LW
        S.R12 = S.mem[(S.R3 + (-416))] or 0
        -- 0x00027498 BLT
        do local a = S.R12; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x273a0 else S.pc = 0x2749c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27494] = 2

EsoDoom.AotBlocks[0x2749c] = function(S)
        -- 0x0002749c LW
        S.R11 = S.mem[(S.R3 + (-412))] or 0
        -- 0x000274a0 LW
        S.R12 = S.mem[(S.R9 + (0))] or 0
        -- 0x000274a4 LUI
        S.R10 = 0xa0000
        -- 0x000274a8 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000274ac SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x000274b0 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x000274b4 JAL
        S.R1 = 0x274b8
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x2749c] = 7

EsoDoom.AotBlocks[0x274b8] = function(S)
        -- 0x000274b8 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x000274bc SUB
        S.R19 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x000274c0 LUI
        S.R12 = 0x499000
        -- 0x000274c4 ADDI
        S.R12 = BitAnd((S.R12 + (-588)), 0xFFFFFFFF)
        -- 0x000274c8 LW
        S.R16 = S.mem[(S.R12 + (0))] or 0
        -- 0x000274cc LW
        S.R10 = S.mem[(S.R12 + (8))] or 0
        -- 0x000274d0 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000274d4 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x000274d8 JAL
        S.R1 = 0x274dc
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x274b8] = 9

EsoDoom.AotBlocks[0x274dc] = function(S)
        -- 0x000274dc LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x000274e0 LUI
        S.R15 = 0x499000
        -- 0x000274e4 ADDI
        S.R12 = BitAnd((S.R15 + (-588)), 0xFFFFFFFF)
        -- 0x000274e8 ADD
        S.R20 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x000274ec LW
        S.R16 = S.mem[(S.R12 + (4))] or 0
        -- 0x000274f0 LW
        S.R10 = S.mem[(S.R12 + (12))] or 0
        -- 0x000274f4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000274f8 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x000274fc JAL
        S.R1 = 0x27500
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x274dc] = 9

EsoDoom.AotBlocks[0x27500] = function(S)
        -- 0x00027500 LW
        S.R11 = S.mem[(S.R3 + (-412))] or 0
        -- 0x00027504 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x00027508 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002750c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00027510 LW
        S.R19 = S.mem[(S.R3 + (-416))] or 0
        -- 0x00027514 ADD
        S.R18 = BitAnd((S.R16 + S.R12), 0xFFFFFFFF)
        -- 0x00027518 JAL
        S.R1 = 0x2751c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x27500] = 7

EsoDoom.AotBlocks[0x2751c] = function(S)
        -- 0x0002751c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027520 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00027524 JAL
        S.R1 = 0x27528
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2751c] = 3

EsoDoom.AotBlocks[0x27528] = function(S)
        -- 0x00027528 LW
        S.R15 = S.mem[(S.R9 + (8))] or 0
        -- 0x0002752c LW
        S.R13 = S.mem[(S.R3 + (-404))] or 0
        -- 0x00027530 LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x00027534 ADD
        S.R12 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x00027538 SLLI
        S.R13 = BitAnd((S.R15 * 4096), 0xFFFFFFFF)
        -- 0x0002753c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x275c8 else S.pc = 0x27540 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27528] = 6

EsoDoom.AotBlocks[0x27540] = function(S)
        -- 0x00027540 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027544 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00027548 JAL
        S.R1 = 0x2754c
        S.pc = 0x2b064
        return
end
EsoDoom.AotBlockInsnCounts[0x27540] = 3

EsoDoom.AotBlocks[0x2754c] = function(S)
        -- 0x0002754c LW
        S.R13 = S.mem[(S.R3 + (-408))] or 0
        -- 0x00027550 BEQ
        if S.R13 == S.R0 then S.pc = 0x27330 else S.pc = 0x27554 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2754c] = 2

EsoDoom.AotBlocks[0x27554] = function(S)
        -- 0x00027554 LW
        S.R12 = S.mem[(S.R3 + (-400))] or 0
        -- 0x00027558 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002755c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00027560 JAL
        S.R1 = 0x27564
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x27554] = 4

EsoDoom.AotBlocks[0x27564] = function(S)
        -- 0x00027564 JAL
        S.pc = 0x27330
        return
end
EsoDoom.AotBlockInsnCounts[0x27564] = 1

EsoDoom.AotBlocks[0x27568] = function(S)
        -- 0x00027568 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002756c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027570 JAL
        S.pc = 0x27330
        return
end
EsoDoom.AotBlockInsnCounts[0x27568] = 3

EsoDoom.AotBlocks[0x27574] = function(S)
        -- 0x00027574 LW
        S.R10 = S.mem[(S.R3 + (-308))] or 0
        -- 0x00027578 LW
        S.R15 = S.mem[(S.R3 + (-404))] or 0
        -- 0x0002757c SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x00027580 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00027584 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00027588 JAL
        S.R1 = 0x2758c
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x27574] = 6

EsoDoom.AotBlocks[0x2758c] = function(S)
        -- 0x0002758c LW
        S.R13 = S.mem[(S.R3 + (-416))] or 0
        -- 0x00027590 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00027594 BLT
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2741c else S.pc = 0x27598 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2758c] = 3

EsoDoom.AotBlocks[0x27598] = function(S)
        -- 0x00027598 LW
        S.R10 = S.mem[(S.R3 + (-304))] or 0
        -- 0x0002759c LW
        S.R13 = S.mem[(S.R3 + (-404))] or 0
        -- 0x000275a0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000275a4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000275a8 SUB
        S.R10 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x000275ac JAL
        S.R1 = 0x275b0
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x27598] = 6

EsoDoom.AotBlocks[0x275b0] = function(S)
        -- 0x000275b0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000275b4 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x000275b8 LW
        S.R13 = S.mem[(S.R3 + (-416))] or 0
        -- 0x000275bc BLT
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2741c else S.pc = 0x275c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x275b0] = 4

EsoDoom.AotBlocks[0x275c0] = function(S)
        -- 0x000275c0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000275c4 JAL
        S.pc = 0x273a4
        return
end
EsoDoom.AotBlockInsnCounts[0x275c0] = 2

EsoDoom.AotBlocks[0x275c8] = function(S)
        -- 0x000275c8 LW
        S.R13 = S.mem[(S.R3 + (-408))] or 0
        -- 0x000275cc ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000275d0 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000275d4 JAL
        S.R1 = 0x275d8
        S.pc = 0x2b188
        return
end
EsoDoom.AotBlockInsnCounts[0x275c8] = 4

EsoDoom.AotBlocks[0x275d8] = function(S)
        -- 0x000275d8 JAL
        S.pc = 0x2754c
        return
end
EsoDoom.AotBlockInsnCounts[0x275d8] = 1

EsoDoom.AotBlocks[0x275dc] = function(S)
        -- 0x000275dc LW
        S.R12 = S.mem[(S.R10 + (8))] or 0
        -- 0x000275e0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000275e4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000275e8 LH
        do local a = S.R12 + (18); local m = a % 4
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
        -- 0x000275ec BNE
        if S.R14 ~= S.R0 then S.pc = 0x2760c else S.pc = 0x275f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x275dc] = 5

EsoDoom.AotBlocks[0x275f0] = function(S)
        -- 0x000275f0 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000275f4 JAL
        S.R1 = 0x275f8
        S.pc = 0x2894c
        return
end
EsoDoom.AotBlockInsnCounts[0x275f0] = 2

EsoDoom.AotBlocks[0x275f8] = function(S)
        -- 0x000275f8 LW
        S.R10 = S.mem[(S.R3 + (-312))] or 0
        -- 0x000275fc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027600 SLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x00027604 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00027608 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x275f8] = 5

EsoDoom.AotBlocks[0x27604] = function(S)
        -- 0x00027604 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00027608 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27604] = 2

EsoDoom.AotBlocks[0x2760c] = function(S)
        -- 0x0002760c LW
        S.R13 = S.mem[(S.R3 + (-420))] or 0
        -- 0x00027610 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00027614 LW
        S.R11 = S.mem[(S.R13 + (16))] or 0
        -- 0x00027618 LW
        S.R10 = S.mem[(S.R13 + (12))] or 0
        -- 0x0002761c JAL
        S.R1 = 0x27620
        S.pc = 0x28574
        return
end
EsoDoom.AotBlockInsnCounts[0x2760c] = 5

EsoDoom.AotBlocks[0x27620] = function(S)
        -- 0x00027620 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027624 ADDI
        S.R12 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x00027628 LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002762c LW
        S.R10 = S.mem[(S.R3 + (-420))] or 0
        -- 0x00027630 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x00027634 JAL
        S.R1 = 0x27638
        S.pc = 0x373c8
        return
end
EsoDoom.AotBlockInsnCounts[0x27620] = 6

EsoDoom.AotBlocks[0x27638] = function(S)
        -- 0x00027638 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002763c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027640 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00027644 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27638] = 4

EsoDoom.AotBlocks[0x27648] = function(S)
        -- 0x00027648 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x0002764c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00027650 BEQ
        if S.R15 == S.R0 then S.pc = 0x276e8 else S.pc = 0x27654 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27648] = 3

EsoDoom.AotBlocks[0x27654] = function(S)
        -- 0x00027654 LW
        S.R15 = S.mem[(S.R10 + (88))] or 0
        -- 0x00027658 ADDI
        S.R14 = BitAnd((S.R0 + (21)), 0xFFFFFFFF)
        -- 0x0002765c BEQ
        if S.R15 == S.R14 then S.pc = 0x276e8 else S.pc = 0x27660 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27654] = 3

EsoDoom.AotBlocks[0x27660] = function(S)
        -- 0x00027660 ADDI
        S.R14 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x00027664 BEQ
        if S.R15 == S.R14 then S.pc = 0x276e8 else S.pc = 0x27668 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27660] = 2

EsoDoom.AotBlocks[0x27668] = function(S)
        -- 0x00027668 LW
        S.R11 = S.mem[(S.R3 + (-428))] or 0
        -- 0x0002766c LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x00027670 LW
        S.R14 = S.mem[(S.R11 + (12))] or 0
        -- 0x00027674 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00027678 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27680 else S.pc = 0x2767c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27668] = 5

EsoDoom.AotBlocks[0x2767c] = function(S)
        -- 0x0002767c SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00027680 LW
        S.R14 = S.mem[(S.R10 + (16))] or 0
        -- 0x00027684 LW
        S.R13 = S.mem[(S.R11 + (16))] or 0
        -- 0x00027688 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002768c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x276f0 else S.pc = 0x27690 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2767c] = 5

EsoDoom.AotBlocks[0x27680] = function(S)
        -- 0x00027680 LW
        S.R14 = S.mem[(S.R10 + (16))] or 0
        -- 0x00027684 LW
        S.R13 = S.mem[(S.R11 + (16))] or 0
        -- 0x00027688 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002768c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x276f0 else S.pc = 0x27690 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27680] = 4

EsoDoom.AotBlocks[0x27690] = function(S)
        -- 0x00027690 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27698 else S.pc = 0x27694 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27690] = 1

EsoDoom.AotBlocks[0x27694] = function(S)
        -- 0x00027694 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00027698 LW
        S.R14 = S.mem[(S.R10 + (64))] or 0
        -- 0x0002769c SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000276a0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000276a4 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x276ac else S.pc = 0x276a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27694] = 5

EsoDoom.AotBlocks[0x27698] = function(S)
        -- 0x00027698 LW
        S.R14 = S.mem[(S.R10 + (64))] or 0
        -- 0x0002769c SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000276a0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000276a4 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x276ac else S.pc = 0x276a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27698] = 4

EsoDoom.AotBlocks[0x276a8] = function(S)
        -- 0x000276a8 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000276ac LW
        S.R13 = S.mem[(S.R3 + (-432))] or 0
        -- 0x000276b0 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x276e8 else S.pc = 0x276b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x276a8] = 3

EsoDoom.AotBlocks[0x276ac] = function(S)
        -- 0x000276ac LW
        S.R13 = S.mem[(S.R3 + (-432))] or 0
        -- 0x000276b0 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x276e8 else S.pc = 0x276b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x276ac] = 2

EsoDoom.AotBlocks[0x276b4] = function(S)
        -- 0x000276b4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000276b8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000276bc SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x000276c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000276c4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000276c8 JAL
        S.R1 = 0x276cc
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x276b4] = 6

EsoDoom.AotBlocks[0x276cc] = function(S)
        -- 0x000276cc LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x000276d0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x276f8 else S.pc = 0x276d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x276cc] = 2

EsoDoom.AotBlocks[0x276d4] = function(S)
        -- 0x000276d4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000276d8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000276dc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000276e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000276e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x276d4] = 5

EsoDoom.AotBlocks[0x276e8] = function(S)
        -- 0x000276e8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000276ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x276e8] = 2

EsoDoom.AotBlocks[0x276f0] = function(S)
        -- 0x000276f0 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x000276f4 JAL
        S.pc = 0x27690
        return
end
EsoDoom.AotBlockInsnCounts[0x276f0] = 2

EsoDoom.AotBlocks[0x276f8] = function(S)
        -- 0x000276f8 LW
        S.R13 = S.mem[(S.R3 + (-432))] or 0
        -- 0x000276fc LW
        S.R11 = S.mem[(S.R3 + (-428))] or 0
        -- 0x00027700 LW
        S.R12 = S.mem[(S.R3 + (-424))] or 0
        -- 0x00027704 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00027708 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002770c JAL
        S.R1 = 0x27710
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x276f8] = 6

EsoDoom.AotBlocks[0x27710] = function(S)
        -- 0x00027710 JAL
        S.pc = 0x276d4
        return
end
EsoDoom.AotBlockInsnCounts[0x27710] = 1

EsoDoom.AotBlocks[0x27714] = function(S)
        -- 0x00027714 LW
        S.R15 = S.mem[(S.R3 + (-384))] or 0
        -- 0x00027718 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002771c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027720 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00027724 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00027728 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002772c LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00027730 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00027734 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00027738 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0002773c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00027740 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00027744 JAL
        S.R1 = 0x27748
        S.pc = 0x28574
        return
end
EsoDoom.AotBlockInsnCounts[0x27714] = 13

EsoDoom.AotBlocks[0x27748] = function(S)
        -- 0x00027748 LW
        S.R13 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002774c LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x00027750 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027754 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027758 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002775c JAL
        S.R1 = 0x27760
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x27748] = 6

EsoDoom.AotBlocks[0x27760] = function(S)
        -- 0x00027760 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027764 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027768 BNE
        if S.R9 ~= S.R15 then S.pc = 0x27774 else S.pc = 0x2776c end
        return
end
EsoDoom.AotBlockInsnCounts[0x27760] = 3

EsoDoom.AotBlocks[0x2776c] = function(S)
        -- 0x0002776c LUI
        S.R15 = 0x80000000
        -- 0x00027770 ADD
        S.R8 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00027774 LW
        S.R13 = S.mem[(S.R3 + (-392))] or 0
        -- 0x00027778 LW
        S.R12 = S.mem[(S.R3 + (-388))] or 0
        -- 0x0002777c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027780 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027784 JAL
        S.R1 = 0x27788
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x2776c] = 7

EsoDoom.AotBlocks[0x27774] = function(S)
        -- 0x00027774 LW
        S.R13 = S.mem[(S.R3 + (-392))] or 0
        -- 0x00027778 LW
        S.R12 = S.mem[(S.R3 + (-388))] or 0
        -- 0x0002777c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027780 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027784 JAL
        S.R1 = 0x27788
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x27774] = 5

EsoDoom.AotBlocks[0x27788] = function(S)
        -- 0x00027788 SUB
        S.R9 = BitAnd((S.R10 - S.R8), 0xFFFFFFFF)
        -- 0x0002778c LUI
        S.R15 = 0x80000000
        -- 0x00027790 BGEU
        if S.R15 >= S.R9 then S.pc = 0x27798 else S.pc = 0x27794 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27788] = 3

EsoDoom.AotBlocks[0x27794] = function(S)
        -- 0x00027794 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00027798 LW
        S.R11 = S.mem[(S.R3 + (-392))] or 0
        -- 0x0002779c LW
        S.R10 = S.mem[(S.R3 + (-388))] or 0
        -- 0x000277a0 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 19), 0xFFFFFFFF)
        -- 0x000277a4 JAL
        S.R1 = 0x277a8
        S.pc = 0x28540
        return
end
EsoDoom.AotBlockInsnCounts[0x27794] = 5

EsoDoom.AotBlocks[0x27798] = function(S)
        -- 0x00027798 LW
        S.R11 = S.mem[(S.R3 + (-392))] or 0
        -- 0x0002779c LW
        S.R10 = S.mem[(S.R3 + (-388))] or 0
        -- 0x000277a0 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 19), 0xFFFFFFFF)
        -- 0x000277a4 JAL
        S.R1 = 0x277a8
        S.pc = 0x28540
        return
end
EsoDoom.AotBlockInsnCounts[0x27798] = 4

EsoDoom.AotBlocks[0x277a8] = function(S)
        -- 0x000277a8 LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000277ac SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x000277b0 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 19), 0xFFFFFFFF)
        -- 0x000277b4 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x000277b8 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000277bc SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x000277c0 JAL
        S.R1 = 0x277c4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x277a8] = 7

EsoDoom.AotBlocks[0x277c4] = function(S)
        -- 0x000277c4 LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000277c8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000277cc ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x000277d0 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000277d4 JAL
        S.R1 = 0x277d8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x277c4] = 5

EsoDoom.AotBlocks[0x277d8] = function(S)
        -- 0x000277d8 LUI
        S.R15 = 0x6e000
        -- 0x000277dc ADDI
        S.R15 = BitAnd((S.R15 + (-1292)), 0xFFFFFFFF)
        -- 0x000277e0 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x000277e4 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000277e8 SW
        S.mem[(S.R3 + (-388))] = S.R10
        -- 0x000277ec ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000277f0 JAL
        S.R1 = 0x277f4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x277d8] = 7

EsoDoom.AotBlocks[0x277f4] = function(S)
        -- 0x000277f4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000277f8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000277fc SW
        S.mem[(S.R3 + (-392))] = S.R10
        -- 0x00027800 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00027804 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027808 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002780c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027810 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00027814 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x277f4] = 9

EsoDoom.AotBlocks[0x27818] = function(S)
        -- 0x00027818 LW
        S.R15 = S.mem[(S.R10 + (64))] or 0
        -- 0x0002781c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00027820 SW
        S.mem[(S.R3 + (-328))] = S.R10
        -- 0x00027824 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00027828 SW
        S.mem[(S.R3 + (-336))] = S.R11
        -- 0x0002782c LUI
        S.R9 = 0x499000
        -- 0x00027830 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00027834 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00027838 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0002783c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00027840 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00027844 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00027848 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x0002784c ADDI
        S.R9 = BitAnd((S.R9 + (-604)), 0xFFFFFFFF)
        -- 0x00027850 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00027854 SW
        S.mem[(S.R3 + (-340))] = S.R12
        -- 0x00027858 ADD
        S.R13 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0002785c LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00027860 SW
        S.mem[(S.R9 + (0))] = S.R13
        -- 0x00027864 SUB
        S.R13 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00027868 ADDI
        S.R22 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002786c SW
        S.mem[(S.R9 + (4))] = S.R13
        -- 0x00027870 ADD
        S.R13 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00027874 SUB
        S.R15 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x00027878 SW
        S.mem[(S.R9 + (8))] = S.R15
        -- 0x0002787c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00027880 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027884 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00027888 SW
        S.mem[(S.R3 + (-332))] = S.R14
        -- 0x0002788c ADDI
        S.R21 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00027890 SW
        S.mem[(S.R9 + (12))] = S.R13
        -- 0x00027894 JAL
        S.R1 = 0x27898
        S.pc = 0x3cb7c
        return
end
EsoDoom.AotBlockInsnCounts[0x27818] = 32

EsoDoom.AotBlocks[0x27898] = function(S)
        -- 0x00027898 LW
        S.R11 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002789c LW
        S.R14 = S.mem[(S.R3 + (-248))] or 0
        -- 0x000278a0 LW
        S.R8 = S.mem[(S.R9 + (8))] or 0
        -- 0x000278a4 LW
        S.R20 = S.mem[(S.R9 + (12))] or 0
        -- 0x000278a8 LW
        S.R12 = S.mem[(S.R11 + (0))] or 0
        -- 0x000278ac LW
        S.R15 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x000278b0 LW
        S.R10 = S.mem[(S.R11 + (4))] or 0
        -- 0x000278b4 SUB
        S.R8 = BitAnd((S.R8 - S.R14), 0xFFFFFFFF)
        -- 0x000278b8 LUI
        S.R11 = 0xffe00000
        -- 0x000278bc SUB
        S.R20 = BitAnd((S.R20 - S.R14), 0xFFFFFFFF)
        -- 0x000278c0 ADD
        S.R8 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x000278c4 LUI
        S.R14 = 0x200000
        -- 0x000278c8 SW
        S.mem[(S.R3 + (-356))] = S.R12
        -- 0x000278cc ADD
        S.R20 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x000278d0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000278d4 SW
        S.mem[(S.R3 + (-348))] = S.R12
        -- 0x000278d8 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 23), 0xFFFFFFFF)
        -- 0x000278dc SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 23), 0xFFFFFFFF)
        -- 0x000278e0 SW
        S.mem[(S.R3 + (-352))] = S.R10
        -- 0x000278e4 SW
        S.mem[(S.R3 + (-1384))] = S.R15
        -- 0x000278e8 SW
        S.mem[(S.R3 + (-360))] = S.R0
        -- 0x000278ec SW
        S.mem[(S.R3 + (-364))] = S.R0
        -- 0x000278f0 BLT
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x279a0 else S.pc = 0x278f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27898] = 23

EsoDoom.AotBlocks[0x278a4] = function(S)
        -- 0x000278a4 LW
        S.R20 = S.mem[(S.R9 + (12))] or 0
        -- 0x000278a8 LW
        S.R12 = S.mem[(S.R11 + (0))] or 0
        -- 0x000278ac LW
        S.R15 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x000278b0 LW
        S.R10 = S.mem[(S.R11 + (4))] or 0
        -- 0x000278b4 SUB
        S.R8 = BitAnd((S.R8 - S.R14), 0xFFFFFFFF)
        -- 0x000278b8 LUI
        S.R11 = 0xffe00000
        -- 0x000278bc SUB
        S.R20 = BitAnd((S.R20 - S.R14), 0xFFFFFFFF)
        -- 0x000278c0 ADD
        S.R8 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x000278c4 LUI
        S.R14 = 0x200000
        -- 0x000278c8 SW
        S.mem[(S.R3 + (-356))] = S.R12
        -- 0x000278cc ADD
        S.R20 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x000278d0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000278d4 SW
        S.mem[(S.R3 + (-348))] = S.R12
        -- 0x000278d8 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 23), 0xFFFFFFFF)
        -- 0x000278dc SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 23), 0xFFFFFFFF)
        -- 0x000278e0 SW
        S.mem[(S.R3 + (-352))] = S.R10
        -- 0x000278e4 SW
        S.mem[(S.R3 + (-1384))] = S.R15
        -- 0x000278e8 SW
        S.mem[(S.R3 + (-360))] = S.R0
        -- 0x000278ec SW
        S.mem[(S.R3 + (-364))] = S.R0
        -- 0x000278f0 BLT
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x279a0 else S.pc = 0x278f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x278a4] = 20

EsoDoom.AotBlocks[0x278f4] = function(S)
        -- 0x000278f4 LW
        S.R15 = S.mem[(S.R3 + (-252))] or 0
        -- 0x000278f8 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000278fc LW
        S.R19 = S.mem[(S.R9 + (4))] or 0
        -- 0x00027900 LW
        S.R9 = S.mem[(S.R9 + (0))] or 0
        -- 0x00027904 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00027908 SUB
        S.R19 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x0002790c SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x00027910 LUI
        S.R18 = 0x27000
        -- 0x00027914 SUB
        S.R19 = BitAnd((S.R19 - S.R14), 0xFFFFFFFF)
        -- 0x00027918 ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0002791c SW
        S.mem[(S.R2 + (0))] = S.R26
        -- 0x00027920 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 23), 0xFFFFFFFF)
        -- 0x00027924 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 23), 0xFFFFFFFF)
        -- 0x00027928 ADDI
        S.R18 = BitAnd((S.R18 + (-1392)), 0xFFFFFFFF)
        -- 0x0002792c ADDI
        S.R26 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00027930 BGE
        do local a = S.R9; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2793c else S.pc = 0x27934 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x278f4] = 16

EsoDoom.AotBlocks[0x2792c] = function(S)
        -- 0x0002792c ADDI
        S.R26 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00027930 BGE
        do local a = S.R9; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2793c else S.pc = 0x27934 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2792c] = 2

EsoDoom.AotBlocks[0x27934] = function(S)
        -- 0x00027934 JAL
        S.pc = 0x2798c
        return
end
EsoDoom.AotBlockInsnCounts[0x27934] = 1

EsoDoom.AotBlocks[0x27938] = function(S)
        -- 0x00027938 BLT
        do local a = S.R9; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2798c else S.pc = 0x2793c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27938] = 1

EsoDoom.AotBlocks[0x2793c] = function(S)
        -- 0x0002793c ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00027940 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027944 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027948 JAL
        S.R1 = 0x2794c
        S.pc = 0x28c40
        return
end
EsoDoom.AotBlockInsnCounts[0x2793c] = 4

EsoDoom.AotBlocks[0x2794c] = function(S)
        -- 0x0002794c ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x00027950 BNE
        if S.R10 ~= S.R0 then S.pc = 0x27938 else S.pc = 0x27954 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2794c] = 2

EsoDoom.AotBlocks[0x27954] = function(S)
        -- 0x00027954 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00027958 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002795c LW
        S.R26 = S.mem[(S.R2 + (0))] or 0
        -- 0x00027960 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027964 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027968 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002796c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027970 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00027974 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027978 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002797c LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027980 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00027984 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027988 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27954] = 14

EsoDoom.AotBlocks[0x27960] = function(S)
        -- 0x00027960 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027964 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027968 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002796c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027970 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00027974 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027978 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002797c LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027980 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00027984 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027988 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27960] = 11

EsoDoom.AotBlocks[0x2798c] = function(S)
        -- 0x0002798c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00027990 BGE
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2792c else S.pc = 0x27994 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2798c] = 2

EsoDoom.AotBlocks[0x27994] = function(S)
        -- 0x00027994 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00027998 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002799c LW
        S.R26 = S.mem[(S.R2 + (0))] or 0
        -- 0x000279a0 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000279a4 JAL
        S.R1 = 0x279a8
        S.pc = 0x289c4
        return
end
EsoDoom.AotBlockInsnCounts[0x27994] = 5

EsoDoom.AotBlocks[0x279a0] = function(S)
        -- 0x000279a0 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000279a4 JAL
        S.R1 = 0x279a8
        S.pc = 0x289c4
        return
end
EsoDoom.AotBlockInsnCounts[0x279a0] = 2

EsoDoom.AotBlocks[0x279a8] = function(S)
        -- 0x000279a8 LW
        S.R14 = S.mem[(S.R3 + (-348))] or 0
        -- 0x000279ac LW
        S.R15 = S.mem[(S.R3 + (-352))] or 0
        -- 0x000279b0 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000279b4 SW
        S.mem[(S.R23 + (12))] = S.R22
        -- 0x000279b8 SW
        S.mem[(S.R23 + (56))] = S.R14
        -- 0x000279bc SW
        S.mem[(S.R23 + (60))] = S.R15
        -- 0x000279c0 SW
        S.mem[(S.R23 + (16))] = S.R21
        -- 0x000279c4 JAL
        S.R1 = 0x279c8
        S.pc = 0x28a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x279a8] = 8

EsoDoom.AotBlocks[0x279c8] = function(S)
        -- 0x000279c8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000279cc JAL
        S.pc = 0x27960
        return
end
EsoDoom.AotBlockInsnCounts[0x279c8] = 2

EsoDoom.AotBlocks[0x279d0] = function(S)
        -- 0x000279d0 LW
        S.R15 = S.mem[(S.R10 + (64))] or 0
        -- 0x000279d4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000279d8 LW
        S.R6 = S.mem[(S.R10 + (104))] or 0
        -- 0x000279dc ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000279e0 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x000279e4 LUI
        S.R20 = 0x499000
        -- 0x000279e8 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000279ec SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000279f0 ADD
        S.R17 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000279f4 SUB
        S.R16 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x000279f8 ADD
        S.R13 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000279fc ADDI
        S.R20 = BitAnd((S.R20 + (-604)), 0xFFFFFFFF)
        -- 0x00027a00 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00027a04 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00027a08 SW
        S.mem[(S.R3 + (-328))] = S.R10
        -- 0x00027a0c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00027a10 SW
        S.mem[(S.R3 + (-340))] = S.R12
        -- 0x00027a14 SW
        S.mem[(S.R3 + (-336))] = S.R14
        -- 0x00027a18 SW
        S.mem[(S.R3 + (-332))] = S.R6
        -- 0x00027a1c SW
        S.mem[(S.R20 + (0))] = S.R17
        -- 0x00027a20 SW
        S.mem[(S.R20 + (4))] = S.R16
        -- 0x00027a24 SW
        S.mem[(S.R20 + (12))] = S.R13
        -- 0x00027a28 SW
        S.mem[(S.R20 + (8))] = S.R15
        -- 0x00027a2c JAL
        S.R1 = 0x27a30
        S.pc = 0x3cb7c
        return
end
EsoDoom.AotBlockInsnCounts[0x279d0] = 24

EsoDoom.AotBlocks[0x27a30] = function(S)
        -- 0x00027a30 LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x00027a34 LW
        S.R15 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00027a38 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00027a3c LW
        S.R17 = S.mem[(S.R12 + (4))] or 0
        -- 0x00027a40 LW
        S.R12 = S.mem[(S.R3 + (-332))] or 0
        -- 0x00027a44 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00027a48 SW
        S.mem[(S.R3 + (-1384))] = S.R15
        -- 0x00027a4c SW
        S.mem[(S.R3 + (-356))] = S.R13
        -- 0x00027a50 SW
        S.mem[(S.R3 + (-348))] = S.R13
        -- 0x00027a54 SW
        S.mem[(S.R3 + (-352))] = S.R17
        -- 0x00027a58 SW
        S.mem[(S.R3 + (-360))] = S.R0
        -- 0x00027a5c SW
        S.mem[(S.R3 + (-364))] = S.R0
        -- 0x00027a60 SLLI
        S.R15 = BitAnd((S.R12 * 524288), 0xFFFFFFFF)
        -- 0x00027a64 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27bd4 else S.pc = 0x27a68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27a30] = 14

EsoDoom.AotBlocks[0x27a68] = function(S)
        -- 0x00027a68 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00027a6c LW
        S.R13 = S.mem[(S.R3 + (-248))] or 0
        -- 0x00027a70 LW
        S.R14 = S.mem[(S.R20 + (12))] or 0
        -- 0x00027a74 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00027a78 LW
        S.R18 = S.mem[(S.R20 + (8))] or 0
        -- 0x00027a7c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00027a80 SUB
        S.R15 = BitAnd((S.R18 - S.R13), 0xFFFFFFFF)
        -- 0x00027a84 LW
        S.R12 = S.mem[(S.R3 + (-252))] or 0
        -- 0x00027a88 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00027a8c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00027a90 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00027a94 LW
        S.R9 = S.mem[(S.R20 + (0))] or 0
        -- 0x00027a98 LW
        S.R24 = S.mem[(S.R20 + (4))] or 0
        -- 0x00027a9c LUI
        S.R18 = 0xffe00000
        -- 0x00027aa0 LUI
        S.R13 = 0x200000
        -- 0x00027aa4 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00027aa8 ADD
        S.R18 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00027aac ADD
        S.R21 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00027ab0 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00027ab4 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 23), 0xFFFFFFFF)
        -- 0x00027ab8 SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R21, 23), 0xFFFFFFFF)
        -- 0x00027abc SUB
        S.R24 = BitAnd((S.R24 - S.R12), 0xFFFFFFFF)
        -- 0x00027ac0 SUB
        S.R9 = BitAnd((S.R9 - S.R12), 0xFFFFFFFF)
        -- 0x00027ac4 BLT
        do local a = S.R21; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27b68 else S.pc = 0x27ac8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27a68] = 24

EsoDoom.AotBlocks[0x27ac8] = function(S)
        -- 0x00027ac8 SUB
        S.R24 = BitAnd((S.R24 - S.R13), 0xFFFFFFFF)
        -- 0x00027acc ADD
        S.R9 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00027ad0 LUI
        S.R19 = 0x27000
        -- 0x00027ad4 SRAI
        S.R24 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R24, 23), 0xFFFFFFFF)
        -- 0x00027ad8 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 23), 0xFFFFFFFF)
        -- 0x00027adc ADDI
        S.R19 = BitAnd((S.R19 + (-688)), 0xFFFFFFFF)
        -- 0x00027ae0 ADDI
        S.R8 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00027ae4 BGE
        do local a = S.R9; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27af0 else S.pc = 0x27ae8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27ac8] = 8

EsoDoom.AotBlocks[0x27ae0] = function(S)
        -- 0x00027ae0 ADDI
        S.R8 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00027ae4 BGE
        do local a = S.R9; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27af0 else S.pc = 0x27ae8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27ae0] = 2

EsoDoom.AotBlocks[0x27ae8] = function(S)
        -- 0x00027ae8 JAL
        S.pc = 0x27b38
        return
end
EsoDoom.AotBlockInsnCounts[0x27ae8] = 1

EsoDoom.AotBlocks[0x27aec] = function(S)
        -- 0x00027aec BLT
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27b38 else S.pc = 0x27af0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27aec] = 1

EsoDoom.AotBlocks[0x27af0] = function(S)
        -- 0x00027af0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027af4 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00027af8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027afc JAL
        S.R1 = 0x27b00
        S.pc = 0x28c40
        return
end
EsoDoom.AotBlockInsnCounts[0x27af0] = 4

EsoDoom.AotBlocks[0x27b00] = function(S)
        -- 0x00027b00 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00027b04 BNE
        if S.R10 ~= S.R0 then S.pc = 0x27aec else S.pc = 0x27b08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27b00] = 2

EsoDoom.AotBlocks[0x27b08] = function(S)
        -- 0x00027b08 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027b0c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027b10 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00027b14 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00027b18 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027b1c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00027b20 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027b24 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027b28 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027b2c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027b30 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027b34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27b08] = 12

EsoDoom.AotBlocks[0x27b38] = function(S)
        -- 0x00027b38 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00027b3c BGE
        do local a = S.R21; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27ae0 else S.pc = 0x27b40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27b38] = 2

EsoDoom.AotBlocks[0x27b40] = function(S)
        -- 0x00027b40 LW
        S.R12 = S.mem[(S.R3 + (-248))] or 0
        -- 0x00027b44 LW
        S.R13 = S.mem[(S.R3 + (-252))] or 0
        -- 0x00027b48 LW
        S.R15 = S.mem[(S.R20 + (8))] or 0
        -- 0x00027b4c LW
        S.R14 = S.mem[(S.R20 + (12))] or 0
        -- 0x00027b50 LW
        S.R24 = S.mem[(S.R20 + (4))] or 0
        -- 0x00027b54 LW
        S.R9 = S.mem[(S.R20 + (0))] or 0
        -- 0x00027b58 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00027b5c SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00027b60 SUB
        S.R24 = BitAnd((S.R24 - S.R13), 0xFFFFFFFF)
        -- 0x00027b64 SUB
        S.R9 = BitAnd((S.R9 - S.R13), 0xFFFFFFFF)
        -- 0x00027b68 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 23), 0xFFFFFFFF)
        -- 0x00027b6c SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 23), 0xFFFFFFFF)
        -- 0x00027b70 BLT
        do local a = S.R19; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27bb8 else S.pc = 0x27b74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27b40] = 13

EsoDoom.AotBlocks[0x27b68] = function(S)
        -- 0x00027b68 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 23), 0xFFFFFFFF)
        -- 0x00027b6c SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 23), 0xFFFFFFFF)
        -- 0x00027b70 BLT
        do local a = S.R19; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27bb8 else S.pc = 0x27b74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27b68] = 3

EsoDoom.AotBlocks[0x27b74] = function(S)
        -- 0x00027b74 LUI
        S.R20 = 0x27000
        -- 0x00027b78 SRAI
        S.R24 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R24, 23), 0xFFFFFFFF)
        -- 0x00027b7c SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 23), 0xFFFFFFFF)
        -- 0x00027b80 ADDI
        S.R20 = BitAnd((S.R20 + (-1228)), 0xFFFFFFFF)
        -- 0x00027b84 ADDI
        S.R8 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00027b88 BGE
        do local a = S.R9; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27b94 else S.pc = 0x27b8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27b74] = 6

EsoDoom.AotBlocks[0x27b84] = function(S)
        -- 0x00027b84 ADDI
        S.R8 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00027b88 BGE
        do local a = S.R9; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27b94 else S.pc = 0x27b8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27b84] = 2

EsoDoom.AotBlocks[0x27b8c] = function(S)
        -- 0x00027b8c JAL
        S.pc = 0x27bb0
        return
end
EsoDoom.AotBlockInsnCounts[0x27b8c] = 1

EsoDoom.AotBlocks[0x27b90] = function(S)
        -- 0x00027b90 BLT
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27bb0 else S.pc = 0x27b94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27b90] = 1

EsoDoom.AotBlocks[0x27b94] = function(S)
        -- 0x00027b94 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027b98 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00027b9c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027ba0 JAL
        S.R1 = 0x27ba4
        S.pc = 0x28b58
        return
end
EsoDoom.AotBlockInsnCounts[0x27b94] = 4

EsoDoom.AotBlocks[0x27ba4] = function(S)
        -- 0x00027ba4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00027ba8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x27b90 else S.pc = 0x27bac end
        return
end
EsoDoom.AotBlockInsnCounts[0x27ba4] = 2

EsoDoom.AotBlocks[0x27bac] = function(S)
        -- 0x00027bac JAL
        S.pc = 0x27b08
        return
end
EsoDoom.AotBlockInsnCounts[0x27bac] = 1

EsoDoom.AotBlocks[0x27bb0] = function(S)
        -- 0x00027bb0 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00027bb4 BGE
        do local a = S.R19; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27b84 else S.pc = 0x27bb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27bb0] = 2

EsoDoom.AotBlocks[0x27bb8] = function(S)
        -- 0x00027bb8 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00027bbc LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00027bc0 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027bc4 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00027bc8 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027bcc LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027bd0 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027bd4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027bd8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027bdc LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027be0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027be4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027be8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27bb8] = 13

EsoDoom.AotBlocks[0x27bd4] = function(S)
        -- 0x00027bd4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027bd8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027bdc LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027be0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027be4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027be8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27bd4] = 6

EsoDoom.AotBlocks[0x27bec] = function(S)
        -- 0x00027bec LW
        S.R12 = S.mem[(S.R10 + (16))] or 0
        -- 0x00027bf0 LW
        S.R11 = S.mem[(S.R10 + (12))] or 0
        -- 0x00027bf4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00027bf8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00027bfc SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00027c00 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027c04 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00027c08 LW
        S.R9 = S.mem[(S.R10 + (56))] or 0
        -- 0x00027c0c LW
        S.R18 = S.mem[(S.R10 + (20))] or 0
        -- 0x00027c10 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00027c14 JAL
        S.R1 = 0x27c18
        S.pc = 0x279d0
        return
end
EsoDoom.AotBlockInsnCounts[0x27bec] = 11

EsoDoom.AotBlocks[0x27c18] = function(S)
        -- 0x00027c18 LW
        S.R14 = S.mem[(S.R3 + (-348))] or 0
        -- 0x00027c1c LW
        S.R15 = S.mem[(S.R3 + (-352))] or 0
        -- 0x00027c20 LW
        S.R13 = S.mem[(S.R8 + (68))] or 0
        -- 0x00027c24 SW
        S.mem[(S.R8 + (56))] = S.R14
        -- 0x00027c28 SW
        S.mem[(S.R8 + (60))] = S.R15
        -- 0x00027c2c BEQ
        if S.R18 == S.R9 then S.pc = 0x27d18 else S.pc = 0x27c30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c18] = 6

EsoDoom.AotBlocks[0x27c30] = function(S)
        -- 0x00027c30 LW
        S.R12 = S.mem[(S.R8 + (20))] or 0
        -- 0x00027c34 ADD
        S.R12 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00027c38 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27d0c else S.pc = 0x27c3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c30] = 3

EsoDoom.AotBlocks[0x27c3c] = function(S)
        -- 0x00027c3c SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00027c40 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27c60 else S.pc = 0x27c44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c3c] = 2

EsoDoom.AotBlocks[0x27c44] = function(S)
        -- 0x00027c44 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027c48 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027c4c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00027c50 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00027c54 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027c58 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00027c5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c44] = 7

EsoDoom.AotBlocks[0x27c60] = function(S)
        -- 0x00027c60 LW
        S.R15 = S.mem[(S.R8 + (108))] or 0
        -- 0x00027c64 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27d44 else S.pc = 0x27c68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c60] = 2

EsoDoom.AotBlocks[0x27c68] = function(S)
        -- 0x00027c68 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00027c6c SLLI
        S.R14 = BitAnd((S.R15 * 16384), 0xFFFFFFFF)
        -- 0x00027c70 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27d20 else S.pc = 0x27c74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c68] = 3

EsoDoom.AotBlocks[0x27c74] = function(S)
        -- 0x00027c74 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00027c78 BEQ
        if S.R15 == S.R0 then S.pc = 0x27c44 else S.pc = 0x27c7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c74] = 2

EsoDoom.AotBlocks[0x27c7c] = function(S)
        -- 0x00027c7c LW
        S.R15 = S.mem[(S.R3 + (-436))] or 0
        -- 0x00027c80 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027c84 SW
        S.mem[(S.R3 + (-440))] = S.R13
        -- 0x00027c88 BEQ
        if S.R15 == S.R0 then S.pc = 0x27c44 else S.pc = 0x27c8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c7c] = 4

EsoDoom.AotBlocks[0x27c8c] = function(S)
        -- 0x00027c8c LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00027c90 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00027c94 BNE
        if S.R15 ~= S.R0 then S.pc = 0x27c44 else S.pc = 0x27c98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c8c] = 3

EsoDoom.AotBlocks[0x27c98] = function(S)
        -- 0x00027c98 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027c9c ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00027ca0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027ca4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027ca8 JAL
        S.R1 = 0x27cac
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x27c98] = 5

EsoDoom.AotBlocks[0x27cac] = function(S)
        -- 0x00027cac LW
        S.R14 = S.mem[(S.R8 + (68))] or 0
        -- 0x00027cb0 LW
        S.R12 = S.mem[(S.R8 + (20))] or 0
        -- 0x00027cb4 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00027cb8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00027cbc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00027cc0 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00027cc4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00027cc8 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00027ccc ADDI
        S.R13 = BitAnd((S.R0 + (38)), 0xFFFFFFFF)
        -- 0x00027cd0 JAL
        S.R1 = 0x27cd4
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x27cac] = 10

EsoDoom.AotBlocks[0x27cd4] = function(S)
        -- 0x00027cd4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027cd8 JAL
        S.R1 = 0x27cdc
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x27cd4] = 2

EsoDoom.AotBlocks[0x27cdc] = function(S)
        -- 0x00027cdc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027ce0 JAL
        S.R1 = 0x27ce4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x27cdc] = 2

EsoDoom.AotBlocks[0x27ce4] = function(S)
        -- 0x00027ce4 SUB
        S.R8 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00027ce8 SLLI
        S.R8 = BitAnd((S.R8 * 4096), 0xFFFFFFFF)
        -- 0x00027cec SW
        S.mem[(S.R9 + (72))] = S.R8
        -- 0x00027cf0 JAL
        S.R1 = 0x27cf4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x27ce4] = 4

EsoDoom.AotBlocks[0x27cf4] = function(S)
        -- 0x00027cf4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027cf8 JAL
        S.R1 = 0x27cfc
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x27cf4] = 2

EsoDoom.AotBlocks[0x27cfc] = function(S)
        -- 0x00027cfc SUB
        S.R8 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00027d00 SLLI
        S.R8 = BitAnd((S.R8 * 4096), 0xFFFFFFFF)
        -- 0x00027d04 SW
        S.mem[(S.R9 + (76))] = S.R8
        -- 0x00027d08 JAL
        S.pc = 0x27c44
        return
end
EsoDoom.AotBlockInsnCounts[0x27cfc] = 4

EsoDoom.AotBlocks[0x27d0c] = function(S)
        -- 0x00027d0c SUB
        S.R12 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00027d10 SW
        S.mem[(S.R8 + (20))] = S.R12
        -- 0x00027d14 JAL
        S.pc = 0x27c3c
        return
end
EsoDoom.AotBlockInsnCounts[0x27d0c] = 3

EsoDoom.AotBlocks[0x27d18] = function(S)
        -- 0x00027d18 SW
        S.mem[(S.R8 + (20))] = S.R14
        -- 0x00027d1c JAL
        S.pc = 0x27c3c
        return
end
EsoDoom.AotBlockInsnCounts[0x27d18] = 2

EsoDoom.AotBlocks[0x27d20] = function(S)
        -- 0x00027d20 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027d24 JAL
        S.R1 = 0x27d28
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x27d20] = 2

EsoDoom.AotBlocks[0x27d28] = function(S)
        -- 0x00027d28 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027d2c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027d30 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00027d34 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00027d38 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027d3c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00027d40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27d28] = 7

EsoDoom.AotBlocks[0x27d44] = function(S)
        -- 0x00027d44 ADDI
        S.R11 = BitAnd((S.R0 + (895)), 0xFFFFFFFF)
        -- 0x00027d48 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027d4c JAL
        S.R1 = 0x27d50
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x27d44] = 3

EsoDoom.AotBlocks[0x27d50] = function(S)
        -- 0x00027d50 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00027d54 SW
        S.mem[(S.R8 + (68))] = S.R0
        -- 0x00027d58 SW
        S.mem[(S.R8 + (64))] = S.R0
        -- 0x00027d5c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x00027d60 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00027d64 JAL
        S.pc = 0x27c44
        return
end
EsoDoom.AotBlockInsnCounts[0x27d50] = 6

EsoDoom.AotBlocks[0x27d58] = function(S)
        -- 0x00027d58 SW
        S.mem[(S.R8 + (64))] = S.R0
        -- 0x00027d5c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x00027d60 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00027d64 JAL
        S.pc = 0x27c44
        return
end
EsoDoom.AotBlockInsnCounts[0x27d58] = 4

EsoDoom.AotBlocks[0x27d68] = function(S)
        -- 0x00027d68 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00027d6c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00027d70 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00027d74 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00027d78 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00027d7c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00027d80 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00027d84 SW
        S.mem[(S.R3 + (-344))] = S.R0
        -- 0x00027d88 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027d8c ADDI
        S.R22 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00027d90 ADDI
        S.R23 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00027d94 JAL
        S.R1 = 0x27d98
        S.pc = 0x279d0
        return
end
EsoDoom.AotBlockInsnCounts[0x27d68] = 12

EsoDoom.AotBlocks[0x27d98] = function(S)
        -- 0x00027d98 BEQ
        if S.R10 == S.R0 then S.pc = 0x27e1c else S.pc = 0x27d9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x27d98] = 1

EsoDoom.AotBlocks[0x27d9c] = function(S)
        -- 0x00027d9c LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00027da0 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00027da4 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00027da8 SLLI
        S.R14 = BitAnd((S.R15 * 524288), 0xFFFFFFFF)
        -- 0x00027dac ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027db0 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27e44 else S.pc = 0x27db4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27d9c] = 6

EsoDoom.AotBlocks[0x27db4] = function(S)
        -- 0x00027db4 LW
        S.R14 = S.mem[(S.R3 + (-352))] or 0
        -- 0x00027db8 LW
        S.R13 = S.mem[(S.R3 + (-348))] or 0
        -- 0x00027dbc LW
        S.R12 = S.mem[(S.R8 + (68))] or 0
        -- 0x00027dc0 SUB
        S.R11 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00027dc4 BLT
        do local a = S.R11; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27e14 else S.pc = 0x27dc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27db4] = 5

EsoDoom.AotBlocks[0x27dc8] = function(S)
        -- 0x00027dc8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027dcc SW
        S.mem[(S.R3 + (-344))] = S.R11
        -- 0x00027dd0 SLLI
        S.R11 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00027dd4 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27df0 else S.pc = 0x27dd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27dc8] = 4

EsoDoom.AotBlocks[0x27dd8] = function(S)
        -- 0x00027dd8 LW
        S.R11 = S.mem[(S.R8 + (20))] or 0
        -- 0x00027ddc SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00027de0 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27e14 else S.pc = 0x27de4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27dd8] = 3

EsoDoom.AotBlocks[0x27de4] = function(S)
        -- 0x00027de4 SUB
        S.R11 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x00027de8 LUI
        S.R14 = 0x180000
        -- 0x00027dec BLT
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27e14 else S.pc = 0x27df0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27de4] = 3

EsoDoom.AotBlocks[0x27df0] = function(S)
        -- 0x00027df0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 10), 0xFFFFFFFF)
        -- 0x00027df4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x00027df8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x27e0c else S.pc = 0x27dfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x27df0] = 3

EsoDoom.AotBlocks[0x27dfc] = function(S)
        -- 0x00027dfc LW
        S.R14 = S.mem[(S.R3 + (-356))] or 0
        -- 0x00027e00 LUI
        S.R15 = 0x180000
        -- 0x00027e04 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00027e08 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27e14 else S.pc = 0x27e0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27dfc] = 4

EsoDoom.AotBlocks[0x27e04] = function(S)
        -- 0x00027e04 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00027e08 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27e14 else S.pc = 0x27e0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27e04] = 2

EsoDoom.AotBlocks[0x27e0c] = function(S)
        -- 0x00027e0c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00027e10 JAL
        S.pc = 0x27e48
        return
end
EsoDoom.AotBlockInsnCounts[0x27e0c] = 2

EsoDoom.AotBlocks[0x27e14] = function(S)
        -- 0x00027e14 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027e18 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027e1c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027e20 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027e24 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027e28 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00027e2c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027e30 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027e34 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027e38 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00027e3c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027e40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27e14] = 12

EsoDoom.AotBlocks[0x27e1c] = function(S)
        -- 0x00027e1c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027e20 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027e24 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027e28 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00027e2c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027e30 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027e34 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027e38 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00027e3c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027e40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27e1c] = 10

EsoDoom.AotBlocks[0x27e20] = function(S)
        -- 0x00027e20 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027e24 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027e28 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00027e2c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027e30 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027e34 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027e38 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00027e3c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027e40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27e20] = 9

EsoDoom.AotBlocks[0x27e44] = function(S)
        -- 0x00027e44 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00027e48 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027e4c JAL
        S.R1 = 0x27e50
        S.pc = 0x289c4
        return
end
EsoDoom.AotBlockInsnCounts[0x27e44] = 3

EsoDoom.AotBlocks[0x27e48] = function(S)
        -- 0x00027e48 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027e4c JAL
        S.R1 = 0x27e50
        S.pc = 0x289c4
        return
end
EsoDoom.AotBlockInsnCounts[0x27e48] = 2

EsoDoom.AotBlocks[0x27e50] = function(S)
        -- 0x00027e50 LW
        S.R15 = S.mem[(S.R3 + (-352))] or 0
        -- 0x00027e54 LW
        S.R14 = S.mem[(S.R3 + (-348))] or 0
        -- 0x00027e58 LW
        S.R13 = S.mem[(S.R8 + (12))] or 0
        -- 0x00027e5c SW
        S.mem[(S.R8 + (60))] = S.R15
        -- 0x00027e60 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x00027e64 SW
        S.mem[(S.R8 + (56))] = S.R14
        -- 0x00027e68 SW
        S.mem[(S.R8 + (12))] = S.R22
        -- 0x00027e6c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027e70 SW
        S.mem[(S.R8 + (16))] = S.R23
        -- 0x00027e74 ADDI
        S.R22 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00027e78 ADDI
        S.R21 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00027e7c JAL
        S.R1 = 0x27e80
        S.pc = 0x28a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x27e50] = 12

EsoDoom.AotBlocks[0x27e80] = function(S)
        -- 0x00027e80 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00027e84 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x00027e88 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x9)
        -- 0x00027e8c BNE
        if S.R14 ~= S.R0 then S.pc = 0x27f20 else S.pc = 0x27e90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27e80] = 4

EsoDoom.AotBlocks[0x27e90] = function(S)
        -- 0x00027e90 LW
        S.R14 = S.mem[(S.R3 + (-364))] or 0
        -- 0x00027e94 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00027e98 SW
        S.mem[(S.R3 + (-364))] = S.R15
        -- 0x00027e9c BEQ
        if S.R14 == S.R0 then S.pc = 0x27f20 else S.pc = 0x27ea0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27e90] = 4

EsoDoom.AotBlocks[0x27ea0] = function(S)
        -- 0x00027ea0 LUI
        S.R14 = 0x499000
        -- 0x00027ea4 ADDI
        S.R23 = BitAnd((S.R14 + (-684)), 0xFFFFFFFF)
        -- 0x00027ea8 JAL
        S.pc = 0x27ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x27ea0] = 3

EsoDoom.AotBlocks[0x27eac] = function(S)
        -- 0x00027eac LW
        S.R14 = S.mem[(S.R3 + (-364))] or 0
        -- 0x00027eb0 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00027eb4 SW
        S.mem[(S.R3 + (-364))] = S.R15
        -- 0x00027eb8 BEQ
        if S.R14 == S.R0 then S.pc = 0x27f20 else S.pc = 0x27ebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x27eac] = 4

EsoDoom.AotBlocks[0x27ebc] = function(S)
        -- 0x00027ebc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00027ec0 ADD
        S.R15 = BitAnd((S.R23 + S.R15), 0xFFFFFFFF)
        -- 0x00027ec4 LW
        S.R9 = S.mem[(S.R15 + (0))] or 0
        -- 0x00027ec8 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00027ecc LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00027ed0 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00027ed4 JAL
        S.R1 = 0x27ed8
        S.pc = 0x28574
        return
end
EsoDoom.AotBlockInsnCounts[0x27ebc] = 7

EsoDoom.AotBlocks[0x27ed8] = function(S)
        -- 0x00027ed8 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027edc ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00027ee0 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00027ee4 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00027ee8 JAL
        S.R1 = 0x27eec
        S.pc = 0x28574
        return
end
EsoDoom.AotBlockInsnCounts[0x27ed8] = 5

EsoDoom.AotBlocks[0x27eec] = function(S)
        -- 0x00027eec BEQ
        if S.R20 == S.R10 then S.pc = 0x27eac else S.pc = 0x27ef0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27eec] = 1

EsoDoom.AotBlocks[0x27ef0] = function(S)
        -- 0x00027ef0 LH
        do local a = S.R9 + (18); local m = a % 4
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
        -- 0x00027ef4 BEQ
        if S.R15 == S.R0 then S.pc = 0x27eac else S.pc = 0x27ef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27ef0] = 2

EsoDoom.AotBlocks[0x27ef8] = function(S)
        -- 0x00027ef8 LW
        S.R15 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00027efc ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027f00 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027f04 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x00027f08 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 6), 0xFFFFFFFF)
        -- 0x00027f0c JAL
        S.R1 = 0x27f10
        S.pc = 0x35bc0
        return
end
EsoDoom.AotBlockInsnCounts[0x27ef8] = 6

EsoDoom.AotBlocks[0x27f00] = function(S)
        -- 0x00027f00 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027f04 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x00027f08 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 6), 0xFFFFFFFF)
        -- 0x00027f0c JAL
        S.R1 = 0x27f10
        S.pc = 0x35bc0
        return
end
EsoDoom.AotBlockInsnCounts[0x27f00] = 4

EsoDoom.AotBlocks[0x27f10] = function(S)
        -- 0x00027f10 LW
        S.R14 = S.mem[(S.R3 + (-364))] or 0
        -- 0x00027f14 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00027f18 SW
        S.mem[(S.R3 + (-364))] = S.R15
        -- 0x00027f1c BNE
        if S.R14 ~= S.R0 then S.pc = 0x27ebc else S.pc = 0x27f20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27f10] = 4

EsoDoom.AotBlocks[0x27f20] = function(S)
        -- 0x00027f20 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027f24 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027f28 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00027f2c JAL
        S.pc = 0x27e20
        return
end
EsoDoom.AotBlockInsnCounts[0x27f20] = 4

EsoDoom.AotBlocks[0x27f30] = function(S)
        -- 0x00027f30 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00027f34 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00027f38 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00027f3c LUI
        S.R20 = 0x27000
        -- 0x00027f40 LUI
        S.R21 = 0x10000
        -- 0x00027f44 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00027f48 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00027f4c SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00027f50 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00027f54 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x00027f58 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x00027f5c SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00027f60 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00027f64 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00027f68 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x00027f6c SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x00027f70 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027f74 SW
        S.mem[(S.R3 + (-384))] = S.R10
        -- 0x00027f78 ADDI
        S.R20 = BitAnd((S.R20 + (-136)), 0xFFFFFFFF)
        -- 0x00027f7c ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00027f80 ADDI
        S.R25 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00027f84 ADDI
        S.R24 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027f88 LW
        S.R9 = S.mem[(S.R8 + (12))] or 0
        -- 0x00027f8c LW
        S.R15 = S.mem[(S.R8 + (64))] or 0
        -- 0x00027f90 LW
        S.R12 = S.mem[(S.R8 + (72))] or 0
        -- 0x00027f94 SUB
        S.R27 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x00027f98 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00027f9c BLT
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27fac else S.pc = 0x27fa0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27f30] = 28

EsoDoom.AotBlocks[0x27f88] = function(S)
        -- 0x00027f88 LW
        S.R9 = S.mem[(S.R8 + (12))] or 0
        -- 0x00027f8c LW
        S.R15 = S.mem[(S.R8 + (64))] or 0
        -- 0x00027f90 LW
        S.R12 = S.mem[(S.R8 + (72))] or 0
        -- 0x00027f94 SUB
        S.R27 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x00027f98 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00027f9c BLT
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27fac else S.pc = 0x27fa0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27f88] = 6

EsoDoom.AotBlocks[0x27fa0] = function(S)
        -- 0x00027fa0 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00027fa4 ADDI
        S.R9 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00027fa8 ADDI
        S.R27 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00027fac LW
        S.R18 = S.mem[(S.R8 + (16))] or 0
        -- 0x00027fb0 LW
        S.R13 = S.mem[(S.R8 + (76))] or 0
        -- 0x00027fb4 SUB
        S.R26 = BitAnd((S.R18 - S.R15), 0xFFFFFFFF)
        -- 0x00027fb8 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00027fbc BLT
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27fcc else S.pc = 0x27fc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27fa0] = 8

EsoDoom.AotBlocks[0x27fac] = function(S)
        -- 0x00027fac LW
        S.R18 = S.mem[(S.R8 + (16))] or 0
        -- 0x00027fb0 LW
        S.R13 = S.mem[(S.R8 + (76))] or 0
        -- 0x00027fb4 SUB
        S.R26 = BitAnd((S.R18 - S.R15), 0xFFFFFFFF)
        -- 0x00027fb8 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00027fbc BLT
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27fcc else S.pc = 0x27fc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27fac] = 5

EsoDoom.AotBlocks[0x27fc0] = function(S)
        -- 0x00027fc0 ADDI
        S.R15 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027fc4 ADDI
        S.R18 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00027fc8 ADDI
        S.R26 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00027fcc ADD
        S.R13 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x00027fd0 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00027fd4 ADDI
        S.R15 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00027fd8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027fdc ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027fe0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00027fe4 SW
        S.mem[(S.R3 + (-368))] = S.R21
        -- 0x00027fe8 JAL
        S.R1 = 0x27fec
        S.pc = 0x29484
        return
end
EsoDoom.AotBlockInsnCounts[0x27fc0] = 11

EsoDoom.AotBlocks[0x27fcc] = function(S)
        -- 0x00027fcc ADD
        S.R13 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x00027fd0 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00027fd4 ADDI
        S.R15 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00027fd8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027fdc ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027fe0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00027fe4 SW
        S.mem[(S.R3 + (-368))] = S.R21
        -- 0x00027fe8 JAL
        S.R1 = 0x27fec
        S.pc = 0x29484
        return
end
EsoDoom.AotBlockInsnCounts[0x27fcc] = 8

EsoDoom.AotBlocks[0x27fec] = function(S)
        -- 0x00027fec LW
        S.R13 = S.mem[(S.R8 + (76))] or 0
        -- 0x00027ff0 LW
        S.R12 = S.mem[(S.R8 + (72))] or 0
        -- 0x00027ff4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027ff8 ADD
        S.R13 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x00027ffc ADD
        S.R12 = BitAnd((S.R27 + S.R12), 0xFFFFFFFF)
        -- 0x00028000 ADDI
        S.R15 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00028004 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028008 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0002800c JAL
        S.R1 = 0x28010
        S.pc = 0x29484
        return
end
EsoDoom.AotBlockInsnCounts[0x27fec] = 9

EsoDoom.AotBlocks[0x28000] = function(S)
        -- 0x00028000 ADDI
        S.R15 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00028004 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028008 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0002800c JAL
        S.R1 = 0x28010
        S.pc = 0x29484
        return
end
EsoDoom.AotBlockInsnCounts[0x28000] = 4

EsoDoom.AotBlocks[0x28010] = function(S)
        -- 0x00028010 LW
        S.R13 = S.mem[(S.R8 + (76))] or 0
        -- 0x00028014 LW
        S.R12 = S.mem[(S.R8 + (72))] or 0
        -- 0x00028018 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002801c ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00028020 ADD
        S.R13 = BitAnd((S.R26 + S.R13), 0xFFFFFFFF)
        -- 0x00028024 ADD
        S.R12 = BitAnd((S.R9 + S.R12), 0xFFFFFFFF)
        -- 0x00028028 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002802c ADDI
        S.R15 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00028030 JAL
        S.R1 = 0x28034
        S.pc = 0x29484
        return
end
EsoDoom.AotBlockInsnCounts[0x28010] = 9

EsoDoom.AotBlocks[0x28034] = function(S)
        -- 0x00028034 LW
        S.R14 = S.mem[(S.R3 + (-368))] or 0
        -- 0x00028038 BEQ
        if S.R14 == S.R21 then S.pc = 0x280c4 else S.pc = 0x2803c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28034] = 2

EsoDoom.AotBlocks[0x2803c] = function(S)
        -- 0x0002803c ADDI
        S.R14 = BitAnd((S.R14 + (-2048)), 0xFFFFFFFF)
        -- 0x00028040 SW
        S.mem[(S.R3 + (-368))] = S.R14
        -- 0x00028044 BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2811c else S.pc = 0x28048 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2803c] = 3

EsoDoom.AotBlocks[0x28048] = function(S)
        -- 0x00028048 LUI
        S.R15 = 0x10000
        -- 0x0002804c ADDI
        S.R15 = BitAnd((S.R15 + (-2048)), 0xFFFFFFFF)
        -- 0x00028050 SUB
        S.R11 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00028054 SW
        S.mem[(S.R3 + (-368))] = S.R11
        -- 0x00028058 ADDI
        S.R15 = BitAnd((S.R0 + (-2048)), 0xFFFFFFFF)
        -- 0x0002805c BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28170 else S.pc = 0x28060 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28048] = 6

EsoDoom.AotBlocks[0x28060] = function(S)
        -- 0x00028060 LW
        S.R10 = S.mem[(S.R8 + (72))] or 0
        -- 0x00028064 JAL
        S.R1 = 0x28068
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x28060] = 2

EsoDoom.AotBlocks[0x28068] = function(S)
        -- 0x00028068 SW
        S.mem[(S.R3 + (-388))] = S.R10
        -- 0x0002806c LW
        S.R11 = S.mem[(S.R3 + (-368))] or 0
        -- 0x00028070 LW
        S.R10 = S.mem[(S.R8 + (76))] or 0
        -- 0x00028074 JAL
        S.R1 = 0x28078
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x28068] = 4

EsoDoom.AotBlocks[0x28078] = function(S)
        -- 0x00028078 LW
        S.R14 = S.mem[(S.R3 + (-376))] or 0
        -- 0x0002807c SW
        S.mem[(S.R3 + (-392))] = S.R10
        -- 0x00028080 LW
        S.R15 = S.mem[(S.R14 + (44))] or 0
        -- 0x00028084 BEQ
        if S.R15 == S.R0 then S.pc = 0x28184 else S.pc = 0x28088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28078] = 4

EsoDoom.AotBlocks[0x28088] = function(S)
        -- 0x00028088 BEQ
        if S.R15 == S.R24 then S.pc = 0x281a4 else S.pc = 0x2808c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28088] = 1

EsoDoom.AotBlocks[0x2808c] = function(S)
        -- 0x0002808c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00028090 JAL
        S.R1 = 0x28094
        S.pc = 0x27714
        return
end
EsoDoom.AotBlockInsnCounts[0x2808c] = 2

EsoDoom.AotBlocks[0x28094] = function(S)
        -- 0x00028094 LW
        S.R15 = S.mem[(S.R3 + (-388))] or 0
        -- 0x00028098 LW
        S.R10 = S.mem[(S.R3 + (-392))] or 0
        -- 0x0002809c LW
        S.R14 = S.mem[(S.R8 + (16))] or 0
        -- 0x000280a0 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x000280a4 SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x000280a8 ADD
        S.R12 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000280ac SW
        S.mem[(S.R8 + (72))] = S.R15
        -- 0x000280b0 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000280b4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000280b8 JAL
        S.R1 = 0x280bc
        S.pc = 0x27d68
        return
end
EsoDoom.AotBlockInsnCounts[0x28094] = 10

EsoDoom.AotBlocks[0x2809c] = function(S)
        -- 0x0002809c LW
        S.R14 = S.mem[(S.R8 + (16))] or 0
        -- 0x000280a0 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x000280a4 SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x000280a8 ADD
        S.R12 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000280ac SW
        S.mem[(S.R8 + (72))] = S.R15
        -- 0x000280b0 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000280b4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000280b8 JAL
        S.R1 = 0x280bc
        S.pc = 0x27d68
        return
end
EsoDoom.AotBlockInsnCounts[0x2809c] = 8

EsoDoom.AotBlocks[0x280bc] = function(S)
        -- 0x000280bc BNE
        if S.R10 ~= S.R0 then S.pc = 0x280e0 else S.pc = 0x280c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x280bc] = 1

EsoDoom.AotBlocks[0x280c0] = function(S)
        -- 0x000280c0 BNE
        if S.R25 ~= S.R24 then S.pc = 0x2817c else S.pc = 0x280c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x280c0] = 1

EsoDoom.AotBlocks[0x280c4] = function(S)
        -- 0x000280c4 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x000280c8 LW
        S.R15 = S.mem[(S.R8 + (76))] or 0
        -- 0x000280cc LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x000280d0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000280d4 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000280d8 JAL
        S.R1 = 0x280dc
        S.pc = 0x27d68
        return
end
EsoDoom.AotBlockInsnCounts[0x280c4] = 6

EsoDoom.AotBlocks[0x280dc] = function(S)
        -- 0x000280dc BEQ
        if S.R10 == S.R0 then S.pc = 0x281b0 else S.pc = 0x280e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x280dc] = 1

EsoDoom.AotBlocks[0x280e0] = function(S)
        -- 0x000280e0 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000280e4 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000280e8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000280ec LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000280f0 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000280f4 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000280f8 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000280fc LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00028100 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00028104 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00028108 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002810c LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00028110 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028114 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00028118 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x280e0] = 15

EsoDoom.AotBlocks[0x28104] = function(S)
        -- 0x00028104 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00028108 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002810c LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00028110 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028114 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00028118 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28104] = 6

EsoDoom.AotBlocks[0x2811c] = function(S)
        -- 0x0002811c LW
        S.R10 = S.mem[(S.R8 + (72))] or 0
        -- 0x00028120 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00028124 JAL
        S.R1 = 0x28128
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2811c] = 3

EsoDoom.AotBlocks[0x28128] = function(S)
        -- 0x00028128 LW
        S.R11 = S.mem[(S.R3 + (-368))] or 0
        -- 0x0002812c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028130 LW
        S.R10 = S.mem[(S.R8 + (76))] or 0
        -- 0x00028134 JAL
        S.R1 = 0x28138
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x28128] = 4

EsoDoom.AotBlocks[0x28138] = function(S)
        -- 0x00028138 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002813c LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x00028140 ADD
        S.R11 = BitAnd((S.R9 + S.R11), 0xFFFFFFFF)
        -- 0x00028144 ADD
        S.R12 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00028148 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002814c JAL
        S.R1 = 0x28150
        S.pc = 0x27d68
        return
end
EsoDoom.AotBlockInsnCounts[0x28138] = 6

EsoDoom.AotBlocks[0x28150] = function(S)
        -- 0x00028150 BEQ
        if S.R10 == S.R0 then S.pc = 0x280c4 else S.pc = 0x28154 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28150] = 1

EsoDoom.AotBlocks[0x28154] = function(S)
        -- 0x00028154 LW
        S.R15 = S.mem[(S.R3 + (-368))] or 0
        -- 0x00028158 LUI
        S.R11 = 0x10000
        -- 0x0002815c ADDI
        S.R11 = BitAnd((S.R11 + (-2048)), 0xFFFFFFFF)
        -- 0x00028160 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x00028164 SW
        S.mem[(S.R3 + (-368))] = S.R11
        -- 0x00028168 ADDI
        S.R14 = BitAnd((S.R0 + (-2048)), 0xFFFFFFFF)
        -- 0x0002816c BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28194 else S.pc = 0x28170 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28154] = 7

EsoDoom.AotBlocks[0x28170] = function(S)
        -- 0x00028170 LUI
        S.R11 = 0x10000
        -- 0x00028174 SW
        S.mem[(S.R3 + (-368))] = S.R11
        -- 0x00028178 JAL
        S.pc = 0x28060
        return
end
EsoDoom.AotBlockInsnCounts[0x28170] = 3

EsoDoom.AotBlocks[0x2817c] = function(S)
        -- 0x0002817c ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028180 JAL
        S.pc = 0x27f88
        return
end
EsoDoom.AotBlockInsnCounts[0x2817c] = 2

EsoDoom.AotBlocks[0x28184] = function(S)
        -- 0x00028184 LW
        S.R15 = S.mem[(S.R3 + (-388))] or 0
        -- 0x00028188 SW
        S.mem[(S.R3 + (-392))] = S.R0
        -- 0x0002818c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028190 JAL
        S.pc = 0x2809c
        return
end
EsoDoom.AotBlockInsnCounts[0x28184] = 4

EsoDoom.AotBlocks[0x28194] = function(S)
        -- 0x00028194 LUI
        S.R14 = 0xf000
        -- 0x00028198 ADDI
        S.R14 = BitAnd((S.R14 + (2047)), 0xFFFFFFFF)
        -- 0x0002819c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28060 else S.pc = 0x281a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28194] = 3

EsoDoom.AotBlocks[0x281a0] = function(S)
        -- 0x000281a0 JAL
        S.pc = 0x280e0
        return
end
EsoDoom.AotBlockInsnCounts[0x281a0] = 1

EsoDoom.AotBlocks[0x281a4] = function(S)
        -- 0x000281a4 SW
        S.mem[(S.R3 + (-388))] = S.R0
        -- 0x000281a8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000281ac JAL
        S.pc = 0x2809c
        return
end
EsoDoom.AotBlockInsnCounts[0x281a4] = 3

EsoDoom.AotBlocks[0x281b0] = function(S)
        -- 0x000281b0 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x000281b4 LW
        S.R15 = S.mem[(S.R8 + (72))] or 0
        -- 0x000281b8 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x000281bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000281c0 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000281c4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000281c8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000281cc LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000281d0 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000281d4 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000281d8 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000281dc LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000281e0 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000281e4 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000281e8 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x000281ec LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x000281f0 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x000281f4 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000281f8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000281fc JAL
        S.pc = 0x27d68
        return
end
EsoDoom.AotBlockInsnCounts[0x281b0] = 20

EsoDoom.AotBlocks[0x28200] = function(S)
        -- 0x00028200 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00028204 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00028208 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002820c SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00028210 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00028214 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00028218 JAL
        S.R1 = 0x2821c
        S.pc = 0x2b324
        return
end
EsoDoom.AotBlockInsnCounts[0x28200] = 7

EsoDoom.AotBlocks[0x2821c] = function(S)
        -- 0x0002821c LW
        S.R13 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00028220 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R8, 19), 0xFFFFFFFF)
        -- 0x00028224 LUI
        S.R15 = 0x6e000
        -- 0x00028228 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0002822c ADDI
        S.R15 = BitAnd((S.R15 + (-1292)), 0xFFFFFFFF)
        -- 0x00028230 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00028234 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00028238 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x0002823c LW
        S.R28 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028240 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00028244 MUL
        do local a = S.R17; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00028248 LW
        S.R16 = S.mem[(S.R10 + (68))] or 0
        -- 0x0002824c LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x00028250 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00028254 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028258 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002825c SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 1), 0xFFFFFFFF)
        -- 0x00028260 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00028264 LUI
        S.R13 = 0x80000
        -- 0x00028268 MUL
        do local a = S.R17; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002826c LUI
        S.R15 = 0x27000
        -- 0x00028270 ADD
        S.R16 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x00028274 SW
        S.mem[(S.R3 + (-400))] = S.R14
        -- 0x00028278 ADDI
        S.R15 = BitAnd((S.R15 + (96)), 0xFFFFFFFF)
        -- 0x0002827c LUI
        S.R29 = 0xa000
        -- 0x00028280 LUI
        S.R6 = 0xffff6000
        -- 0x00028284 ADD
        S.R13 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x00028288 ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x0002828c ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00028290 SW
        S.mem[(S.R3 + (-412))] = S.R9
        -- 0x00028294 SW
        S.mem[(S.R3 + (-404))] = S.R16
        -- 0x00028298 SW
        S.mem[(S.R3 + (-148))] = S.R29
        -- 0x0002829c SW
        S.mem[(S.R3 + (-152))] = S.R6
        -- 0x000282a0 SW
        S.mem[(S.R3 + (-396))] = S.R0
        -- 0x000282a4 JAL
        S.R1 = 0x282a8
        S.pc = 0x29484
        return
end
EsoDoom.AotBlockInsnCounts[0x2821c] = 35

EsoDoom.AotBlocks[0x282a8] = function(S)
        -- 0x000282a8 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x000282ac BEQ
        if S.R15 == S.R0 then S.pc = 0x282c8 else S.pc = 0x282b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x282a8] = 2

EsoDoom.AotBlocks[0x282b0] = function(S)
        -- 0x000282b0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000282b4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000282b8 LW
        S.R10 = S.mem[(S.R3 + (-416))] or 0
        -- 0x000282bc LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000282c0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000282c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x282b0] = 6

EsoDoom.AotBlocks[0x282c8] = function(S)
        -- 0x000282c8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000282cc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000282d0 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000282d4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000282d8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000282dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x282c8] = 6

EsoDoom.AotBlocks[0x282e0] = function(S)
        -- 0x000282e0 LW
        S.R16 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000282e4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 19), 0xFFFFFFFF)
        -- 0x000282e8 LUI
        S.R15 = 0x6e000
        -- 0x000282ec SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x000282f0 ADDI
        S.R15 = BitAnd((S.R15 + (-1292)), 0xFFFFFFFF)
        -- 0x000282f4 SW
        S.mem[(S.R3 + (-408))] = S.R14
        -- 0x000282f8 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000282fc ADD
        S.R16 = BitAnd((S.R16 + S.R11), 0xFFFFFFFF)
        -- 0x00028300 LW
        S.R11 = S.mem[(S.R16 + (0))] or 0
        -- 0x00028304 LW
        S.R29 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028308 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x0002830c ADDI
        S.R6 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00028310 MUL
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00028314 LW
        S.R16 = S.mem[(S.R10 + (68))] or 0
        -- 0x00028318 LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x0002831c LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00028320 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028324 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00028328 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 1), 0xFFFFFFFF)
        -- 0x0002832c ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00028330 LUI
        S.R28 = 0x80000
        -- 0x00028334 LUI
        S.R15 = 0x27000
        -- 0x00028338 MUL
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002833c ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00028340 ADD
        S.R16 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x00028344 ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x00028348 ADDI
        S.R15 = BitAnd((S.R15 + (560)), 0xFFFFFFFF)
        -- 0x0002834c SW
        S.mem[(S.R3 + (-400))] = S.R17
        -- 0x00028350 ADD
        S.R13 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00028354 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00028358 SW
        S.mem[(S.R3 + (-412))] = S.R6
        -- 0x0002835c SW
        S.mem[(S.R3 + (-416))] = S.R30
        -- 0x00028360 SW
        S.mem[(S.R3 + (-404))] = S.R16
        -- 0x00028364 JAL
        S.pc = 0x29484
        return
end
EsoDoom.AotBlockInsnCounts[0x282e0] = 34

EsoDoom.AotBlocks[0x28368] = function(S)
        -- 0x00028368 LW
        S.R16 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002836c LW
        S.R13 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00028370 LW
        S.R15 = S.mem[(S.R16 + (32))] or 0
        -- 0x00028374 LUI
        S.R14 = 0x6e000
        -- 0x00028378 ADDI
        S.R14 = BitAnd((S.R14 + (-1292)), 0xFFFFFFFF)
        -- 0x0002837c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00028380 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00028384 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00028388 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0002838c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028390 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00028394 LW
        S.R11 = S.mem[(S.R16 + (16))] or 0
        -- 0x00028398 LW
        S.R10 = S.mem[(S.R16 + (12))] or 0
        -- 0x0002839c SLLI
        S.R13 = BitAnd((S.R13 * 64), 0xFFFFFFFF)
        -- 0x000283a0 SLLI
        S.R12 = BitAnd((S.R12 * 64), 0xFFFFFFFF)
        -- 0x000283a4 LUI
        S.R15 = 0x27000
        -- 0x000283a8 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x000283ac ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x000283b0 ADDI
        S.R15 = BitAnd((S.R15 + (1500)), 0xFFFFFFFF)
        -- 0x000283b4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000283b8 SW
        S.mem[(S.R3 + (-420))] = S.R16
        -- 0x000283bc JAL
        S.pc = 0x29484
        return
end
EsoDoom.AotBlockInsnCounts[0x28368] = 22

EsoDoom.AotBlocks[0x283c0] = function(S)
        -- 0x000283c0 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x000283c4 LW
        S.R16 = S.mem[(S.R3 + (-252))] or 0
        -- 0x000283c8 SLLI
        S.R14 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x000283cc ADD
        S.R13 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000283d0 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000283d4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000283d8 SUB
        S.R13 = BitAnd((S.R13 - S.R16), 0xFFFFFFFF)
        -- 0x000283dc SUB
        S.R15 = BitAnd((S.R15 - S.R16), 0xFFFFFFFF)
        -- 0x000283e0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000283e4 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x000283e8 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 23), 0xFFFFFFFF)
        -- 0x000283ec SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 23), 0xFFFFFFFF)
        -- 0x000283f0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000283f4 SW
        S.mem[(S.R3 + (-428))] = S.R10
        -- 0x000283f8 SW
        S.mem[(S.R3 + (-424))] = S.R11
        -- 0x000283fc SW
        S.mem[(S.R3 + (-432))] = S.R12
        -- 0x00028400 LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x00028404 LW
        S.R13 = S.mem[(S.R3 + (-248))] or 0
        -- 0x00028408 BLT
        do local a = S.R21; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28474 else S.pc = 0x2840c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x283c0] = 19

EsoDoom.AotBlocks[0x28404] = function(S)
        -- 0x00028404 LW
        S.R13 = S.mem[(S.R3 + (-248))] or 0
        -- 0x00028408 BLT
        do local a = S.R21; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28474 else S.pc = 0x2840c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28404] = 2

EsoDoom.AotBlocks[0x2840c] = function(S)
        -- 0x0002840c SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00028410 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00028414 ADD
        S.R18 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00028418 SUB
        S.R20 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002841c SUB
        S.R18 = BitAnd((S.R18 - S.R13), 0xFFFFFFFF)
        -- 0x00028420 SUB
        S.R20 = BitAnd((S.R20 - S.R13), 0xFFFFFFFF)
        -- 0x00028424 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 23), 0xFFFFFFFF)
        -- 0x00028428 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 23), 0xFFFFFFFF)
        -- 0x0002842c BLT
        do local a = S.R18; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28488 else S.pc = 0x28430 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2840c] = 9

EsoDoom.AotBlocks[0x28430] = function(S)
        -- 0x00028430 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00028434 LUI
        S.R19 = 0x27000
        -- 0x00028438 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002843c ADDI
        S.R19 = BitAnd((S.R19 + (1608)), 0xFFFFFFFF)
        -- 0x00028440 ADDI
        S.R8 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00028444 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00028448 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002844c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00028450 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00028454 JAL
        S.R1 = 0x28458
        S.pc = 0x28c40
        return
end
EsoDoom.AotBlockInsnCounts[0x28430] = 10

EsoDoom.AotBlocks[0x28440] = function(S)
        -- 0x00028440 ADDI
        S.R8 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00028444 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00028448 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002844c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00028450 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00028454 JAL
        S.R1 = 0x28458
        S.pc = 0x28c40
        return
end
EsoDoom.AotBlockInsnCounts[0x28440] = 6

EsoDoom.AotBlocks[0x28444] = function(S)
        -- 0x00028444 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00028448 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002844c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00028450 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00028454 JAL
        S.R1 = 0x28458
        S.pc = 0x28c40
        return
end
EsoDoom.AotBlockInsnCounts[0x28444] = 5

EsoDoom.AotBlocks[0x28458] = function(S)
        -- 0x00028458 BGE
        do local a = S.R18; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28444 else S.pc = 0x2845c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28458] = 1

EsoDoom.AotBlocks[0x2845c] = function(S)
        -- 0x0002845c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00028460 BGE
        do local a = S.R21; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28440 else S.pc = 0x28464 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2845c] = 2

EsoDoom.AotBlocks[0x28464] = function(S)
        -- 0x00028464 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00028468 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002846c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028470 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028474 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00028478 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002847c LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00028480 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00028484 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28464] = 9

EsoDoom.AotBlocks[0x28474] = function(S)
        -- 0x00028474 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00028478 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002847c LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00028480 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00028484 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28474] = 5

EsoDoom.AotBlocks[0x28488] = function(S)
        -- 0x00028488 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002848c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028490 JAL
        S.pc = 0x28474
        return
end
EsoDoom.AotBlockInsnCounts[0x28488] = 3

EsoDoom.AotBlocks[0x28494] = function(S)
        -- 0x00028494 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00028498 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002849c LW
        S.R15 = S.mem[(S.R10 + (40))] or 0
        -- 0x000284a0 LW
        S.R9 = S.mem[(S.R10 + (36))] or 0
        -- 0x000284a4 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x000284a8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000284ac SW
        S.mem[(S.R3 + (-436))] = S.R11
        -- 0x000284b0 SW
        S.mem[(S.R3 + (-440))] = S.R0
        -- 0x000284b4 BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28528 else S.pc = 0x284b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28494] = 9

EsoDoom.AotBlocks[0x284b8] = function(S)
        -- 0x000284b8 LW
        S.R15 = S.mem[(S.R10 + (28))] or 0
        -- 0x000284bc SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x000284c0 LUI
        S.R19 = 0x28000
        -- 0x000284c4 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x000284c8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000284cc ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000284d0 ADDI
        S.R19 = BitAnd((S.R19 + (-1044)), 0xFFFFFFFF)
        -- 0x000284d4 LW
        S.R8 = S.mem[(S.R18 + (32))] or 0
        -- 0x000284d8 BLT
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28504 else S.pc = 0x284dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x284b8] = 9

EsoDoom.AotBlocks[0x284d4] = function(S)
        -- 0x000284d4 LW
        S.R8 = S.mem[(S.R18 + (32))] or 0
        -- 0x000284d8 BLT
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28504 else S.pc = 0x284dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x284d4] = 2

EsoDoom.AotBlocks[0x284dc] = function(S)
        -- 0x000284dc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000284e0 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000284e4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000284e8 JAL
        S.R1 = 0x284ec
        S.pc = 0x28c40
        return
end
EsoDoom.AotBlockInsnCounts[0x284dc] = 4

EsoDoom.AotBlocks[0x284ec] = function(S)
        -- 0x000284ec LW
        S.R15 = S.mem[(S.R18 + (28))] or 0
        -- 0x000284f0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000284f4 BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x284dc else S.pc = 0x284f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x284ec] = 3

EsoDoom.AotBlocks[0x284f8] = function(S)
        -- 0x000284f8 LW
        S.R14 = S.mem[(S.R18 + (40))] or 0
        -- 0x000284fc ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00028500 BGE
        do local a = S.R14; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x284d4 else S.pc = 0x28504 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x284f8] = 3

EsoDoom.AotBlocks[0x28504] = function(S)
        -- 0x00028504 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00028508 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002850c LW
        S.R10 = S.mem[(S.R3 + (-440))] or 0
        -- 0x00028510 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00028514 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028518 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002851c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028520 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00028524 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28504] = 9

EsoDoom.AotBlocks[0x28528] = function(S)
        -- 0x00028528 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002852c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00028530 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028534 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028538 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002853c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28528] = 6

EsoDoom.AotBlocks[0x28540] = function(S)
        -- 0x00028540 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28560 else S.pc = 0x28544 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28540] = 1

EsoDoom.AotBlocks[0x28544] = function(S)
        -- 0x00028544 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2854c else S.pc = 0x28548 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28544] = 1

EsoDoom.AotBlocks[0x28548] = function(S)
        -- 0x00028548 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0002854c ADD
        S.R15 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00028550 BLT
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28568 else S.pc = 0x28554 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28548] = 3

EsoDoom.AotBlocks[0x2854c] = function(S)
        -- 0x0002854c ADD
        S.R15 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00028550 BLT
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28568 else S.pc = 0x28554 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2854c] = 2

EsoDoom.AotBlocks[0x28554] = function(S)
        -- 0x00028554 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x00028558 SUB
        S.R10 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x0002855c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28554] = 3

EsoDoom.AotBlocks[0x28560] = function(S)
        -- 0x00028560 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00028564 JAL
        S.pc = 0x28544
        return
end
EsoDoom.AotBlockInsnCounts[0x28560] = 2

EsoDoom.AotBlocks[0x28568] = function(S)
        -- 0x00028568 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x0002856c SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00028570 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28568] = 3

EsoDoom.AotBlocks[0x28574] = function(S)
        -- 0x00028574 LW
        S.R15 = S.mem[(S.R12 + (8))] or 0
        -- 0x00028578 BNE
        if S.R15 ~= S.R0 then S.pc = 0x28594 else S.pc = 0x2857c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28574] = 2

EsoDoom.AotBlocks[0x2857c] = function(S)
        -- 0x0002857c LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x00028580 LW
        S.R15 = S.mem[(S.R12 + (12))] or 0
        -- 0x00028584 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00028588 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x285a8 else S.pc = 0x2858c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2857c] = 4

EsoDoom.AotBlocks[0x2858c] = function(S)
        -- 0x0002858c SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x00028590 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2858c] = 2

EsoDoom.AotBlocks[0x28594] = function(S)
        -- 0x00028594 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00028598 LW
        S.R14 = S.mem[(S.R12 + (12))] or 0
        -- 0x0002859c LW
        S.R16 = S.mem[(S.R13 + (4))] or 0
        -- 0x000285a0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x285b0 else S.pc = 0x285a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28594] = 4

EsoDoom.AotBlocks[0x285a4] = function(S)
        -- 0x000285a4 BLT
        do local a = S.R16; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2858c else S.pc = 0x285a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x285a4] = 1

EsoDoom.AotBlocks[0x285a8] = function(S)
        -- 0x000285a8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x000285ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x285a8] = 2

EsoDoom.AotBlocks[0x285b0] = function(S)
        -- 0x000285b0 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x000285b4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000285b8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000285bc SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000285c0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000285c4 SUB
        S.R8 = BitAnd((S.R11 - S.R16), 0xFFFFFFFF)
        -- 0x000285c8 SUB
        S.R11 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000285cc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000285d0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000285d4 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x000285d8 JAL
        S.R1 = 0x285dc
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x285b0] = 11

EsoDoom.AotBlocks[0x285dc] = function(S)
        -- 0x000285dc LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x000285e0 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000285e4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000285e8 LH
        do local a = S.R12 + (10); local m = a % 4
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
        -- 0x000285ec JAL
        S.R1 = 0x285f0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x285dc] = 5

EsoDoom.AotBlocks[0x285f0] = function(S)
        -- 0x000285f0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000285f4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000285f8 SLT
        do local a = S.R10; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x000285fc SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x00028600 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00028604 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00028608 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x285f0] = 7

EsoDoom.AotBlocks[0x2860c] = function(S)
        -- 0x0002860c LW
        S.R14 = S.mem[(S.R11 + (44))] or 0
        -- 0x00028610 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00028614 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00028618 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002861c ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00028620 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028624 BEQ
        if S.R14 == S.R13 then S.pc = 0x28698 else S.pc = 0x28628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2860c] = 7

EsoDoom.AotBlocks[0x28628] = function(S)
        -- 0x00028628 BLTU
        if S.R13 < S.R14 then S.pc = 0x28660 else S.pc = 0x2862c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28628] = 1

EsoDoom.AotBlocks[0x2862c] = function(S)
        -- 0x0002862c BEQ
        if S.R14 == S.R0 then S.pc = 0x286d0 else S.pc = 0x28630 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2862c] = 1

EsoDoom.AotBlocks[0x28630] = function(S)
        -- 0x00028630 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00028634 LW
        S.R14 = S.mem[(S.R10 + (12))] or 0
        -- 0x00028638 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002863c LW
        S.R10 = S.mem[(S.R11 + (0))] or 0
        -- 0x00028640 LW
        S.R15 = S.mem[(S.R12 + (8))] or 0
        -- 0x00028644 SLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x00028648 SLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0002864c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x286f0 else S.pc = 0x28650 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28630] = 8

EsoDoom.AotBlocks[0x28650] = function(S)
        -- 0x00028650 BNE
        if S.R14 ~= S.R10 then S.pc = 0x287f4 else S.pc = 0x28654 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28650] = 1

EsoDoom.AotBlocks[0x28654] = function(S)
        -- 0x00028654 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00028658 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002865c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28654] = 3

EsoDoom.AotBlocks[0x28660] = function(S)
        -- 0x00028660 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00028664 BNE
        if S.R14 ~= S.R13 then S.pc = 0x287d4 else S.pc = 0x28668 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28660] = 2

EsoDoom.AotBlocks[0x28668] = function(S)
        -- 0x00028668 LW
        S.R13 = S.mem[(S.R11 + (8))] or 0
        -- 0x0002866c LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028670 LW
        S.R11 = S.mem[(S.R10 + (12))] or 0
        -- 0x00028674 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00028678 BNE
        if S.R13 ~= S.R0 then S.pc = 0x28718 else S.pc = 0x2867c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28668] = 5

EsoDoom.AotBlocks[0x2867c] = function(S)
        -- 0x0002867c LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00028680 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28808 else S.pc = 0x28684 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2867c] = 2

EsoDoom.AotBlocks[0x28684] = function(S)
        -- 0x00028684 LW
        S.R11 = S.mem[(S.R12 + (8))] or 0
        -- 0x00028688 SLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x0002868c BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28710 else S.pc = 0x28690 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28684] = 3

EsoDoom.AotBlocks[0x2868c] = function(S)
        -- 0x0002868c BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28710 else S.pc = 0x28690 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2868c] = 1

EsoDoom.AotBlocks[0x28690] = function(S)
        -- 0x00028690 SLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x00028694 JAL
        S.pc = 0x28650
        return
end
EsoDoom.AotBlockInsnCounts[0x28690] = 2

EsoDoom.AotBlocks[0x28698] = function(S)
        -- 0x00028698 LW
        S.R13 = S.mem[(S.R11 + (8))] or 0
        -- 0x0002869c LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000286a0 LW
        S.R11 = S.mem[(S.R10 + (8))] or 0
        -- 0x000286a4 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x000286a8 BEQ
        if S.R13 == S.R0 then S.pc = 0x286fc else S.pc = 0x286ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x28698] = 5

EsoDoom.AotBlocks[0x2869c] = function(S)
        -- 0x0002869c LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000286a0 LW
        S.R11 = S.mem[(S.R10 + (8))] or 0
        -- 0x000286a4 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x000286a8 BEQ
        if S.R13 == S.R0 then S.pc = 0x286fc else S.pc = 0x286ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2869c] = 4

EsoDoom.AotBlocks[0x286ac] = function(S)
        -- 0x000286ac LW
        S.R17 = S.mem[(S.R12 + (0))] or 0
        -- 0x000286b0 LW
        S.R16 = S.mem[(S.R14 + (4))] or 0
        -- 0x000286b4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x28814 else S.pc = 0x286b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x286ac] = 3

EsoDoom.AotBlocks[0x286b8] = function(S)
        -- 0x000286b8 LW
        S.R12 = S.mem[(S.R12 + (4))] or 0
        -- 0x000286bc BLT
        do local a = S.R16; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x287e4 else S.pc = 0x286c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x286b8] = 2

EsoDoom.AotBlocks[0x286c0] = function(S)
        -- 0x000286c0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x000286c4 BLT
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x287ec else S.pc = 0x286c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x286c0] = 2

EsoDoom.AotBlocks[0x286c4] = function(S)
        -- 0x000286c4 BLT
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x287ec else S.pc = 0x286c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x286c4] = 1

EsoDoom.AotBlocks[0x286c8] = function(S)
        -- 0x000286c8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x000286cc JAL
        S.pc = 0x28650
        return
end
EsoDoom.AotBlockInsnCounts[0x286c8] = 2

EsoDoom.AotBlocks[0x286d0] = function(S)
        -- 0x000286d0 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x000286d4 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x000286d8 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x000286dc LW
        S.R10 = S.mem[(S.R11 + (4))] or 0
        -- 0x000286e0 LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x000286e4 SLT
        do local a = S.R10; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x000286e8 SLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x000286ec BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28650 else S.pc = 0x286f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x286d0] = 8

EsoDoom.AotBlocks[0x286f0] = function(S)
        -- 0x000286f0 SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x000286f4 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x000286f8 JAL
        S.pc = 0x28650
        return
end
EsoDoom.AotBlockInsnCounts[0x286f0] = 3

EsoDoom.AotBlocks[0x286fc] = function(S)
        -- 0x000286fc LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00028700 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x287fc else S.pc = 0x28704 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x286fc] = 2

EsoDoom.AotBlocks[0x28704] = function(S)
        -- 0x00028704 LW
        S.R11 = S.mem[(S.R12 + (12))] or 0
        -- 0x00028708 SLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x0002870c BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28690 else S.pc = 0x28710 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28704] = 3

EsoDoom.AotBlocks[0x2870c] = function(S)
        -- 0x0002870c BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28690 else S.pc = 0x28710 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2870c] = 1

EsoDoom.AotBlocks[0x28710] = function(S)
        -- 0x00028710 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00028714 JAL
        S.pc = 0x28650
        return
end
EsoDoom.AotBlockInsnCounts[0x28710] = 2

EsoDoom.AotBlocks[0x28718] = function(S)
        -- 0x00028718 LW
        S.R17 = S.mem[(S.R12 + (0))] or 0
        -- 0x0002871c LW
        S.R16 = S.mem[(S.R14 + (4))] or 0
        -- 0x00028720 BEQ
        if S.R10 == S.R0 then S.pc = 0x286b8 else S.pc = 0x28724 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28718] = 3

EsoDoom.AotBlocks[0x28724] = function(S)
        -- 0x00028724 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00028728 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0002872c SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00028730 SUB
        S.R11 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00028734 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00028738 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002873c SUB
        S.R8 = BitAnd((S.R17 - S.R16), 0xFFFFFFFF)
        -- 0x00028740 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00028744 JAL
        S.R1 = 0x28748
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x28724] = 9

EsoDoom.AotBlocks[0x28748] = function(S)
        -- 0x00028748 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002874c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028750 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00028754 LH
        do local a = S.R15 + (10); local m = a % 4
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
        -- 0x00028758 JAL
        S.R1 = 0x2875c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x28748] = 5

EsoDoom.AotBlocks[0x2875c] = function(S)
        -- 0x0002875c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028760 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028764 SLT
        do local a = S.R10; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x00028768 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002876c LW
        S.R11 = S.mem[(S.R12 + (8))] or 0
        -- 0x00028770 LW
        S.R17 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028774 LW
        S.R12 = S.mem[(S.R12 + (4))] or 0
        -- 0x00028778 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002877c SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x00028780 BEQ
        if S.R13 == S.R0 then S.pc = 0x28874 else S.pc = 0x28784 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2875c] = 10

EsoDoom.AotBlocks[0x28784] = function(S)
        -- 0x00028784 LW
        S.R16 = S.mem[(S.R17 + (4))] or 0
        -- 0x00028788 BEQ
        if S.R10 == S.R0 then S.pc = 0x28884 else S.pc = 0x2878c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28784] = 2

EsoDoom.AotBlocks[0x2878c] = function(S)
        -- 0x0002878c LW
        S.R13 = S.mem[(S.R17 + (0))] or 0
        -- 0x00028790 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00028794 SUB
        S.R8 = BitAnd((S.R12 - S.R16), 0xFFFFFFFF)
        -- 0x00028798 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x0002879c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000287a0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000287a4 JAL
        S.R1 = 0x287a8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2878c] = 7

EsoDoom.AotBlocks[0x287a8] = function(S)
        -- 0x000287a8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000287ac ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000287b0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000287b4 LH
        do local a = S.R15 + (10); local m = a % 4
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
        -- 0x000287b8 JAL
        S.R1 = 0x287bc
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x287a8] = 5

EsoDoom.AotBlocks[0x287bc] = function(S)
        -- 0x000287bc SLT
        do local a = S.R10; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x000287c0 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x000287c4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000287c8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000287cc SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x000287d0 JAL
        S.pc = 0x28650
        return
end
EsoDoom.AotBlockInsnCounts[0x287bc] = 6

EsoDoom.AotBlocks[0x287d4] = function(S)
        -- 0x000287d4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000287d8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000287dc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000287e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x287d4] = 4

EsoDoom.AotBlocks[0x287e4] = function(S)
        -- 0x000287e4 SLT
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x000287e8 JAL
        S.pc = 0x286c4
        return
end
EsoDoom.AotBlockInsnCounts[0x287e4] = 2

EsoDoom.AotBlocks[0x287ec] = function(S)
        -- 0x000287ec SLT
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x000287f0 JAL
        S.pc = 0x28650
        return
end
EsoDoom.AotBlockInsnCounts[0x287ec] = 2

EsoDoom.AotBlocks[0x287f4] = function(S)
        -- 0x000287f4 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000287f8 JAL
        S.pc = 0x28654
        return
end
EsoDoom.AotBlockInsnCounts[0x287f4] = 2

EsoDoom.AotBlocks[0x287fc] = function(S)
        -- 0x000287fc LW
        S.R11 = S.mem[(S.R12 + (12))] or 0
        -- 0x00028800 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00028804 JAL
        S.pc = 0x2870c
        return
end
EsoDoom.AotBlockInsnCounts[0x287fc] = 3

EsoDoom.AotBlocks[0x28808] = function(S)
        -- 0x00028808 LW
        S.R11 = S.mem[(S.R12 + (8))] or 0
        -- 0x0002880c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00028810 JAL
        S.pc = 0x2868c
        return
end
EsoDoom.AotBlockInsnCounts[0x28808] = 3

EsoDoom.AotBlocks[0x28810] = function(S)
        -- 0x00028810 JAL
        S.pc = 0x2868c
        return
end
EsoDoom.AotBlockInsnCounts[0x28810] = 1

EsoDoom.AotBlocks[0x28814] = function(S)
        -- 0x00028814 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00028818 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0002881c SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00028820 SUB
        S.R11 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00028824 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00028828 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002882c SUB
        S.R8 = BitAnd((S.R17 - S.R16), 0xFFFFFFFF)
        -- 0x00028830 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00028834 JAL
        S.R1 = 0x28838
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x28814] = 9

EsoDoom.AotBlocks[0x28838] = function(S)
        -- 0x00028838 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002883c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028840 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00028844 LH
        do local a = S.R15 + (10); local m = a % 4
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
        -- 0x00028848 JAL
        S.R1 = 0x2884c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x28838] = 5

EsoDoom.AotBlocks[0x2884c] = function(S)
        -- 0x0002884c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028850 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028854 SLT
        do local a = S.R10; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x00028858 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002885c LW
        S.R11 = S.mem[(S.R12 + (12))] or 0
        -- 0x00028860 LW
        S.R17 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028864 LW
        S.R12 = S.mem[(S.R12 + (4))] or 0
        -- 0x00028868 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002886c SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x00028870 BNE
        if S.R13 ~= S.R0 then S.pc = 0x28784 else S.pc = 0x28874 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2884c] = 10

EsoDoom.AotBlocks[0x28868] = function(S)
        -- 0x00028868 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002886c SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x00028870 BNE
        if S.R13 ~= S.R0 then S.pc = 0x28784 else S.pc = 0x28874 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28868] = 3

EsoDoom.AotBlocks[0x28874] = function(S)
        -- 0x00028874 LW
        S.R15 = S.mem[(S.R17 + (0))] or 0
        -- 0x00028878 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002887c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00028880 JAL
        S.pc = 0x2868c
        return
end
EsoDoom.AotBlockInsnCounts[0x28874] = 4

EsoDoom.AotBlocks[0x28884] = function(S)
        -- 0x00028884 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00028888 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002888c JAL
        S.pc = 0x286c4
        return
end
EsoDoom.AotBlockInsnCounts[0x28884] = 3

EsoDoom.AotBlocks[0x28890] = function(S)
        -- 0x00028890 LW
        S.R14 = S.mem[(S.R12 + (8))] or 0
        -- 0x00028894 LW
        S.R15 = S.mem[(S.R12 + (12))] or 0
        -- 0x00028898 BNE
        if S.R14 ~= S.R0 then S.pc = 0x288ac else S.pc = 0x2889c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28890] = 3

EsoDoom.AotBlocks[0x2889c] = function(S)
        -- 0x0002889c LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x000288a0 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x288e8 else S.pc = 0x288a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2889c] = 2

EsoDoom.AotBlocks[0x288a4] = function(S)
        -- 0x000288a4 SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x000288a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x288a4] = 2

EsoDoom.AotBlocks[0x288ac] = function(S)
        -- 0x000288ac LW
        S.R13 = S.mem[(S.R12 + (4))] or 0
        -- 0x000288b0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x288c0 else S.pc = 0x288b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x288ac] = 2

EsoDoom.AotBlocks[0x288b4] = function(S)
        -- 0x000288b4 BLT
        do local a = S.R13; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x288f0 else S.pc = 0x288b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x288b4] = 1

EsoDoom.AotBlocks[0x288b8] = function(S)
        -- 0x000288b8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000288bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x288b8] = 2

EsoDoom.AotBlocks[0x288c0] = function(S)
        -- 0x000288c0 LW
        S.R16 = S.mem[(S.R12 + (0))] or 0
        -- 0x000288c4 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x000288c8 SUB
        S.R13 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x000288cc SUB
        S.R10 = BitAnd((S.R10 - S.R16), 0xFFFFFFFF)
        -- 0x000288d0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x000288d4 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000288d8 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x288f8 else S.pc = 0x288dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x288c0] = 7

EsoDoom.AotBlocks[0x288dc] = function(S)
        -- 0x000288dc XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000288e0 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x000288e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x288dc] = 3

EsoDoom.AotBlocks[0x288e8] = function(S)
        -- 0x000288e8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x000288ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x288e8] = 2

EsoDoom.AotBlocks[0x288f0] = function(S)
        -- 0x000288f0 SLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x000288f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x288f0] = 2

EsoDoom.AotBlocks[0x288f8] = function(S)
        -- 0x000288f8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000288fc SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 8), 0xFFFFFFFF)
        -- 0x00028900 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00028904 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00028908 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002890c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00028910 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00028914 JAL
        S.R1 = 0x28918
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x288f8] = 8

EsoDoom.AotBlocks[0x28918] = function(S)
        -- 0x00028918 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002891c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028920 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028924 LW
        S.R11 = S.mem[(S.R12 + (8))] or 0
        -- 0x00028928 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 8), 0xFFFFFFFF)
        -- 0x0002892c SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 8), 0xFFFFFFFF)
        -- 0x00028930 JAL
        S.R1 = 0x28934
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x28918] = 7

EsoDoom.AotBlocks[0x28934] = function(S)
        -- 0x00028934 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00028938 SLT
        do local a = S.R10; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0002893c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00028940 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x00028944 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00028948 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28934] = 6

EsoDoom.AotBlocks[0x2894c] = function(S)
        -- 0x0002894c LH
        do local a = S.R10 + (24); local m = a % 4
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
        -- 0x00028950 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00028954 BEQ
        if S.R14 == S.R15 then S.pc = 0x289b8 else S.pc = 0x28958 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2894c] = 3

EsoDoom.AotBlocks[0x28958] = function(S)
        -- 0x00028958 LW
        S.R13 = S.mem[(S.R10 + (48))] or 0
        -- 0x0002895c LW
        S.R14 = S.mem[(S.R10 + (52))] or 0
        -- 0x00028960 LW
        S.R15 = S.mem[(S.R13 + (4))] or 0
        -- 0x00028964 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x00028968 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x289a0 else S.pc = 0x2896c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28958] = 5

EsoDoom.AotBlocks[0x2896c] = function(S)
        -- 0x0002896c LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00028970 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00028974 SW
        S.mem[(S.R3 + (-304))] = S.R15
        -- 0x00028978 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28990 else S.pc = 0x2897c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2896c] = 4

EsoDoom.AotBlocks[0x2897c] = function(S)
        -- 0x0002897c SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00028980 SW
        S.mem[(S.R3 + (-308))] = S.R14
        -- 0x00028984 SW
        S.mem[(S.R3 + (-316))] = S.R13
        -- 0x00028988 SW
        S.mem[(S.R3 + (-312))] = S.R15
        -- 0x0002898c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2897c] = 5

EsoDoom.AotBlocks[0x28990] = function(S)
        -- 0x00028990 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00028994 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00028998 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002899c JAL
        S.pc = 0x2897c
        return
end
EsoDoom.AotBlockInsnCounts[0x28990] = 4

EsoDoom.AotBlocks[0x289a0] = function(S)
        -- 0x000289a0 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x000289a4 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x000289a8 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000289ac SW
        S.mem[(S.R3 + (-304))] = S.R15
        -- 0x000289b0 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2897c else S.pc = 0x289b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x289a0] = 5

EsoDoom.AotBlocks[0x289b4] = function(S)
        -- 0x000289b4 JAL
        S.pc = 0x28990
        return
end
EsoDoom.AotBlockInsnCounts[0x289b4] = 1

EsoDoom.AotBlocks[0x289b8] = function(S)
        -- 0x000289b8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000289bc SW
        S.mem[(S.R3 + (-312))] = S.R15
        -- 0x000289c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x289b8] = 3

EsoDoom.AotBlocks[0x289c4] = function(S)
        -- 0x000289c4 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x000289c8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x000289cc BNE
        if S.R14 ~= S.R0 then S.pc = 0x289ec else S.pc = 0x289d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x289c4] = 3

EsoDoom.AotBlocks[0x289d0] = function(S)
        -- 0x000289d0 LW
        S.R14 = S.mem[(S.R10 + (24))] or 0
        -- 0x000289d4 BEQ
        if S.R14 == S.R0 then S.pc = 0x289e0 else S.pc = 0x289d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x289d0] = 2

EsoDoom.AotBlocks[0x289d8] = function(S)
        -- 0x000289d8 LW
        S.R13 = S.mem[(S.R10 + (28))] or 0
        -- 0x000289dc SW
        S.mem[(S.R14 + (28))] = S.R13
        -- 0x000289e0 LW
        S.R13 = S.mem[(S.R10 + (28))] or 0
        -- 0x000289e4 BEQ
        if S.R13 == S.R0 then S.pc = 0x28a34 else S.pc = 0x289e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x289d8] = 4

EsoDoom.AotBlocks[0x289e0] = function(S)
        -- 0x000289e0 LW
        S.R13 = S.mem[(S.R10 + (28))] or 0
        -- 0x000289e4 BEQ
        if S.R13 == S.R0 then S.pc = 0x28a34 else S.pc = 0x289e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x289e0] = 2

EsoDoom.AotBlocks[0x289e8] = function(S)
        -- 0x000289e8 SW
        S.mem[(S.R13 + (24))] = S.R14
        -- 0x000289ec ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x000289f0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x28a30 else S.pc = 0x289f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x289e8] = 3

EsoDoom.AotBlocks[0x289ec] = function(S)
        -- 0x000289ec ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x000289f0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x28a30 else S.pc = 0x289f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x289ec] = 2

EsoDoom.AotBlocks[0x289f4] = function(S)
        -- 0x000289f4 LW
        S.R15 = S.mem[(S.R10 + (44))] or 0
        -- 0x000289f8 BEQ
        if S.R15 == S.R0 then S.pc = 0x28a04 else S.pc = 0x289fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x289f4] = 2

EsoDoom.AotBlocks[0x289fc] = function(S)
        -- 0x000289fc LW
        S.R14 = S.mem[(S.R10 + (48))] or 0
        -- 0x00028a00 SW
        S.mem[(S.R15 + (48))] = S.R14
        -- 0x00028a04 LW
        S.R14 = S.mem[(S.R10 + (48))] or 0
        -- 0x00028a08 BEQ
        if S.R14 == S.R0 then S.pc = 0x28a14 else S.pc = 0x28a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x289fc] = 4

EsoDoom.AotBlocks[0x28a04] = function(S)
        -- 0x00028a04 LW
        S.R14 = S.mem[(S.R10 + (48))] or 0
        -- 0x00028a08 BEQ
        if S.R14 == S.R0 then S.pc = 0x28a14 else S.pc = 0x28a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28a04] = 2

EsoDoom.AotBlocks[0x28a0c] = function(S)
        -- 0x00028a0c SW
        S.mem[(S.R14 + (44))] = S.R15
        -- 0x00028a10 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28a0c] = 2

EsoDoom.AotBlocks[0x28a10] = function(S)
        -- 0x00028a10 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28a10] = 1

EsoDoom.AotBlocks[0x28a14] = function(S)
        -- 0x00028a14 LW
        S.R13 = S.mem[(S.R3 + (-248))] or 0
        -- 0x00028a18 LW
        S.R14 = S.mem[(S.R10 + (12))] or 0
        -- 0x00028a1c SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00028a20 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 23), 0xFFFFFFFF)
        -- 0x00028a24 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28a30 else S.pc = 0x28a28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28a14] = 5

EsoDoom.AotBlocks[0x28a28] = function(S)
        -- 0x00028a28 LW
        S.R14 = S.mem[(S.R3 + (-232))] or 0
        -- 0x00028a2c BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28a44 else S.pc = 0x28a30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28a28] = 2

EsoDoom.AotBlocks[0x28a30] = function(S)
        -- 0x00028a30 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28a30] = 1

EsoDoom.AotBlocks[0x28a34] = function(S)
        -- 0x00028a34 LW
        S.R13 = S.mem[(S.R10 + (52))] or 0
        -- 0x00028a38 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00028a3c SW
        S.mem[(S.R13 + (72))] = S.R14
        -- 0x00028a40 JAL
        S.pc = 0x289ec
        return
end
EsoDoom.AotBlockInsnCounts[0x28a34] = 4

EsoDoom.AotBlocks[0x28a44] = function(S)
        -- 0x00028a44 LW
        S.R11 = S.mem[(S.R3 + (-252))] or 0
        -- 0x00028a48 LW
        S.R12 = S.mem[(S.R10 + (16))] or 0
        -- 0x00028a4c SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00028a50 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 23), 0xFFFFFFFF)
        -- 0x00028a54 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28a30 else S.pc = 0x28a58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28a44] = 5

EsoDoom.AotBlocks[0x28a58] = function(S)
        -- 0x00028a58 LW
        S.R12 = S.mem[(S.R3 + (-236))] or 0
        -- 0x00028a5c BGE
        do local a = S.R11; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28a30 else S.pc = 0x28a60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28a58] = 2

EsoDoom.AotBlocks[0x28a60] = function(S)
        -- 0x00028a60 MUL
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00028a64 LW
        S.R12 = S.mem[(S.R3 + (-256))] or 0
        -- 0x00028a68 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00028a6c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00028a70 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00028a74 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00028a78 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28a60] = 7

EsoDoom.AotBlocks[0x28a7c] = function(S)
        -- 0x00028a7c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00028a80 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00028a84 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00028a88 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028a8c LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00028a90 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00028a94 JAL
        S.R1 = 0x28a98
        S.pc = 0x3cb7c
        return
end
EsoDoom.AotBlockInsnCounts[0x28a7c] = 7

EsoDoom.AotBlocks[0x28a98] = function(S)
        -- 0x00028a98 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00028a9c SW
        S.mem[(S.R8 + (52))] = S.R10
        -- 0x00028aa0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x00028aa4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x28ac4 else S.pc = 0x28aa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28a98] = 4

EsoDoom.AotBlocks[0x28aa8] = function(S)
        -- 0x00028aa8 LW
        S.R13 = S.mem[(S.R10 + (0))] or 0
        -- 0x00028aac SW
        S.mem[(S.R8 + (28))] = S.R0
        -- 0x00028ab0 LW
        S.R14 = S.mem[(S.R13 + (72))] or 0
        -- 0x00028ab4 SW
        S.mem[(S.R8 + (24))] = S.R14
        -- 0x00028ab8 BEQ
        if S.R14 == S.R0 then S.pc = 0x28ac0 else S.pc = 0x28abc end
        return
end
EsoDoom.AotBlockInsnCounts[0x28aa8] = 5

EsoDoom.AotBlocks[0x28abc] = function(S)
        -- 0x00028abc SW
        S.mem[(S.R14 + (28))] = S.R8
        -- 0x00028ac0 SW
        S.mem[(S.R13 + (72))] = S.R8
        -- 0x00028ac4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x00028ac8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x28b30 else S.pc = 0x28acc end
        return
end
EsoDoom.AotBlockInsnCounts[0x28abc] = 4

EsoDoom.AotBlocks[0x28ac0] = function(S)
        -- 0x00028ac0 SW
        S.mem[(S.R13 + (72))] = S.R8
        -- 0x00028ac4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x00028ac8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x28b30 else S.pc = 0x28acc end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ac0] = 3

EsoDoom.AotBlocks[0x28ac4] = function(S)
        -- 0x00028ac4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x00028ac8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x28b30 else S.pc = 0x28acc end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ac4] = 2

EsoDoom.AotBlocks[0x28acc] = function(S)
        -- 0x00028acc LW
        S.R14 = S.mem[(S.R3 + (-248))] or 0
        -- 0x00028ad0 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00028ad4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00028ad8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 23), 0xFFFFFFFF)
        -- 0x00028adc BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28b40 else S.pc = 0x28ae0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28acc] = 5

EsoDoom.AotBlocks[0x28ae0] = function(S)
        -- 0x00028ae0 LW
        S.R15 = S.mem[(S.R3 + (-232))] or 0
        -- 0x00028ae4 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28b40 else S.pc = 0x28ae8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ae0] = 2

EsoDoom.AotBlocks[0x28ae8] = function(S)
        -- 0x00028ae8 LW
        S.R12 = S.mem[(S.R3 + (-252))] or 0
        -- 0x00028aec LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x00028af0 SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x00028af4 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 23), 0xFFFFFFFF)
        -- 0x00028af8 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28b40 else S.pc = 0x28afc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ae8] = 5

EsoDoom.AotBlocks[0x28afc] = function(S)
        -- 0x00028afc LW
        S.R13 = S.mem[(S.R3 + (-236))] or 0
        -- 0x00028b00 BGE
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28b40 else S.pc = 0x28b04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28afc] = 2

EsoDoom.AotBlocks[0x28b04] = function(S)
        -- 0x00028b04 MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00028b08 LW
        S.R13 = S.mem[(S.R3 + (-256))] or 0
        -- 0x00028b0c SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x00028b10 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00028b14 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00028b18 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00028b1c LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028b20 SW
        S.mem[(S.R8 + (44))] = S.R14
        -- 0x00028b24 BEQ
        if S.R14 == S.R0 then S.pc = 0x28b2c else S.pc = 0x28b28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28b04] = 9

EsoDoom.AotBlocks[0x28b28] = function(S)
        -- 0x00028b28 SW
        S.mem[(S.R14 + (48))] = S.R8
        -- 0x00028b2c SW
        S.mem[(S.R15 + (0))] = S.R8
        -- 0x00028b30 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028b34 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028b38 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00028b3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28b28] = 6

EsoDoom.AotBlocks[0x28b2c] = function(S)
        -- 0x00028b2c SW
        S.mem[(S.R15 + (0))] = S.R8
        -- 0x00028b30 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028b34 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028b38 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00028b3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28b2c] = 5

EsoDoom.AotBlocks[0x28b30] = function(S)
        -- 0x00028b30 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028b34 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028b38 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00028b3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28b30] = 4

EsoDoom.AotBlocks[0x28b40] = function(S)
        -- 0x00028b40 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028b44 SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x00028b48 SW
        S.mem[(S.R8 + (44))] = S.R0
        -- 0x00028b4c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028b50 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00028b54 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28b40] = 6

EsoDoom.AotBlocks[0x28b58] = function(S)
        -- 0x00028b58 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x00028b5c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28c18 else S.pc = 0x28b60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28b58] = 2

EsoDoom.AotBlocks[0x28b60] = function(S)
        -- 0x00028b60 LW
        S.R15 = S.mem[(S.R3 + (-232))] or 0
        -- 0x00028b64 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28c18 else S.pc = 0x28b68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28b60] = 2

EsoDoom.AotBlocks[0x28b68] = function(S)
        -- 0x00028b68 LW
        S.R14 = S.mem[(S.R3 + (-236))] or 0
        -- 0x00028b6c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28c18 else S.pc = 0x28b70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28b68] = 2

EsoDoom.AotBlocks[0x28b70] = function(S)
        -- 0x00028b70 MUL
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00028b74 LW
        S.R14 = S.mem[(S.R3 + (-240))] or 0
        -- 0x00028b78 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00028b7c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00028b80 LW
        S.R8 = S.mem[(S.R3 + (-244))] or 0
        -- 0x00028b84 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00028b88 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00028b8c ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00028b90 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00028b94 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00028b98 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00028b9c LH
        do local a = S.R14 + (0); local m = a % 4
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
        -- 0x00028ba0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00028ba4 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00028ba8 LH
        do local a = S.R8 + (0); local m = a % 4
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
        -- 0x00028bac BEQ
        if S.R14 == S.R18 then S.pc = 0x28c00 else S.pc = 0x28bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28b70] = 16

EsoDoom.AotBlocks[0x28bb0] = function(S)
        -- 0x00028bb0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00028bb4 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00028bb8 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00028bbc ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00028bc0 LW
        S.R15 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00028bc4 SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x00028bc8 LW
        S.R13 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00028bcc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00028bd0 LW
        S.R14 = S.mem[(S.R15 + (56))] or 0
        -- 0x00028bd4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00028bd8 BEQ
        if S.R14 == S.R13 then S.pc = 0x28be8 else S.pc = 0x28bdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x28bb0] = 11

EsoDoom.AotBlocks[0x28bc0] = function(S)
        -- 0x00028bc0 LW
        S.R15 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00028bc4 SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x00028bc8 LW
        S.R13 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00028bcc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00028bd0 LW
        S.R14 = S.mem[(S.R15 + (56))] or 0
        -- 0x00028bd4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00028bd8 BEQ
        if S.R14 == S.R13 then S.pc = 0x28be8 else S.pc = 0x28bdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x28bc0] = 7

EsoDoom.AotBlocks[0x28bdc] = function(S)
        -- 0x00028bdc SW
        S.mem[(S.R15 + (56))] = S.R13
        -- 0x00028be0 JALR
        do local t = S.R9 + (0); S.R1 = 0x28be4; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28bdc] = 2

EsoDoom.AotBlocks[0x28be8] = function(S)
        -- 0x00028be8 LH
        do local a = S.R8 + (2); local m = a % 4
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
        -- 0x00028bec ADDI
        S.R8 = BitAnd((S.R8 + (2)), 0xFFFFFFFF)
        -- 0x00028bf0 BNE
        if S.R14 ~= S.R18 then S.pc = 0x28bc0 else S.pc = 0x28bf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28be8] = 3

EsoDoom.AotBlocks[0x28bf4] = function(S)
        -- 0x00028bf4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00028bf8 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028bfc LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028c00 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00028c04 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00028c08 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00028c0c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028c10 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00028c14 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28bf4] = 9

EsoDoom.AotBlocks[0x28c00] = function(S)
        -- 0x00028c00 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00028c04 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00028c08 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00028c0c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028c10 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00028c14 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28c00] = 6

EsoDoom.AotBlocks[0x28c18] = function(S)
        -- 0x00028c18 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028c1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28c18] = 2

EsoDoom.AotBlocks[0x28c40] = function(S)
        -- 0x00028c40 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x00028c44 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28cb4 else S.pc = 0x28c48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28c40] = 2

EsoDoom.AotBlocks[0x28c48] = function(S)
        -- 0x00028c48 LW
        S.R15 = S.mem[(S.R3 + (-232))] or 0
        -- 0x00028c4c BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28cb4 else S.pc = 0x28c50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28c48] = 2

EsoDoom.AotBlocks[0x28c50] = function(S)
        -- 0x00028c50 LW
        S.R14 = S.mem[(S.R3 + (-236))] or 0
        -- 0x00028c54 BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28cb4 else S.pc = 0x28c58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28c50] = 2

EsoDoom.AotBlocks[0x28c58] = function(S)
        -- 0x00028c58 MUL
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00028c5c LW
        S.R14 = S.mem[(S.R3 + (-256))] or 0
        -- 0x00028c60 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00028c64 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00028c68 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00028c6c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00028c70 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00028c74 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00028c78 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00028c7c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00028c80 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028c84 BNE
        if S.R8 ~= S.R0 then S.pc = 0x28c94 else S.pc = 0x28c88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28c58] = 12

EsoDoom.AotBlocks[0x28c88] = function(S)
        -- 0x00028c88 JAL
        S.pc = 0x28cbc
        return
end
EsoDoom.AotBlockInsnCounts[0x28c88] = 1

EsoDoom.AotBlocks[0x28c94] = function(S)
        -- 0x00028c94 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00028c98 JALR
        do local t = S.R9 + (0); S.R1 = 0x28c9c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28c94] = 2

EsoDoom.AotBlocks[0x28cb4] = function(S)
        -- 0x00028cb4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028cb8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28cb4] = 2

EsoDoom.AotBlocks[0x28cbc] = function(S)
        -- 0x00028cbc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028cc0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028cc4 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00028cc8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028ccc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00028cd0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28cbc] = 6

EsoDoom.AotBlocks[0x28cd4] = function(S)
        -- 0x00028cd4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00028cd8 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00028cdc LUI
        S.R18 = 0x499000
        -- 0x00028ce0 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00028ce4 ADDI
        S.R9 = BitAnd((S.R18 + (-588)), 0xFFFFFFFF)
        -- 0x00028ce8 LW
        S.R13 = S.mem[(S.R9 + (8))] or 0
        -- 0x00028cec SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00028cf0 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00028cf4 LUI
        S.R15 = 0x100000
        -- 0x00028cf8 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00028cfc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028d00 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28d14 else S.pc = 0x28d04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28cd4] = 12

EsoDoom.AotBlocks[0x28d04] = function(S)
        -- 0x00028d04 LW
        S.R12 = S.mem[(S.R9 + (12))] or 0
        -- 0x00028d08 LUI
        S.R11 = 0x200000
        -- 0x00028d0c ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00028d10 BGEU
        if S.R11 >= S.R15 then S.pc = 0x28f70 else S.pc = 0x28d14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28d04] = 4

EsoDoom.AotBlocks[0x28d14] = function(S)
        -- 0x00028d14 LW
        S.R11 = S.mem[(S.R14 + (4))] or 0
        -- 0x00028d18 LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x00028d1c ADDI
        S.R12 = BitAnd((S.R18 + (-588)), 0xFFFFFFFF)
        -- 0x00028d20 JAL
        S.R1 = 0x28d24
        S.pc = 0x28890
        return
end
EsoDoom.AotBlockInsnCounts[0x28d14] = 4

EsoDoom.AotBlocks[0x28d24] = function(S)
        -- 0x00028d24 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x00028d28 ADDI
        S.R12 = BitAnd((S.R18 + (-588)), 0xFFFFFFFF)
        -- 0x00028d2c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028d30 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x00028d34 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028d38 JAL
        S.R1 = 0x28d3c
        S.pc = 0x28890
        return
end
EsoDoom.AotBlockInsnCounts[0x28d24] = 6

EsoDoom.AotBlocks[0x28d3c] = function(S)
        -- 0x00028d3c BEQ
        if S.R18 == S.R10 then S.pc = 0x28f54 else S.pc = 0x28d40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28d3c] = 1

EsoDoom.AotBlocks[0x28d40] = function(S)
        -- 0x00028d40 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x00028d44 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00028d48 LW
        S.R11 = S.mem[(S.R9 + (8))] or 0
        -- 0x00028d4c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 8), 0xFFFFFFFF)
        -- 0x00028d50 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00028d54 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028d58 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00028d5c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00028d60 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00028d64 ADDI
        S.R21 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00028d68 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00028d6c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00028d70 ADDI
        S.R20 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00028d74 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00028d78 JAL
        S.R1 = 0x28d7c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x28d40] = 15

EsoDoom.AotBlocks[0x28d7c] = function(S)
        -- 0x00028d7c LW
        S.R11 = S.mem[(S.R9 + (12))] or 0
        -- 0x00028d80 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028d84 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x00028d88 JAL
        S.R1 = 0x28d8c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x28d7c] = 4

EsoDoom.AotBlocks[0x28d8c] = function(S)
        -- 0x00028d8c SUB
        S.R5 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00028d90 BNE
        if S.R18 ~= S.R10 then S.pc = 0x28fac else S.pc = 0x28d94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28d8c] = 2

EsoDoom.AotBlocks[0x28d94] = function(S)
        -- 0x00028d94 LW
        S.R15 = S.mem[(S.R3 + (-324))] or 0
        -- 0x00028d98 BNE
        if S.R15 ~= S.R0 then S.pc = 0x29010 else S.pc = 0x28d9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28d94] = 2

EsoDoom.AotBlocks[0x28d9c] = function(S)
        -- 0x00028d9c LW
        S.R6 = S.mem[(S.R3 + (-320))] or 0
        -- 0x00028da0 LUI
        S.R12 = 0x499000
        -- 0x00028da4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028da8 ADDI
        S.R12 = BitAnd((S.R12 + (-572)), 0xFFFFFFFF)
        -- 0x00028dac SW
        S.mem[(S.R6 + (4))] = S.R15
        -- 0x00028db0 SW
        S.mem[(S.R6 + (0))] = S.R5
        -- 0x00028db4 SW
        S.mem[(S.R6 + (8))] = S.R8
        -- 0x00028db8 SUB
        S.R16 = BitAnd((S.R6 - S.R12), 0xFFFFFFFF)
        -- 0x00028dbc ADDI
        S.R15 = BitAnd((S.R0 + (1536)), 0xFFFFFFFF)
        -- 0x00028dc0 BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28f40 else S.pc = 0x28dc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28d9c] = 10

EsoDoom.AotBlocks[0x28dc4] = function(S)
        -- 0x00028dc4 LUI
        S.R30 = 0x6b000
        -- 0x00028dc8 ADDI
        S.R30 = BitAnd((S.R30 + (-28)), 0xFFFFFFFF)
        -- 0x00028dcc ADDI
        S.R14 = BitAnd((S.R30 + (12)), 0xFFFFFFFF)
        -- 0x00028dd0 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00028dd4 ADDI
        S.R28 = BitAnd((S.R16 + (-1548)), 0xFFFFFFFF)
        -- 0x00028dd8 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028ddc ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028de0 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00028de4 JAL
        S.pc = 0x28df4
        return
end
EsoDoom.AotBlockInsnCounts[0x28dc4] = 9

EsoDoom.AotBlocks[0x28de8] = function(S)
        -- 0x00028de8 LW
        S.R12 = S.mem[(S.R13 + (-12))] or 0
        -- 0x00028dec ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x00028df0 BEQ
        if S.R12 == S.R0 then S.pc = 0x28e64 else S.pc = 0x28df4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28de8] = 3

EsoDoom.AotBlocks[0x28df4] = function(S)
        -- 0x00028df4 ADDI
        S.R31 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00028df8 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00028dfc ADDI
        S.R13 = BitAnd((S.R13 + (12)), 0xFFFFFFFF)
        -- 0x00028e00 BGE
        do local a = S.R28; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28de8 else S.pc = 0x28e04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28df4] = 4

EsoDoom.AotBlocks[0x28e04] = function(S)
        -- 0x00028e04 SLLI
        S.R15 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00028e08 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00028e0c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00028e10 ADD
        S.R15 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x00028e14 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x00028e18 BEQ
        if S.R13 == S.R0 then S.pc = 0x28e64 else S.pc = 0x28e1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28e04] = 6

EsoDoom.AotBlocks[0x28e1c] = function(S)
        -- 0x00028e1c LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x00028e20 SUB
        S.R28 = BitAnd((S.R28 - S.R31), 0xFFFFFFFF)
        -- 0x00028e24 BNE
        if S.R15 ~= S.R0 then S.pc = 0x28e48 else S.pc = 0x28e28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28e1c] = 3

EsoDoom.AotBlocks[0x28e28] = function(S)
        -- 0x00028e28 BGE
        do local a = S.R28; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28e30 else S.pc = 0x28e2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28e28] = 1

EsoDoom.AotBlocks[0x28e2c] = function(S)
        -- 0x00028e2c ADDI
        S.R28 = BitAnd((S.R28 + (3)), 0xFFFFFFFF)
        -- 0x00028e30 ANDI
        S.R28 = EsoDoom.BitAnd(S.R28, 0xfffffffc)
        -- 0x00028e34 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x00028e38 SW
        S.mem[(S.R13 + (0))] = S.R5
        -- 0x00028e3c LW
        S.R28 = S.mem[(S.R6 + (4))] or 0
        -- 0x00028e40 ADDI
        S.R31 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00028e44 JAL
        S.pc = 0x28e6c
        return
end
EsoDoom.AotBlockInsnCounts[0x28e2c] = 7

EsoDoom.AotBlocks[0x28e30] = function(S)
        -- 0x00028e30 ANDI
        S.R28 = EsoDoom.BitAnd(S.R28, 0xfffffffc)
        -- 0x00028e34 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x00028e38 SW
        S.mem[(S.R13 + (0))] = S.R5
        -- 0x00028e3c LW
        S.R28 = S.mem[(S.R6 + (4))] or 0
        -- 0x00028e40 ADDI
        S.R31 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00028e44 JAL
        S.pc = 0x28e6c
        return
end
EsoDoom.AotBlockInsnCounts[0x28e30] = 6

EsoDoom.AotBlocks[0x28e48] = function(S)
        -- 0x00028e48 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00028e4c ADD
        S.R15 = BitAnd((S.R15 + S.R28), 0xFFFFFFFF)
        -- 0x00028e50 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffe)
        -- 0x00028e54 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00028e58 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R5, 16), 0xFFFFFFFF)
        -- 0x00028e5c SH
        do local a = S.R13 + (0)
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
        -- 0x00028e60 SH
        do local a = S.R13 + (2)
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
        -- 0x00028e64 ADDI
        S.R31 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028e68 ADDI
        S.R28 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x00028e6c ADDI
        S.R10 = BitAnd((S.R16 + (-1544)), 0xFFFFFFFF)
        -- 0x00028e70 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00028e74 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028e78 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028e7c ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00028e80 JAL
        S.pc = 0x28e90
        return
end
EsoDoom.AotBlockInsnCounts[0x28e48] = 15

EsoDoom.AotBlocks[0x28e64] = function(S)
        -- 0x00028e64 ADDI
        S.R31 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028e68 ADDI
        S.R28 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x00028e6c ADDI
        S.R10 = BitAnd((S.R16 + (-1544)), 0xFFFFFFFF)
        -- 0x00028e70 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00028e74 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028e78 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028e7c ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00028e80 JAL
        S.pc = 0x28e90
        return
end
EsoDoom.AotBlockInsnCounts[0x28e64] = 8

EsoDoom.AotBlocks[0x28e6c] = function(S)
        -- 0x00028e6c ADDI
        S.R10 = BitAnd((S.R16 + (-1544)), 0xFFFFFFFF)
        -- 0x00028e70 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00028e74 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028e78 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028e7c ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00028e80 JAL
        S.pc = 0x28e90
        return
end
EsoDoom.AotBlockInsnCounts[0x28e6c] = 6

EsoDoom.AotBlocks[0x28e84] = function(S)
        -- 0x00028e84 LW
        S.R12 = S.mem[(S.R13 + (-12))] or 0
        -- 0x00028e88 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00028e8c BEQ
        if S.R12 == S.R0 then S.pc = 0x28ed8 else S.pc = 0x28e90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28e84] = 3

EsoDoom.AotBlocks[0x28e90] = function(S)
        -- 0x00028e90 ADDI
        S.R17 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00028e94 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00028e98 ADDI
        S.R13 = BitAnd((S.R13 + (12)), 0xFFFFFFFF)
        -- 0x00028e9c BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28e84 else S.pc = 0x28ea0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28e90] = 4

EsoDoom.AotBlocks[0x28ea0] = function(S)
        -- 0x00028ea0 SLLI
        S.R15 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00028ea4 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00028ea8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00028eac ADD
        S.R15 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x00028eb0 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x00028eb4 BEQ
        if S.R13 == S.R0 then S.pc = 0x28ed8 else S.pc = 0x28eb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ea0] = 6

EsoDoom.AotBlocks[0x28eb8] = function(S)
        -- 0x00028eb8 LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x00028ebc SUB
        S.R10 = BitAnd((S.R10 - S.R17), 0xFFFFFFFF)
        -- 0x00028ec0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2904c else S.pc = 0x28ec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28eb8] = 3

EsoDoom.AotBlocks[0x28ec4] = function(S)
        -- 0x00028ec4 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28ecc else S.pc = 0x28ec8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ec4] = 1

EsoDoom.AotBlocks[0x28ec8] = function(S)
        -- 0x00028ec8 ADDI
        S.R10 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x00028ecc ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffc)
        -- 0x00028ed0 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00028ed4 SW
        S.mem[(S.R13 + (0))] = S.R31
        -- 0x00028ed8 ADDI
        S.R12 = BitAnd((S.R16 + (-1540)), 0xFFFFFFFF)
        -- 0x00028edc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028ee0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028ee4 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00028ee8 JAL
        S.pc = 0x28ef8
        return
end
EsoDoom.AotBlockInsnCounts[0x28ec8] = 9

EsoDoom.AotBlocks[0x28ecc] = function(S)
        -- 0x00028ecc ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffc)
        -- 0x00028ed0 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00028ed4 SW
        S.mem[(S.R13 + (0))] = S.R31
        -- 0x00028ed8 ADDI
        S.R12 = BitAnd((S.R16 + (-1540)), 0xFFFFFFFF)
        -- 0x00028edc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028ee0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028ee4 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00028ee8 JAL
        S.pc = 0x28ef8
        return
end
EsoDoom.AotBlockInsnCounts[0x28ecc] = 8

EsoDoom.AotBlocks[0x28ed8] = function(S)
        -- 0x00028ed8 ADDI
        S.R12 = BitAnd((S.R16 + (-1540)), 0xFFFFFFFF)
        -- 0x00028edc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028ee0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028ee4 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00028ee8 JAL
        S.pc = 0x28ef8
        return
end
EsoDoom.AotBlockInsnCounts[0x28ed8] = 5

EsoDoom.AotBlocks[0x28eec] = function(S)
        -- 0x00028eec LW
        S.R13 = S.mem[(S.R14 + (-12))] or 0
        -- 0x00028ef0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00028ef4 BEQ
        if S.R13 == S.R0 then S.pc = 0x28f40 else S.pc = 0x28ef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28eec] = 3

EsoDoom.AotBlocks[0x28ef8] = function(S)
        -- 0x00028ef8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00028efc ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00028f00 ADDI
        S.R14 = BitAnd((S.R14 + (12)), 0xFFFFFFFF)
        -- 0x00028f04 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28eec else S.pc = 0x28f08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ef8] = 4

EsoDoom.AotBlocks[0x28f08] = function(S)
        -- 0x00028f08 SLLI
        S.R15 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00028f0c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00028f10 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00028f14 ADD
        S.R30 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x00028f18 LW
        S.R15 = S.mem[(S.R30 + (4))] or 0
        -- 0x00028f1c BEQ
        if S.R15 == S.R0 then S.pc = 0x28f40 else S.pc = 0x28f20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f08] = 6

EsoDoom.AotBlocks[0x28f20] = function(S)
        -- 0x00028f20 LW
        S.R14 = S.mem[(S.R30 + (8))] or 0
        -- 0x00028f24 SUB
        S.R12 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x00028f28 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2902c else S.pc = 0x28f2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f20] = 3

EsoDoom.AotBlocks[0x28f2c] = function(S)
        -- 0x00028f2c BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28f34 else S.pc = 0x28f30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f2c] = 1

EsoDoom.AotBlocks[0x28f30] = function(S)
        -- 0x00028f30 ADDI
        S.R12 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x00028f34 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x00028f38 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00028f3c SW
        S.mem[(S.R15 + (0))] = S.R8
        -- 0x00028f40 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00028f44 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00028f48 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00028f4c ADDI
        S.R6 = BitAnd((S.R6 + (12)), 0xFFFFFFFF)
        -- 0x00028f50 SW
        S.mem[(S.R3 + (-320))] = S.R6
        -- 0x00028f54 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028f58 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00028f5c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00028f60 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00028f64 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00028f68 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00028f6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f30] = 16

EsoDoom.AotBlocks[0x28f34] = function(S)
        -- 0x00028f34 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x00028f38 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00028f3c SW
        S.mem[(S.R15 + (0))] = S.R8
        -- 0x00028f40 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00028f44 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00028f48 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00028f4c ADDI
        S.R6 = BitAnd((S.R6 + (12)), 0xFFFFFFFF)
        -- 0x00028f50 SW
        S.mem[(S.R3 + (-320))] = S.R6
        -- 0x00028f54 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028f58 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00028f5c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00028f60 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00028f64 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00028f68 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00028f6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f34] = 15

EsoDoom.AotBlocks[0x28f40] = function(S)
        -- 0x00028f40 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00028f44 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00028f48 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00028f4c ADDI
        S.R6 = BitAnd((S.R6 + (12)), 0xFFFFFFFF)
        -- 0x00028f50 SW
        S.mem[(S.R3 + (-320))] = S.R6
        -- 0x00028f54 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028f58 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00028f5c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00028f60 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00028f64 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00028f68 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00028f6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f40] = 12

EsoDoom.AotBlocks[0x28f54] = function(S)
        -- 0x00028f54 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028f58 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00028f5c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00028f60 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00028f64 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00028f68 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00028f6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f54] = 7

EsoDoom.AotBlocks[0x28f58] = function(S)
        -- 0x00028f58 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00028f5c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00028f60 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00028f64 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00028f68 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00028f6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f58] = 6

EsoDoom.AotBlocks[0x28f68] = function(S)
        -- 0x00028f68 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00028f6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f68] = 2

EsoDoom.AotBlocks[0x28f70] = function(S)
        -- 0x00028f70 LUI
        S.R15 = 0xfff00000
        -- 0x00028f74 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28d14 else S.pc = 0x28f78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f70] = 2

EsoDoom.AotBlocks[0x28f78] = function(S)
        -- 0x00028f78 LW
        S.R15 = S.mem[(S.R10 + (8))] or 0
        -- 0x00028f7c LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x00028f80 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00028f84 BEQ
        if S.R15 == S.R0 then S.pc = 0x2906c else S.pc = 0x28f88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f78] = 4

EsoDoom.AotBlocks[0x28f88] = function(S)
        -- 0x00028f88 LW
        S.R13 = S.mem[(S.R9 + (4))] or 0
        -- 0x00028f8c LW
        S.R16 = S.mem[(S.R14 + (4))] or 0
        -- 0x00028f90 BNE
        if S.R10 ~= S.R0 then S.pc = 0x290ac else S.pc = 0x28f94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f88] = 3

EsoDoom.AotBlocks[0x28f94] = function(S)
        -- 0x00028f94 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00028f98 BLT
        do local a = S.R16; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x290a4 else S.pc = 0x28f9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f94] = 2

EsoDoom.AotBlocks[0x28f9c] = function(S)
        -- 0x00028f9c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00028fa0 BLT
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2909c else S.pc = 0x28fa4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f9c] = 2

EsoDoom.AotBlocks[0x28fa0] = function(S)
        -- 0x00028fa0 BLT
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2909c else S.pc = 0x28fa4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28fa0] = 1

EsoDoom.AotBlocks[0x28fa4] = function(S)
        -- 0x00028fa4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00028fa8 JAL
        S.pc = 0x28d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x28fa4] = 2

EsoDoom.AotBlocks[0x28fac] = function(S)
        -- 0x00028fac LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00028fb0 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028fb4 SW
        S.mem[(S.R2 + (12))] = S.R5
        -- 0x00028fb8 SUB
        S.R10 = BitAnd((S.R20 - S.R15), 0xFFFFFFFF)
        -- 0x00028fbc SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 8), 0xFFFFFFFF)
        -- 0x00028fc0 JAL
        S.R1 = 0x28fc4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x28fac] = 6

EsoDoom.AotBlocks[0x28fc4] = function(S)
        -- 0x00028fc4 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028fc8 LW
        S.R10 = S.mem[(S.R9 + (4))] or 0
        -- 0x00028fcc ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00028fd0 SUB
        S.R10 = BitAnd((S.R10 - S.R21), 0xFFFFFFFF)
        -- 0x00028fd4 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 8), 0xFFFFFFFF)
        -- 0x00028fd8 JAL
        S.R1 = 0x28fdc
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x28fc4] = 6

EsoDoom.AotBlocks[0x28fdc] = function(S)
        -- 0x00028fdc LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028fe0 ADD
        S.R10 = BitAnd((S.R18 + S.R10), 0xFFFFFFFF)
        -- 0x00028fe4 JAL
        S.R1 = 0x28fe8
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x28fdc] = 3

EsoDoom.AotBlocks[0x28fe8] = function(S)
        -- 0x00028fe8 ADDI
        S.R5 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028fec BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29000 else S.pc = 0x28ff0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28fe8] = 2

EsoDoom.AotBlocks[0x28ff0] = function(S)
        -- 0x00028ff0 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00028ff4 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00028ff8 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00028ffc JAL
        S.pc = 0x28f54
        return
end
EsoDoom.AotBlockInsnCounts[0x28ff0] = 4

EsoDoom.AotBlocks[0x29000] = function(S)
        -- 0x00029000 LW
        S.R15 = S.mem[(S.R3 + (-324))] or 0
        -- 0x00029004 BEQ
        if S.R15 == S.R0 then S.pc = 0x28d9c else S.pc = 0x29008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29000] = 2

EsoDoom.AotBlocks[0x29008] = function(S)
        -- 0x00029008 LUI
        S.R15 = 0x10000
        -- 0x0002900c BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28d9c else S.pc = 0x29010 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29008] = 2

EsoDoom.AotBlocks[0x29010] = function(S)
        -- 0x00029010 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x00029014 BNE
        if S.R15 ~= S.R0 then S.pc = 0x28d9c else S.pc = 0x29018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29010] = 2

EsoDoom.AotBlocks[0x29018] = function(S)
        -- 0x00029018 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002901c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00029020 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00029024 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029028 JAL
        S.pc = 0x28f58
        return
end
EsoDoom.AotBlockInsnCounts[0x29018] = 5

EsoDoom.AotBlocks[0x2902c] = function(S)
        -- 0x0002902c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00029030 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00029034 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffe)
        -- 0x00029038 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002903c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00029040 SH
        do local a = S.R15 + (0)
          local v = S.R8; local m = a % 4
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
        -- 0x00029044 SH
        do local a = S.R15 + (2)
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
        -- 0x00029048 JAL
        S.pc = 0x28f40
        return
end
EsoDoom.AotBlockInsnCounts[0x2902c] = 8

EsoDoom.AotBlocks[0x2904c] = function(S)
        -- 0x0002904c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00029050 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00029054 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffe)
        -- 0x00029058 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0002905c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00029060 SH
        do local a = S.R13 + (0)
          local v = S.R28; local m = a % 4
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
        -- 0x00029064 SH
        do local a = S.R13 + (2)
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
        -- 0x00029068 JAL
        S.pc = 0x28ed8
        return
end
EsoDoom.AotBlockInsnCounts[0x2904c] = 8

EsoDoom.AotBlocks[0x2906c] = function(S)
        -- 0x0002906c LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00029070 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29088 else S.pc = 0x29074 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2906c] = 2

EsoDoom.AotBlocks[0x29074] = function(S)
        -- 0x00029074 SLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R18 = (a < b) and 1 or 0 end
        -- 0x00029078 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0002907c BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29094 else S.pc = 0x29080 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29074] = 3

EsoDoom.AotBlocks[0x2907c] = function(S)
        -- 0x0002907c BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29094 else S.pc = 0x29080 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2907c] = 1

EsoDoom.AotBlocks[0x29080] = function(S)
        -- 0x00029080 SLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x00029084 JAL
        S.pc = 0x28d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x29080] = 2

EsoDoom.AotBlocks[0x29088] = function(S)
        -- 0x00029088 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0002908c ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00029090 JAL
        S.pc = 0x2907c
        return
end
EsoDoom.AotBlockInsnCounts[0x29088] = 3

EsoDoom.AotBlocks[0x29094] = function(S)
        -- 0x00029094 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00029098 JAL
        S.pc = 0x28d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x29094] = 2

EsoDoom.AotBlocks[0x2909c] = function(S)
        -- 0x0002909c SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x000290a0 JAL
        S.pc = 0x28d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x2909c] = 2

EsoDoom.AotBlocks[0x290a4] = function(S)
        -- 0x000290a4 SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R18 = (a < b) and 1 or 0 end
        -- 0x000290a8 JAL
        S.pc = 0x28fa0
        return
end
EsoDoom.AotBlockInsnCounts[0x290a4] = 2

EsoDoom.AotBlocks[0x290ac] = function(S)
        -- 0x000290ac LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x000290b0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x000290b4 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000290b8 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x000290bc SUB
        S.R19 = BitAnd((S.R13 - S.R16), 0xFFFFFFFF)
        -- 0x000290c0 JAL
        S.R1 = 0x290c4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x290ac] = 6

EsoDoom.AotBlocks[0x290c4] = function(S)
        -- 0x000290c4 LH
        do local a = S.R8 + (10); local m = a % 4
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
        -- 0x000290c8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000290cc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000290d0 JAL
        S.R1 = 0x290d4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x290c4] = 4

EsoDoom.AotBlocks[0x290d4] = function(S)
        -- 0x000290d4 LW
        S.R15 = S.mem[(S.R9 + (8))] or 0
        -- 0x000290d8 LW
        S.R13 = S.mem[(S.R9 + (0))] or 0
        -- 0x000290dc LW
        S.R14 = S.mem[(S.R9 + (12))] or 0
        -- 0x000290e0 LW
        S.R12 = S.mem[(S.R9 + (4))] or 0
        -- 0x000290e4 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000290e8 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x000290ec SLT
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R18 = (a < b) and 1 or 0 end
        -- 0x000290f0 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x000290f4 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x000290f8 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x000290fc SLTIU
        S.R18 = (S.R18 < 0x1) and 1 or 0
        -- 0x00029100 BEQ
        if S.R15 == S.R0 then S.pc = 0x29150 else S.pc = 0x29104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x290d4] = 12

EsoDoom.AotBlocks[0x290e4] = function(S)
        -- 0x000290e4 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000290e8 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x000290ec SLT
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R18 = (a < b) and 1 or 0 end
        -- 0x000290f0 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x000290f4 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x000290f8 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x000290fc SLTIU
        S.R18 = (S.R18 < 0x1) and 1 or 0
        -- 0x00029100 BEQ
        if S.R15 == S.R0 then S.pc = 0x29150 else S.pc = 0x29104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x290e4] = 8

EsoDoom.AotBlocks[0x29104] = function(S)
        -- 0x00029104 LW
        S.R16 = S.mem[(S.R14 + (4))] or 0
        -- 0x00029108 BEQ
        if S.R10 == S.R0 then S.pc = 0x29148 else S.pc = 0x2910c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29104] = 2

EsoDoom.AotBlocks[0x2910c] = function(S)
        -- 0x0002910c LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00029110 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00029114 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00029118 SUB
        S.R11 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0002911c SUB
        S.R19 = BitAnd((S.R12 - S.R16), 0xFFFFFFFF)
        -- 0x00029120 JAL
        S.R1 = 0x29124
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2910c] = 6

EsoDoom.AotBlocks[0x29124] = function(S)
        -- 0x00029124 LH
        do local a = S.R8 + (10); local m = a % 4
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
        -- 0x00029128 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002912c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00029130 JAL
        S.R1 = 0x29134
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x29124] = 4

EsoDoom.AotBlocks[0x29134] = function(S)
        -- 0x00029134 SLT
        do local a = S.R10; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x00029138 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002913c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00029140 SLTIU
        S.R10 = (S.R15 < 0x1) and 1 or 0
        -- 0x00029144 JAL
        S.pc = 0x28d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x29134] = 5

EsoDoom.AotBlocks[0x29144] = function(S)
        -- 0x00029144 JAL
        S.pc = 0x28d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x29144] = 1

EsoDoom.AotBlocks[0x29148] = function(S)
        -- 0x00029148 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002914c JAL
        S.pc = 0x28fa0
        return
end
EsoDoom.AotBlockInsnCounts[0x29148] = 2

EsoDoom.AotBlocks[0x29150] = function(S)
        -- 0x00029150 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00029154 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00029158 JAL
        S.pc = 0x2907c
        return
end
EsoDoom.AotBlockInsnCounts[0x29150] = 3

EsoDoom.AotBlocks[0x2915c] = function(S)
        -- 0x0002915c ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00029160 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00029164 LUI
        S.R21 = 0x499000
        -- 0x00029168 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0002916c ADDI
        S.R19 = BitAnd((S.R21 + (-588)), 0xFFFFFFFF)
        -- 0x00029170 LW
        S.R15 = S.mem[(S.R19 + (8))] or 0
        -- 0x00029174 LW
        S.R14 = S.mem[(S.R19 + (12))] or 0
        -- 0x00029178 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0002917c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029180 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00029184 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00029188 LW
        S.R8 = S.mem[(S.R20 + (64))] or 0
        -- 0x0002918c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00029190 LW
        S.R9 = S.mem[(S.R20 + (16))] or 0
        -- 0x00029194 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00029198 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0002919c SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x000291a0 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x000291a4 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x000291a8 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000291ac SUB
        S.R18 = BitAnd((S.R9 - S.R8), 0xFFFFFFFF)
        -- 0x000291b0 SUB
        S.R22 = BitAnd((S.R10 - S.R8), 0xFFFFFFFF)
        -- 0x000291b4 ADD
        S.R24 = BitAnd((S.R10 + S.R8), 0xFFFFFFFF)
        -- 0x000291b8 ADD
        S.R9 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x000291bc BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x291cc else S.pc = 0x291c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2915c] = 25

EsoDoom.AotBlocks[0x291c0] = function(S)
        -- 0x000291c0 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000291c4 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000291c8 ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000291cc ADDI
        S.R12 = BitAnd((S.R21 + (-588)), 0xFFFFFFFF)
        -- 0x000291d0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000291d4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000291d8 JAL
        S.R1 = 0x291dc
        S.pc = 0x28890
        return
end
EsoDoom.AotBlockInsnCounts[0x291c0] = 7

EsoDoom.AotBlocks[0x291cc] = function(S)
        -- 0x000291cc ADDI
        S.R12 = BitAnd((S.R21 + (-588)), 0xFFFFFFFF)
        -- 0x000291d0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000291d4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000291d8 JAL
        S.R1 = 0x291dc
        S.pc = 0x28890
        return
end
EsoDoom.AotBlockInsnCounts[0x291cc] = 4

EsoDoom.AotBlocks[0x291dc] = function(S)
        -- 0x000291dc ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000291e0 ADDI
        S.R12 = BitAnd((S.R21 + (-588)), 0xFFFFFFFF)
        -- 0x000291e4 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x000291e8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000291ec JAL
        S.R1 = 0x291f0
        S.pc = 0x28890
        return
end
EsoDoom.AotBlockInsnCounts[0x291dc] = 5

EsoDoom.AotBlocks[0x291f0] = function(S)
        -- 0x000291f0 BEQ
        if S.R23 == S.R10 then S.pc = 0x293c8 else S.pc = 0x291f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x291f0] = 1

EsoDoom.AotBlocks[0x291f4] = function(S)
        -- 0x000291f4 LW
        S.R11 = S.mem[(S.R19 + (8))] or 0
        -- 0x000291f8 SUB
        S.R18 = BitAnd((S.R18 - S.R9), 0xFFFFFFFF)
        -- 0x000291fc SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 8), 0xFFFFFFFF)
        -- 0x00029200 JAL
        S.R1 = 0x29204
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x291f4] = 4

EsoDoom.AotBlocks[0x29204] = function(S)
        -- 0x00029204 LW
        S.R11 = S.mem[(S.R19 + (12))] or 0
        -- 0x00029208 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x0002920c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029210 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 8), 0xFFFFFFFF)
        -- 0x00029214 JAL
        S.R1 = 0x29218
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x29204] = 5

EsoDoom.AotBlocks[0x29218] = function(S)
        -- 0x00029218 SUB
        S.R5 = BitAnd((S.R21 - S.R10), 0xFFFFFFFF)
        -- 0x0002921c BNE
        if S.R21 ~= S.R10 then S.pc = 0x293fc else S.pc = 0x29220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29218] = 2

EsoDoom.AotBlocks[0x29220] = function(S)
        -- 0x00029220 LW
        S.R6 = S.mem[(S.R3 + (-320))] or 0
        -- 0x00029224 LUI
        S.R13 = 0x499000
        -- 0x00029228 ADDI
        S.R13 = BitAnd((S.R13 + (-572)), 0xFFFFFFFF)
        -- 0x0002922c SW
        S.mem[(S.R6 + (0))] = S.R5
        -- 0x00029230 SW
        S.mem[(S.R6 + (4))] = S.R0
        -- 0x00029234 SW
        S.mem[(S.R6 + (8))] = S.R20
        -- 0x00029238 SUB
        S.R16 = BitAnd((S.R6 - S.R13), 0xFFFFFFFF)
        -- 0x0002923c ADDI
        S.R15 = BitAnd((S.R0 + (1536)), 0xFFFFFFFF)
        -- 0x00029240 BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x293c0 else S.pc = 0x29244 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29220] = 9

EsoDoom.AotBlocks[0x29244] = function(S)
        -- 0x00029244 LUI
        S.R30 = 0x6b000
        -- 0x00029248 ADDI
        S.R30 = BitAnd((S.R30 + (-28)), 0xFFFFFFFF)
        -- 0x0002924c ADDI
        S.R12 = BitAnd((S.R30 + (12)), 0xFFFFFFFF)
        -- 0x00029250 ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00029254 ADDI
        S.R28 = BitAnd((S.R16 + (-1548)), 0xFFFFFFFF)
        -- 0x00029258 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002925c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029260 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00029264 JAL
        S.pc = 0x29274
        return
end
EsoDoom.AotBlockInsnCounts[0x29244] = 9

EsoDoom.AotBlocks[0x29268] = function(S)
        -- 0x00029268 LW
        S.R13 = S.mem[(S.R14 + (-12))] or 0
        -- 0x0002926c ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x00029270 BEQ
        if S.R13 == S.R0 then S.pc = 0x292e4 else S.pc = 0x29274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29268] = 3

EsoDoom.AotBlocks[0x29274] = function(S)
        -- 0x00029274 ADDI
        S.R31 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00029278 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002927c ADDI
        S.R14 = BitAnd((S.R14 + (12)), 0xFFFFFFFF)
        -- 0x00029280 BGE
        do local a = S.R28; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29268 else S.pc = 0x29284 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29274] = 4

EsoDoom.AotBlocks[0x29284] = function(S)
        -- 0x00029284 SLLI
        S.R15 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00029288 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0002928c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00029290 ADD
        S.R15 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x00029294 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00029298 BEQ
        if S.R14 == S.R0 then S.pc = 0x292e4 else S.pc = 0x2929c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29284] = 6

EsoDoom.AotBlocks[0x2929c] = function(S)
        -- 0x0002929c LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x000292a0 SUB
        S.R28 = BitAnd((S.R28 - S.R31), 0xFFFFFFFF)
        -- 0x000292a4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x292c8 else S.pc = 0x292a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2929c] = 3

EsoDoom.AotBlocks[0x292a8] = function(S)
        -- 0x000292a8 BGE
        do local a = S.R28; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x292b0 else S.pc = 0x292ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x292a8] = 1

EsoDoom.AotBlocks[0x292ac] = function(S)
        -- 0x000292ac ADDI
        S.R28 = BitAnd((S.R28 + (3)), 0xFFFFFFFF)
        -- 0x000292b0 ANDI
        S.R28 = EsoDoom.BitAnd(S.R28, 0xfffffffc)
        -- 0x000292b4 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x000292b8 SW
        S.mem[(S.R14 + (0))] = S.R5
        -- 0x000292bc LW
        S.R28 = S.mem[(S.R6 + (4))] or 0
        -- 0x000292c0 ADDI
        S.R31 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000292c4 JAL
        S.pc = 0x292ec
        return
end
EsoDoom.AotBlockInsnCounts[0x292ac] = 7

EsoDoom.AotBlocks[0x292b0] = function(S)
        -- 0x000292b0 ANDI
        S.R28 = EsoDoom.BitAnd(S.R28, 0xfffffffc)
        -- 0x000292b4 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x000292b8 SW
        S.mem[(S.R14 + (0))] = S.R5
        -- 0x000292bc LW
        S.R28 = S.mem[(S.R6 + (4))] or 0
        -- 0x000292c0 ADDI
        S.R31 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000292c4 JAL
        S.pc = 0x292ec
        return
end
EsoDoom.AotBlockInsnCounts[0x292b0] = 6

EsoDoom.AotBlocks[0x292c8] = function(S)
        -- 0x000292c8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x000292cc ADD
        S.R15 = BitAnd((S.R15 + S.R28), 0xFFFFFFFF)
        -- 0x000292d0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffe)
        -- 0x000292d4 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000292d8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R5, 16), 0xFFFFFFFF)
        -- 0x000292dc SH
        do local a = S.R14 + (0)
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
        -- 0x000292e0 SH
        do local a = S.R14 + (2)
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
        -- 0x000292e4 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000292e8 ADDI
        S.R28 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000292ec ADDI
        S.R10 = BitAnd((S.R16 + (-1544)), 0xFFFFFFFF)
        -- 0x000292f0 ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000292f4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000292f8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000292fc ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00029300 JAL
        S.pc = 0x29310
        return
end
EsoDoom.AotBlockInsnCounts[0x292c8] = 15

EsoDoom.AotBlocks[0x292e4] = function(S)
        -- 0x000292e4 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000292e8 ADDI
        S.R28 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000292ec ADDI
        S.R10 = BitAnd((S.R16 + (-1544)), 0xFFFFFFFF)
        -- 0x000292f0 ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000292f4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000292f8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000292fc ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00029300 JAL
        S.pc = 0x29310
        return
end
EsoDoom.AotBlockInsnCounts[0x292e4] = 8

EsoDoom.AotBlocks[0x292ec] = function(S)
        -- 0x000292ec ADDI
        S.R10 = BitAnd((S.R16 + (-1544)), 0xFFFFFFFF)
        -- 0x000292f0 ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000292f4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000292f8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000292fc ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00029300 JAL
        S.pc = 0x29310
        return
end
EsoDoom.AotBlockInsnCounts[0x292ec] = 6

EsoDoom.AotBlocks[0x29304] = function(S)
        -- 0x00029304 LW
        S.R13 = S.mem[(S.R14 + (-12))] or 0
        -- 0x00029308 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0002930c BEQ
        if S.R13 == S.R0 then S.pc = 0x29358 else S.pc = 0x29310 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29304] = 3

EsoDoom.AotBlocks[0x29310] = function(S)
        -- 0x00029310 ADDI
        S.R17 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00029314 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00029318 ADDI
        S.R14 = BitAnd((S.R14 + (12)), 0xFFFFFFFF)
        -- 0x0002931c BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29304 else S.pc = 0x29320 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29310] = 4

EsoDoom.AotBlocks[0x29320] = function(S)
        -- 0x00029320 SLLI
        S.R15 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00029324 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00029328 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002932c ADD
        S.R15 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x00029330 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00029334 BEQ
        if S.R14 == S.R0 then S.pc = 0x29358 else S.pc = 0x29338 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29320] = 6

EsoDoom.AotBlocks[0x29338] = function(S)
        -- 0x00029338 LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002933c SUB
        S.R10 = BitAnd((S.R10 - S.R17), 0xFFFFFFFF)
        -- 0x00029340 BNE
        if S.R15 ~= S.R0 then S.pc = 0x29464 else S.pc = 0x29344 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29338] = 3

EsoDoom.AotBlocks[0x29344] = function(S)
        -- 0x00029344 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2934c else S.pc = 0x29348 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29344] = 1

EsoDoom.AotBlocks[0x29348] = function(S)
        -- 0x00029348 ADDI
        S.R10 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x0002934c ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffc)
        -- 0x00029350 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00029354 SW
        S.mem[(S.R14 + (0))] = S.R31
        -- 0x00029358 ADDI
        S.R13 = BitAnd((S.R16 + (-1540)), 0xFFFFFFFF)
        -- 0x0002935c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029360 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029364 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00029368 JAL
        S.pc = 0x29378
        return
end
EsoDoom.AotBlockInsnCounts[0x29348] = 9

EsoDoom.AotBlocks[0x2934c] = function(S)
        -- 0x0002934c ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffc)
        -- 0x00029350 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00029354 SW
        S.mem[(S.R14 + (0))] = S.R31
        -- 0x00029358 ADDI
        S.R13 = BitAnd((S.R16 + (-1540)), 0xFFFFFFFF)
        -- 0x0002935c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029360 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029364 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00029368 JAL
        S.pc = 0x29378
        return
end
EsoDoom.AotBlockInsnCounts[0x2934c] = 8

EsoDoom.AotBlocks[0x29358] = function(S)
        -- 0x00029358 ADDI
        S.R13 = BitAnd((S.R16 + (-1540)), 0xFFFFFFFF)
        -- 0x0002935c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029360 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029364 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00029368 JAL
        S.pc = 0x29378
        return
end
EsoDoom.AotBlockInsnCounts[0x29358] = 5

EsoDoom.AotBlocks[0x2936c] = function(S)
        -- 0x0002936c LW
        S.R14 = S.mem[(S.R12 + (-12))] or 0
        -- 0x00029370 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00029374 BEQ
        if S.R14 == S.R0 then S.pc = 0x293c0 else S.pc = 0x29378 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2936c] = 3

EsoDoom.AotBlocks[0x29378] = function(S)
        -- 0x00029378 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002937c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00029380 ADDI
        S.R12 = BitAnd((S.R12 + (12)), 0xFFFFFFFF)
        -- 0x00029384 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2936c else S.pc = 0x29388 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29378] = 4

EsoDoom.AotBlocks[0x29388] = function(S)
        -- 0x00029388 SLLI
        S.R15 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0002938c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00029390 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00029394 ADD
        S.R30 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x00029398 LW
        S.R15 = S.mem[(S.R30 + (4))] or 0
        -- 0x0002939c BEQ
        if S.R15 == S.R0 then S.pc = 0x293c0 else S.pc = 0x293a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29388] = 6

EsoDoom.AotBlocks[0x29398] = function(S)
        -- 0x00029398 LW
        S.R15 = S.mem[(S.R30 + (4))] or 0
        -- 0x0002939c BEQ
        if S.R15 == S.R0 then S.pc = 0x293c0 else S.pc = 0x293a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29398] = 2

EsoDoom.AotBlocks[0x293a0] = function(S)
        -- 0x000293a0 LW
        S.R14 = S.mem[(S.R30 + (8))] or 0
        -- 0x000293a4 SUB
        S.R13 = BitAnd((S.R13 - S.R10), 0xFFFFFFFF)
        -- 0x000293a8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x29444 else S.pc = 0x293ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x293a0] = 3

EsoDoom.AotBlocks[0x293ac] = function(S)
        -- 0x000293ac BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x293b4 else S.pc = 0x293b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x293ac] = 1

EsoDoom.AotBlocks[0x293b0] = function(S)
        -- 0x000293b0 ADDI
        S.R13 = BitAnd((S.R13 + (3)), 0xFFFFFFFF)
        -- 0x000293b4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffc)
        -- 0x000293b8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000293bc SW
        S.mem[(S.R15 + (0))] = S.R20
        -- 0x000293c0 ADDI
        S.R15 = BitAnd((S.R6 + (12)), 0xFFFFFFFF)
        -- 0x000293c4 SW
        S.mem[(S.R3 + (-320))] = S.R15
        -- 0x000293c8 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000293cc LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000293d0 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000293d4 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000293d8 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000293dc LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000293e0 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000293e4 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000293e8 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000293ec LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000293f0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000293f4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000293f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x293b0] = 19

EsoDoom.AotBlocks[0x293b4] = function(S)
        -- 0x000293b4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffc)
        -- 0x000293b8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000293bc SW
        S.mem[(S.R15 + (0))] = S.R20
        -- 0x000293c0 ADDI
        S.R15 = BitAnd((S.R6 + (12)), 0xFFFFFFFF)
        -- 0x000293c4 SW
        S.mem[(S.R3 + (-320))] = S.R15
        -- 0x000293c8 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000293cc LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000293d0 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000293d4 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000293d8 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000293dc LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000293e0 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000293e4 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000293e8 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000293ec LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000293f0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000293f4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000293f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x293b4] = 18

EsoDoom.AotBlocks[0x293c0] = function(S)
        -- 0x000293c0 ADDI
        S.R15 = BitAnd((S.R6 + (12)), 0xFFFFFFFF)
        -- 0x000293c4 SW
        S.mem[(S.R3 + (-320))] = S.R15
        -- 0x000293c8 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000293cc LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000293d0 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000293d4 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000293d8 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000293dc LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000293e0 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000293e4 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000293e8 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000293ec LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000293f0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000293f4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000293f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x293c0] = 15

EsoDoom.AotBlocks[0x293c8] = function(S)
        -- 0x000293c8 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000293cc LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000293d0 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000293d4 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000293d8 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000293dc LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000293e0 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000293e4 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000293e8 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000293ec LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000293f0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000293f4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000293f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x293c8] = 13

EsoDoom.AotBlocks[0x293fc] = function(S)
        -- 0x000293fc LW
        S.R15 = S.mem[(S.R19 + (0))] or 0
        -- 0x00029400 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00029404 SW
        S.mem[(S.R2 + (12))] = S.R5
        -- 0x00029408 SUB
        S.R22 = BitAnd((S.R22 - S.R15), 0xFFFFFFFF)
        -- 0x0002940c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 8), 0xFFFFFFFF)
        -- 0x00029410 JAL
        S.R1 = 0x29414
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x293fc] = 6

EsoDoom.AotBlocks[0x29414] = function(S)
        -- 0x00029414 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029418 LW
        S.R10 = S.mem[(S.R19 + (4))] or 0
        -- 0x0002941c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00029420 SUB
        S.R10 = BitAnd((S.R10 - S.R9), 0xFFFFFFFF)
        -- 0x00029424 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 8), 0xFFFFFFFF)
        -- 0x00029428 JAL
        S.R1 = 0x2942c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x29414] = 6

EsoDoom.AotBlocks[0x2942c] = function(S)
        -- 0x0002942c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029430 ADD
        S.R10 = BitAnd((S.R18 + S.R10), 0xFFFFFFFF)
        -- 0x00029434 JAL
        S.R1 = 0x29438
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x2942c] = 3

EsoDoom.AotBlocks[0x29438] = function(S)
        -- 0x00029438 ADDI
        S.R5 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002943c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x293c8 else S.pc = 0x29440 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29438] = 2

EsoDoom.AotBlocks[0x29440] = function(S)
        -- 0x00029440 JAL
        S.pc = 0x29220
        return
end
EsoDoom.AotBlockInsnCounts[0x29440] = 1

EsoDoom.AotBlocks[0x29444] = function(S)
        -- 0x00029444 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00029448 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002944c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffe)
        -- 0x00029450 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00029454 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00029458 SH
        do local a = S.R15 + (0)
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
        -- 0x0002945c SH
        do local a = S.R15 + (2)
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
        -- 0x00029460 JAL
        S.pc = 0x293c0
        return
end
EsoDoom.AotBlockInsnCounts[0x29444] = 8

EsoDoom.AotBlocks[0x29464] = function(S)
        -- 0x00029464 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00029468 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0002946c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffe)
        -- 0x00029470 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00029474 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00029478 SH
        do local a = S.R14 + (0)
          local v = S.R28; local m = a % 4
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
        -- 0x0002947c SH
        do local a = S.R14 + (2)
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
        -- 0x00029480 JAL
        S.pc = 0x29358
        return
end
EsoDoom.AotBlockInsnCounts[0x29464] = 8

EsoDoom.AotBlocks[0x29484] = function(S)
        -- 0x00029484 ADDI
        S.R2 = BitAnd((S.R2 + (-112)), 0xFFFFFFFF)
        -- 0x00029488 SW
        S.mem[(S.R2 + (104))] = S.R8
        -- 0x0002948c LW
        S.R6 = S.mem[(S.R3 + (-248))] or 0
        -- 0x00029490 LW
        S.R16 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00029494 ANDI
        S.R17 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00029498 SW
        S.mem[(S.R2 + (92))] = S.R19
        -- 0x0002949c ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x000294a0 LUI
        S.R19 = 0x499000
        -- 0x000294a4 SW
        S.mem[(S.R3 + (-1384))] = S.R16
        -- 0x000294a8 SW
        S.mem[(S.R2 + (80))] = S.R22
        -- 0x000294ac ADDI
        S.R19 = BitAnd((S.R19 + (-572)), 0xFFFFFFFF)
        -- 0x000294b0 SUB
        S.R22 = BitAnd((S.R10 - S.R6), 0xFFFFFFFF)
        -- 0x000294b4 SW
        S.mem[(S.R3 + (-324))] = S.R17
        -- 0x000294b8 SW
        S.mem[(S.R2 + (100))] = S.R9
        -- 0x000294bc SW
        S.mem[(S.R2 + (64))] = S.R26
        -- 0x000294c0 ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000294c4 SW
        S.mem[(S.R2 + (108))] = S.R1
        -- 0x000294c8 SW
        S.mem[(S.R2 + (96))] = S.R18
        -- 0x000294cc SW
        S.mem[(S.R2 + (88))] = S.R20
        -- 0x000294d0 SW
        S.mem[(S.R2 + (84))] = S.R21
        -- 0x000294d4 SW
        S.mem[(S.R2 + (76))] = S.R23
        -- 0x000294d8 SW
        S.mem[(S.R2 + (72))] = S.R24
        -- 0x000294dc SW
        S.mem[(S.R2 + (68))] = S.R25
        -- 0x000294e0 SW
        S.mem[(S.R2 + (60))] = S.R27
        -- 0x000294e4 SLLI
        S.R14 = BitAnd((S.R22 * 512), 0xFFFFFFFF)
        -- 0x000294e8 SW
        S.mem[(S.R3 + (-320))] = S.R19
        -- 0x000294ec ADDI
        S.R26 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000294f0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x29500 else S.pc = 0x294f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29484] = 28

EsoDoom.AotBlocks[0x294f4] = function(S)
        -- 0x000294f4 LUI
        S.R15 = 0x10000
        -- 0x000294f8 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x000294fc SUB
        S.R22 = BitAnd((S.R10 - S.R6), 0xFFFFFFFF)
        -- 0x00029500 LW
        S.R18 = S.mem[(S.R3 + (-252))] or 0
        -- 0x00029504 SUB
        S.R25 = BitAnd((S.R11 - S.R18), 0xFFFFFFFF)
        -- 0x00029508 SLLI
        S.R15 = BitAnd((S.R25 * 512), 0xFFFFFFFF)
        -- 0x0002950c BNE
        if S.R15 ~= S.R0 then S.pc = 0x2951c else S.pc = 0x29510 end
        return
end
EsoDoom.AotBlockInsnCounts[0x294f4] = 7

