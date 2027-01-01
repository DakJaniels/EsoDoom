-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x40bbc] = function(S)
        -- 0x00040bbc SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040bc0 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040bc4 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040bc8 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x00040bcc OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040bd0 ADD
        S.R27 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040bd4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040bd8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040bdc AND
        S.R22 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040be0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040be4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040be8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040bec XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R8), 0xFFFFFFFF)
        -- 0x00040bf0 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040bf4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040bf8 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040bfc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040c00 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040c04 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040c08 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040c0c ADD
        S.R16 = BitAnd((S.R16 + S.R25), 0xFFFFFFFF)
        -- 0x00040c10 ADD
        S.R25 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040c14 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040c18 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040c1c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040c20 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040c24 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040c28 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040c2c SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c30 ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040c34 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040c38 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x00040c3c AND
        S.R27 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040c40 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R7), 0xFFFFFFFF)
        -- 0x00040c44 AND
        S.R19 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x00040c48 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00040c4c OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R27), 0xFFFFFFFF)
        -- 0x00040c50 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040c54 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040c58 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040c5c SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00040c60 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c64 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040c68 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x00040c6c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040c70 ADD
        S.R27 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040c74 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040c78 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R18)
        -- 0x00040c7c AND
        S.R21 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040c80 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00040c84 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040c88 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040c8c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x00040c90 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040c94 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040c98 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040c9c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040ca0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040ca4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x00040ca8 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00040cac ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00040cb0 ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x00040cb4 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040cb8 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040cbc SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040cc0 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040cc4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040cc8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040ccc SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040cd0 ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x00040cd4 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040cd8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00040cdc AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040ce0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00040ce4 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x00040ce8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040cec OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x00040cf0 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040cf4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040cf8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040cfc SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040d00 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d04 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040d08 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x00040d0c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040d10 ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040d14 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00040d18 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x00040d1c AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040d20 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040d24 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040d28 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040d2c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x00040d30 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040d34 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040d38 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x00040d3c ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040d40 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040d44 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040d48 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00040d4c ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x00040d50 ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040d54 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d58 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040d5c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040d60 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040d64 ADD
        S.R22 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d68 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040d6c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d70 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040d74 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040d78 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040d7c AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040d80 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x00040d84 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040d88 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00040d8c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R27), 0xFFFFFFFF)
        -- 0x00040d90 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d94 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00040d98 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040d9c SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00040da0 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040da4 ADD
        S.R11 = BitAnd((S.R11 + S.R27), 0xFFFFFFFF)
        -- 0x00040da8 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040dac OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040db0 ADD
        S.R9 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040db4 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040db8 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R21)
        -- 0x00040dbc AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040dc0 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R19), 0xFFFFFFFF)
        -- 0x00040dc4 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x00040dc8 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040dcc SLLI
        S.R19 = BitAnd((S.R25 * 32), 0xFFFFFFFF)
        -- 0x00040dd0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x00040dd4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R25, 27), 0xFFFFFFFF)
        -- 0x00040dd8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00040ddc ADD
        S.R22 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x00040de0 ADD
        S.R22 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040de4 LUI
        S.R19 = 0xca62c000
        -- 0x00040de8 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040dec SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040df0 ADDI
        S.R19 = BitAnd((S.R19 + (470)), 0xFFFFFFFF)
        -- 0x00040df4 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040df8 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x00040dfc SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040e00 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e04 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040e08 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040e0c ADD
        S.R10 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00040e10 ADD
        S.R21 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040e14 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R18, S.R20), 0xFFFFFFFF)
        -- 0x00040e18 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R25), 0xFFFFFFFF)
        -- 0x00040e1c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040e20 ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040e24 SLLI
        S.R8 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040e28 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040e2c XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00040e30 ADD
        S.R21 = BitAnd((S.R21 + S.R8), 0xFFFFFFFF)
        -- 0x00040e34 ADD
        S.R21 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x00040e38 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x00040e3c SLLI
        S.R9 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x00040e40 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00040e44 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R25, 2), 0xFFFFFFFF)
        -- 0x00040e48 SLLI
        S.R25 = BitAnd((S.R25 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e4c ADD
        S.R25 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x00040e50 ADD
        S.R8 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040e54 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040e58 XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x00040e5c XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040e60 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x00040e64 ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x00040e68 SLLI
        S.R7 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040e6c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R16), 0xFFFFFFFF)
        -- 0x00040e70 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040e74 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R11), 0xFFFFFFFF)
        -- 0x00040e78 ADD
        S.R8 = BitAnd((S.R8 + S.R7), 0xFFFFFFFF)
        -- 0x00040e7c ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040e80 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R27, 31), 0xFFFFFFFF)
        -- 0x00040e84 SLLI
        S.R18 = BitAnd((S.R27 * 2), 0xFFFFFFFF)
        -- 0x00040e88 ADD
        S.R18 = BitAnd((S.R18 + S.R7), 0xFFFFFFFF)
        -- 0x00040e8c SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040e90 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e94 ADD
        S.R22 = BitAnd((S.R22 + S.R7), 0xFFFFFFFF)
        -- 0x00040e98 ADD
        S.R7 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040e9c ADD
        S.R20 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040ea0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040ea4 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R21), 0xFFFFFFFF)
        -- 0x00040ea8 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040eac SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00040eb0 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00040eb4 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040eb8 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00040ebc ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040ec0 ADD
        S.R20 = BitAnd((S.R20 + S.R7), 0xFFFFFFFF)
        -- 0x00040ec4 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040ec8 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040ecc ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x00040ed0 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040ed4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ed8 ADD
        S.R21 = BitAnd((S.R21 + S.R7), 0xFFFFFFFF)
        -- 0x00040edc ADD
        S.R7 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00040ee0 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040ee4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040ee8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x00040eec XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00040ef0 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x00040ef4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R9), 0xFFFFFFFF)
        -- 0x00040ef8 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x00040efc SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040f00 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040f04 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040f08 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040f0c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040f10 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x00040f14 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00040f18 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f1c ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040f20 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040f24 ADD
        S.R27 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x00040f28 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00040f2c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040f30 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040f34 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040f38 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040f3c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R18), 0xFFFFFFFF)
        -- 0x00040f40 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f44 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00040f48 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00040f4c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040f50 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040f54 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040f58 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x00040f5c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040f60 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f64 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040f68 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040f6c ADD
        S.R27 = BitAnd((S.R12 + S.R19), 0xFFFFFFFF)
        -- 0x00040f70 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x00040f74 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x00040f78 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040f7c XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x00040f80 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x00040f84 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R10), 0xFFFFFFFF)
        -- 0x00040f88 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f8c SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040f90 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040f94 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040f98 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x00040f9c SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040fa0 ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00040fa4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00040fa8 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00040fac ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040fb0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040fb4 ADD
        S.R27 = BitAnd((S.R5 + S.R19), 0xFFFFFFFF)
        -- 0x00040fb8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00040fbc XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040fc0 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040fc4 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040fc8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040fcc XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040fd0 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040fd4 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040fd8 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040fdc ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040fe0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040fe4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040fe8 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040fec SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040ff0 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ff4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040ff8 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00040ffc ADD
        S.R27 = BitAnd((S.R31 + S.R19), 0xFFFFFFFF)
        -- 0x00041000 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00041004 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00041008 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004100c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00041010 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00041014 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00041018 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004101c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00041020 SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00041024 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00041028 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x0004102c SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00041030 ADD
        S.R29 = BitAnd((S.R29 + S.R27), 0xFFFFFFFF)
        -- 0x00041034 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00041038 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x0004103c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00041040 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00041044 ADD
        S.R27 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00041048 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x0004104c XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00041050 ADD
        S.R27 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00041054 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R9), 0xFFFFFFFF)
        -- 0x00041058 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x0004105c XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00041060 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041064 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00041068 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x0004106c ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041070 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00041074 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00041078 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x0004107c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00041080 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00041084 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041088 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x0004108c ADD
        S.R27 = BitAnd((S.R6 + S.R19), 0xFFFFFFFF)
        -- 0x00041090 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041094 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00041098 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x0004109c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R18), 0xFFFFFFFF)
        -- 0x000410a0 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x000410a4 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x000410a8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410ac SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x000410b0 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x000410b4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000410b8 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x000410bc SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x000410c0 ADD
        S.R16 = BitAnd((S.R16 + S.R27), 0xFFFFFFFF)
        -- 0x000410c4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x000410c8 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x000410cc ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x000410d0 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x000410d4 ADD
        S.R27 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000410d8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x000410dc XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x000410e0 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x000410e4 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x000410e8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x000410ec XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x000410f0 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410f4 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000410f8 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000410fc ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00041100 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00041104 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00041108 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x0004110c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00041110 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041114 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041118 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x0004111c ADD
        S.R27 = BitAnd((S.R13 + S.R19), 0xFFFFFFFF)
        -- 0x00041120 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00041124 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00041128 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x0004112c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x00041130 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00041134 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00041138 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004113c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00041140 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00041144 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041148 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x0004114c SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00041150 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00041154 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00041158 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x0004115c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00041160 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00041164 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00041168 ADD
        S.R27 = BitAnd((S.R30 + S.R19), 0xFFFFFFFF)
        -- 0x0004116c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00041170 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00041174 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00041178 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x0004117c ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00041180 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00041184 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00041188 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x0004118c SLLI
        S.R5 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00041190 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041194 ADD
        S.R5 = BitAnd((S.R20 + S.R5), 0xFFFFFFFF)
        -- 0x00041198 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0004119c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000411a0 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x000411a4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000411a8 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x000411ac ADD
        S.R21 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x000411b0 ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x000411b4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000411b8 ADD
        S.R25 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x000411bc XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x000411c0 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x000411c4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R9), 0xFFFFFFFF)
        -- 0x000411c8 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000411cc SLLI
        S.R27 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x000411d0 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000411d4 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x000411d8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000411dc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x000411e0 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x000411e4 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000411e8 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x000411ec ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x000411f0 ADD
        S.R17 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000411f4 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x000411f8 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x000411fc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00041200 ADD
        S.R20 = BitAnd((S.R17 + S.R19), 0xFFFFFFFF)
        -- 0x00041204 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041208 ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x0004120c SLLI
        S.R25 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00041210 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00041214 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x00041218 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R18), 0xFFFFFFFF)
        -- 0x0004121c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x00041220 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00041224 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00041228 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x0004122c ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00041230 ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00041234 ADD
        S.R31 = BitAnd((S.R31 + S.R20), 0xFFFFFFFF)
        -- 0x00041238 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x0004123c ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00041240 ADD
        S.R30 = BitAnd((S.R30 + S.R31), 0xFFFFFFFF)
        -- 0x00041244 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00041248 ADD
        S.R31 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x0004124c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R8, S.R5), 0xFFFFFFFF)
        -- 0x00041250 ADD
        S.R31 = BitAnd((S.R31 + S.R21), 0xFFFFFFFF)
        -- 0x00041254 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00041258 SLLI
        S.R21 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x0004125c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00041260 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x00041264 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R7), 0xFFFFFFFF)
        -- 0x00041268 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x0004126c SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00041270 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041274 ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00041278 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R6), 0xFFFFFFFF)
        -- 0x0004127c ADD
        S.R29 = BitAnd((S.R29 + S.R31), 0xFFFFFFFF)
        -- 0x00041280 ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x00041284 ADD
        S.R28 = BitAnd((S.R28 + S.R21), 0xFFFFFFFF)
        -- 0x00041288 ADD
        S.R28 = BitAnd((S.R28 + S.R29), 0xFFFFFFFF)
        -- 0x0004128c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00041290 ADD
        S.R20 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00041294 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x00041298 ADD
        S.R20 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x0004129c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000412a0 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x000412a4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000412a8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R30), 0xFFFFFFFF)
        -- 0x000412ac SLLI
        S.R18 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x000412b0 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x000412b4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000412b8 SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x000412bc ADD
        S.R30 = BitAnd((S.R30 + S.R8), 0xFFFFFFFF)
        -- 0x000412c0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x000412c4 ADD
        S.R6 = BitAnd((S.R6 + S.R20), 0xFFFFFFFF)
        -- 0x000412c8 ADD
        S.R29 = BitAnd((S.R29 + S.R18), 0xFFFFFFFF)
        -- 0x000412cc ADD
        S.R16 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000412d0 ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000412d4 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x000412d8 ADD
        S.R11 = BitAnd((S.R29 + S.R6), 0xFFFFFFFF)
        -- 0x000412dc XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R7, S.R30), 0xFFFFFFFF)
        -- 0x000412e0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x000412e4 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x000412e8 ADD
        S.R16 = BitAnd((S.R16 + S.R5), 0xFFFFFFFF)
        -- 0x000412ec XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R28), 0xFFFFFFFF)
        -- 0x000412f0 SLLI
        S.R5 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x000412f4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000412f8 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x000412fc SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00041300 SLLI
        S.R12 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x00041304 ADD
        S.R12 = BitAnd((S.R12 + S.R31), 0xFFFFFFFF)
        -- 0x00041308 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004130c ADD
        S.R16 = BitAnd((S.R16 + S.R29), 0xFFFFFFFF)
        -- 0x00041310 ADD
        S.R13 = BitAnd((S.R6 + S.R5), 0xFFFFFFFF)
        -- 0x00041314 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041318 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0004131c ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00041320 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R30, S.R12), 0xFFFFFFFF)
        -- 0x00041324 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x00041328 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004132c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00041330 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x00041334 SLLI
        S.R28 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00041338 ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x0004133c SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x00041340 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00041344 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041348 ADD
        S.R11 = BitAnd((S.R11 + S.R6), 0xFFFFFFFF)
        -- 0x0004134c ADD
        S.R16 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x00041350 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00041354 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041358 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004135c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x00041360 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00041364 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00041368 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x0004136c ADD
        S.R24 = BitAnd((S.R24 + S.R19), 0xFFFFFFFF)
        -- 0x00041370 ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x00041374 LW
        S.R13 = S.mem[(S.R23 + (16))] or 0
        -- 0x00041378 ADD
        S.R15 = BitAnd((S.R15 + S.R24), 0xFFFFFFFF)
        -- 0x0004137c ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00041380 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00041384 ADD
        S.R16 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00041388 LW
        S.R13 = S.mem[(S.R23 + (4))] or 0
        -- 0x0004138c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x00041390 SLLI
        S.R6 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00041394 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00041398 LW
        S.R14 = S.mem[(S.R23 + (12))] or 0
        -- 0x0004139c LW
        S.R8 = S.mem[(S.R2 + (108))] or 0
        -- 0x000413a0 ADD
        S.R17 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x000413a4 ADD
        S.R12 = BitAnd((S.R10 + S.R26), 0xFFFFFFFF)
        -- 0x000413a8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000413ac ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x000413b0 SW
        S.mem[(S.R23 + (16))] = S.R16
        -- 0x000413b4 SW
        S.mem[(S.R23 + (4))] = S.R13
        -- 0x000413b8 SW
        S.mem[(S.R23 + (12))] = S.R14
        -- 0x000413bc SW
        S.mem[(S.R23 + (0))] = S.R15
        -- 0x000413c0 SW
        S.mem[(S.R23 + (8))] = S.R12
        -- 0x000413c4 LW
        S.R9 = S.mem[(S.R2 + (104))] or 0
        -- 0x000413c8 LW
        S.R18 = S.mem[(S.R2 + (100))] or 0
        -- 0x000413cc LW
        S.R19 = S.mem[(S.R2 + (96))] or 0
        -- 0x000413d0 LW
        S.R20 = S.mem[(S.R2 + (92))] or 0
        -- 0x000413d4 LW
        S.R21 = S.mem[(S.R2 + (88))] or 0
        -- 0x000413d8 LW
        S.R22 = S.mem[(S.R2 + (84))] or 0
        -- 0x000413dc LW
        S.R23 = S.mem[(S.R2 + (80))] or 0
        -- 0x000413e0 LW
        S.R24 = S.mem[(S.R2 + (76))] or 0
        -- 0x000413e4 LW
        S.R25 = S.mem[(S.R2 + (72))] or 0
        -- 0x000413e8 LW
        S.R26 = S.mem[(S.R2 + (68))] or 0
        -- 0x000413ec LW
        S.R27 = S.mem[(S.R2 + (64))] or 0
        -- 0x000413f0 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x000413f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x40bbc] = 527

EsoDoom.AotBlocks[0x41000] = function(S)
        -- 0x00041000 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00041004 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00041008 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004100c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00041010 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00041014 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00041018 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004101c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00041020 SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00041024 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00041028 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x0004102c SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00041030 ADD
        S.R29 = BitAnd((S.R29 + S.R27), 0xFFFFFFFF)
        -- 0x00041034 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00041038 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x0004103c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00041040 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00041044 ADD
        S.R27 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00041048 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x0004104c XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00041050 ADD
        S.R27 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00041054 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R9), 0xFFFFFFFF)
        -- 0x00041058 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x0004105c XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00041060 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041064 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00041068 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x0004106c ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041070 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00041074 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00041078 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x0004107c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00041080 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00041084 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041088 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x0004108c ADD
        S.R27 = BitAnd((S.R6 + S.R19), 0xFFFFFFFF)
        -- 0x00041090 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041094 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00041098 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x0004109c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R18), 0xFFFFFFFF)
        -- 0x000410a0 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x000410a4 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x000410a8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410ac SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x000410b0 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x000410b4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000410b8 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x000410bc SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x000410c0 ADD
        S.R16 = BitAnd((S.R16 + S.R27), 0xFFFFFFFF)
        -- 0x000410c4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x000410c8 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x000410cc ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x000410d0 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x000410d4 ADD
        S.R27 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000410d8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x000410dc XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x000410e0 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x000410e4 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x000410e8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x000410ec XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x000410f0 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410f4 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000410f8 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000410fc ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00041100 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00041104 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00041108 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x0004110c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00041110 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041114 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041118 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x0004111c ADD
        S.R27 = BitAnd((S.R13 + S.R19), 0xFFFFFFFF)
        -- 0x00041120 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00041124 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00041128 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x0004112c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x00041130 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00041134 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00041138 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004113c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00041140 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00041144 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041148 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x0004114c SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00041150 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00041154 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00041158 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x0004115c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00041160 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00041164 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00041168 ADD
        S.R27 = BitAnd((S.R30 + S.R19), 0xFFFFFFFF)
        -- 0x0004116c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00041170 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00041174 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00041178 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x0004117c ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00041180 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00041184 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00041188 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x0004118c SLLI
        S.R5 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00041190 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041194 ADD
        S.R5 = BitAnd((S.R20 + S.R5), 0xFFFFFFFF)
        -- 0x00041198 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0004119c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000411a0 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x000411a4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000411a8 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x000411ac ADD
        S.R21 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x000411b0 ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x000411b4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000411b8 ADD
        S.R25 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x000411bc XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x000411c0 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x000411c4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R9), 0xFFFFFFFF)
        -- 0x000411c8 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000411cc SLLI
        S.R27 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x000411d0 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000411d4 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x000411d8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000411dc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x000411e0 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x000411e4 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000411e8 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x000411ec ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x000411f0 ADD
        S.R17 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000411f4 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x000411f8 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x000411fc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00041200 ADD
        S.R20 = BitAnd((S.R17 + S.R19), 0xFFFFFFFF)
        -- 0x00041204 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041208 ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x0004120c SLLI
        S.R25 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00041210 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00041214 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x00041218 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R18), 0xFFFFFFFF)
        -- 0x0004121c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x00041220 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00041224 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00041228 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x0004122c ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00041230 ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00041234 ADD
        S.R31 = BitAnd((S.R31 + S.R20), 0xFFFFFFFF)
        -- 0x00041238 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x0004123c ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00041240 ADD
        S.R30 = BitAnd((S.R30 + S.R31), 0xFFFFFFFF)
        -- 0x00041244 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00041248 ADD
        S.R31 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x0004124c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R8, S.R5), 0xFFFFFFFF)
        -- 0x00041250 ADD
        S.R31 = BitAnd((S.R31 + S.R21), 0xFFFFFFFF)
        -- 0x00041254 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00041258 SLLI
        S.R21 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x0004125c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00041260 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x00041264 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R7), 0xFFFFFFFF)
        -- 0x00041268 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x0004126c SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00041270 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041274 ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00041278 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R6), 0xFFFFFFFF)
        -- 0x0004127c ADD
        S.R29 = BitAnd((S.R29 + S.R31), 0xFFFFFFFF)
        -- 0x00041280 ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x00041284 ADD
        S.R28 = BitAnd((S.R28 + S.R21), 0xFFFFFFFF)
        -- 0x00041288 ADD
        S.R28 = BitAnd((S.R28 + S.R29), 0xFFFFFFFF)
        -- 0x0004128c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00041290 ADD
        S.R20 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00041294 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x00041298 ADD
        S.R20 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x0004129c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000412a0 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x000412a4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000412a8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R30), 0xFFFFFFFF)
        -- 0x000412ac SLLI
        S.R18 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x000412b0 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x000412b4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000412b8 SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x000412bc ADD
        S.R30 = BitAnd((S.R30 + S.R8), 0xFFFFFFFF)
        -- 0x000412c0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x000412c4 ADD
        S.R6 = BitAnd((S.R6 + S.R20), 0xFFFFFFFF)
        -- 0x000412c8 ADD
        S.R29 = BitAnd((S.R29 + S.R18), 0xFFFFFFFF)
        -- 0x000412cc ADD
        S.R16 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000412d0 ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000412d4 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x000412d8 ADD
        S.R11 = BitAnd((S.R29 + S.R6), 0xFFFFFFFF)
        -- 0x000412dc XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R7, S.R30), 0xFFFFFFFF)
        -- 0x000412e0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x000412e4 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x000412e8 ADD
        S.R16 = BitAnd((S.R16 + S.R5), 0xFFFFFFFF)
        -- 0x000412ec XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R28), 0xFFFFFFFF)
        -- 0x000412f0 SLLI
        S.R5 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x000412f4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000412f8 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x000412fc SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00041300 SLLI
        S.R12 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x00041304 ADD
        S.R12 = BitAnd((S.R12 + S.R31), 0xFFFFFFFF)
        -- 0x00041308 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004130c ADD
        S.R16 = BitAnd((S.R16 + S.R29), 0xFFFFFFFF)
        -- 0x00041310 ADD
        S.R13 = BitAnd((S.R6 + S.R5), 0xFFFFFFFF)
        -- 0x00041314 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041318 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0004131c ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00041320 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R30, S.R12), 0xFFFFFFFF)
        -- 0x00041324 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x00041328 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004132c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00041330 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x00041334 SLLI
        S.R28 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00041338 ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x0004133c SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x00041340 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00041344 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041348 ADD
        S.R11 = BitAnd((S.R11 + S.R6), 0xFFFFFFFF)
        -- 0x0004134c ADD
        S.R16 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x00041350 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00041354 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041358 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004135c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x00041360 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00041364 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00041368 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x0004136c ADD
        S.R24 = BitAnd((S.R24 + S.R19), 0xFFFFFFFF)
        -- 0x00041370 ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x00041374 LW
        S.R13 = S.mem[(S.R23 + (16))] or 0
        -- 0x00041378 ADD
        S.R15 = BitAnd((S.R15 + S.R24), 0xFFFFFFFF)
        -- 0x0004137c ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00041380 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00041384 ADD
        S.R16 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00041388 LW
        S.R13 = S.mem[(S.R23 + (4))] or 0
        -- 0x0004138c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x00041390 SLLI
        S.R6 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00041394 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00041398 LW
        S.R14 = S.mem[(S.R23 + (12))] or 0
        -- 0x0004139c LW
        S.R8 = S.mem[(S.R2 + (108))] or 0
        -- 0x000413a0 ADD
        S.R17 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x000413a4 ADD
        S.R12 = BitAnd((S.R10 + S.R26), 0xFFFFFFFF)
        -- 0x000413a8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000413ac ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x000413b0 SW
        S.mem[(S.R23 + (16))] = S.R16
        -- 0x000413b4 SW
        S.mem[(S.R23 + (4))] = S.R13
        -- 0x000413b8 SW
        S.mem[(S.R23 + (12))] = S.R14
        -- 0x000413bc SW
        S.mem[(S.R23 + (0))] = S.R15
        -- 0x000413c0 SW
        S.mem[(S.R23 + (8))] = S.R12
        -- 0x000413c4 LW
        S.R9 = S.mem[(S.R2 + (104))] or 0
        -- 0x000413c8 LW
        S.R18 = S.mem[(S.R2 + (100))] or 0
        -- 0x000413cc LW
        S.R19 = S.mem[(S.R2 + (96))] or 0
        -- 0x000413d0 LW
        S.R20 = S.mem[(S.R2 + (92))] or 0
        -- 0x000413d4 LW
        S.R21 = S.mem[(S.R2 + (88))] or 0
        -- 0x000413d8 LW
        S.R22 = S.mem[(S.R2 + (84))] or 0
        -- 0x000413dc LW
        S.R23 = S.mem[(S.R2 + (80))] or 0
        -- 0x000413e0 LW
        S.R24 = S.mem[(S.R2 + (76))] or 0
        -- 0x000413e4 LW
        S.R25 = S.mem[(S.R2 + (72))] or 0
        -- 0x000413e8 LW
        S.R26 = S.mem[(S.R2 + (68))] or 0
        -- 0x000413ec LW
        S.R27 = S.mem[(S.R2 + (64))] or 0
        -- 0x000413f0 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x000413f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41000] = 254

EsoDoom.AotBlocks[0x413f8] = function(S)
        -- 0x000413f8 LUI
        S.R11 = 0x67452000
        -- 0x000413fc LUI
        S.R12 = 0xefcdb000
        -- 0x00041400 LUI
        S.R13 = 0x98bae000
        -- 0x00041404 LUI
        S.R14 = 0x10325000
        -- 0x00041408 LUI
        S.R15 = 0xc3d2e000
        -- 0x0004140c ADDI
        S.R11 = BitAnd((S.R11 + (769)), 0xFFFFFFFF)
        -- 0x00041410 ADDI
        S.R12 = BitAnd((S.R12 + (-1143)), 0xFFFFFFFF)
        -- 0x00041414 ADDI
        S.R13 = BitAnd((S.R13 + (-770)), 0xFFFFFFFF)
        -- 0x00041418 ADDI
        S.R14 = BitAnd((S.R14 + (1142)), 0xFFFFFFFF)
        -- 0x0004141c ADDI
        S.R15 = BitAnd((S.R15 + (496)), 0xFFFFFFFF)
        -- 0x00041420 SW
        S.mem[(S.R10 + (20))] = S.R0
        -- 0x00041424 SW
        S.mem[(S.R10 + (88))] = S.R0
        -- 0x00041428 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x0004142c SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00041430 SW
        S.mem[(S.R10 + (8))] = S.R13
        -- 0x00041434 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x00041438 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x0004143c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x413f8] = 18

EsoDoom.AotBlocks[0x41410] = function(S)
        -- 0x00041410 ADDI
        S.R12 = BitAnd((S.R12 + (-1143)), 0xFFFFFFFF)
        -- 0x00041414 ADDI
        S.R13 = BitAnd((S.R13 + (-770)), 0xFFFFFFFF)
        -- 0x00041418 ADDI
        S.R14 = BitAnd((S.R14 + (1142)), 0xFFFFFFFF)
        -- 0x0004141c ADDI
        S.R15 = BitAnd((S.R15 + (496)), 0xFFFFFFFF)
        -- 0x00041420 SW
        S.mem[(S.R10 + (20))] = S.R0
        -- 0x00041424 SW
        S.mem[(S.R10 + (88))] = S.R0
        -- 0x00041428 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x0004142c SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00041430 SW
        S.mem[(S.R10 + (8))] = S.R13
        -- 0x00041434 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x00041438 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x0004143c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41410] = 12

EsoDoom.AotBlocks[0x41440] = function(S)
        -- 0x00041440 LW
        S.R15 = S.mem[(S.R10 + (88))] or 0
        -- 0x00041444 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00041448 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004144c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00041450 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00041454 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00041458 ADDI
        S.R14 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0004145c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00041460 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00041464 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00041468 BEQ
        if S.R15 == S.R14 then S.pc = 0x414dc else S.pc = 0x4146c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41440] = 11

EsoDoom.AotBlocks[0x4146c] = function(S)
        -- 0x0004146c BEQ
        if S.R11 == S.R0 then S.pc = 0x414c4 else S.pc = 0x41470 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4146c] = 1

EsoDoom.AotBlocks[0x41470] = function(S)
        -- 0x00041470 BEQ
        if S.R15 == S.R0 then S.pc = 0x414f8 else S.pc = 0x41474 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41470] = 1

EsoDoom.AotBlocks[0x41474] = function(S)
        -- 0x00041474 ADDI
        S.R12 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00041478 BEQ
        if S.R9 == S.R0 then S.pc = 0x414c4 else S.pc = 0x4147c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41474] = 2

EsoDoom.AotBlocks[0x4147c] = function(S)
        -- 0x0004147c BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x415a8 else S.pc = 0x41480 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4147c] = 1

EsoDoom.AotBlocks[0x41480] = function(S)
        -- 0x00041480 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00041484 SW
        S.mem[(S.R8 + (88))] = S.R15
        -- 0x00041488 LBU
        do local a = S.R19 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004148c ADD
        S.R14 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00041490 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00041494 SB
        do local a = S.R14 + (23)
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
        -- 0x00041498 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x0004149c BNE
        if S.R9 ~= S.R0 then S.pc = 0x4147c else S.pc = 0x414a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41480] = 8

EsoDoom.AotBlocks[0x414a0] = function(S)
        -- 0x000414a0 ADDI
        S.R14 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x000414a4 BNE
        if S.R15 ~= S.R14 then S.pc = 0x414c4 else S.pc = 0x414a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x414a0] = 2

EsoDoom.AotBlocks[0x414a8] = function(S)
        -- 0x000414a8 ADDI
        S.R11 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x000414ac ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000414b0 JAL
        S.R1 = 0x414b4
        S.pc = 0x3fae0
        return
end
EsoDoom.AotBlockInsnCounts[0x414a8] = 3

EsoDoom.AotBlocks[0x414b4] = function(S)
        -- 0x000414b4 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x000414b8 SW
        S.mem[(S.R8 + (88))] = S.R0
        -- 0x000414bc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000414c0 SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x000414c4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000414c8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000414cc LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000414d0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000414d4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000414d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x414b4] = 10

EsoDoom.AotBlocks[0x414c4] = function(S)
        -- 0x000414c4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000414c8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000414cc LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000414d0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000414d4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000414d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x414c4] = 6

EsoDoom.AotBlocks[0x414dc] = function(S)
        -- 0x000414dc ADDI
        S.R11 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x000414e0 JAL
        S.R1 = 0x414e4
        S.pc = 0x3fae0
        return
end
EsoDoom.AotBlockInsnCounts[0x414dc] = 2

EsoDoom.AotBlocks[0x414e4] = function(S)
        -- 0x000414e4 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x000414e8 SW
        S.mem[(S.R8 + (88))] = S.R0
        -- 0x000414ec ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000414f0 SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x000414f4 BEQ
        if S.R19 == S.R0 then S.pc = 0x414c4 else S.pc = 0x414f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x414e4] = 5

EsoDoom.AotBlocks[0x414f8] = function(S)
        -- 0x000414f8 ADDI
        S.R15 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x000414fc BGEU
        if S.R15 >= S.R9 then S.pc = 0x41558 else S.pc = 0x41500 end
        return
end
EsoDoom.AotBlockInsnCounts[0x414f8] = 2

EsoDoom.AotBlocks[0x41500] = function(S)
        -- 0x00041500 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00041504 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00041508 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x0004150c ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00041510 ADD
        S.R21 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00041514 ADDI
        S.R20 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00041518 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004151c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00041520 JAL
        S.R1 = 0x41524
        S.pc = 0x3fae0
        return
end
EsoDoom.AotBlockInsnCounts[0x41500] = 9

EsoDoom.AotBlocks[0x41518] = function(S)
        -- 0x00041518 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004151c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00041520 JAL
        S.R1 = 0x41524
        S.pc = 0x3fae0
        return
end
EsoDoom.AotBlockInsnCounts[0x41518] = 3

EsoDoom.AotBlocks[0x41524] = function(S)
        -- 0x00041524 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x00041528 ADDI
        S.R18 = BitAnd((S.R18 + (64)), 0xFFFFFFFF)
        -- 0x0004152c SW
        S.mem[(S.R8 + (88))] = S.R0
        -- 0x00041530 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00041534 SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x00041538 SUB
        S.R15 = BitAnd((S.R21 - S.R18), 0xFFFFFFFF)
        -- 0x0004153c BLTU
        if S.R20 < S.R15 then S.pc = 0x41518 else S.pc = 0x41540 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41524] = 7

EsoDoom.AotBlocks[0x41540] = function(S)
        -- 0x00041540 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00041544 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00041548 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004154c ANDI
        S.R15 = EsoDoom.BitAnd(S.R9, 0xffffffc0)
        -- 0x00041550 ADD
        S.R19 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00041554 ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0x3f)
        -- 0x00041558 BEQ
        if S.R9 == S.R0 then S.pc = 0x414c4 else S.pc = 0x4155c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41540] = 7

EsoDoom.AotBlocks[0x41558] = function(S)
        -- 0x00041558 BEQ
        if S.R9 == S.R0 then S.pc = 0x414c4 else S.pc = 0x4155c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41558] = 1

EsoDoom.AotBlocks[0x4155c] = function(S)
        -- 0x0004155c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00041560 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00041564 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00041568 ADDI
        S.R12 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x0004156c BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x414c4 else S.pc = 0x41570 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4155c] = 5

EsoDoom.AotBlocks[0x41560] = function(S)
        -- 0x00041560 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00041564 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00041568 ADDI
        S.R12 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x0004156c BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x414c4 else S.pc = 0x41570 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41560] = 4

EsoDoom.AotBlocks[0x4156c] = function(S)
        -- 0x0004156c BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x414c4 else S.pc = 0x41570 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4156c] = 1

EsoDoom.AotBlocks[0x41570] = function(S)
        -- 0x00041570 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00041574 SUB
        S.R14 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00041578 SW
        S.mem[(S.R8 + (88))] = S.R15
        -- 0x0004157c ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x00041580 LBU
        do local a = S.R14 + (-1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041584 ADD
        S.R14 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00041588 SB
        do local a = S.R14 + (23)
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
        -- 0x0004158c BNE
        if S.R15 ~= S.R9 then S.pc = 0x4156c else S.pc = 0x41590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41570] = 8

EsoDoom.AotBlocks[0x41590] = function(S)
        -- 0x00041590 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00041594 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00041598 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004159c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000415a0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000415a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41590] = 6

EsoDoom.AotBlocks[0x415a8] = function(S)
        -- 0x000415a8 ADDI
        S.R14 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x000415ac BEQ
        if S.R15 == S.R14 then S.pc = 0x415bc else S.pc = 0x415b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x415a8] = 2

EsoDoom.AotBlocks[0x415b0] = function(S)
        -- 0x000415b0 ADDI
        S.R14 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x000415b4 BLTU
        if S.R14 < S.R9 then S.pc = 0x41500 else S.pc = 0x415b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x415b0] = 2

EsoDoom.AotBlocks[0x415b8] = function(S)
        -- 0x000415b8 JAL
        S.pc = 0x41560
        return
end
EsoDoom.AotBlockInsnCounts[0x415b8] = 1

EsoDoom.AotBlocks[0x415bc] = function(S)
        -- 0x000415bc ADDI
        S.R11 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x000415c0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000415c4 JAL
        S.R1 = 0x415c8
        S.pc = 0x3fae0
        return
end
EsoDoom.AotBlockInsnCounts[0x415bc] = 3

EsoDoom.AotBlocks[0x415c8] = function(S)
        -- 0x000415c8 LW
        S.R14 = S.mem[(S.R8 + (20))] or 0
        -- 0x000415cc SW
        S.mem[(S.R8 + (88))] = S.R0
        -- 0x000415d0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000415d4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000415d8 SW
        S.mem[(S.R8 + (20))] = S.R14
        -- 0x000415dc JAL
        S.pc = 0x415b0
        return
end
EsoDoom.AotBlockInsnCounts[0x415c8] = 6

EsoDoom.AotBlocks[0x415e0] = function(S)
        -- 0x000415e0 LW
        S.R15 = S.mem[(S.R11 + (88))] or 0
        -- 0x000415e4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000415e8 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000415ec SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x000415f0 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000415f4 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000415f8 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000415fc SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00041600 ADDI
        S.R14 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x00041604 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00041608 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004160c BEQ
        if S.R15 == S.R14 then S.pc = 0x41830 else S.pc = 0x41610 end
        return
end
EsoDoom.AotBlockInsnCounts[0x415e0] = 12

EsoDoom.AotBlocks[0x41610] = function(S)
        -- 0x00041610 LW
        S.R13 = S.mem[(S.R11 + (20))] or 0
        -- 0x00041614 ADDI
        S.R12 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00041618 SLLI
        S.R9 = BitAnd((S.R13 * 64), 0xFFFFFFFF)
        -- 0x0004161c ADD
        S.R9 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00041620 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 26), 0xFFFFFFFF)
        -- 0x00041624 BGEU
        if S.R9 >= S.R15 then S.pc = 0x4162c else S.pc = 0x41628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41610] = 6

EsoDoom.AotBlocks[0x41628] = function(S)
        -- 0x00041628 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004162c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R9, 29), 0xFFFFFFFF)
        -- 0x00041630 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00041634 ADDI
        S.R11 = BitAnd((S.R0 + (55)), 0xFFFFFFFF)
        -- 0x00041638 SW
        S.mem[(S.R8 + (88))] = S.R12
        -- 0x0004163c OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R14), 0xFFFFFFFF)
        -- 0x00041640 SLLI
        S.R9 = BitAnd((S.R9 * 8), 0xFFFFFFFF)
        -- 0x00041644 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x417f4 else S.pc = 0x41648 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41628] = 8

EsoDoom.AotBlocks[0x4162c] = function(S)
        -- 0x0004162c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R9, 29), 0xFFFFFFFF)
        -- 0x00041630 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00041634 ADDI
        S.R11 = BitAnd((S.R0 + (55)), 0xFFFFFFFF)
        -- 0x00041638 SW
        S.mem[(S.R8 + (88))] = S.R12
        -- 0x0004163c OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R14), 0xFFFFFFFF)
        -- 0x00041640 SLLI
        S.R9 = BitAnd((S.R9 * 8), 0xFFFFFFFF)
        -- 0x00041644 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x417f4 else S.pc = 0x41648 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4162c] = 7

EsoDoom.AotBlocks[0x41648] = function(S)
        -- 0x00041648 ADD
        S.R14 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0004164c ADDI
        S.R11 = BitAnd((S.R0 + (-128)), 0xFFFFFFFF)
        -- 0x00041650 SB
        do local a = S.R14 + (24)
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
        -- 0x00041654 ADDI
        S.R14 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00041658 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x41874 else S.pc = 0x4165c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41648] = 5

EsoDoom.AotBlocks[0x4165c] = function(S)
        -- 0x0004165c ADDI
        S.R14 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x00041660 ADDI
        S.R15 = BitAnd((S.R15 + (25)), 0xFFFFFFFF)
        -- 0x00041664 SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00041668 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004166c ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00041670 BLTU
        if S.R14 < S.R12 then S.pc = 0x4168c else S.pc = 0x41674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4165c] = 6

EsoDoom.AotBlocks[0x41674] = function(S)
        -- 0x00041674 SB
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
        -- 0x00041678 SB
        do local a = S.R15 + (1)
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
        -- 0x0004167c SB
        do local a = S.R15 + (2)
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
        -- 0x00041680 SB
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
        -- 0x00041684 ADDI
        S.R14 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x00041688 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004168c ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00041690 BLTU
        if S.R14 < S.R12 then S.pc = 0x416a4 else S.pc = 0x41694 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41674] = 8

EsoDoom.AotBlocks[0x4168c] = function(S)
        -- 0x0004168c ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00041690 BLTU
        if S.R14 < S.R12 then S.pc = 0x416a4 else S.pc = 0x41694 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4168c] = 2

EsoDoom.AotBlocks[0x41694] = function(S)
        -- 0x00041694 SB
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
        -- 0x00041698 SB
        do local a = S.R15 + (1)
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
        -- 0x0004169c ADDI
        S.R14 = BitAnd((S.R14 + (-2)), 0xFFFFFFFF)
        -- 0x000416a0 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000416a4 BEQ
        if S.R14 == S.R0 then S.pc = 0x416ac else S.pc = 0x416a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41694] = 5

EsoDoom.AotBlocks[0x416a4] = function(S)
        -- 0x000416a4 BEQ
        if S.R14 == S.R0 then S.pc = 0x416ac else S.pc = 0x416a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x416a4] = 1

EsoDoom.AotBlocks[0x416a8] = function(S)
        -- 0x000416a8 SB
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
        -- 0x000416ac ADDI
        S.R19 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x000416b0 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000416b4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000416b8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000416bc JAL
        S.R1 = 0x416c0
        S.pc = 0x3fae0
        return
end
EsoDoom.AotBlockInsnCounts[0x416a8] = 6

EsoDoom.AotBlocks[0x416ac] = function(S)
        -- 0x000416ac ADDI
        S.R19 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x000416b0 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000416b4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000416b8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000416bc JAL
        S.R1 = 0x416c0
        S.pc = 0x3fae0
        return
end
EsoDoom.AotBlockInsnCounts[0x416ac] = 5

EsoDoom.AotBlocks[0x416c0] = function(S)
        -- 0x000416c0 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x000416c4 SW
        S.mem[(S.R8 + (88))] = S.R0
        -- 0x000416c8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000416cc SW
        S.mem[(S.R8 + (20))] = S.R13
        -- 0x000416d0 ADDI
        S.R12 = BitAnd((S.R0 + (56)), 0xFFFFFFFF)
        -- 0x000416d4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000416d8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000416dc JAL
        S.R1 = 0x416e0
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x416c0] = 8

EsoDoom.AotBlocks[0x416d0] = function(S)
        -- 0x000416d0 ADDI
        S.R12 = BitAnd((S.R0 + (56)), 0xFFFFFFFF)
        -- 0x000416d4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000416d8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000416dc JAL
        S.R1 = 0x416e0
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x416d0] = 4

EsoDoom.AotBlocks[0x416e0] = function(S)
        -- 0x000416e0 SLLI
        S.R15 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x000416e4 SLLI
        S.R13 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x000416e8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 24), 0xFFFFFFFF)
        -- 0x000416ec SLLI
        S.R18 = BitAnd((S.R18 * 256), 0xFFFFFFFF)
        -- 0x000416f0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 24), 0xFFFFFFFF)
        -- 0x000416f4 SLLI
        S.R13 = BitAnd((S.R9 * 256), 0xFFFFFFFF)
        -- 0x000416f8 ADD
        S.R14 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x000416fc ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00041700 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R9, 24), 0xFFFFFFFF)
        -- 0x00041704 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00041708 SH
        do local a = S.R8 + (82)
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
        -- 0x0004170c SH
        do local a = S.R8 + (86)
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
        -- 0x00041710 SB
        do local a = S.R8 + (84)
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
        -- 0x00041714 SB
        do local a = S.R8 + (85)
          local v = S.R9; local m = a % 4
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
        -- 0x00041718 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004171c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00041720 SH
        do local a = S.R8 + (80)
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
        -- 0x00041724 JAL
        S.R1 = 0x41728
        S.pc = 0x3fae0
        return
end
EsoDoom.AotBlockInsnCounts[0x416e0] = 18

EsoDoom.AotBlocks[0x41728] = function(S)
        -- 0x00041728 LW
        S.R16 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004172c LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x00041730 LW
        S.R13 = S.mem[(S.R8 + (8))] or 0
        -- 0x00041734 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x00041738 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004173c SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R16, 24), 0xFFFFFFFF)
        -- 0x00041740 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R16, 16), 0xFFFFFFFF)
        -- 0x00041744 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R16, 8), 0xFFFFFFFF)
        -- 0x00041748 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R12, 24), 0xFFFFFFFF)
        -- 0x0004174c SB
        do local a = S.R8 + (27)
          local v = S.R16; local m = a % 4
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
        -- 0x00041750 SB
        do local a = S.R8 + (24)
          local v = S.R29; local m = a % 4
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
        -- 0x00041754 SB
        do local a = S.R8 + (25)
          local v = S.R28; local m = a % 4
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
        -- 0x00041758 SB
        do local a = S.R8 + (26)
          local v = S.R6; local m = a % 4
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
        -- 0x0004175c SB
        do local a = S.R8 + (31)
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
        -- 0x00041760 SB
        do local a = S.R8 + (28)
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
        -- 0x00041764 SB
        do local a = S.R8 + (35)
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
        -- 0x00041768 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x0004176c SRLI
        S.R5 = BitAnd(EsoDoom.BitRShift(S.R12, 8), 0xFFFFFFFF)
        -- 0x00041770 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R13, 24), 0xFFFFFFFF)
        -- 0x00041774 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00041778 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R13, 8), 0xFFFFFFFF)
        -- 0x0004177c SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00041780 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R14, 24), 0xFFFFFFFF)
        -- 0x00041784 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00041788 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 8), 0xFFFFFFFF)
        -- 0x0004178c SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R15, 24), 0xFFFFFFFF)
        -- 0x00041790 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00041794 SB
        do local a = S.R8 + (41)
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
        -- 0x00041798 SB
        do local a = S.R8 + (29)
          local v = S.R7; local m = a % 4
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
        -- 0x0004179c SB
        do local a = S.R8 + (30)
          local v = S.R5; local m = a % 4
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
        -- 0x000417a0 SB
        do local a = S.R8 + (32)
          local v = S.R31; local m = a % 4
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
        -- 0x000417a4 SB
        do local a = S.R8 + (33)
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
        -- 0x000417a8 SB
        do local a = S.R8 + (34)
          local v = S.R29; local m = a % 4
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
        -- 0x000417ac SB
        do local a = S.R8 + (39)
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
        -- 0x000417b0 SB
        do local a = S.R8 + (36)
          local v = S.R28; local m = a % 4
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
        -- 0x000417b4 SB
        do local a = S.R8 + (37)
          local v = S.R6; local m = a % 4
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
        -- 0x000417b8 SB
        do local a = S.R8 + (38)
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
        -- 0x000417bc SB
        do local a = S.R8 + (43)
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
        -- 0x000417c0 SB
        do local a = S.R8 + (40)
          local v = S.R16; local m = a % 4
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
        -- 0x000417c4 SB
        do local a = S.R8 + (42)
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
        -- 0x000417c8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000417cc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000417d0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000417d4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000417d8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000417dc ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000417e0 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000417e4 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000417e8 ADDI
        S.R12 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x000417ec ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000417f0 JAL
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x41728] = 51

EsoDoom.AotBlocks[0x417f4] = function(S)
        -- 0x000417f4 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000417f8 ADDI
        S.R14 = BitAnd((S.R0 + (-128)), 0xFFFFFFFF)
        -- 0x000417fc SB
        do local a = S.R15 + (24)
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
        -- 0x00041800 ADDI
        S.R15 = BitAnd((S.R0 + (56)), 0xFFFFFFFF)
        -- 0x00041804 ADDI
        S.R19 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x00041808 BEQ
        if S.R12 == S.R15 then S.pc = 0x416e0 else S.pc = 0x4180c end
        return
end
EsoDoom.AotBlockInsnCounts[0x417f4] = 6

EsoDoom.AotBlocks[0x4180c] = function(S)
        -- 0x0004180c ADDI
        S.R15 = BitAnd((S.R0 + (56)), 0xFFFFFFFF)
        -- 0x00041810 ADDI
        S.R10 = BitAnd((S.R12 + (24)), 0xFFFFFFFF)
        -- 0x00041814 ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x00041818 SUB
        S.R12 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0004181c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00041820 JAL
        S.R1 = 0x41824
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4180c] = 6

EsoDoom.AotBlocks[0x41824] = function(S)
        -- 0x00041824 ADDI
        S.R15 = BitAnd((S.R0 + (56)), 0xFFFFFFFF)
        -- 0x00041828 SW
        S.mem[(S.R8 + (88))] = S.R15
        -- 0x0004182c JAL
        S.pc = 0x416e0
        return
end
EsoDoom.AotBlockInsnCounts[0x41824] = 3

EsoDoom.AotBlocks[0x41830] = function(S)
        -- 0x00041830 ADDI
        S.R19 = BitAnd((S.R11 + (24)), 0xFFFFFFFF)
        -- 0x00041834 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00041838 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004183c JAL
        S.R1 = 0x41840
        S.pc = 0x3fae0
        return
end
EsoDoom.AotBlockInsnCounts[0x41830] = 4

EsoDoom.AotBlocks[0x41840] = function(S)
        -- 0x00041840 LW
        S.R9 = S.mem[(S.R8 + (20))] or 0
        -- 0x00041844 ADDI
        S.R15 = BitAnd((S.R0 + (-128)), 0xFFFFFFFF)
        -- 0x00041848 SB
        do local a = S.R8 + (24)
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
        -- 0x0004184c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00041850 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R9, 26), 0xFFFFFFFF)
        -- 0x00041854 SLLI
        S.R18 = BitAnd((S.R9 * 64), 0xFFFFFFFF)
        -- 0x00041858 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0004185c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R18, 29), 0xFFFFFFFF)
        -- 0x00041860 SW
        S.mem[(S.R8 + (20))] = S.R9
        -- 0x00041864 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x00041868 SLLI
        S.R9 = BitAnd((S.R9 * 512), 0xFFFFFFFF)
        -- 0x0004186c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00041870 JAL
        S.pc = 0x4180c
        return
end
EsoDoom.AotBlockInsnCounts[0x41840] = 13

EsoDoom.AotBlocks[0x41874] = function(S)
        -- 0x00041874 ADDI
        S.R15 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x00041878 ADDI
        S.R19 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0004187c BNE
        if S.R12 ~= S.R15 then S.pc = 0x416d0 else S.pc = 0x41880 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41874] = 3

EsoDoom.AotBlocks[0x41880] = function(S)
        -- 0x00041880 JAL
        S.pc = 0x416ac
        return
end
EsoDoom.AotBlockInsnCounts[0x41880] = 1

EsoDoom.AotBlocks[0x41884] = function(S)
        -- 0x00041884 SLLI
        S.R13 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x00041888 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 24), 0xFFFFFFFF)
        -- 0x0004188c SLLI
        S.R13 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x00041890 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00041894 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00041898 SH
        do local a = S.R2 + (30)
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
        -- 0x0004189c LW
        S.R14 = S.mem[(S.R10 + (88))] or 0
        -- 0x000418a0 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R11, 24), 0xFFFFFFFF)
        -- 0x000418a4 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000418a8 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000418ac SB
        do local a = S.R2 + (28)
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
        -- 0x000418b0 SB
        do local a = S.R2 + (29)
          local v = S.R16; local m = a % 4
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
        -- 0x000418b4 ADDI
        S.R13 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x000418b8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000418bc BEQ
        if S.R14 == S.R13 then S.pc = 0x41938 else S.pc = 0x418c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41884] = 15

EsoDoom.AotBlocks[0x418c0] = function(S)
        -- 0x000418c0 BEQ
        if S.R14 == S.R0 then S.pc = 0x41954 else S.pc = 0x418c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x418c0] = 1

EsoDoom.AotBlocks[0x418c4] = function(S)
        -- 0x000418c4 ADDI
        S.R6 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x000418c8 BLT
        do local a = S.R6; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4198c else S.pc = 0x418cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x418c4] = 2

EsoDoom.AotBlocks[0x418cc] = function(S)
        -- 0x000418cc ADD
        S.R6 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000418d0 SB
        do local a = S.R6 + (24)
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
        -- 0x000418d4 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000418d8 BEQ
        if S.R12 == S.R13 then S.pc = 0x419e8 else S.pc = 0x418dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x418cc] = 4

EsoDoom.AotBlocks[0x418dc] = function(S)
        -- 0x000418dc ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000418e0 SB
        do local a = S.R12 + (24)
          local v = S.R16; local m = a % 4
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
        -- 0x000418e4 ADDI
        S.R12 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x000418e8 BEQ
        if S.R12 == S.R13 then S.pc = 0x41998 else S.pc = 0x418ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x418dc] = 4

EsoDoom.AotBlocks[0x418ec] = function(S)
        -- 0x000418ec ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000418f0 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R11, 8), 0xFFFFFFFF)
        -- 0x000418f4 SB
        do local a = S.R12 + (24)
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
        -- 0x000418f8 ADDI
        S.R12 = BitAnd((S.R14 + (3)), 0xFFFFFFFF)
        -- 0x000418fc BEQ
        if S.R12 == S.R13 then S.pc = 0x41a18 else S.pc = 0x41900 end
        return
end
EsoDoom.AotBlockInsnCounts[0x418ec] = 5

EsoDoom.AotBlocks[0x41900] = function(S)
        -- 0x00041900 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00041904 SW
        S.mem[(S.R10 + (88))] = S.R14
        -- 0x00041908 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0004190c SB
        do local a = S.R12 + (24)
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
        -- 0x00041910 BNE
        if S.R14 ~= S.R13 then S.pc = 0x4198c else S.pc = 0x41914 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41900] = 5

EsoDoom.AotBlocks[0x41914] = function(S)
        -- 0x00041914 ADDI
        S.R11 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x00041918 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004191c JAL
        S.R1 = 0x41920
        S.pc = 0x3fae0
        return
end
EsoDoom.AotBlockInsnCounts[0x41914] = 3

EsoDoom.AotBlocks[0x41920] = function(S)
        -- 0x00041920 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041924 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x00041928 SW
        S.mem[(S.R15 + (88))] = S.R0
        -- 0x0004192c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00041930 SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x00041934 JAL
        S.pc = 0x4198c
        return
end
EsoDoom.AotBlockInsnCounts[0x41920] = 6

EsoDoom.AotBlocks[0x41938] = function(S)
        -- 0x00041938 ADDI
        S.R11 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x0004193c SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00041940 JAL
        S.R1 = 0x41944
        S.pc = 0x3fae0
        return
end
EsoDoom.AotBlockInsnCounts[0x41938] = 3

EsoDoom.AotBlocks[0x41944] = function(S)
        -- 0x00041944 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041948 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x0004194c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00041950 SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x00041954 LHU
        do local a = S.R2 + (28); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R12 = h end
        -- 0x00041958 ADDI
        S.R13 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x0004195c ADDI
        S.R14 = BitAnd((S.R2 + (30)), 0xFFFFFFFF)
        -- 0x00041960 SH
        do local a = S.R15 + (24)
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
        -- 0x00041964 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00041968 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004196c ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00041970 SW
        S.mem[(S.R15 + (88))] = S.R14
        -- 0x00041974 SB
        do local a = S.R15 + (26)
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
        -- 0x00041978 BEQ
        if S.R12 == S.R14 then S.pc = 0x4198c else S.pc = 0x4197c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41944] = 14

EsoDoom.AotBlocks[0x41954] = function(S)
        -- 0x00041954 LHU
        do local a = S.R2 + (28); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R12 = h end
        -- 0x00041958 ADDI
        S.R13 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x0004195c ADDI
        S.R14 = BitAnd((S.R2 + (30)), 0xFFFFFFFF)
        -- 0x00041960 SH
        do local a = S.R15 + (24)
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
        -- 0x00041964 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00041968 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004196c ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00041970 SW
        S.mem[(S.R15 + (88))] = S.R14
        -- 0x00041974 SB
        do local a = S.R15 + (26)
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
        -- 0x00041978 BEQ
        if S.R12 == S.R14 then S.pc = 0x4198c else S.pc = 0x4197c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41954] = 10

EsoDoom.AotBlocks[0x41968] = function(S)
        -- 0x00041968 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004196c ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00041970 SW
        S.mem[(S.R15 + (88))] = S.R14
        -- 0x00041974 SB
        do local a = S.R15 + (26)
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
        -- 0x00041978 BEQ
        if S.R12 == S.R14 then S.pc = 0x4198c else S.pc = 0x4197c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41968] = 5

EsoDoom.AotBlocks[0x4197c] = function(S)
        -- 0x0004197c LBU
        do local a = S.R13 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041980 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00041984 SW
        S.mem[(S.R15 + (88))] = S.R13
        -- 0x00041988 SB
        do local a = S.R15 + (27)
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
        -- 0x0004198c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00041990 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00041994 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4197c] = 7

EsoDoom.AotBlocks[0x4198c] = function(S)
        -- 0x0004198c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00041990 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00041994 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4198c] = 3

EsoDoom.AotBlocks[0x41998] = function(S)
        -- 0x00041998 ADDI
        S.R11 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x0004199c SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000419a0 JAL
        S.R1 = 0x419a4
        S.pc = 0x3fae0
        return
end
EsoDoom.AotBlockInsnCounts[0x41998] = 3

EsoDoom.AotBlocks[0x419a4] = function(S)
        -- 0x000419a4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000419a8 LBU
        do local a = S.R2 + (30); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000419ac ADDI
        S.R13 = BitAnd((S.R2 + (30)), 0xFFFFFFFF)
        -- 0x000419b0 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x000419b4 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000419b8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000419bc SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x000419c0 ADDI
        S.R14 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x000419c4 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000419c8 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000419cc SB
        do local a = S.R15 + (24)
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
        -- 0x000419d0 SB
        do local a = S.R15 + (25)
          local v = S.R10; local m = a % 4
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
        -- 0x000419d4 SW
        S.mem[(S.R15 + (88))] = S.R14
        -- 0x000419d8 BEQ
        if S.R12 == S.R14 then S.pc = 0x4198c else S.pc = 0x419dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x419a4] = 14

EsoDoom.AotBlocks[0x419c4] = function(S)
        -- 0x000419c4 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000419c8 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000419cc SB
        do local a = S.R15 + (24)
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
        -- 0x000419d0 SB
        do local a = S.R15 + (25)
          local v = S.R10; local m = a % 4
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
        -- 0x000419d4 SW
        S.mem[(S.R15 + (88))] = S.R14
        -- 0x000419d8 BEQ
        if S.R12 == S.R14 then S.pc = 0x4198c else S.pc = 0x419dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x419c4] = 6

EsoDoom.AotBlocks[0x419dc] = function(S)
        -- 0x000419dc ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000419e0 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000419e4 JAL
        S.pc = 0x41968
        return
end
EsoDoom.AotBlockInsnCounts[0x419dc] = 3

EsoDoom.AotBlocks[0x419e8] = function(S)
        -- 0x000419e8 ADDI
        S.R11 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x000419ec SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000419f0 JAL
        S.R1 = 0x419f4
        S.pc = 0x3fae0
        return
end
EsoDoom.AotBlockInsnCounts[0x419e8] = 3

EsoDoom.AotBlocks[0x419f4] = function(S)
        -- 0x000419f4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000419f8 LBU
        do local a = S.R2 + (29); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000419fc ADDI
        S.R13 = BitAnd((S.R2 + (29)), 0xFFFFFFFF)
        -- 0x00041a00 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x00041a04 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00041a08 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00041a0c SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x00041a10 ADDI
        S.R14 = BitAnd((S.R2 + (30)), 0xFFFFFFFF)
        -- 0x00041a14 JAL
        S.pc = 0x419c4
        return
end
EsoDoom.AotBlockInsnCounts[0x419f4] = 9

EsoDoom.AotBlocks[0x41a18] = function(S)
        -- 0x00041a18 ADDI
        S.R11 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x00041a1c SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00041a20 JAL
        S.R1 = 0x41a24
        S.pc = 0x3fae0
        return
end
EsoDoom.AotBlockInsnCounts[0x41a18] = 3

EsoDoom.AotBlocks[0x41a24] = function(S)
        -- 0x00041a24 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041a28 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041a2c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00041a30 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x00041a34 SW
        S.mem[(S.R15 + (88))] = S.R12
        -- 0x00041a38 SB
        do local a = S.R15 + (24)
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
        -- 0x00041a3c ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00041a40 SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x00041a44 JAL
        S.pc = 0x4198c
        return
end
EsoDoom.AotBlockInsnCounts[0x41a24] = 9

EsoDoom.AotBlocks[0x41a48] = function(S)
        -- 0x00041a48 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00041a4c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00041a50 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00041a54 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00041a58 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00041a5c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00041a60 JAL
        S.R1 = 0x41a64
        S.pc = 0x54aac
        return
end
EsoDoom.AotBlockInsnCounts[0x41a48] = 7

EsoDoom.AotBlocks[0x41a64] = function(S)
        -- 0x00041a64 ADDI
        S.R12 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00041a68 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00041a6c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00041a70 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041a74 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00041a78 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00041a7c JAL
        S.pc = 0x41440
        return
end
EsoDoom.AotBlockInsnCounts[0x41a64] = 7

EsoDoom.AotBlocks[0x41a80] = function(S)
        -- 0x00041a80 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00041a84 LUI
        S.R15 = 0x65000
        -- 0x00041a88 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00041a8c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00041a90 ADDI
        S.R10 = BitAnd((S.R15 + (-2032)), 0xFFFFFFFF)
        -- 0x00041a94 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00041a98 JAL
        S.R1 = 0x41a9c
        S.pc = 0x1c1ac
        return
end
EsoDoom.AotBlockInsnCounts[0x41a80] = 7

EsoDoom.AotBlocks[0x41a9c] = function(S)
        -- 0x00041a9c BEQ
        if S.R10 == S.R0 then S.pc = 0x41aac else S.pc = 0x41aa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41a9c] = 1

EsoDoom.AotBlocks[0x41aa0] = function(S)
        -- 0x00041aa0 LW
        S.R10 = S.mem[(S.R3 + (452))] or 0
        -- 0x00041aa4 ADDI
        S.R14 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x00041aa8 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x41abc else S.pc = 0x41aac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41aa0] = 3

EsoDoom.AotBlocks[0x41aac] = function(S)
        -- 0x00041aac LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041ab0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00041ab4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00041ab8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41aac] = 4

EsoDoom.AotBlocks[0x41abc] = function(S)
        -- 0x00041abc ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00041ac0 MUL
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00041ac4 LUI
        S.R14 = 0x4ca000
        -- 0x00041ac8 ADDI
        S.R14 = BitAnd((S.R14 + (-1108)), 0xFFFFFFFF)
        -- 0x00041acc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00041ad0 ADD
        S.R10 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00041ad4 JAL
        S.R1 = 0x41ad8
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x41abc] = 7

EsoDoom.AotBlocks[0x41ad8] = function(S)
        -- 0x00041ad8 LW
        S.R14 = S.mem[(S.R3 + (452))] or 0
        -- 0x00041adc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041ae0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00041ae4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00041ae8 SW
        S.mem[(S.R3 + (452))] = S.R14
        -- 0x00041aec ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00041af0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41ad8] = 7

EsoDoom.AotBlocks[0x41af4] = function(S)
        -- 0x00041af4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41af4] = 1

EsoDoom.AotBlocks[0x41af8] = function(S)
        -- 0x00041af8 LUI
        S.R10 = 0x6a000
        -- 0x00041afc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00041b00 ADDI
        S.R10 = BitAnd((S.R10 + (-300)), 0xFFFFFFFF)
        -- 0x00041b04 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00041b08 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00041b0c JAL
        S.R1 = 0x41b10
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x41af8] = 6

EsoDoom.AotBlocks[0x41b08] = function(S)
        -- 0x00041b08 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00041b0c JAL
        S.R1 = 0x41b10
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x41b08] = 2

EsoDoom.AotBlocks[0x41b10] = function(S)
        -- 0x00041b10 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041b14 SW
        S.mem[(S.R3 + (456))] = S.R10
        -- 0x00041b18 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00041b1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41b10] = 4

EsoDoom.AotBlocks[0x41b20] = function(S)
        -- 0x00041b20 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x00041b24 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x00041b28 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00041b2c SW
        S.mem[(S.R10 + (24))] = S.R13
        -- 0x00041b30 SW
        S.mem[(S.R10 + (16))] = S.R14
        -- 0x00041b34 SW
        S.mem[(S.R10 + (20))] = S.R15
        -- 0x00041b38 SW
        S.mem[(S.R10 + (8))] = S.R16
        -- 0x00041b3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41b20] = 8

EsoDoom.AotBlocks[0x41b40] = function(S)
        -- 0x00041b40 LW
        S.R15 = S.mem[(S.R10 + (24))] or 0
        -- 0x00041b44 LW
        S.R14 = S.mem[(S.R10 + (16))] or 0
        -- 0x00041b48 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00041b4c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041b50 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00041b54 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00041b58 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00041b5c SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00041b60 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00041b64 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00041b68 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R18 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041b6c LW
        S.R20 = S.mem[(S.R14 + (0))] or 0
        -- 0x00041b70 LBU
        do local a = S.R15 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041b74 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041b78 LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041b7c SLLI
        S.R18 = BitAnd((S.R18 * 256), 0xFFFFFFFF)
        -- 0x00041b80 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00041b84 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R13), 0xFFFFFFFF)
        -- 0x00041b88 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00041b8c SLLI
        S.R18 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x00041b90 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00041b94 SW
        S.mem[(S.R10 + (12))] = S.R20
        -- 0x00041b98 LW
        S.R21 = S.mem[(S.R10 + (8))] or 0
        -- 0x00041b9c ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00041ba0 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x00041ba4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00041ba8 BLT
        do local a = S.R20; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x41c80 else S.pc = 0x41bac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41b40] = 27

EsoDoom.AotBlocks[0x41bac] = function(S)
        -- 0x00041bac MUL
        do local a = S.R21; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00041bb0 LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x00041bb4 LW
        S.R16 = S.mem[(S.R22 + (4))] or 0
        -- 0x00041bb8 ADDI
        S.R12 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x00041bbc ADDI
        S.R9 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00041bc0 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00041bc4 BGE
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x41cb0 else S.pc = 0x41bc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41bac] = 7

EsoDoom.AotBlocks[0x41bc8] = function(S)
        -- 0x00041bc8 LW
        S.R12 = S.mem[(S.R3 + (544))] or 0
        -- 0x00041bcc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00041bd0 ADDI
        S.R11 = BitAnd((S.R16 + (-168)), 0xFFFFFFFF)
        -- 0x00041bd4 JAL
        S.R1 = 0x41bd8
        S.pc = 0x43a08
        return
end
EsoDoom.AotBlockInsnCounts[0x41bc8] = 4

EsoDoom.AotBlocks[0x41bd8] = function(S)
        -- 0x00041bd8 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00041bdc BEQ
        if S.R9 == S.R15 then S.pc = 0x41c60 else S.pc = 0x41be0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41bd8] = 2

EsoDoom.AotBlocks[0x41be0] = function(S)
        -- 0x00041be0 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00041be4 LW
        S.R23 = S.mem[(S.R22 + (0))] or 0
        -- 0x00041be8 BEQ
        if S.R9 == S.R0 then S.pc = 0x41cdc else S.pc = 0x41bec end
        return
end
EsoDoom.AotBlockInsnCounts[0x41be0] = 3

EsoDoom.AotBlocks[0x41bec] = function(S)
        -- 0x00041bec SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00041bf0 LUI
        S.R19 = 0x66666000
        -- 0x00041bf4 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00041bf8 ADDI
        S.R19 = BitAnd((S.R19 + (1639)), 0xFFFFFFFF)
        -- 0x00041bfc JAL
        S.pc = 0x41c48
        return
end
EsoDoom.AotBlockInsnCounts[0x41bec] = 5

EsoDoom.AotBlocks[0x41c00] = function(S)
        -- 0x00041c00 MULH
        do local a = S.R9; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R8 = math.floor(p / 0x100000000) end
        -- 0x00041c04 LW
        S.R14 = S.mem[(S.R22 + (24))] or 0
        -- 0x00041c08 LW
        S.R11 = S.mem[(S.R22 + (4))] or 0
        -- 0x00041c0c SUB
        S.R23 = BitAnd((S.R23 - S.R18), 0xFFFFFFFF)
        -- 0x00041c10 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00041c14 ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x00041c18 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00041c1c SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00041c20 SLLI
        S.R15 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00041c24 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x00041c28 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00041c2c SUB
        S.R15 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x00041c30 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00041c34 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041c38 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041c3c ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00041c40 JAL
        S.R1 = 0x41c44
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x41c00] = 17

EsoDoom.AotBlocks[0x41c44] = function(S)
        -- 0x00041c44 BEQ
        if S.R8 == S.R0 then S.pc = 0x41c50 else S.pc = 0x41c48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41c44] = 1

EsoDoom.AotBlocks[0x41c48] = function(S)
        -- 0x00041c48 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x00041c4c BNE
        if S.R21 ~= S.R0 then S.pc = 0x41c00 else S.pc = 0x41c50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41c48] = 2

EsoDoom.AotBlocks[0x41c50] = function(S)
        -- 0x00041c50 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00041c54 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00041c58 BLT
        do local a = S.R20; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x41cf4 else S.pc = 0x41c5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41c50] = 3

EsoDoom.AotBlocks[0x41c5c] = function(S)
        -- 0x00041c5c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00041c60 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00041c64 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00041c68 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00041c6c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00041c70 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00041c74 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00041c78 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00041c7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41c5c] = 9

EsoDoom.AotBlocks[0x41c60] = function(S)
        -- 0x00041c60 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00041c64 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00041c68 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00041c6c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00041c70 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00041c74 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00041c78 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00041c7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41c60] = 8

EsoDoom.AotBlocks[0x41c80] = function(S)
        -- 0x00041c80 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00041c84 BEQ
        if S.R21 == S.R15 then S.pc = 0x41d3c else S.pc = 0x41c88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41c80] = 2

EsoDoom.AotBlocks[0x41c88] = function(S)
        -- 0x00041c88 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00041c8c BEQ
        if S.R21 == S.R15 then S.pc = 0x41d24 else S.pc = 0x41c90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41c88] = 2

EsoDoom.AotBlocks[0x41c90] = function(S)
        -- 0x00041c90 ADDI
        S.R9 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00041c94 SUB
        S.R9 = BitAnd((S.R0 - S.R9), 0xFFFFFFFF)
        -- 0x00041c98 MUL
        do local a = S.R21; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00041c9c LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x00041ca0 LW
        S.R16 = S.mem[(S.R22 + (4))] or 0
        -- 0x00041ca4 ADDI
        S.R12 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x00041ca8 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00041cac BLT
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x41bc8 else S.pc = 0x41cb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41c90] = 8

EsoDoom.AotBlocks[0x41c94] = function(S)
        -- 0x00041c94 SUB
        S.R9 = BitAnd((S.R0 - S.R9), 0xFFFFFFFF)
        -- 0x00041c98 MUL
        do local a = S.R21; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00041c9c LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x00041ca0 LW
        S.R16 = S.mem[(S.R22 + (4))] or 0
        -- 0x00041ca4 ADDI
        S.R12 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x00041ca8 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00041cac BLT
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x41bc8 else S.pc = 0x41cb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41c94] = 7

EsoDoom.AotBlocks[0x41c98] = function(S)
        -- 0x00041c98 MUL
        do local a = S.R21; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00041c9c LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x00041ca0 LW
        S.R16 = S.mem[(S.R22 + (4))] or 0
        -- 0x00041ca4 ADDI
        S.R12 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x00041ca8 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00041cac BLT
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x41bc8 else S.pc = 0x41cb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41c98] = 6

EsoDoom.AotBlocks[0x41cb0] = function(S)
        -- 0x00041cb0 LUI
        S.R10 = 0x6a000
        -- 0x00041cb4 ADDI
        S.R10 = BitAnd((S.R10 + (-288)), 0xFFFFFFFF)
        -- 0x00041cb8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00041cbc SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00041cc0 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00041cc4 JAL
        S.R1 = 0x41cc8
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x41cb0] = 6

EsoDoom.AotBlocks[0x41cc8] = function(S)
        -- 0x00041cc8 LW
        S.R16 = S.mem[(S.R22 + (4))] or 0
        -- 0x00041ccc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041cd0 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00041cd4 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00041cd8 JAL
        S.pc = 0x41bc8
        return
end
EsoDoom.AotBlockInsnCounts[0x41cc8] = 5

EsoDoom.AotBlocks[0x41cdc] = function(S)
        -- 0x00041cdc LW
        S.R15 = S.mem[(S.R22 + (24))] or 0
        -- 0x00041ce0 LW
        S.R11 = S.mem[(S.R22 + (4))] or 0
        -- 0x00041ce4 SUB
        S.R10 = BitAnd((S.R23 - S.R18), 0xFFFFFFFF)
        -- 0x00041ce8 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041cec JAL
        S.R1 = 0x41cf0
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x41cdc] = 5

EsoDoom.AotBlocks[0x41cf0] = function(S)
        -- 0x00041cf0 BGE
        do local a = S.R20; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x41c5c else S.pc = 0x41cf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41cf0] = 1

EsoDoom.AotBlocks[0x41cf4] = function(S)
        -- 0x00041cf4 LW
        S.R11 = S.mem[(S.R22 + (4))] or 0
        -- 0x00041cf8 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00041cfc LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00041d00 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00041d04 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00041d08 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00041d0c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00041d10 LW
        S.R12 = S.mem[(S.R3 + (456))] or 0
        -- 0x00041d14 ADDI
        S.R10 = BitAnd((S.R23 + (-8)), 0xFFFFFFFF)
        -- 0x00041d18 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00041d1c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00041d20 JAL
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x41cf4] = 12

EsoDoom.AotBlocks[0x41d24] = function(S)
        -- 0x00041d24 ADDI
        S.R15 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00041d28 ADDI
        S.R9 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00041d2c BGE
        do local a = S.R20; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x41c94 else S.pc = 0x41d30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41d24] = 3

EsoDoom.AotBlocks[0x41d30] = function(S)
        -- 0x00041d30 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00041d34 SUB
        S.R9 = BitAnd((S.R0 - S.R9), 0xFFFFFFFF)
        -- 0x00041d38 JAL
        S.pc = 0x41c98
        return
end
EsoDoom.AotBlockInsnCounts[0x41d30] = 3

EsoDoom.AotBlocks[0x41d3c] = function(S)
        -- 0x00041d3c ADDI
        S.R15 = BitAnd((S.R0 + (-9)), 0xFFFFFFFF)
        -- 0x00041d40 ADDI
        S.R9 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00041d44 BLT
        do local a = S.R20; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x41d30 else S.pc = 0x41d48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41d3c] = 3

EsoDoom.AotBlocks[0x41d48] = function(S)
        -- 0x00041d48 SUB
        S.R9 = BitAnd((S.R0 - S.R9), 0xFFFFFFFF)
        -- 0x00041d4c JAL
        S.pc = 0x41c98
        return
end
EsoDoom.AotBlockInsnCounts[0x41d48] = 2

EsoDoom.AotBlocks[0x41d50] = function(S)
        -- 0x00041d50 LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x00041d54 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041d58 BNE
        if S.R15 ~= S.R0 then S.pc = 0x41d60 else S.pc = 0x41d5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41d50] = 3

EsoDoom.AotBlocks[0x41d5c] = function(S)
        -- 0x00041d5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41d5c] = 1

EsoDoom.AotBlocks[0x41d60] = function(S)
        -- 0x00041d60 JAL
        S.pc = 0x41b40
        return
end
EsoDoom.AotBlockInsnCounts[0x41d60] = 1

EsoDoom.AotBlocks[0x41d64] = function(S)
        -- 0x00041d64 ADDI
        S.R17 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00041d68 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x00041d6c SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x00041d70 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00041d74 SW
        S.mem[(S.R10 + (24))] = S.R13
        -- 0x00041d78 SW
        S.mem[(S.R10 + (16))] = S.R14
        -- 0x00041d7c SW
        S.mem[(S.R10 + (20))] = S.R15
        -- 0x00041d80 SW
        S.mem[(S.R10 + (32))] = S.R16
        -- 0x00041d84 SW
        S.mem[(S.R10 + (8))] = S.R17
        -- 0x00041d88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41d64] = 10

EsoDoom.AotBlocks[0x41d8c] = function(S)
        -- 0x00041d8c LW
        S.R13 = S.mem[(S.R10 + (20))] or 0
        -- 0x00041d90 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00041d94 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00041d98 BNE
        if S.R11 ~= S.R0 then S.pc = 0x41da4 else S.pc = 0x41d9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41d8c] = 4

EsoDoom.AotBlocks[0x41d9c] = function(S)
        -- 0x00041d9c BNE
        if S.R13 ~= S.R0 then S.pc = 0x41df0 else S.pc = 0x41da0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41d9c] = 1

EsoDoom.AotBlocks[0x41da0] = function(S)
        -- 0x00041da0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41da0] = 1

EsoDoom.AotBlocks[0x41da4] = function(S)
        -- 0x00041da4 BEQ
        if S.R13 == S.R0 then S.pc = 0x41da0 else S.pc = 0x41da8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41da4] = 1

EsoDoom.AotBlocks[0x41da8] = function(S)
        -- 0x00041da8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00041dac LW
        S.R12 = S.mem[(S.R10 + (32))] or 0
        -- 0x00041db0 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00041db4 LW
        S.R11 = S.mem[(S.R10 + (4))] or 0
        -- 0x00041db8 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x00041dbc SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00041dc0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00041dc4 JAL
        S.R1 = 0x41dc8
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x41da8] = 8

EsoDoom.AotBlocks[0x41dc8] = function(S)
        -- 0x00041dc8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00041dcc LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041dd0 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x00041dd4 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00041dd8 BEQ
        if S.R13 == S.R0 then S.pc = 0x41df4 else S.pc = 0x41ddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x41dc8] = 5

EsoDoom.AotBlocks[0x41ddc] = function(S)
        -- 0x00041ddc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00041de0 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00041de4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00041de8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00041dec JAL
        S.pc = 0x41b40
        return
end
EsoDoom.AotBlockInsnCounts[0x41ddc] = 5

EsoDoom.AotBlocks[0x41df0] = function(S)
        -- 0x00041df0 JAL
        S.pc = 0x41b40
        return
end
EsoDoom.AotBlockInsnCounts[0x41df0] = 1

EsoDoom.AotBlocks[0x41df4] = function(S)
        -- 0x00041df4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00041df8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00041dfc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41df4] = 3

EsoDoom.AotBlocks[0x41e00] = function(S)
        -- 0x00041e00 ADDI
        S.R16 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00041e04 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x00041e08 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00041e0c SW
        S.mem[(S.R10 + (20))] = S.R13
        -- 0x00041e10 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x00041e14 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00041e18 SW
        S.mem[(S.R10 + (8))] = S.R16
        -- 0x00041e1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41e00] = 8

EsoDoom.AotBlocks[0x41e20] = function(S)
        -- 0x00041e20 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x00041e24 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041e28 BEQ
        if S.R15 == S.R0 then S.pc = 0x41f3c else S.pc = 0x41e2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41e20] = 3

EsoDoom.AotBlocks[0x41e2c] = function(S)
        -- 0x00041e2c LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x00041e30 LW
        S.R14 = S.mem[(S.R10 + (8))] or 0
        -- 0x00041e34 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041e38 BEQ
        if S.R14 == S.R15 then S.pc = 0x41f38 else S.pc = 0x41e3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41e2c] = 4

EsoDoom.AotBlocks[0x41e3c] = function(S)
        -- 0x00041e3c ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00041e40 BEQ
        if S.R15 == S.R13 then S.pc = 0x41f3c else S.pc = 0x41e44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41e3c] = 2

EsoDoom.AotBlocks[0x41e44] = function(S)
        -- 0x00041e44 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00041e48 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00041e4c ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00041e50 BEQ
        if S.R14 == S.R13 then S.pc = 0x41efc else S.pc = 0x41e54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41e44] = 4

EsoDoom.AotBlocks[0x41e54] = function(S)
        -- 0x00041e54 LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x00041e58 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00041e5c LW
        S.R16 = S.mem[(S.R10 + (4))] or 0
        -- 0x00041e60 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00041e64 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041e68 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00041e6c ADDI
        S.R6 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x00041e70 LBU
        do local a = S.R14 + (7); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041e74 LBU
        do local a = S.R14 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041e78 LBU
        do local a = S.R14 + (5); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041e7c LBU
        do local a = S.R14 + (4); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041e80 SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x00041e84 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00041e88 LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041e8c LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041e90 SLLI
        S.R11 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x00041e94 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R29 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041e98 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R28), 0xFFFFFFFF)
        -- 0x00041e9c LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041ea0 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00041ea4 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00041ea8 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00041eac SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00041eb0 SLLI
        S.R11 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x00041eb4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00041eb8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00041ebc SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00041ec0 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00041ec4 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00041ec8 SUB
        S.R16 = BitAnd((S.R16 - S.R10), 0xFFFFFFFF)
        -- 0x00041ecc SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00041ed0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00041ed4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00041ed8 BGE
        do local a = S.R6; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x41f40 else S.pc = 0x41edc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41e54] = 34

EsoDoom.AotBlocks[0x41edc] = function(S)
        -- 0x00041edc LW
        S.R12 = S.mem[(S.R3 + (544))] or 0
        -- 0x00041ee0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00041ee4 ADDI
        S.R11 = BitAnd((S.R16 + (-168)), 0xFFFFFFFF)
        -- 0x00041ee8 SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00041eec JAL
        S.R1 = 0x41ef0
        S.pc = 0x43a08
        return
end
EsoDoom.AotBlockInsnCounts[0x41edc] = 5

EsoDoom.AotBlocks[0x41ef0] = function(S)
        -- 0x00041ef0 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041ef4 LW
        S.R15 = S.mem[(S.R17 + (12))] or 0
        -- 0x00041ef8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041efc LW
        S.R14 = S.mem[(S.R17 + (20))] or 0
        -- 0x00041f00 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00041f04 LW
        S.R11 = S.mem[(S.R17 + (4))] or 0
        -- 0x00041f08 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041f0c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041f10 LW
        S.R10 = S.mem[(S.R17 + (0))] or 0
        -- 0x00041f14 SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00041f18 JAL
        S.R1 = 0x41f1c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x41ef0] = 11

EsoDoom.AotBlocks[0x41efc] = function(S)
        -- 0x00041efc LW
        S.R14 = S.mem[(S.R17 + (20))] or 0
        -- 0x00041f00 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00041f04 LW
        S.R11 = S.mem[(S.R17 + (4))] or 0
        -- 0x00041f08 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041f0c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041f10 LW
        S.R10 = S.mem[(S.R17 + (0))] or 0
        -- 0x00041f14 SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00041f18 JAL
        S.R1 = 0x41f1c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x41efc] = 8

EsoDoom.AotBlocks[0x41f1c] = function(S)
        -- 0x00041f1c LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041f20 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00041f24 LW
        S.R15 = S.mem[(S.R17 + (12))] or 0
        -- 0x00041f28 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041f2c SW
        S.mem[(S.R17 + (8))] = S.R15
        -- 0x00041f30 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00041f34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41f1c] = 7

EsoDoom.AotBlocks[0x41f38] = function(S)
        -- 0x00041f38 BNE
        if S.R11 ~= S.R0 then S.pc = 0x41e3c else S.pc = 0x41f3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41f38] = 1

EsoDoom.AotBlocks[0x41f3c] = function(S)
        -- 0x00041f3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41f3c] = 1

EsoDoom.AotBlocks[0x41f40] = function(S)
        -- 0x00041f40 LUI
        S.R10 = 0x6a000
        -- 0x00041f44 ADDI
        S.R10 = BitAnd((S.R10 + (-260)), 0xFFFFFFFF)
        -- 0x00041f48 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00041f4c SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x00041f50 SW
        S.mem[(S.R2 + (20))] = S.R13
        -- 0x00041f54 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x00041f58 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00041f5c JAL
        S.R1 = 0x41f60
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x41f40] = 8

EsoDoom.AotBlocks[0x41f60] = function(S)
        -- 0x00041f60 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00041f64 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x00041f68 LW
        S.R13 = S.mem[(S.R2 + (20))] or 0
        -- 0x00041f6c LW
        S.R16 = S.mem[(S.R2 + (16))] or 0
        -- 0x00041f70 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041f74 JAL
        S.pc = 0x41edc
        return
end
EsoDoom.AotBlockInsnCounts[0x41f60] = 6

EsoDoom.AotBlocks[0x41f78] = function(S)
        -- 0x00041f78 SW
        S.mem[(S.R10 + (8))] = S.R0
        -- 0x00041f7c SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x00041f80 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00041f84 SW
        S.mem[(S.R10 + (20))] = S.R13
        -- 0x00041f88 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x00041f8c SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00041f90 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41f78] = 7

EsoDoom.AotBlocks[0x41f94] = function(S)
        -- 0x00041f94 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x00041f98 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041f9c BEQ
        if S.R15 == S.R0 then S.pc = 0x4206c else S.pc = 0x41fa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41f94] = 3

EsoDoom.AotBlocks[0x41fa0] = function(S)
        -- 0x00041fa0 LW
        S.R14 = S.mem[(S.R10 + (12))] or 0
        -- 0x00041fa4 LW
        S.R15 = S.mem[(S.R10 + (8))] or 0
        -- 0x00041fa8 LW
        S.R6 = S.mem[(S.R14 + (0))] or 0
        -- 0x00041fac BEQ
        if S.R15 == S.R6 then S.pc = 0x42068 else S.pc = 0x41fb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41fa0] = 4

EsoDoom.AotBlocks[0x41fb0] = function(S)
        -- 0x00041fb0 LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x00041fb4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00041fb8 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00041fbc LBU
        do local a = S.R15 + (7); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041fc0 LBU
        do local a = S.R15 + (6); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041fc4 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041fc8 SLLI
        S.R12 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00041fcc OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R14), 0xFFFFFFFF)
        -- 0x00041fd0 LBU
        do local a = S.R15 + (5); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041fd4 LBU
        do local a = S.R15 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041fd8 LBU
        do local a = S.R15 + (4); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041fdc LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R29 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041fe0 LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041fe4 LW
        S.R16 = S.mem[(S.R10 + (4))] or 0
        -- 0x00041fe8 SLLI
        S.R12 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x00041fec SLLI
        S.R15 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x00041ff0 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00041ff4 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00041ff8 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00041ffc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00042000 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00042004 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00042008 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004200c SUB
        S.R16 = BitAnd((S.R16 - S.R12), 0xFFFFFFFF)
        -- 0x00042010 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00042014 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00042018 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0004201c ADDI
        S.R10 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x00042020 LW
        S.R12 = S.mem[(S.R17 + (0))] or 0
        -- 0x00042024 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00042028 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0004202c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00042030 BGE
        do local a = S.R10; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x420a4 else S.pc = 0x42034 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41fb0] = 33

EsoDoom.AotBlocks[0x42000] = function(S)
        -- 0x00042000 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00042004 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00042008 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004200c SUB
        S.R16 = BitAnd((S.R16 - S.R12), 0xFFFFFFFF)
        -- 0x00042010 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00042014 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00042018 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0004201c ADDI
        S.R10 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x00042020 LW
        S.R12 = S.mem[(S.R17 + (0))] or 0
        -- 0x00042024 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00042028 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0004202c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00042030 BGE
        do local a = S.R10; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x420a4 else S.pc = 0x42034 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42000] = 13

EsoDoom.AotBlocks[0x42034] = function(S)
        -- 0x00042034 BEQ
        if S.R6 == S.R0 then S.pc = 0x42070 else S.pc = 0x42038 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42034] = 1

EsoDoom.AotBlocks[0x42038] = function(S)
        -- 0x00042038 LW
        S.R12 = S.mem[(S.R17 + (20))] or 0
        -- 0x0004203c LW
        S.R11 = S.mem[(S.R17 + (4))] or 0
        -- 0x00042040 LW
        S.R10 = S.mem[(S.R17 + (0))] or 0
        -- 0x00042044 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00042048 JAL
        S.R1 = 0x4204c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x42038] = 5

EsoDoom.AotBlocks[0x4204c] = function(S)
        -- 0x0004204c LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00042050 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00042054 LW
        S.R15 = S.mem[(S.R17 + (12))] or 0
        -- 0x00042058 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004205c SW
        S.mem[(S.R17 + (8))] = S.R15
        -- 0x00042060 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00042064 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4204c] = 7

EsoDoom.AotBlocks[0x42068] = function(S)
        -- 0x00042068 BNE
        if S.R11 ~= S.R0 then S.pc = 0x41fb0 else S.pc = 0x4206c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42068] = 1

EsoDoom.AotBlocks[0x4206c] = function(S)
        -- 0x0004206c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4206c] = 1

EsoDoom.AotBlocks[0x42070] = function(S)
        -- 0x00042070 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00042074 LW
        S.R12 = S.mem[(S.R3 + (544))] or 0
        -- 0x00042078 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004207c ADDI
        S.R11 = BitAnd((S.R16 + (-168)), 0xFFFFFFFF)
        -- 0x00042080 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00042084 JAL
        S.R1 = 0x42088
        S.pc = 0x43a08
        return
end
EsoDoom.AotBlockInsnCounts[0x42070] = 6

EsoDoom.AotBlocks[0x42088] = function(S)
        -- 0x00042088 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004208c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00042090 LW
        S.R15 = S.mem[(S.R17 + (12))] or 0
        -- 0x00042094 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00042098 SW
        S.mem[(S.R17 + (8))] = S.R15
        -- 0x0004209c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000420a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42088] = 7

EsoDoom.AotBlocks[0x420a4] = function(S)
        -- 0x000420a4 LUI
        S.R10 = 0x6a000
        -- 0x000420a8 ADDI
        S.R10 = BitAnd((S.R10 + (-228)), 0xFFFFFFFF)
        -- 0x000420ac SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000420b0 SW
        S.mem[(S.R2 + (24))] = S.R16
        -- 0x000420b4 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x000420b8 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x000420bc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000420c0 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x000420c4 JAL
        S.R1 = 0x420c8
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x420a4] = 9

EsoDoom.AotBlocks[0x420c8] = function(S)
        -- 0x000420c8 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000420cc LW
        S.R16 = S.mem[(S.R2 + (24))] or 0
        -- 0x000420d0 LW
        S.R14 = S.mem[(S.R2 + (20))] or 0
        -- 0x000420d4 LW
        S.R11 = S.mem[(S.R17 + (12))] or 0
        -- 0x000420d8 LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x000420dc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000420e0 LW
        S.R6 = S.mem[(S.R11 + (0))] or 0
        -- 0x000420e4 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x000420e8 JAL
        S.pc = 0x42034
        return
end
EsoDoom.AotBlockInsnCounts[0x420c8] = 9

EsoDoom.AotBlocks[0x420ec] = function(S)
        -- 0x000420ec ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x000420f0 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x000420f4 LUI
        S.R19 = 0x4cc000
        -- 0x000420f8 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x000420fc SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00042100 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00042104 ADDI
        S.R19 = BitAnd((S.R19 + (-1860)), 0xFFFFFFFF)
        -- 0x00042108 LUI
        S.R9 = 0x4cc000
        -- 0x0004210c LUI
        S.R21 = 0x6a000
        -- 0x00042110 LUI
        S.R20 = 0x6a000
        -- 0x00042114 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00042118 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0004211c SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00042120 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00042124 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00042128 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0004212c SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00042130 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00042134 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00042138 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004213c ADDI
        S.R9 = BitAnd((S.R9 + (-1820)), 0xFFFFFFFF)
        -- 0x00042140 ADDI
        S.R21 = BitAnd((S.R21 + (-200)), 0xFFFFFFFF)
        -- 0x00042144 ADDI
        S.R20 = BitAnd((S.R20 + (-188)), 0xFFFFFFFF)
        -- 0x00042148 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004214c ADDI
        S.R22 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00042150 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00042154 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00042158 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004215c ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042160 JAL
        S.R1 = 0x42164
        S.pc = 0x533a8
        return
end
EsoDoom.AotBlockInsnCounts[0x420ec] = 30

EsoDoom.AotBlocks[0x42150] = function(S)
        -- 0x00042150 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00042154 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00042158 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004215c ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042160 JAL
        S.R1 = 0x42164
        S.pc = 0x533a8
        return
end
EsoDoom.AotBlockInsnCounts[0x42150] = 5

EsoDoom.AotBlocks[0x42164] = function(S)
        -- 0x00042164 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042168 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004216c JAL
        S.R1 = 0x42170
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x42164] = 3

EsoDoom.AotBlocks[0x42170] = function(S)
        -- 0x00042170 SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x00042174 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00042178 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004217c ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042180 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042184 JAL
        S.R1 = 0x42188
        S.pc = 0x533a8
        return
end
EsoDoom.AotBlockInsnCounts[0x42170] = 6

EsoDoom.AotBlocks[0x42188] = function(S)
        -- 0x00042188 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004218c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042190 JAL
        S.R1 = 0x42194
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x42188] = 3

EsoDoom.AotBlocks[0x42194] = function(S)
        -- 0x00042194 SW
        S.mem[(S.R18 + (0))] = S.R10
        -- 0x00042198 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0004219c ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x000421a0 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x000421a4 BNE
        if S.R8 ~= S.R22 then S.pc = 0x42150 else S.pc = 0x421a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42194] = 5

EsoDoom.AotBlocks[0x421a8] = function(S)
        -- 0x000421a8 LUI
        S.R10 = 0x6a000
        -- 0x000421ac ADDI
        S.R10 = BitAnd((S.R10 + (-176)), 0xFFFFFFFF)
        -- 0x000421b0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000421b4 JAL
        S.R1 = 0x421b8
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x421a8] = 4

EsoDoom.AotBlocks[0x421b8] = function(S)
        -- 0x000421b8 LUI
        S.R9 = 0x4cc000
        -- 0x000421bc LUI
        S.R18 = 0x6a000
        -- 0x000421c0 SW
        S.mem[(S.R3 + (496))] = S.R10
        -- 0x000421c4 ADDI
        S.R9 = BitAnd((S.R9 + (-1884)), 0xFFFFFFFF)
        -- 0x000421c8 ADDI
        S.R18 = BitAnd((S.R18 + (-164)), 0xFFFFFFFF)
        -- 0x000421cc ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000421d0 ADDI
        S.R20 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000421d4 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000421d8 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000421dc ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000421e0 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000421e4 JAL
        S.R1 = 0x421e8
        S.pc = 0x533a8
        return
end
EsoDoom.AotBlockInsnCounts[0x421b8] = 12

EsoDoom.AotBlocks[0x421d4] = function(S)
        -- 0x000421d4 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000421d8 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000421dc ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000421e0 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000421e4 JAL
        S.R1 = 0x421e8
        S.pc = 0x533a8
        return
end
EsoDoom.AotBlockInsnCounts[0x421d4] = 5

EsoDoom.AotBlocks[0x421e8] = function(S)
        -- 0x000421e8 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000421ec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000421f0 JAL
        S.R1 = 0x421f4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x421e8] = 3

EsoDoom.AotBlocks[0x421f4] = function(S)
        -- 0x000421f4 SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x000421f8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000421fc ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x00042200 BNE
        if S.R8 ~= S.R20 then S.pc = 0x421d4 else S.pc = 0x42204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x421f4] = 4

EsoDoom.AotBlocks[0x42204] = function(S)
        -- 0x00042204 LUI
        S.R10 = 0x6a000
        -- 0x00042208 ADDI
        S.R10 = BitAnd((S.R10 + (-152)), 0xFFFFFFFF)
        -- 0x0004220c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042210 JAL
        S.R1 = 0x42214
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x42204] = 4

EsoDoom.AotBlocks[0x42214] = function(S)
        -- 0x00042214 LUI
        S.R8 = 0x4cb000
        -- 0x00042218 LUI
        S.R18 = 0x6a000
        -- 0x0004221c SW
        S.mem[(S.R3 + (488))] = S.R10
        -- 0x00042220 ADDI
        S.R8 = BitAnd((S.R8 + (1996)), 0xFFFFFFFF)
        -- 0x00042224 ADDI
        S.R18 = BitAnd((S.R18 + (-144)), 0xFFFFFFFF)
        -- 0x00042228 ADDI
        S.R9 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004222c ADDI
        S.R20 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00042230 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00042234 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00042238 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004223c ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042240 JAL
        S.R1 = 0x42244
        S.pc = 0x533a8
        return
end
EsoDoom.AotBlockInsnCounts[0x42214] = 12

EsoDoom.AotBlocks[0x42230] = function(S)
        -- 0x00042230 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00042234 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00042238 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004223c ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042240 JAL
        S.R1 = 0x42244
        S.pc = 0x533a8
        return
end
EsoDoom.AotBlockInsnCounts[0x42230] = 5

EsoDoom.AotBlocks[0x42244] = function(S)
        -- 0x00042244 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042248 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004224c JAL
        S.R1 = 0x42250
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x42244] = 3

EsoDoom.AotBlocks[0x42250] = function(S)
        -- 0x00042250 LW
        S.R15 = S.mem[(S.R19 + (8))] or 0
        -- 0x00042254 SW
        S.mem[(S.R8 + (0))] = S.R10
        -- 0x00042258 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0004225c SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x00042260 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x00042264 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00042268 BNE
        if S.R9 ~= S.R20 then S.pc = 0x42230 else S.pc = 0x4226c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42250] = 7

EsoDoom.AotBlocks[0x4226c] = function(S)
        -- 0x0004226c LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00042270 LUI
        S.R12 = 0x6a000
        -- 0x00042274 ADDI
        S.R12 = BitAnd((S.R12 + (-132)), 0xFFFFFFFF)
        -- 0x00042278 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004227c ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042280 JAL
        S.R1 = 0x42284
        S.pc = 0x533a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4226c] = 6

EsoDoom.AotBlocks[0x42284] = function(S)
        -- 0x00042284 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042288 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004228c JAL
        S.R1 = 0x42290
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x42284] = 3

EsoDoom.AotBlocks[0x42290] = function(S)
        -- 0x00042290 LUI
        S.R15 = 0x6a000
        -- 0x00042294 SW
        S.mem[(S.R3 + (492))] = S.R10
        -- 0x00042298 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004229c ADDI
        S.R10 = BitAnd((S.R15 + (-124)), 0xFFFFFFFF)
        -- 0x000422a0 JAL
        S.R1 = 0x422a4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x42290] = 5

EsoDoom.AotBlocks[0x422a4] = function(S)
        -- 0x000422a4 LUI
        S.R25 = 0x4cb000
        -- 0x000422a8 ADDI
        S.R25 = BitAnd((S.R25 + (2044)), 0xFFFFFFFF)
        -- 0x000422ac LUI
        S.R20 = 0x6a000
        -- 0x000422b0 LUI
        S.R24 = 0x6a000
        -- 0x000422b4 LUI
        S.R23 = 0x6a000
        -- 0x000422b8 LUI
        S.R22 = 0x6a000
        -- 0x000422bc SW
        S.mem[(S.R3 + (500))] = S.R10
        -- 0x000422c0 ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000422c4 ADDI
        S.R20 = BitAnd((S.R20 + (-116)), 0xFFFFFFFF)
        -- 0x000422c8 ADDI
        S.R24 = BitAnd((S.R24 + (-104)), 0xFFFFFFFF)
        -- 0x000422cc ADDI
        S.R23 = BitAnd((S.R23 + (-92)), 0xFFFFFFFF)
        -- 0x000422d0 ADDI
        S.R22 = BitAnd((S.R22 + (-80)), 0xFFFFFFFF)
        -- 0x000422d4 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000422d8 LUI
        S.R27 = 0x6a000
        -- 0x000422dc LUI
        S.R26 = 0x6a000
        -- 0x000422e0 ADDI
        S.R21 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000422e4 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000422e8 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000422ec ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000422f0 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000422f4 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000422f8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000422fc ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042300 JAL
        S.R1 = 0x42304
        S.pc = 0x533a8
        return
end
EsoDoom.AotBlockInsnCounts[0x422a4] = 24

EsoDoom.AotBlocks[0x422e4] = function(S)
        -- 0x000422e4 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000422e8 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000422ec ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000422f0 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000422f4 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000422f8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000422fc ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042300 JAL
        S.R1 = 0x42304
        S.pc = 0x533a8
        return
end
EsoDoom.AotBlockInsnCounts[0x422e4] = 8

EsoDoom.AotBlocks[0x422ec] = function(S)
        -- 0x000422ec ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000422f0 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000422f4 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000422f8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000422fc ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042300 JAL
        S.R1 = 0x42304
        S.pc = 0x533a8
        return
end
EsoDoom.AotBlockInsnCounts[0x422ec] = 6

EsoDoom.AotBlocks[0x42304] = function(S)
        -- 0x00042304 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042308 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004230c JAL
        S.R1 = 0x42310
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x42304] = 3

EsoDoom.AotBlocks[0x42310] = function(S)
        -- 0x00042310 SW
        S.mem[(S.R18 + (0))] = S.R10
        -- 0x00042314 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00042318 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x0004231c BNE
        if S.R8 ~= S.R21 then S.pc = 0x422ec else S.pc = 0x42320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42310] = 4

EsoDoom.AotBlocks[0x42320] = function(S)
        -- 0x00042320 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00042324 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00042328 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004232c ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042330 JAL
        S.R1 = 0x42334
        S.pc = 0x533a8
        return
end
EsoDoom.AotBlockInsnCounts[0x42320] = 5

EsoDoom.AotBlocks[0x42334] = function(S)
        -- 0x00042334 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042338 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004233c JAL
        S.R1 = 0x42340
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x42334] = 3

EsoDoom.AotBlocks[0x42340] = function(S)
        -- 0x00042340 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00042344 SW
        S.mem[(S.R19 + (12))] = S.R10
        -- 0x00042348 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004234c ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042350 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042354 JAL
        S.R1 = 0x42358
        S.pc = 0x533a8
        return
end
EsoDoom.AotBlockInsnCounts[0x42340] = 6

EsoDoom.AotBlocks[0x42358] = function(S)
        -- 0x00042358 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004235c ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042360 JAL
        S.R1 = 0x42364
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x42358] = 3

EsoDoom.AotBlocks[0x42364] = function(S)
        -- 0x00042364 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00042368 SW
        S.mem[(S.R19 + (16))] = S.R10
        -- 0x0004236c ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00042370 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042374 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042378 JAL
        S.R1 = 0x4237c
        S.pc = 0x533a8
        return
end
EsoDoom.AotBlockInsnCounts[0x42364] = 6

EsoDoom.AotBlocks[0x4237c] = function(S)
        -- 0x0004237c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042380 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042384 JAL
        S.R1 = 0x42388
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x4237c] = 3

EsoDoom.AotBlocks[0x42388] = function(S)
        -- 0x00042388 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004238c SW
        S.mem[(S.R19 + (20))] = S.R10
        -- 0x00042390 ADDI
        S.R12 = BitAnd((S.R27 + (-68)), 0xFFFFFFFF)
        -- 0x00042394 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042398 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004239c JAL
        S.R1 = 0x423a0
        S.pc = 0x533a8
        return
end
EsoDoom.AotBlockInsnCounts[0x42388] = 6

EsoDoom.AotBlocks[0x423a0] = function(S)
        -- 0x000423a0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000423a4 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000423a8 JAL
        S.R1 = 0x423ac
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x423a0] = 3

EsoDoom.AotBlocks[0x423ac] = function(S)
        -- 0x000423ac SW
        S.mem[(S.R19 + (24))] = S.R10
        -- 0x000423b0 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000423b4 ADDI
        S.R12 = BitAnd((S.R26 + (-56)), 0xFFFFFFFF)
        -- 0x000423b8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000423bc ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000423c0 JAL
        S.R1 = 0x423c4
        S.pc = 0x533a8
        return
end
EsoDoom.AotBlockInsnCounts[0x423ac] = 6

EsoDoom.AotBlocks[0x423c4] = function(S)
        -- 0x000423c4 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000423c8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000423cc JAL
        S.R1 = 0x423d0
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x423c4] = 3

EsoDoom.AotBlocks[0x423d0] = function(S)
        -- 0x000423d0 SW
        S.mem[(S.R19 + (28))] = S.R10
        -- 0x000423d4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000423d8 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000423dc ADDI
        S.R19 = BitAnd((S.R19 + (32)), 0xFFFFFFFF)
        -- 0x000423e0 BNE
        if S.R9 ~= S.R15 then S.pc = 0x422e4 else S.pc = 0x423e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x423d0] = 5

EsoDoom.AotBlocks[0x423e4] = function(S)
        -- 0x000423e4 LUI
        S.R10 = 0x6a000
        -- 0x000423e8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000423ec ADDI
        S.R10 = BitAnd((S.R10 + (-44)), 0xFFFFFFFF)
        -- 0x000423f0 JAL
        S.R1 = 0x423f4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x423e4] = 4

EsoDoom.AotBlocks[0x423f4] = function(S)
        -- 0x000423f4 SW
        S.mem[(S.R25 + (160))] = S.R10
        -- 0x000423f8 LUI
        S.R10 = 0x6a000
        -- 0x000423fc ADDI
        S.R10 = BitAnd((S.R10 + (-36)), 0xFFFFFFFF)
        -- 0x00042400 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042404 JAL
        S.R1 = 0x42408
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x423f4] = 5

EsoDoom.AotBlocks[0x42408] = function(S)
        -- 0x00042408 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004240c LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00042410 SW
        S.mem[(S.R25 + (164))] = S.R10
        -- 0x00042414 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00042418 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004241c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00042420 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00042424 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00042428 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004242c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00042430 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00042434 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00042438 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004243c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00042440 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00042444 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42408] = 16

EsoDoom.AotBlocks[0x42448] = function(S)
        -- 0x00042448 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0004244c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042450 BEQ
        if S.R15 == S.R14 then S.pc = 0x424a8 else S.pc = 0x42454 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42448] = 3

EsoDoom.AotBlocks[0x42454] = function(S)
        -- 0x00042454 LW
        S.R13 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00042458 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004245c BNE
        if S.R15 ~= S.R0 then S.pc = 0x424b8 else S.pc = 0x42460 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42454] = 3

EsoDoom.AotBlocks[0x42460] = function(S)
        -- 0x00042460 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00042464 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00042468 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0004246c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00042470 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00042474 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00042478 BNE
        if S.R13 ~= S.R15 then S.pc = 0x424c0 else S.pc = 0x4247c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42460] = 7

EsoDoom.AotBlocks[0x4247c] = function(S)
        -- 0x0004247c LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042480 LUI
        S.R15 = 0x490000
        -- 0x00042484 ADDI
        S.R10 = BitAnd((S.R15 + (1352)), 0xFFFFFFFF)
        -- 0x00042488 JAL
        S.R1 = 0x4248c
        S.pc = 0x1c340
        return
end
EsoDoom.AotBlockInsnCounts[0x4247c] = 4

EsoDoom.AotBlocks[0x4248c] = function(S)
        -- 0x0004248c LUI
        S.R15 = 0x490000
        -- 0x00042490 BNE
        if S.R10 ~= S.R0 then S.pc = 0x42608 else S.pc = 0x42494 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4248c] = 2

EsoDoom.AotBlocks[0x42494] = function(S)
        -- 0x00042494 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00042498 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004249c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000424a0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000424a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42494] = 5

EsoDoom.AotBlocks[0x424a8] = function(S)
        -- 0x000424a8 LW
        S.R13 = S.mem[(S.R10 + (4))] or 0
        -- 0x000424ac LUI
        S.R14 = 0x616d6000
        -- 0x000424b0 ADDI
        S.R14 = BitAnd((S.R14 + (1280)), 0xFFFFFFFF)
        -- 0x000424b4 BEQ
        if S.R13 == S.R14 then S.pc = 0x42568 else S.pc = 0x424b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x424a8] = 4

EsoDoom.AotBlocks[0x424b8] = function(S)
        -- 0x000424b8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000424bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x424b8] = 2

EsoDoom.AotBlocks[0x424c0] = function(S)
        -- 0x000424c0 LBU
        do local a = S.R10 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000424c4 LUI
        S.R10 = 0x490000
        -- 0x000424c8 ADDI
        S.R10 = BitAnd((S.R10 + (2028)), 0xFFFFFFFF)
        -- 0x000424cc SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000424d0 JAL
        S.R1 = 0x424d4
        S.pc = 0x1c340
        return
end
EsoDoom.AotBlockInsnCounts[0x424c0] = 5

EsoDoom.AotBlocks[0x424d4] = function(S)
        -- 0x000424d4 BEQ
        if S.R10 == S.R0 then S.pc = 0x426b0 else S.pc = 0x424d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x424d4] = 1

EsoDoom.AotBlocks[0x424d8] = function(S)
        -- 0x000424d8 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000424dc LW
        S.R15 = S.mem[(S.R14 + (204))] or 0
        -- 0x000424e0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x2), 0xFFFFFFFF)
        -- 0x000424e4 SW
        S.mem[(S.R14 + (204))] = S.R15
        -- 0x000424e8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x000424ec BNE
        if S.R15 ~= S.R0 then S.pc = 0x42570 else S.pc = 0x424f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x424d8] = 6

EsoDoom.AotBlocks[0x424f0] = function(S)
        -- 0x000424f0 LUI
        S.R15 = 0x6a000
        -- 0x000424f4 ADDI
        S.R15 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000424f8 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x000424fc LUI
        S.R15 = 0x6a000
        -- 0x00042500 LUI
        S.R14 = 0x490000
        -- 0x00042504 ADDI
        S.R9 = BitAnd((S.R15 + (156)), 0xFFFFFFFF)
        -- 0x00042508 ADDI
        S.R14 = BitAnd((S.R14 + (1456)), 0xFFFFFFFF)
        -- 0x0004250c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00042510 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042514 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00042518 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004251c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00042520 JAL
        S.R1 = 0x42524
        S.pc = 0x1c340
        return
end
EsoDoom.AotBlockInsnCounts[0x424f0] = 13

EsoDoom.AotBlocks[0x424fc] = function(S)
        -- 0x000424fc LUI
        S.R15 = 0x6a000
        -- 0x00042500 LUI
        S.R14 = 0x490000
        -- 0x00042504 ADDI
        S.R9 = BitAnd((S.R15 + (156)), 0xFFFFFFFF)
        -- 0x00042508 ADDI
        S.R14 = BitAnd((S.R14 + (1456)), 0xFFFFFFFF)
        -- 0x0004250c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00042510 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042514 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00042518 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004251c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00042520 JAL
        S.R1 = 0x42524
        S.pc = 0x1c340
        return
end
EsoDoom.AotBlockInsnCounts[0x424fc] = 10

EsoDoom.AotBlocks[0x42510] = function(S)
        -- 0x00042510 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042514 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00042518 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004251c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00042520 JAL
        S.R1 = 0x42524
        S.pc = 0x1c340
        return
end
EsoDoom.AotBlockInsnCounts[0x42510] = 5

EsoDoom.AotBlocks[0x42524] = function(S)
        -- 0x00042524 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00042528 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004252c SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00042530 BEQ
        if S.R10 == S.R0 then S.pc = 0x42554 else S.pc = 0x42534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42524] = 4

EsoDoom.AotBlocks[0x42534] = function(S)
        -- 0x00042534 LW
        S.R10 = S.mem[(S.R3 + (540))] or 0
        -- 0x00042538 ADD
        S.R13 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x0004253c LW
        S.R12 = S.mem[(S.R13 + (52))] or 0
        -- 0x00042540 BEQ
        if S.R12 == S.R0 then S.pc = 0x425cc else S.pc = 0x42544 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42534] = 4

EsoDoom.AotBlocks[0x42544] = function(S)
        -- 0x00042544 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042548 BEQ
        if S.R15 == S.R12 then S.pc = 0x425ec else S.pc = 0x4254c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42544] = 2

EsoDoom.AotBlocks[0x4254c] = function(S)
        -- 0x0004254c SW
        S.mem[(S.R13 + (52))] = S.R12
        -- 0x00042550 SW
        S.mem[(S.R10 + (224))] = S.R9
        -- 0x00042554 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00042558 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004255c BEQ
        if S.R15 == S.R13 then S.pc = 0x42598 else S.pc = 0x42560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4254c] = 5

EsoDoom.AotBlocks[0x42550] = function(S)
        -- 0x00042550 SW
        S.mem[(S.R10 + (224))] = S.R9
        -- 0x00042554 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00042558 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004255c BEQ
        if S.R15 == S.R13 then S.pc = 0x42598 else S.pc = 0x42560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42550] = 4

EsoDoom.AotBlocks[0x42554] = function(S)
        -- 0x00042554 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00042558 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004255c BEQ
        if S.R15 == S.R13 then S.pc = 0x42598 else S.pc = 0x42560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42554] = 3

EsoDoom.AotBlocks[0x42560] = function(S)
        -- 0x00042560 ADDI
        S.R14 = BitAnd((S.R14 + (52)), 0xFFFFFFFF)
        -- 0x00042564 JAL
        S.pc = 0x42510
        return
end
EsoDoom.AotBlockInsnCounts[0x42560] = 2

EsoDoom.AotBlocks[0x42568] = function(S)
        -- 0x00042568 SW
        S.mem[(S.R3 + (536))] = S.R15
        -- 0x0004256c JAL
        S.pc = 0x424b8
        return
end
EsoDoom.AotBlockInsnCounts[0x42568] = 2

EsoDoom.AotBlocks[0x42570] = function(S)
        -- 0x00042570 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00042574 BEQ
        if S.R15 == S.R0 then S.pc = 0x42580 else S.pc = 0x42578 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42570] = 2

EsoDoom.AotBlocks[0x42578] = function(S)
        -- 0x00042578 ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x0004257c SW
        S.mem[(S.R15 + (108))] = S.R13
        -- 0x00042580 LUI
        S.R15 = 0x6a000
        -- 0x00042584 ADDI
        S.R15 = BitAnd((S.R15 + (-24)), 0xFFFFFFFF)
        -- 0x00042588 ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x0004258c SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x00042590 SW
        S.mem[(S.R14 + (40))] = S.R13
        -- 0x00042594 JAL
        S.pc = 0x424fc
        return
end
EsoDoom.AotBlockInsnCounts[0x42578] = 8

EsoDoom.AotBlocks[0x42580] = function(S)
        -- 0x00042580 LUI
        S.R15 = 0x6a000
        -- 0x00042584 ADDI
        S.R15 = BitAnd((S.R15 + (-24)), 0xFFFFFFFF)
        -- 0x00042588 ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x0004258c SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x00042590 SW
        S.mem[(S.R14 + (40))] = S.R13
        -- 0x00042594 JAL
        S.pc = 0x424fc
        return
end
EsoDoom.AotBlockInsnCounts[0x42580] = 6

EsoDoom.AotBlocks[0x42598] = function(S)
        -- 0x00042598 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004259c LUI
        S.R10 = 0x490000
        -- 0x000425a0 ADDI
        S.R10 = BitAnd((S.R10 + (1768)), 0xFFFFFFFF)
        -- 0x000425a4 JAL
        S.R1 = 0x425a8
        S.pc = 0x1c340
        return
end
EsoDoom.AotBlockInsnCounts[0x42598] = 4

EsoDoom.AotBlocks[0x425a8] = function(S)
        -- 0x000425a8 BEQ
        if S.R10 == S.R0 then S.pc = 0x4267c else S.pc = 0x425ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x425a8] = 1

EsoDoom.AotBlocks[0x425ac] = function(S)
        -- 0x000425ac LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000425b0 LUI
        S.R15 = 0x6a000
        -- 0x000425b4 ADDI
        S.R15 = BitAnd((S.R15 + (176)), 0xFFFFFFFF)
        -- 0x000425b8 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x000425bc LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x000425c0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000425c4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x42494 else S.pc = 0x425c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x425ac] = 7

EsoDoom.AotBlocks[0x425bc] = function(S)
        -- 0x000425bc LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x000425c0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000425c4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x42494 else S.pc = 0x425c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x425bc] = 3

EsoDoom.AotBlocks[0x425c8] = function(S)
        -- 0x000425c8 JAL
        S.pc = 0x4247c
        return
end
EsoDoom.AotBlockInsnCounts[0x425c8] = 1

EsoDoom.AotBlocks[0x425cc] = function(S)
        -- 0x000425cc ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000425d0 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x000425d4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000425d8 JAL
        S.R1 = 0x425dc
        S.pc = 0x25390
        return
end
EsoDoom.AotBlockInsnCounts[0x425cc] = 4

EsoDoom.AotBlocks[0x425dc] = function(S)
        -- 0x000425dc LW
        S.R10 = S.mem[(S.R3 + (540))] or 0
        -- 0x000425e0 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x000425e4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000425e8 JAL
        S.pc = 0x42550
        return
end
EsoDoom.AotBlockInsnCounts[0x425dc] = 4

EsoDoom.AotBlocks[0x425ec] = function(S)
        -- 0x000425ec LUI
        S.R15 = 0x6a000
        -- 0x000425f0 ADDI
        S.R15 = BitAnd((S.R15 + (156)), 0xFFFFFFFF)
        -- 0x000425f4 SW
        S.mem[(S.R10 + (224))] = S.R15
        -- 0x000425f8 SW
        S.mem[(S.R10 + (56))] = S.R0
        -- 0x000425fc ADDI
        S.R14 = BitAnd((S.R14 + (52)), 0xFFFFFFFF)
        -- 0x00042600 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00042604 JAL
        S.pc = 0x42510
        return
end
EsoDoom.AotBlockInsnCounts[0x425ec] = 7

EsoDoom.AotBlocks[0x42604] = function(S)
        -- 0x00042604 JAL
        S.pc = 0x42510
        return
end
EsoDoom.AotBlockInsnCounts[0x42604] = 1

EsoDoom.AotBlocks[0x42608] = function(S)
        -- 0x00042608 ADDI
        S.R10 = BitAnd((S.R15 + (1352)), 0xFFFFFFFF)
        -- 0x0004260c ADDI
        S.R11 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x00042610 JAL
        S.R1 = 0x42614
        S.pc = 0x1c434
        return
end
EsoDoom.AotBlockInsnCounts[0x42608] = 3

EsoDoom.AotBlocks[0x42614] = function(S)
        -- 0x00042614 LBU
        do local a = S.R2 + (28); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042618 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0004261c ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00042620 LBU
        do local a = S.R2 + (29); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042624 LW
        S.R13 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00042628 ADDI
        S.R11 = BitAnd((S.R14 + (-48)), 0xFFFFFFFF)
        -- 0x0004262c BEQ
        if S.R15 == S.R10 then S.pc = 0x42730 else S.pc = 0x42630 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42614] = 7

EsoDoom.AotBlocks[0x42630] = function(S)
        -- 0x00042630 ADDI
        S.R10 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042634 ADDI
        S.R12 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x00042638 BEQ
        if S.R13 == S.R10 then S.pc = 0x42840 else S.pc = 0x4263c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42630] = 3

EsoDoom.AotBlocks[0x4263c] = function(S)
        -- 0x0004263c ADDI
        S.R13 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00042640 BGEU
        if S.R13 >= S.R14 then S.pc = 0x42494 else S.pc = 0x42644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4263c] = 2

EsoDoom.AotBlocks[0x42644] = function(S)
        -- 0x00042644 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42494 else S.pc = 0x42648 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42644] = 1

EsoDoom.AotBlocks[0x42648] = function(S)
        -- 0x00042648 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0004264c BNE
        if S.R15 ~= S.R14 then S.pc = 0x4285c else S.pc = 0x42650 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42648] = 2

EsoDoom.AotBlocks[0x42650] = function(S)
        -- 0x00042650 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00042654 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x42494 else S.pc = 0x42658 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42650] = 2

EsoDoom.AotBlocks[0x42658] = function(S)
        -- 0x00042658 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004265c BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x42494 else S.pc = 0x42660 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42658] = 2

EsoDoom.AotBlocks[0x42660] = function(S)
        -- 0x00042660 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00042664 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00042668 LUI
        S.R15 = 0x6a000
        -- 0x0004266c ADDI
        S.R15 = BitAnd((S.R15 + (276)), 0xFFFFFFFF)
        -- 0x00042670 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x00042674 JAL
        S.R1 = 0x42678
        S.pc = 0x189b0
        return
end
EsoDoom.AotBlockInsnCounts[0x42660] = 6

EsoDoom.AotBlocks[0x42678] = function(S)
        -- 0x00042678 JAL
        S.pc = 0x42494
        return
end
EsoDoom.AotBlockInsnCounts[0x42678] = 1

EsoDoom.AotBlocks[0x4267c] = function(S)
        -- 0x0004267c LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042680 LUI
        S.R10 = 0x490000
        -- 0x00042684 ADDI
        S.R10 = BitAnd((S.R10 + (1404)), 0xFFFFFFFF)
        -- 0x00042688 JAL
        S.R1 = 0x4268c
        S.pc = 0x1c340
        return
end
EsoDoom.AotBlockInsnCounts[0x4267c] = 4

EsoDoom.AotBlocks[0x4268c] = function(S)
        -- 0x0004268c BEQ
        if S.R10 == S.R0 then S.pc = 0x42758 else S.pc = 0x42690 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4268c] = 1

EsoDoom.AotBlocks[0x42690] = function(S)
        -- 0x00042690 LW
        S.R15 = S.mem[(S.R3 + (540))] or 0
        -- 0x00042694 LUI
        S.R14 = 0x6a000
        -- 0x00042698 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004269c ADDI
        S.R14 = BitAnd((S.R14 + (224)), 0xFFFFFFFF)
        -- 0x000426a0 SW
        S.mem[(S.R15 + (224))] = S.R14
        -- 0x000426a4 SW
        S.mem[(S.R15 + (156))] = S.R13
        -- 0x000426a8 SW
        S.mem[(S.R15 + (52))] = S.R13
        -- 0x000426ac JAL
        S.pc = 0x425bc
        return
end
EsoDoom.AotBlockInsnCounts[0x42690] = 8

EsoDoom.AotBlocks[0x426b0] = function(S)
        -- 0x000426b0 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000426b4 LUI
        S.R10 = 0x490000
        -- 0x000426b8 ADDI
        S.R10 = BitAnd((S.R10 + (1924)), 0xFFFFFFFF)
        -- 0x000426bc JAL
        S.R1 = 0x426c0
        S.pc = 0x1c340
        return
end
EsoDoom.AotBlockInsnCounts[0x426b0] = 4

EsoDoom.AotBlocks[0x426c0] = function(S)
        -- 0x000426c0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000426c4 BEQ
        if S.R10 == S.R0 then S.pc = 0x427c4 else S.pc = 0x426c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x426c0] = 2

EsoDoom.AotBlocks[0x426c8] = function(S)
        -- 0x000426c8 LW
        S.R15 = S.mem[(S.R3 + (540))] or 0
        -- 0x000426cc LUI
        S.R13 = 0x6a000
        -- 0x000426d0 ADDI
        S.R6 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000426d4 LW
        S.R16 = S.mem[(S.R15 + (180))] or 0
        -- 0x000426d8 LW
        S.R10 = S.mem[(S.R15 + (184))] or 0
        -- 0x000426dc LW
        S.R11 = S.mem[(S.R15 + (188))] or 0
        -- 0x000426e0 LW
        S.R12 = S.mem[(S.R15 + (192))] or 0
        -- 0x000426e4 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000426e8 ADDI
        S.R13 = BitAnd((S.R13 + (24)), 0xFFFFFFFF)
        -- 0x000426ec SW
        S.mem[(S.R15 + (128))] = S.R14
        -- 0x000426f0 SW
        S.mem[(S.R15 + (132))] = S.R14
        -- 0x000426f4 SW
        S.mem[(S.R15 + (136))] = S.R14
        -- 0x000426f8 SW
        S.mem[(S.R15 + (140))] = S.R14
        -- 0x000426fc SW
        S.mem[(S.R15 + (144))] = S.R14
        -- 0x00042700 SW
        S.mem[(S.R15 + (148))] = S.R14
        -- 0x00042704 SW
        S.mem[(S.R15 + (152))] = S.R14
        -- 0x00042708 SW
        S.mem[(S.R15 + (156))] = S.R14
        -- 0x0004270c SW
        S.mem[(S.R15 + (160))] = S.R14
        -- 0x00042710 SW
        S.mem[(S.R15 + (44))] = S.R6
        -- 0x00042714 SW
        S.mem[(S.R15 + (48))] = S.R17
        -- 0x00042718 SW
        S.mem[(S.R15 + (164))] = S.R16
        -- 0x0004271c SW
        S.mem[(S.R15 + (168))] = S.R10
        -- 0x00042720 SW
        S.mem[(S.R15 + (172))] = S.R11
        -- 0x00042724 SW
        S.mem[(S.R15 + (176))] = S.R12
        -- 0x00042728 SW
        S.mem[(S.R15 + (224))] = S.R13
        -- 0x0004272c JAL
        S.pc = 0x424fc
        return
end
EsoDoom.AotBlockInsnCounts[0x426c8] = 26

EsoDoom.AotBlocks[0x42710] = function(S)
        -- 0x00042710 SW
        S.mem[(S.R15 + (44))] = S.R6
        -- 0x00042714 SW
        S.mem[(S.R15 + (48))] = S.R17
        -- 0x00042718 SW
        S.mem[(S.R15 + (164))] = S.R16
        -- 0x0004271c SW
        S.mem[(S.R15 + (168))] = S.R10
        -- 0x00042720 SW
        S.mem[(S.R15 + (172))] = S.R11
        -- 0x00042724 SW
        S.mem[(S.R15 + (176))] = S.R12
        -- 0x00042728 SW
        S.mem[(S.R15 + (224))] = S.R13
        -- 0x0004272c JAL
        S.pc = 0x424fc
        return
end
EsoDoom.AotBlockInsnCounts[0x42710] = 8

EsoDoom.AotBlocks[0x42730] = function(S)
        -- 0x00042730 SLLI
        S.R15 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00042734 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00042738 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004273c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00042740 ADDI
        S.R12 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x00042744 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42494 else S.pc = 0x42748 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42730] = 6

EsoDoom.AotBlocks[0x42748] = function(S)
        -- 0x00042748 ADDI
        S.R15 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0004274c BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x42494 else S.pc = 0x42750 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42748] = 2

EsoDoom.AotBlocks[0x42750] = function(S)
        -- 0x00042750 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042754 JAL
        S.pc = 0x42660
        return
end
EsoDoom.AotBlockInsnCounts[0x42750] = 2

EsoDoom.AotBlocks[0x42758] = function(S)
        -- 0x00042758 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004275c LUI
        S.R10 = 0x490000
        -- 0x00042760 ADDI
        S.R10 = BitAnd((S.R10 + (1300)), 0xFFFFFFFF)
        -- 0x00042764 JAL
        S.R1 = 0x42768
        S.pc = 0x1c340
        return
end
EsoDoom.AotBlockInsnCounts[0x42758] = 4

EsoDoom.AotBlocks[0x42768] = function(S)
        -- 0x00042768 BEQ
        if S.R10 == S.R0 then S.pc = 0x425bc else S.pc = 0x4276c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42768] = 1

EsoDoom.AotBlocks[0x4276c] = function(S)
        -- 0x0004276c LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00042770 LUI
        S.R15 = 0x498000
        -- 0x00042774 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00042778 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0004277c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00042780 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00042784 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00042788 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004278c LUI
        S.R16 = 0x4cb000
        -- 0x00042790 LUI
        S.R12 = 0x6a000
        -- 0x00042794 LW
        S.R15 = S.mem[(S.R13 + (16))] or 0
        -- 0x00042798 LW
        S.R14 = S.mem[(S.R13 + (12))] or 0
        -- 0x0004279c LW
        S.R13 = S.mem[(S.R13 + (32))] or 0
        -- 0x000427a0 ADDI
        S.R10 = BitAnd((S.R16 + (1196)), 0xFFFFFFFF)
        -- 0x000427a4 ADDI
        S.R12 = BitAnd((S.R12 + (248)), 0xFFFFFFFF)
        -- 0x000427a8 ADDI
        S.R11 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x000427ac JAL
        S.R1 = 0x427b0
        S.pc = 0x1f584
        return
end
EsoDoom.AotBlockInsnCounts[0x4276c] = 17

EsoDoom.AotBlocks[0x427b0] = function(S)
        -- 0x000427b0 LW
        S.R15 = S.mem[(S.R3 + (540))] or 0
        -- 0x000427b4 LUI
        S.R16 = 0x4cb000
        -- 0x000427b8 ADDI
        S.R16 = BitAnd((S.R16 + (1196)), 0xFFFFFFFF)
        -- 0x000427bc SW
        S.mem[(S.R15 + (224))] = S.R16
        -- 0x000427c0 JAL
        S.pc = 0x425bc
        return
end
EsoDoom.AotBlockInsnCounts[0x427b0] = 5

EsoDoom.AotBlocks[0x427c4] = function(S)
        -- 0x000427c4 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000427c8 LUI
        S.R10 = 0x490000
        -- 0x000427cc ADDI
        S.R10 = BitAnd((S.R10 + (1976)), 0xFFFFFFFF)
        -- 0x000427d0 JAL
        S.R1 = 0x427d4
        S.pc = 0x1c340
        return
end
EsoDoom.AotBlockInsnCounts[0x427c4] = 4

EsoDoom.AotBlocks[0x427d4] = function(S)
        -- 0x000427d4 BEQ
        if S.R10 == S.R0 then S.pc = 0x42878 else S.pc = 0x427d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x427d4] = 1

EsoDoom.AotBlocks[0x427d8] = function(S)
        -- 0x000427d8 LW
        S.R15 = S.mem[(S.R3 + (540))] or 0
        -- 0x000427dc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000427e0 LUI
        S.R13 = 0x6a000
        -- 0x000427e4 LW
        S.R16 = S.mem[(S.R15 + (180))] or 0
        -- 0x000427e8 LW
        S.R10 = S.mem[(S.R15 + (184))] or 0
        -- 0x000427ec LW
        S.R11 = S.mem[(S.R15 + (188))] or 0
        -- 0x000427f0 LW
        S.R12 = S.mem[(S.R15 + (192))] or 0
        -- 0x000427f4 ADDI
        S.R6 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000427f8 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000427fc ADDI
        S.R13 = BitAnd((S.R13 + (48)), 0xFFFFFFFF)
        -- 0x00042800 SW
        S.mem[(S.R15 + (128))] = S.R14
        -- 0x00042804 SW
        S.mem[(S.R15 + (132))] = S.R14
        -- 0x00042808 SW
        S.mem[(S.R15 + (136))] = S.R14
        -- 0x0004280c SW
        S.mem[(S.R15 + (140))] = S.R14
        -- 0x00042810 SW
        S.mem[(S.R15 + (144))] = S.R14
        -- 0x00042814 SW
        S.mem[(S.R15 + (148))] = S.R14
        -- 0x00042818 SW
        S.mem[(S.R15 + (152))] = S.R14
        -- 0x0004281c SW
        S.mem[(S.R15 + (156))] = S.R14
        -- 0x00042820 SW
        S.mem[(S.R15 + (160))] = S.R14
        -- 0x00042824 SW
        S.mem[(S.R15 + (76))] = S.R14
        -- 0x00042828 SW
        S.mem[(S.R15 + (80))] = S.R14
        -- 0x0004282c SW
        S.mem[(S.R15 + (84))] = S.R14
        -- 0x00042830 SW
        S.mem[(S.R15 + (88))] = S.R14
        -- 0x00042834 SW
        S.mem[(S.R15 + (92))] = S.R14
        -- 0x00042838 SW
        S.mem[(S.R15 + (96))] = S.R14
        -- 0x0004283c JAL
        S.pc = 0x42710
        return
end
EsoDoom.AotBlockInsnCounts[0x427d8] = 26

EsoDoom.AotBlocks[0x42840] = function(S)
        -- 0x00042840 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42494 else S.pc = 0x42844 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42840] = 1

EsoDoom.AotBlocks[0x42844] = function(S)
        -- 0x00042844 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00042848 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004284c BEQ
        if S.R15 == S.R14 then S.pc = 0x42658 else S.pc = 0x42850 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42844] = 3

EsoDoom.AotBlocks[0x42850] = function(S)
        -- 0x00042850 BNE
        if S.R15 ~= S.R11 then S.pc = 0x42970 else S.pc = 0x42854 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42850] = 1

EsoDoom.AotBlocks[0x42854] = function(S)
        -- 0x00042854 BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42660 else S.pc = 0x42858 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42854] = 1

EsoDoom.AotBlocks[0x42858] = function(S)
        -- 0x00042858 JAL
        S.pc = 0x42494
        return
end
EsoDoom.AotBlockInsnCounts[0x42858] = 1

EsoDoom.AotBlocks[0x4285c] = function(S)
        -- 0x0004285c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042860 BEQ
        if S.R15 == S.R13 then S.pc = 0x428d8 else S.pc = 0x42864 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4285c] = 2

EsoDoom.AotBlocks[0x42864] = function(S)
        -- 0x00042864 BNE
        if S.R15 ~= S.R0 then S.pc = 0x42660 else S.pc = 0x42868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42864] = 1

EsoDoom.AotBlocks[0x42868] = function(S)
        -- 0x00042868 BNE
        if S.R11 ~= S.R13 then S.pc = 0x42494 else S.pc = 0x4286c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42868] = 1

EsoDoom.AotBlocks[0x4286c] = function(S)
        -- 0x0004286c ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042870 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x42494 else S.pc = 0x42874 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4286c] = 2

EsoDoom.AotBlocks[0x42874] = function(S)
        -- 0x00042874 JAL
        S.pc = 0x42750
        return
end
EsoDoom.AotBlockInsnCounts[0x42874] = 1

EsoDoom.AotBlocks[0x42878] = function(S)
        -- 0x00042878 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004287c LUI
        S.R15 = 0x491000
        -- 0x00042880 ADDI
        S.R10 = BitAnd((S.R15 + (-2016)), 0xFFFFFFFF)
        -- 0x00042884 JAL
        S.R1 = 0x42888
        S.pc = 0x1c340
        return
end
EsoDoom.AotBlockInsnCounts[0x42878] = 4

EsoDoom.AotBlocks[0x42888] = function(S)
        -- 0x00042888 LUI
        S.R15 = 0x491000
        -- 0x0004288c BNE
        if S.R10 ~= S.R0 then S.pc = 0x42908 else S.pc = 0x42890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42888] = 2

EsoDoom.AotBlocks[0x42890] = function(S)
        -- 0x00042890 LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00042894 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffb)
        -- 0x00042898 BEQ
        if S.R15 == S.R0 then S.pc = 0x428e4 else S.pc = 0x4289c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42890] = 3

EsoDoom.AotBlocks[0x4289c] = function(S)
        -- 0x0004289c LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000428a0 LUI
        S.R10 = 0x490000
        -- 0x000428a4 ADDI
        S.R10 = BitAnd((S.R10 + (1820)), 0xFFFFFFFF)
        -- 0x000428a8 JAL
        S.R1 = 0x428ac
        S.pc = 0x1c340
        return
end
EsoDoom.AotBlockInsnCounts[0x4289c] = 4

EsoDoom.AotBlocks[0x428ac] = function(S)
        -- 0x000428ac BEQ
        if S.R10 == S.R0 then S.pc = 0x424fc else S.pc = 0x428b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x428ac] = 1

EsoDoom.AotBlocks[0x428b0] = function(S)
        -- 0x000428b0 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000428b4 LW
        S.R15 = S.mem[(S.R14 + (204))] or 0
        -- 0x000428b8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000428bc SW
        S.mem[(S.R14 + (204))] = S.R15
        -- 0x000428c0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000428c4 BEQ
        if S.R15 == S.R0 then S.pc = 0x42994 else S.pc = 0x428c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x428b0] = 6

EsoDoom.AotBlocks[0x428c8] = function(S)
        -- 0x000428c8 LUI
        S.R15 = 0x6a000
        -- 0x000428cc ADDI
        S.R15 = BitAnd((S.R15 + (112)), 0xFFFFFFFF)
        -- 0x000428d0 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x000428d4 JAL
        S.pc = 0x424fc
        return
end
EsoDoom.AotBlockInsnCounts[0x428c8] = 4

EsoDoom.AotBlocks[0x428d8] = function(S)
        -- 0x000428d8 BLT
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x42494 else S.pc = 0x428dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x428d8] = 1

EsoDoom.AotBlocks[0x428dc] = function(S)
        -- 0x000428dc BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42660 else S.pc = 0x428e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x428dc] = 1

EsoDoom.AotBlocks[0x428e0] = function(S)
        -- 0x000428e0 JAL
        S.pc = 0x42494
        return
end
EsoDoom.AotBlockInsnCounts[0x428e0] = 1

EsoDoom.AotBlocks[0x428e4] = function(S)
        -- 0x000428e4 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000428e8 LUI
        S.R10 = 0x490000
        -- 0x000428ec ADDI
        S.R10 = BitAnd((S.R10 + (1872)), 0xFFFFFFFF)
        -- 0x000428f0 JAL
        S.R1 = 0x428f4
        S.pc = 0x1c340
        return
end
EsoDoom.AotBlockInsnCounts[0x428e4] = 4

EsoDoom.AotBlocks[0x428f4] = function(S)
        -- 0x000428f4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x428b0 else S.pc = 0x428f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x428f4] = 1

EsoDoom.AotBlocks[0x428f8] = function(S)
        -- 0x000428f8 LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x000428fc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffb)
        -- 0x00042900 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4289c else S.pc = 0x42904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x428f8] = 3

EsoDoom.AotBlocks[0x42904] = function(S)
        -- 0x00042904 JAL
        S.pc = 0x424fc
        return
end
EsoDoom.AotBlockInsnCounts[0x42904] = 1

EsoDoom.AotBlocks[0x42908] = function(S)
        -- 0x00042908 LW
        S.R12 = S.mem[(S.R3 + (540))] or 0
        -- 0x0004290c LUI
        S.R13 = 0x6a000
        -- 0x00042910 ADDI
        S.R13 = BitAnd((S.R13 + (72)), 0xFFFFFFFF)
        -- 0x00042914 SW
        S.mem[(S.R12 + (224))] = S.R13
        -- 0x00042918 ADDI
        S.R10 = BitAnd((S.R15 + (-2016)), 0xFFFFFFFF)
        -- 0x0004291c ADDI
        S.R11 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x00042920 JAL
        S.R1 = 0x42924
        S.pc = 0x1c434
        return
end
EsoDoom.AotBlockInsnCounts[0x42908] = 7

EsoDoom.AotBlocks[0x42924] = function(S)
        -- 0x00042924 LW
        S.R11 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00042928 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004292c LBU
        do local a = S.R2 + (28); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042930 LBU
        do local a = S.R2 + (29); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042934 BEQ
        if S.R11 == S.R12 then S.pc = 0x42978 else S.pc = 0x42938 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42924] = 5

EsoDoom.AotBlocks[0x42938] = function(S)
        -- 0x00042938 LW
        S.R11 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0004293c ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00042940 BGEU
        if S.R12 >= S.R11 then S.pc = 0x42978 else S.pc = 0x42944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42938] = 3

EsoDoom.AotBlocks[0x4293c] = function(S)
        -- 0x0004293c ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00042940 BGEU
        if S.R12 >= S.R11 then S.pc = 0x42978 else S.pc = 0x42944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4293c] = 2

EsoDoom.AotBlocks[0x42944] = function(S)
        -- 0x00042944 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042948 ADDI
        S.R15 = BitAnd((S.R15 + (-49)), 0xFFFFFFFF)
        -- 0x0004294c MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00042950 ADDI
        S.R12 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00042954 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00042958 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x424fc else S.pc = 0x4295c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42944] = 6

EsoDoom.AotBlocks[0x4295c] = function(S)
        -- 0x0004295c LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00042960 LUI
        S.R15 = 0x6a000
        -- 0x00042964 ADDI
        S.R15 = BitAnd((S.R15 + (88)), 0xFFFFFFFF)
        -- 0x00042968 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0004296c JAL
        S.pc = 0x424fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4295c] = 5

EsoDoom.AotBlocks[0x42970] = function(S)
        -- 0x00042970 BEQ
        if S.R15 == S.R0 then S.pc = 0x4286c else S.pc = 0x42974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42970] = 1

EsoDoom.AotBlocks[0x42974] = function(S)
        -- 0x00042974 JAL
        S.pc = 0x42660
        return
end
EsoDoom.AotBlockInsnCounts[0x42974] = 1

EsoDoom.AotBlocks[0x42978] = function(S)
        -- 0x00042978 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004297c ADDI
        S.R15 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x00042980 MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00042984 ADDI
        S.R12 = BitAnd((S.R0 + (83)), 0xFFFFFFFF)
        -- 0x00042988 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004298c BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x424fc else S.pc = 0x42990 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42978] = 6

EsoDoom.AotBlocks[0x42990] = function(S)
        -- 0x00042990 JAL
        S.pc = 0x4295c
        return
end
EsoDoom.AotBlockInsnCounts[0x42990] = 1

EsoDoom.AotBlocks[0x42994] = function(S)
        -- 0x00042994 LUI
        S.R15 = 0x6a000
        -- 0x00042998 ADDI
        S.R15 = BitAnd((S.R15 + (132)), 0xFFFFFFFF)
        -- 0x0004299c SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x000429a0 JAL
        S.pc = 0x424fc
        return
end
EsoDoom.AotBlockInsnCounts[0x42994] = 4

EsoDoom.AotBlocks[0x429a4] = function(S)
        -- 0x000429a4 LW
        S.R14 = S.mem[(S.R3 + (460))] or 0
        -- 0x000429a8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000429ac SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000429b0 ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000429b4 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x42a80 else S.pc = 0x429b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x429a4] = 5

EsoDoom.AotBlocks[0x429b8] = function(S)
        -- 0x000429b8 LW
        S.R15 = S.mem[(S.R3 + (540))] or 0
        -- 0x000429bc LW
        S.R12 = S.mem[(S.R15 + (40))] or 0
        -- 0x000429c0 BEQ
        if S.R12 == S.R0 then S.pc = 0x42ba8 else S.pc = 0x429c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x429b8] = 3

EsoDoom.AotBlocks[0x429c4] = function(S)
        -- 0x000429c4 BEQ
        if S.R14 == S.R13 then S.pc = 0x42a80 else S.pc = 0x429c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x429c4] = 1

EsoDoom.AotBlocks[0x429c8] = function(S)
        -- 0x000429c8 LW
        S.R13 = S.mem[(S.R15 + (232))] or 0
        -- 0x000429cc BNE
        if S.R13 ~= S.R0 then S.pc = 0x42bc0 else S.pc = 0x429d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x429c8] = 2

EsoDoom.AotBlocks[0x429d0] = function(S)
        -- 0x000429d0 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000429d4 BEQ
        if S.R14 == S.R13 then S.pc = 0x42a80 else S.pc = 0x429d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x429d0] = 2

EsoDoom.AotBlocks[0x429d8] = function(S)
        -- 0x000429d8 LW
        S.R13 = S.mem[(S.R15 + (228))] or 0
        -- 0x000429dc BNE
        if S.R13 ~= S.R0 then S.pc = 0x42b28 else S.pc = 0x429e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x429d8] = 2

EsoDoom.AotBlocks[0x429e0] = function(S)
        -- 0x000429e0 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000429e4 BEQ
        if S.R14 == S.R13 then S.pc = 0x42a80 else S.pc = 0x429e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x429e0] = 2

EsoDoom.AotBlocks[0x429e8] = function(S)
        -- 0x000429e8 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000429ec BEQ
        if S.R14 == S.R13 then S.pc = 0x42a80 else S.pc = 0x429f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x429e8] = 2

EsoDoom.AotBlocks[0x429f0] = function(S)
        -- 0x000429f0 LW
        S.R13 = S.mem[(S.R15 + (196))] or 0
        -- 0x000429f4 BEQ
        if S.R13 == S.R0 then S.pc = 0x42cd8 else S.pc = 0x429f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x429f0] = 2

EsoDoom.AotBlocks[0x429f8] = function(S)
        -- 0x000429f8 LW
        S.R13 = S.mem[(S.R3 + (-1376))] or 0
        -- 0x000429fc ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00042a00 BEQ
        if S.R13 == S.R17 then S.pc = 0x42d30 else S.pc = 0x42a04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x429f8] = 3

EsoDoom.AotBlocks[0x42a04] = function(S)
        -- 0x00042a04 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00042a08 SW
        S.mem[(S.R3 + (-1376))] = S.R13
        -- 0x00042a0c BNE
        if S.R13 ~= S.R0 then S.pc = 0x42ce0 else S.pc = 0x42a10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42a04] = 3

EsoDoom.AotBlocks[0x42a10] = function(S)
        -- 0x00042a10 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00042a14 SW
        S.mem[(S.R3 + (460))] = S.R15
        -- 0x00042a18 ADDI
        S.R15 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042a1c BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x42e1c else S.pc = 0x42a20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42a10] = 4

EsoDoom.AotBlocks[0x42a20] = function(S)
        -- 0x00042a20 LW
        S.R15 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042a24 BEQ
        if S.R12 == S.R15 then S.pc = 0x42f10 else S.pc = 0x42a28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42a20] = 2

EsoDoom.AotBlocks[0x42a28] = function(S)
        -- 0x00042a28 ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042a2c SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x00042a30 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00042a34 LUI
        S.R15 = 0x288df000
        -- 0x00042a38 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00042a3c ADDI
        S.R15 = BitAnd((S.R15 + (203)), 0xFFFFFFFF)
        -- 0x00042a40 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00042a44 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00042a48 SW
        S.mem[(S.R3 + (-1372))] = S.R12
        -- 0x00042a4c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00042a50 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00042a54 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00042a58 SW
        S.mem[(S.R3 + (464))] = S.R15
        -- 0x00042a5c ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x00042a60 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042a64 SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042a68 SW
        S.mem[(S.R3 + (-1376))] = S.R12
        -- 0x00042a6c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00042a70 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00042a74 SW
        S.mem[(S.R3 + (480))] = S.R12
        -- 0x00042a78 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00042a7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42a28] = 22

EsoDoom.AotBlocks[0x42a5c] = function(S)
        -- 0x00042a5c ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x00042a60 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042a64 SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042a68 SW
        S.mem[(S.R3 + (-1376))] = S.R12
        -- 0x00042a6c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00042a70 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00042a74 SW
        S.mem[(S.R3 + (480))] = S.R12
        -- 0x00042a78 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00042a7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42a5c] = 9

EsoDoom.AotBlocks[0x42a6c] = function(S)
        -- 0x00042a6c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00042a70 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00042a74 SW
        S.mem[(S.R3 + (480))] = S.R12
        -- 0x00042a78 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00042a7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42a6c] = 5

EsoDoom.AotBlocks[0x42a70] = function(S)
        -- 0x00042a70 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00042a74 SW
        S.mem[(S.R3 + (480))] = S.R12
        -- 0x00042a78 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00042a7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42a70] = 4

EsoDoom.AotBlocks[0x42a80] = function(S)
        -- 0x00042a80 LW
        S.R12 = S.mem[(S.R3 + (480))] or 0
        -- 0x00042a84 BNE
        if S.R12 ~= S.R0 then S.pc = 0x42a6c else S.pc = 0x42a88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42a80] = 2

EsoDoom.AotBlocks[0x42a88] = function(S)
        -- 0x00042a88 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00042a8c ADDI
        S.R15 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042a90 LW
        S.R14 = S.mem[(S.R14 + (40))] or 0
        -- 0x00042a94 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x42b18 else S.pc = 0x42a98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42a88] = 4

EsoDoom.AotBlocks[0x42a98] = function(S)
        -- 0x00042a98 LW
        S.R15 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042a9c BEQ
        if S.R14 == S.R15 then S.pc = 0x42d20 else S.pc = 0x42aa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42a98] = 2

EsoDoom.AotBlocks[0x42aa0] = function(S)
        -- 0x00042aa0 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042aa4 SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00042aa8 SLLI
        S.R13 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00042aac LUI
        S.R15 = 0x288df000
        -- 0x00042ab0 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00042ab4 ADDI
        S.R15 = BitAnd((S.R15 + (203)), 0xFFFFFFFF)
        -- 0x00042ab8 MULH
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00042abc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00042ac0 SW
        S.mem[(S.R3 + (-1372))] = S.R14
        -- 0x00042ac4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00042ac8 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00042acc SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00042ad0 SW
        S.mem[(S.R3 + (464))] = S.R15
        -- 0x00042ad4 LW
        S.R13 = S.mem[(S.R3 + (472))] or 0
        -- 0x00042ad8 LUI
        S.R14 = 0x55555000
        -- 0x00042adc ADDI
        S.R14 = BitAnd((S.R14 + (1366)), 0xFFFFFFFF)
        -- 0x00042ae0 MULH
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x00042ae4 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00042ae8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00042aec SW
        S.mem[(S.R3 + (460))] = S.R0
        -- 0x00042af0 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00042af4 SW
        S.mem[(S.R3 + (480))] = S.R12
        -- 0x00042af8 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00042afc SLLI
        S.R10 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00042b00 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00042b04 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00042b08 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00042b0c SW
        S.mem[(S.R3 + (476))] = S.R13
        -- 0x00042b10 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00042b14 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42aa0] = 30

EsoDoom.AotBlocks[0x42ad4] = function(S)
        -- 0x00042ad4 LW
        S.R13 = S.mem[(S.R3 + (472))] or 0
        -- 0x00042ad8 LUI
        S.R14 = 0x55555000
        -- 0x00042adc ADDI
        S.R14 = BitAnd((S.R14 + (1366)), 0xFFFFFFFF)
        -- 0x00042ae0 MULH
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x00042ae4 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00042ae8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00042aec SW
        S.mem[(S.R3 + (460))] = S.R0
        -- 0x00042af0 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00042af4 SW
        S.mem[(S.R3 + (480))] = S.R12
        -- 0x00042af8 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00042afc SLLI
        S.R10 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00042b00 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00042b04 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00042b08 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00042b0c SW
        S.mem[(S.R3 + (476))] = S.R13
        -- 0x00042b10 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00042b14 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ad4] = 17

EsoDoom.AotBlocks[0x42b18] = function(S)
        -- 0x00042b18 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00042b1c LW
        S.R15 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042b20 BNE
        if S.R14 ~= S.R15 then S.pc = 0x42aa0 else S.pc = 0x42b24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b18] = 3

EsoDoom.AotBlocks[0x42b24] = function(S)
        -- 0x00042b24 JAL
        S.pc = 0x42d20
        return
end
EsoDoom.AotBlockInsnCounts[0x42b24] = 1

EsoDoom.AotBlocks[0x42b28] = function(S)
        -- 0x00042b28 LW
        S.R11 = S.mem[(S.R15 + (236))] or 0
        -- 0x00042b2c BEQ
        if S.R11 == S.R0 then S.pc = 0x42d3c else S.pc = 0x42b30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b28] = 2

EsoDoom.AotBlocks[0x42b30] = function(S)
        -- 0x00042b30 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00042b34 BEQ
        if S.R11 == S.R10 then S.pc = 0x42d3c else S.pc = 0x42b38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b30] = 2

EsoDoom.AotBlocks[0x42b38] = function(S)
        -- 0x00042b38 LW
        S.R15 = S.mem[(S.R3 + (-1364))] or 0
        -- 0x00042b3c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00042b40 SW
        S.mem[(S.R3 + (460))] = S.R14
        -- 0x00042b44 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00042b48 ADDI
        S.R14 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00042b4c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42e44 else S.pc = 0x42b50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b38] = 6

EsoDoom.AotBlocks[0x42b50] = function(S)
        -- 0x00042b50 ADDI
        S.R15 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042b54 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x42e24 else S.pc = 0x42b58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b50] = 2

EsoDoom.AotBlocks[0x42b58] = function(S)
        -- 0x00042b58 LW
        S.R15 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042b5c BEQ
        if S.R12 == S.R15 then S.pc = 0x42f08 else S.pc = 0x42b60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b58] = 2

EsoDoom.AotBlocks[0x42b60] = function(S)
        -- 0x00042b60 ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042b64 SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x00042b68 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00042b6c LUI
        S.R15 = 0x288df000
        -- 0x00042b70 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00042b74 ADDI
        S.R15 = BitAnd((S.R15 + (203)), 0xFFFFFFFF)
        -- 0x00042b78 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00042b7c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00042b80 SW
        S.mem[(S.R3 + (-1372))] = S.R12
        -- 0x00042b84 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00042b88 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00042b8c SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00042b90 SW
        S.mem[(S.R3 + (464))] = S.R15
        -- 0x00042b94 ADDI
        S.R15 = BitAnd((S.R15 + (5)), 0xFFFFFFFF)
        -- 0x00042b98 SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042b9c ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042ba0 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00042ba4 JAL
        S.pc = 0x42a70
        return
end
EsoDoom.AotBlockInsnCounts[0x42b60] = 18

EsoDoom.AotBlocks[0x42b94] = function(S)
        -- 0x00042b94 ADDI
        S.R15 = BitAnd((S.R15 + (5)), 0xFFFFFFFF)
        -- 0x00042b98 SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042b9c ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042ba0 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00042ba4 JAL
        S.pc = 0x42a70
        return
end
EsoDoom.AotBlockInsnCounts[0x42b94] = 5

EsoDoom.AotBlocks[0x42b9c] = function(S)
        -- 0x00042b9c ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042ba0 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00042ba4 JAL
        S.pc = 0x42a70
        return
end
EsoDoom.AotBlockInsnCounts[0x42b9c] = 3

EsoDoom.AotBlocks[0x42ba0] = function(S)
        -- 0x00042ba0 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00042ba4 JAL
        S.pc = 0x42a70
        return
end
EsoDoom.AotBlockInsnCounts[0x42ba0] = 2

EsoDoom.AotBlocks[0x42ba8] = function(S)
        -- 0x00042ba8 ADDI
        S.R14 = BitAnd((S.R0 + (41)), 0xFFFFFFFF)
        -- 0x00042bac ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042bb0 SW
        S.mem[(S.R3 + (460))] = S.R13
        -- 0x00042bb4 SW
        S.mem[(S.R3 + (476))] = S.R14
        -- 0x00042bb8 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00042bbc JAL
        S.pc = 0x42a70
        return
end
EsoDoom.AotBlockInsnCounts[0x42ba8] = 6

EsoDoom.AotBlocks[0x42bc0] = function(S)
        -- 0x00042bc0 LUI
        S.R13 = 0x4cb000
        -- 0x00042bc4 ADDI
        S.R13 = BitAnd((S.R13 + (1260)), 0xFFFFFFFF)
        -- 0x00042bc8 LW
        S.R10 = S.mem[(S.R13 + (0))] or 0
        -- 0x00042bcc LW
        S.R11 = S.mem[(S.R15 + (128))] or 0
        -- 0x00042bd0 BEQ
        if S.R11 == S.R10 then S.pc = 0x42d28 else S.pc = 0x42bd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42bc0] = 5

EsoDoom.AotBlocks[0x42bd4] = function(S)
        -- 0x00042bd4 SW
        S.mem[(S.R13 + (0))] = S.R11
        -- 0x00042bd8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042bdc LW
        S.R10 = S.mem[(S.R15 + (132))] or 0
        -- 0x00042be0 LW
        S.R6 = S.mem[(S.R13 + (4))] or 0
        -- 0x00042be4 BEQ
        if S.R10 == S.R6 then S.pc = 0x42bf0 else S.pc = 0x42be8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42bd4] = 5

EsoDoom.AotBlocks[0x42bdc] = function(S)
        -- 0x00042bdc LW
        S.R10 = S.mem[(S.R15 + (132))] or 0
        -- 0x00042be0 LW
        S.R6 = S.mem[(S.R13 + (4))] or 0
        -- 0x00042be4 BEQ
        if S.R10 == S.R6 then S.pc = 0x42bf0 else S.pc = 0x42be8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42bdc] = 3

EsoDoom.AotBlocks[0x42be8] = function(S)
        -- 0x00042be8 SW
        S.mem[(S.R13 + (4))] = S.R10
        -- 0x00042bec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042bf0 LW
        S.R10 = S.mem[(S.R15 + (136))] or 0
        -- 0x00042bf4 LW
        S.R6 = S.mem[(S.R13 + (8))] or 0
        -- 0x00042bf8 BEQ
        if S.R10 == S.R6 then S.pc = 0x42c04 else S.pc = 0x42bfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x42be8] = 5

EsoDoom.AotBlocks[0x42bf0] = function(S)
        -- 0x00042bf0 LW
        S.R10 = S.mem[(S.R15 + (136))] or 0
        -- 0x00042bf4 LW
        S.R6 = S.mem[(S.R13 + (8))] or 0
        -- 0x00042bf8 BEQ
        if S.R10 == S.R6 then S.pc = 0x42c04 else S.pc = 0x42bfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x42bf0] = 3

EsoDoom.AotBlocks[0x42bfc] = function(S)
        -- 0x00042bfc SW
        S.mem[(S.R13 + (8))] = S.R10
        -- 0x00042c00 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042c04 LW
        S.R10 = S.mem[(S.R15 + (140))] or 0
        -- 0x00042c08 LW
        S.R6 = S.mem[(S.R13 + (12))] or 0
        -- 0x00042c0c BEQ
        if S.R10 == S.R6 then S.pc = 0x42c18 else S.pc = 0x42c10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42bfc] = 5

EsoDoom.AotBlocks[0x42c04] = function(S)
        -- 0x00042c04 LW
        S.R10 = S.mem[(S.R15 + (140))] or 0
        -- 0x00042c08 LW
        S.R6 = S.mem[(S.R13 + (12))] or 0
        -- 0x00042c0c BEQ
        if S.R10 == S.R6 then S.pc = 0x42c18 else S.pc = 0x42c10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c04] = 3

EsoDoom.AotBlocks[0x42c10] = function(S)
        -- 0x00042c10 SW
        S.mem[(S.R13 + (12))] = S.R10
        -- 0x00042c14 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042c18 LW
        S.R10 = S.mem[(S.R15 + (144))] or 0
        -- 0x00042c1c LW
        S.R6 = S.mem[(S.R13 + (16))] or 0
        -- 0x00042c20 BEQ
        if S.R10 == S.R6 then S.pc = 0x42c2c else S.pc = 0x42c24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c10] = 5

EsoDoom.AotBlocks[0x42c18] = function(S)
        -- 0x00042c18 LW
        S.R10 = S.mem[(S.R15 + (144))] or 0
        -- 0x00042c1c LW
        S.R6 = S.mem[(S.R13 + (16))] or 0
        -- 0x00042c20 BEQ
        if S.R10 == S.R6 then S.pc = 0x42c2c else S.pc = 0x42c24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c18] = 3

EsoDoom.AotBlocks[0x42c24] = function(S)
        -- 0x00042c24 SW
        S.mem[(S.R13 + (16))] = S.R10
        -- 0x00042c28 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042c2c LW
        S.R10 = S.mem[(S.R15 + (148))] or 0
        -- 0x00042c30 LW
        S.R6 = S.mem[(S.R13 + (20))] or 0
        -- 0x00042c34 BEQ
        if S.R10 == S.R6 then S.pc = 0x42c40 else S.pc = 0x42c38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c24] = 5

EsoDoom.AotBlocks[0x42c2c] = function(S)
        -- 0x00042c2c LW
        S.R10 = S.mem[(S.R15 + (148))] or 0
        -- 0x00042c30 LW
        S.R6 = S.mem[(S.R13 + (20))] or 0
        -- 0x00042c34 BEQ
        if S.R10 == S.R6 then S.pc = 0x42c40 else S.pc = 0x42c38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c2c] = 3

EsoDoom.AotBlocks[0x42c38] = function(S)
        -- 0x00042c38 SW
        S.mem[(S.R13 + (20))] = S.R10
        -- 0x00042c3c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042c40 LW
        S.R10 = S.mem[(S.R15 + (152))] or 0
        -- 0x00042c44 LW
        S.R6 = S.mem[(S.R13 + (24))] or 0
        -- 0x00042c48 BEQ
        if S.R10 == S.R6 then S.pc = 0x42c54 else S.pc = 0x42c4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c38] = 5

EsoDoom.AotBlocks[0x42c40] = function(S)
        -- 0x00042c40 LW
        S.R10 = S.mem[(S.R15 + (152))] or 0
        -- 0x00042c44 LW
        S.R6 = S.mem[(S.R13 + (24))] or 0
        -- 0x00042c48 BEQ
        if S.R10 == S.R6 then S.pc = 0x42c54 else S.pc = 0x42c4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c40] = 3

EsoDoom.AotBlocks[0x42c4c] = function(S)
        -- 0x00042c4c SW
        S.mem[(S.R13 + (24))] = S.R10
        -- 0x00042c50 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042c54 LW
        S.R6 = S.mem[(S.R15 + (156))] or 0
        -- 0x00042c58 LW
        S.R10 = S.mem[(S.R13 + (28))] or 0
        -- 0x00042c5c BEQ
        if S.R6 == S.R10 then S.pc = 0x42e08 else S.pc = 0x42c60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c4c] = 5

EsoDoom.AotBlocks[0x42c54] = function(S)
        -- 0x00042c54 LW
        S.R6 = S.mem[(S.R15 + (156))] or 0
        -- 0x00042c58 LW
        S.R10 = S.mem[(S.R13 + (28))] or 0
        -- 0x00042c5c BEQ
        if S.R6 == S.R10 then S.pc = 0x42e08 else S.pc = 0x42c60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c54] = 3

EsoDoom.AotBlocks[0x42c60] = function(S)
        -- 0x00042c60 LW
        S.R10 = S.mem[(S.R15 + (160))] or 0
        -- 0x00042c64 LW
        S.R15 = S.mem[(S.R13 + (32))] or 0
        -- 0x00042c68 SW
        S.mem[(S.R13 + (28))] = S.R6
        -- 0x00042c6c BEQ
        if S.R15 == S.R10 then S.pc = 0x42c74 else S.pc = 0x42c70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c60] = 4

EsoDoom.AotBlocks[0x42c70] = function(S)
        -- 0x00042c70 SW
        S.mem[(S.R13 + (32))] = S.R10
        -- 0x00042c74 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00042c78 SW
        S.mem[(S.R3 + (460))] = S.R15
        -- 0x00042c7c ADDI
        S.R15 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042c80 BGE
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42c88 else S.pc = 0x42c84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c70] = 5

EsoDoom.AotBlocks[0x42c74] = function(S)
        -- 0x00042c74 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00042c78 SW
        S.mem[(S.R3 + (460))] = S.R15
        -- 0x00042c7c ADDI
        S.R15 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042c80 BGE
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42c88 else S.pc = 0x42c84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c74] = 4

EsoDoom.AotBlocks[0x42c84] = function(S)
        -- 0x00042c84 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00042c88 LW
        S.R15 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042c8c BEQ
        if S.R12 == S.R15 then S.pc = 0x42e3c else S.pc = 0x42c90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c84] = 3

EsoDoom.AotBlocks[0x42c88] = function(S)
        -- 0x00042c88 LW
        S.R15 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042c8c BEQ
        if S.R12 == S.R15 then S.pc = 0x42e3c else S.pc = 0x42c90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c88] = 2

EsoDoom.AotBlocks[0x42c90] = function(S)
        -- 0x00042c90 ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042c94 SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x00042c98 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00042c9c LUI
        S.R15 = 0x288df000
        -- 0x00042ca0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00042ca4 ADDI
        S.R15 = BitAnd((S.R15 + (203)), 0xFFFFFFFF)
        -- 0x00042ca8 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00042cac SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00042cb0 SW
        S.mem[(S.R3 + (-1372))] = S.R12
        -- 0x00042cb4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00042cb8 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00042cbc SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00042cc0 SW
        S.mem[(S.R3 + (464))] = S.R15
        -- 0x00042cc4 ADDI
        S.R15 = BitAnd((S.R15 + (6)), 0xFFFFFFFF)
        -- 0x00042cc8 ADDI
        S.R12 = BitAnd((S.R0 + (70)), 0xFFFFFFFF)
        -- 0x00042ccc SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042cd0 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00042cd4 JAL
        S.pc = 0x42a70
        return
end
EsoDoom.AotBlockInsnCounts[0x42c90] = 18

EsoDoom.AotBlocks[0x42cc4] = function(S)
        -- 0x00042cc4 ADDI
        S.R15 = BitAnd((S.R15 + (6)), 0xFFFFFFFF)
        -- 0x00042cc8 ADDI
        S.R12 = BitAnd((S.R0 + (70)), 0xFFFFFFFF)
        -- 0x00042ccc SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042cd0 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00042cd4 JAL
        S.pc = 0x42a70
        return
end
EsoDoom.AotBlockInsnCounts[0x42cc4] = 5

EsoDoom.AotBlocks[0x42cd8] = function(S)
        -- 0x00042cd8 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00042cdc SW
        S.mem[(S.R3 + (-1376))] = S.R12
        -- 0x00042ce0 ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00042ce4 BEQ
        if S.R14 == S.R13 then S.pc = 0x42a80 else S.pc = 0x42ce8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42cd8] = 4

EsoDoom.AotBlocks[0x42ce0] = function(S)
        -- 0x00042ce0 ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00042ce4 BEQ
        if S.R14 == S.R13 then S.pc = 0x42a80 else S.pc = 0x42ce8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ce0] = 2

EsoDoom.AotBlocks[0x42ce8] = function(S)
        -- 0x00042ce8 LW
        S.R14 = S.mem[(S.R15 + (204))] or 0
        -- 0x00042cec ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x00042cf0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x42cfc else S.pc = 0x42cf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ce8] = 3

EsoDoom.AotBlocks[0x42cf4] = function(S)
        -- 0x00042cf4 LW
        S.R15 = S.mem[(S.R15 + (52))] or 0
        -- 0x00042cf8 BEQ
        if S.R15 == S.R0 then S.pc = 0x42a80 else S.pc = 0x42cfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x42cf4] = 2

EsoDoom.AotBlocks[0x42cfc] = function(S)
        -- 0x00042cfc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00042d00 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00042d04 ADDI
        S.R14 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x00042d08 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00042d0c SW
        S.mem[(S.R3 + (460))] = S.R13
        -- 0x00042d10 SW
        S.mem[(S.R3 + (476))] = S.R14
        -- 0x00042d14 SW
        S.mem[(S.R3 + (480))] = S.R12
        -- 0x00042d18 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00042d1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42cfc] = 9

EsoDoom.AotBlocks[0x42d20] = function(S)
        -- 0x00042d20 LW
        S.R15 = S.mem[(S.R3 + (464))] or 0
        -- 0x00042d24 JAL
        S.pc = 0x42ad4
        return
end
EsoDoom.AotBlockInsnCounts[0x42d20] = 2

EsoDoom.AotBlocks[0x42d28] = function(S)
        -- 0x00042d28 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00042d2c JAL
        S.pc = 0x42bdc
        return
end
EsoDoom.AotBlockInsnCounts[0x42d28] = 2

EsoDoom.AotBlocks[0x42d30] = function(S)
        -- 0x00042d30 ADDI
        S.R13 = BitAnd((S.R0 + (70)), 0xFFFFFFFF)
        -- 0x00042d34 SW
        S.mem[(S.R3 + (-1376))] = S.R13
        -- 0x00042d38 JAL
        S.pc = 0x42ce0
        return
end
EsoDoom.AotBlockInsnCounts[0x42d30] = 3

EsoDoom.AotBlocks[0x42d3c] = function(S)
        -- 0x00042d3c ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00042d40 BEQ
        if S.R14 == S.R15 then S.pc = 0x42a80 else S.pc = 0x42d44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42d3c] = 2

EsoDoom.AotBlocks[0x42d44] = function(S)
        -- 0x00042d44 ADDI
        S.R15 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042d48 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00042d4c BGE
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42d54 else S.pc = 0x42d50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42d44] = 3

EsoDoom.AotBlocks[0x42d50] = function(S)
        -- 0x00042d50 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00042d54 LW
        S.R30 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042d58 LW
        S.R15 = S.mem[(S.R3 + (-1364))] or 0
        -- 0x00042d5c ADDI
        S.R14 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00042d60 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00042d64 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42db8 else S.pc = 0x42d68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42d50] = 6

EsoDoom.AotBlocks[0x42d54] = function(S)
        -- 0x00042d54 LW
        S.R30 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042d58 LW
        S.R15 = S.mem[(S.R3 + (-1364))] or 0
        -- 0x00042d5c ADDI
        S.R14 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00042d60 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00042d64 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42db8 else S.pc = 0x42d68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42d54] = 5

EsoDoom.AotBlocks[0x42d58] = function(S)
        -- 0x00042d58 LW
        S.R15 = S.mem[(S.R3 + (-1364))] or 0
        -- 0x00042d5c ADDI
        S.R14 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00042d60 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00042d64 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42db8 else S.pc = 0x42d68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42d58] = 4

EsoDoom.AotBlocks[0x42d68] = function(S)
        -- 0x00042d68 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00042d6c SW
        S.mem[(S.R3 + (460))] = S.R15
        -- 0x00042d70 BEQ
        if S.R13 == S.R30 then S.pc = 0x42e34 else S.pc = 0x42d74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42d68] = 3

EsoDoom.AotBlocks[0x42d74] = function(S)
        -- 0x00042d74 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042d78 SUB
        S.R12 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x00042d7c SLLI
        S.R14 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00042d80 LUI
        S.R15 = 0x288df000
        -- 0x00042d84 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00042d88 ADDI
        S.R15 = BitAnd((S.R15 + (203)), 0xFFFFFFFF)
        -- 0x00042d8c MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00042d90 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00042d94 SW
        S.mem[(S.R3 + (-1372))] = S.R13
        -- 0x00042d98 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00042d9c SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00042da0 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00042da4 SW
        S.mem[(S.R3 + (464))] = S.R15
        -- 0x00042da8 ADDI
        S.R15 = BitAnd((S.R15 + (5)), 0xFFFFFFFF)
        -- 0x00042dac SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042db0 ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042db4 JAL
        S.pc = 0x42ba0
        return
end
EsoDoom.AotBlockInsnCounts[0x42d74] = 17

EsoDoom.AotBlocks[0x42da8] = function(S)
        -- 0x00042da8 ADDI
        S.R15 = BitAnd((S.R15 + (5)), 0xFFFFFFFF)
        -- 0x00042dac SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042db0 ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042db4 JAL
        S.pc = 0x42ba0
        return
end
EsoDoom.AotBlockInsnCounts[0x42da8] = 4

EsoDoom.AotBlocks[0x42db8] = function(S)
        -- 0x00042db8 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00042dbc SW
        S.mem[(S.R3 + (460))] = S.R15
        -- 0x00042dc0 BEQ
        if S.R13 == S.R30 then S.pc = 0x42e2c else S.pc = 0x42dc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42db8] = 3

EsoDoom.AotBlocks[0x42dc4] = function(S)
        -- 0x00042dc4 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042dc8 SUB
        S.R12 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x00042dcc SLLI
        S.R14 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00042dd0 LUI
        S.R15 = 0x288df000
        -- 0x00042dd4 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00042dd8 ADDI
        S.R15 = BitAnd((S.R15 + (203)), 0xFFFFFFFF)
        -- 0x00042ddc MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00042de0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00042de4 SW
        S.mem[(S.R3 + (-1372))] = S.R13
        -- 0x00042de8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00042dec SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00042df0 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00042df4 SW
        S.mem[(S.R3 + (464))] = S.R15
        -- 0x00042df8 ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x00042dfc SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042e00 ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042e04 JAL
        S.pc = 0x42ba0
        return
end
EsoDoom.AotBlockInsnCounts[0x42dc4] = 17

EsoDoom.AotBlocks[0x42df8] = function(S)
        -- 0x00042df8 ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x00042dfc SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042e00 ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042e04 JAL
        S.pc = 0x42ba0
        return
end
EsoDoom.AotBlockInsnCounts[0x42df8] = 4

EsoDoom.AotBlocks[0x42e08] = function(S)
        -- 0x00042e08 LW
        S.R10 = S.mem[(S.R15 + (160))] or 0
        -- 0x00042e0c LW
        S.R6 = S.mem[(S.R13 + (32))] or 0
        -- 0x00042e10 BNE
        if S.R6 ~= S.R10 then S.pc = 0x42c70 else S.pc = 0x42e14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42e08] = 3

EsoDoom.AotBlocks[0x42e14] = function(S)
        -- 0x00042e14 BEQ
        if S.R11 == S.R0 then S.pc = 0x429d0 else S.pc = 0x42e18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42e14] = 1

EsoDoom.AotBlocks[0x42e18] = function(S)
        -- 0x00042e18 JAL
        S.pc = 0x42c74
        return
end
EsoDoom.AotBlockInsnCounts[0x42e18] = 1

EsoDoom.AotBlocks[0x42e1c] = function(S)
        -- 0x00042e1c ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00042e20 JAL
        S.pc = 0x42a20
        return
end
EsoDoom.AotBlockInsnCounts[0x42e1c] = 2

EsoDoom.AotBlocks[0x42e24] = function(S)
        -- 0x00042e24 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00042e28 JAL
        S.pc = 0x42b58
        return
end
EsoDoom.AotBlockInsnCounts[0x42e24] = 2

EsoDoom.AotBlocks[0x42e2c] = function(S)
        -- 0x00042e2c LW
        S.R15 = S.mem[(S.R3 + (464))] or 0
        -- 0x00042e30 JAL
        S.pc = 0x42df8
        return
end
EsoDoom.AotBlockInsnCounts[0x42e2c] = 2

EsoDoom.AotBlocks[0x42e34] = function(S)
        -- 0x00042e34 LW
        S.R15 = S.mem[(S.R3 + (464))] or 0
        -- 0x00042e38 JAL
        S.pc = 0x42da8
        return
end
EsoDoom.AotBlockInsnCounts[0x42e34] = 2

EsoDoom.AotBlocks[0x42e3c] = function(S)
        -- 0x00042e3c LW
        S.R15 = S.mem[(S.R3 + (464))] or 0
        -- 0x00042e40 JAL
        S.pc = 0x42cc4
        return
end
EsoDoom.AotBlockInsnCounts[0x42e3c] = 2

EsoDoom.AotBlocks[0x42e44] = function(S)
        -- 0x00042e44 LW
        S.R13 = S.mem[(S.R11 + (16))] or 0
        -- 0x00042e48 LW
        S.R12 = S.mem[(S.R11 + (12))] or 0
        -- 0x00042e4c LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00042e50 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00042e54 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x00042e58 JAL
        S.R1 = 0x42e5c
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x42e44] = 6

EsoDoom.AotBlocks[0x42e5c] = function(S)
        -- 0x00042e5c LW
        S.R15 = S.mem[(S.R3 + (540))] or 0
        -- 0x00042e60 LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x00042e64 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00042e68 LW
        S.R13 = S.mem[(S.R14 + (32))] or 0
        -- 0x00042e6c BGEU
        if S.R13 >= S.R10 then S.pc = 0x42f18 else S.pc = 0x42e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42e5c] = 5

EsoDoom.AotBlocks[0x42e70] = function(S)
        -- 0x00042e70 LUI
        S.R14 = 0x80000000
        -- 0x00042e74 SUB
        S.R31 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x00042e78 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00042e7c SLTU
        S.R14 = (S.R31 < S.R14) and 1 or 0
        -- 0x00042e80 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00042e84 LW
        S.R12 = S.mem[(S.R15 + (40))] or 0
        -- 0x00042e88 ADDI
        S.R13 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042e8c SW
        S.mem[(S.R3 + (480))] = S.R13
        -- 0x00042e90 ADDI
        S.R10 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042e94 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00042e98 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42ea0 else S.pc = 0x42e9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42e70] = 11

EsoDoom.AotBlocks[0x42e84] = function(S)
        -- 0x00042e84 LW
        S.R12 = S.mem[(S.R15 + (40))] or 0
        -- 0x00042e88 ADDI
        S.R13 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042e8c SW
        S.mem[(S.R3 + (480))] = S.R13
        -- 0x00042e90 ADDI
        S.R10 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042e94 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00042e98 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42ea0 else S.pc = 0x42e9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42e84] = 6

EsoDoom.AotBlocks[0x42e9c] = function(S)
        -- 0x00042e9c ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00042ea0 LW
        S.R30 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042ea4 BEQ
        if S.R13 == S.R30 then S.pc = 0x42f38 else S.pc = 0x42ea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42e9c] = 3

EsoDoom.AotBlocks[0x42ea0] = function(S)
        -- 0x00042ea0 LW
        S.R30 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042ea4 BEQ
        if S.R13 == S.R30 then S.pc = 0x42f38 else S.pc = 0x42ea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ea0] = 2

EsoDoom.AotBlocks[0x42ea8] = function(S)
        -- 0x00042ea8 ADDI
        S.R17 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042eac SUB
        S.R17 = BitAnd((S.R17 - S.R13), 0xFFFFFFFF)
        -- 0x00042eb0 SLLI
        S.R10 = BitAnd((S.R17 * 4), 0xFFFFFFFF)
        -- 0x00042eb4 LUI
        S.R29 = 0x288df000
        -- 0x00042eb8 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00042ebc ADDI
        S.R29 = BitAnd((S.R29 + (203)), 0xFFFFFFFF)
        -- 0x00042ec0 MULH
        do local a = S.R10; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R29 = math.floor(p / 0x100000000) end
        -- 0x00042ec4 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00042ec8 SW
        S.mem[(S.R3 + (-1372))] = S.R13
        -- 0x00042ecc ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00042ed0 SRAI
        S.R29 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R29, 4), 0xFFFFFFFF)
        -- 0x00042ed4 SUB
        S.R29 = BitAnd((S.R29 - S.R10), 0xFFFFFFFF)
        -- 0x00042ed8 SLLI
        S.R29 = BitAnd((S.R29 * 8), 0xFFFFFFFF)
        -- 0x00042edc SW
        S.mem[(S.R3 + (464))] = S.R29
        -- 0x00042ee0 LUI
        S.R10 = 0x20000000
        -- 0x00042ee4 BGEU
        if S.R31 >= S.R10 then S.pc = 0x42f2c else S.pc = 0x42ee8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ea8] = 16

EsoDoom.AotBlocks[0x42ee0] = function(S)
        -- 0x00042ee0 LUI
        S.R10 = 0x20000000
        -- 0x00042ee4 BGEU
        if S.R31 >= S.R10 then S.pc = 0x42f2c else S.pc = 0x42ee8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ee0] = 2

EsoDoom.AotBlocks[0x42ee8] = function(S)
        -- 0x00042ee8 ADDI
        S.R29 = BitAnd((S.R29 + (7)), 0xFFFFFFFF)
        -- 0x00042eec LW
        S.R14 = S.mem[(S.R3 + (460))] or 0
        -- 0x00042ef0 SW
        S.mem[(S.R3 + (476))] = S.R29
        -- 0x00042ef4 ADDI
        S.R29 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00042ef8 BLT
        do local a = S.R29; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x42b9c else S.pc = 0x42efc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ee8] = 5

EsoDoom.AotBlocks[0x42eec] = function(S)
        -- 0x00042eec LW
        S.R14 = S.mem[(S.R3 + (460))] or 0
        -- 0x00042ef0 SW
        S.mem[(S.R3 + (476))] = S.R29
        -- 0x00042ef4 ADDI
        S.R29 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00042ef8 BLT
        do local a = S.R29; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x42b9c else S.pc = 0x42efc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42eec] = 4

EsoDoom.AotBlocks[0x42efc] = function(S)
        -- 0x00042efc LW
        S.R29 = S.mem[(S.R15 + (228))] or 0
        -- 0x00042f00 BNE
        if S.R29 ~= S.R0 then S.pc = 0x42d58 else S.pc = 0x42f04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42efc] = 2

EsoDoom.AotBlocks[0x42f04] = function(S)
        -- 0x00042f04 JAL
        S.pc = 0x429e8
        return
end
EsoDoom.AotBlockInsnCounts[0x42f04] = 1

EsoDoom.AotBlocks[0x42f08] = function(S)
        -- 0x00042f08 LW
        S.R15 = S.mem[(S.R3 + (464))] or 0
        -- 0x00042f0c JAL
        S.pc = 0x42b94
        return
end
EsoDoom.AotBlockInsnCounts[0x42f08] = 2

EsoDoom.AotBlocks[0x42f10] = function(S)
        -- 0x00042f10 LW
        S.R15 = S.mem[(S.R3 + (464))] or 0
        -- 0x00042f14 JAL
        S.pc = 0x42a5c
        return
end
EsoDoom.AotBlockInsnCounts[0x42f10] = 2

EsoDoom.AotBlocks[0x42f18] = function(S)
        -- 0x00042f18 LUI
        S.R14 = 0x80000000
        -- 0x00042f1c SUB
        S.R31 = BitAnd((S.R13 - S.R10), 0xFFFFFFFF)
        -- 0x00042f20 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00042f24 SLTU
        S.R14 = (S.R31 < S.R14) and 1 or 0
        -- 0x00042f28 JAL
        S.pc = 0x42e84
        return
end
EsoDoom.AotBlockInsnCounts[0x42f18] = 5

EsoDoom.AotBlocks[0x42f2c] = function(S)
        -- 0x00042f2c BEQ
        if S.R14 == S.R0 then S.pc = 0x42f40 else S.pc = 0x42f30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42f2c] = 1

EsoDoom.AotBlocks[0x42f30] = function(S)
        -- 0x00042f30 ADDI
        S.R29 = BitAnd((S.R29 + (3)), 0xFFFFFFFF)
        -- 0x00042f34 JAL
        S.pc = 0x42eec
        return
end
EsoDoom.AotBlockInsnCounts[0x42f30] = 2

EsoDoom.AotBlocks[0x42f38] = function(S)
        -- 0x00042f38 LW
        S.R29 = S.mem[(S.R3 + (464))] or 0
        -- 0x00042f3c JAL
        S.pc = 0x42ee0
        return
end
EsoDoom.AotBlockInsnCounts[0x42f38] = 2

EsoDoom.AotBlocks[0x42f40] = function(S)
        -- 0x00042f40 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x00042f44 JAL
        S.pc = 0x42eec
        return
end
EsoDoom.AotBlockInsnCounts[0x42f40] = 2

EsoDoom.AotBlocks[0x42f48] = function(S)
        -- 0x00042f48 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00042f4c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00042f50 LW
        S.R15 = S.mem[(S.R3 + (540))] or 0
        -- 0x00042f54 LUI
        S.R14 = 0x484000
        -- 0x00042f58 ADDI
        S.R14 = BitAnd((S.R14 + (588)), 0xFFFFFFFF)
        -- 0x00042f5c LW
        S.R11 = S.mem[(S.R15 + (120))] or 0
        -- 0x00042f60 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00042f64 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00042f68 SLLI
        S.R13 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00042f6c ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00042f70 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00042f74 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00042f78 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00042f7c BEQ
        if S.R14 == S.R12 then S.pc = 0x430cc else S.pc = 0x42f80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42f48] = 14

EsoDoom.AotBlocks[0x42f80] = function(S)
        -- 0x00042f80 ADDI
        S.R14 = BitAnd((S.R14 + (41)), 0xFFFFFFFF)
        -- 0x00042f84 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00042f88 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00042f8c LW
        S.R13 = S.mem[(S.R15 + (76))] or 0
        -- 0x00042f90 LUI
        S.R12 = 0x4cb000
        -- 0x00042f94 LW
        S.R10 = S.mem[(S.R15 + (88))] or 0
        -- 0x00042f98 ADDI
        S.R12 = BitAnd((S.R12 + (1964)), 0xFFFFFFFF)
        -- 0x00042f9c SLTIU
        S.R13 = (S.R13 < 0x1) and 1 or 0
        -- 0x00042fa0 SW
        S.mem[(S.R12 + (16))] = S.R14
        -- 0x00042fa4 SW
        S.mem[(S.R12 + (28))] = S.R11
        -- 0x00042fa8 SUB
        S.R14 = BitAnd((S.R0 - S.R13), 0xFFFFFFFF)
        -- 0x00042fac BEQ
        if S.R10 == S.R0 then S.pc = 0x42fb4 else S.pc = 0x42fb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42f80] = 12

EsoDoom.AotBlocks[0x42f8c] = function(S)
        -- 0x00042f8c LW
        S.R13 = S.mem[(S.R15 + (76))] or 0
        -- 0x00042f90 LUI
        S.R12 = 0x4cb000
        -- 0x00042f94 LW
        S.R10 = S.mem[(S.R15 + (88))] or 0
        -- 0x00042f98 ADDI
        S.R12 = BitAnd((S.R12 + (1964)), 0xFFFFFFFF)
        -- 0x00042f9c SLTIU
        S.R13 = (S.R13 < 0x1) and 1 or 0
        -- 0x00042fa0 SW
        S.mem[(S.R12 + (16))] = S.R14
        -- 0x00042fa4 SW
        S.mem[(S.R12 + (28))] = S.R11
        -- 0x00042fa8 SUB
        S.R14 = BitAnd((S.R0 - S.R13), 0xFFFFFFFF)
        -- 0x00042fac BEQ
        if S.R10 == S.R0 then S.pc = 0x42fb4 else S.pc = 0x42fb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42f8c] = 9

EsoDoom.AotBlocks[0x42fb0] = function(S)
        -- 0x00042fb0 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00042fb4 LUI
        S.R13 = 0x4cb000
        -- 0x00042fb8 LW
        S.R12 = S.mem[(S.R15 + (80))] or 0
        -- 0x00042fbc ADDI
        S.R13 = BitAnd((S.R13 + (1248)), 0xFFFFFFFF)
        -- 0x00042fc0 SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x00042fc4 BEQ
        if S.R12 == S.R0 then S.pc = 0x43028 else S.pc = 0x42fc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42fb0] = 6

EsoDoom.AotBlocks[0x42fb4] = function(S)
        -- 0x00042fb4 LUI
        S.R13 = 0x4cb000
        -- 0x00042fb8 LW
        S.R12 = S.mem[(S.R15 + (80))] or 0
        -- 0x00042fbc ADDI
        S.R13 = BitAnd((S.R13 + (1248)), 0xFFFFFFFF)
        -- 0x00042fc0 SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x00042fc4 BEQ
        if S.R12 == S.R0 then S.pc = 0x43028 else S.pc = 0x42fc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42fb4] = 5

EsoDoom.AotBlocks[0x42fc8] = function(S)
        -- 0x00042fc8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042fcc LW
        S.R12 = S.mem[(S.R15 + (92))] or 0
        -- 0x00042fd0 BEQ
        if S.R12 == S.R0 then S.pc = 0x42fd8 else S.pc = 0x42fd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42fc8] = 3

EsoDoom.AotBlocks[0x42fcc] = function(S)
        -- 0x00042fcc LW
        S.R12 = S.mem[(S.R15 + (92))] or 0
        -- 0x00042fd0 BEQ
        if S.R12 == S.R0 then S.pc = 0x42fd8 else S.pc = 0x42fd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42fcc] = 2

EsoDoom.AotBlocks[0x42fd4] = function(S)
        -- 0x00042fd4 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00042fd8 LW
        S.R12 = S.mem[(S.R15 + (84))] or 0
        -- 0x00042fdc SW
        S.mem[(S.R13 + (4))] = S.R14
        -- 0x00042fe0 BEQ
        if S.R12 == S.R0 then S.pc = 0x43020 else S.pc = 0x42fe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42fd4] = 4

EsoDoom.AotBlocks[0x42fd8] = function(S)
        -- 0x00042fd8 LW
        S.R12 = S.mem[(S.R15 + (84))] or 0
        -- 0x00042fdc SW
        S.mem[(S.R13 + (4))] = S.R14
        -- 0x00042fe0 BEQ
        if S.R12 == S.R0 then S.pc = 0x43020 else S.pc = 0x42fe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42fd8] = 3

EsoDoom.AotBlocks[0x42fe4] = function(S)
        -- 0x00042fe4 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00042fe8 LW
        S.R15 = S.mem[(S.R15 + (96))] or 0
        -- 0x00042fec BEQ
        if S.R15 == S.R0 then S.pc = 0x42ff4 else S.pc = 0x42ff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42fe4] = 3

EsoDoom.AotBlocks[0x42fe8] = function(S)
        -- 0x00042fe8 LW
        S.R15 = S.mem[(S.R15 + (96))] or 0
        -- 0x00042fec BEQ
        if S.R15 == S.R0 then S.pc = 0x42ff4 else S.pc = 0x42ff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42fe8] = 2

EsoDoom.AotBlocks[0x42ff0] = function(S)
        -- 0x00042ff0 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00042ff4 SW
        S.mem[(S.R13 + (8))] = S.R14
        -- 0x00042ff8 JAL
        S.R1 = 0x42ffc
        S.pc = 0x429a4
        return
end
EsoDoom.AotBlockInsnCounts[0x42ff0] = 3

EsoDoom.AotBlocks[0x42ff4] = function(S)
        -- 0x00042ff4 SW
        S.mem[(S.R13 + (8))] = S.R14
        -- 0x00042ff8 JAL
        S.R1 = 0x42ffc
        S.pc = 0x429a4
        return
end
EsoDoom.AotBlockInsnCounts[0x42ff4] = 2

EsoDoom.AotBlocks[0x42ffc] = function(S)
        -- 0x00042ffc LW
        S.R14 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00043000 LW
        S.R15 = S.mem[(S.R3 + (520))] or 0
        -- 0x00043004 SLTIU
        S.R12 = (S.R14 < 0x1) and 1 or 0
        -- 0x00043008 SW
        S.mem[(S.R3 + (512))] = S.R12
        -- 0x0004300c BEQ
        if S.R15 == S.R0 then S.pc = 0x43030 else S.pc = 0x43010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ffc] = 5

EsoDoom.AotBlocks[0x43010] = function(S)
        -- 0x00043010 BNE
        if S.R14 ~= S.R0 then S.pc = 0x430a8 else S.pc = 0x43014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43010] = 1

EsoDoom.AotBlocks[0x43014] = function(S)
        -- 0x00043014 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00043018 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004301c JAL
        S.pc = 0x43034
        return
end
EsoDoom.AotBlockInsnCounts[0x43014] = 3

EsoDoom.AotBlocks[0x43020] = function(S)
        -- 0x00043020 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00043024 JAL
        S.pc = 0x42fe8
        return
end
EsoDoom.AotBlockInsnCounts[0x43020] = 2

EsoDoom.AotBlocks[0x43028] = function(S)
        -- 0x00043028 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004302c JAL
        S.pc = 0x42fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x43028] = 2

EsoDoom.AotBlocks[0x43030] = function(S)
        -- 0x00043030 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043034 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043038 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0004303c SW
        S.mem[(S.R3 + (504))] = S.R15
        -- 0x00043040 SW
        S.mem[(S.R3 + (508))] = S.R10
        -- 0x00043044 LW
        S.R15 = S.mem[(S.R14 + (104))] or 0
        -- 0x00043048 BEQ
        if S.R13 == S.R0 then S.pc = 0x430b4 else S.pc = 0x4304c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43030] = 7

EsoDoom.AotBlocks[0x43034] = function(S)
        -- 0x00043034 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043038 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0004303c SW
        S.mem[(S.R3 + (504))] = S.R15
        -- 0x00043040 SW
        S.mem[(S.R3 + (508))] = S.R10
        -- 0x00043044 LW
        S.R15 = S.mem[(S.R14 + (104))] or 0
        -- 0x00043048 BEQ
        if S.R13 == S.R0 then S.pc = 0x430b4 else S.pc = 0x4304c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43034] = 6

EsoDoom.AotBlocks[0x4304c] = function(S)
        -- 0x0004304c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00043050 LW
        S.R12 = S.mem[(S.R14 + (108))] or 0
        -- 0x00043054 BNE
        if S.R13 ~= S.R11 then S.pc = 0x4308c else S.pc = 0x43058 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4304c] = 3

EsoDoom.AotBlocks[0x43058] = function(S)
        -- 0x00043058 LW
        S.R13 = S.mem[(S.R14 + (112))] or 0
        -- 0x0004305c LW
        S.R14 = S.mem[(S.R14 + (116))] or 0
        -- 0x00043060 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00043064 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00043068 ADD
        S.R12 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004306c LW
        S.R15 = S.mem[(S.R3 + (524))] or 0
        -- 0x00043070 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043074 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00043078 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004307c SW
        S.mem[(S.R3 + (484))] = S.R12
        -- 0x00043080 SW
        S.mem[(S.R3 + (524))] = S.R15
        -- 0x00043084 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00043088 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43058] = 13

EsoDoom.AotBlocks[0x43068] = function(S)
        -- 0x00043068 ADD
        S.R12 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004306c LW
        S.R15 = S.mem[(S.R3 + (524))] or 0
        -- 0x00043070 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043074 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00043078 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004307c SW
        S.mem[(S.R3 + (484))] = S.R12
        -- 0x00043080 SW
        S.mem[(S.R3 + (524))] = S.R15
        -- 0x00043084 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00043088 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43068] = 9

EsoDoom.AotBlocks[0x4306c] = function(S)
        -- 0x0004306c LW
        S.R15 = S.mem[(S.R3 + (524))] or 0
        -- 0x00043070 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043074 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00043078 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004307c SW
        S.mem[(S.R3 + (484))] = S.R12
        -- 0x00043080 SW
        S.mem[(S.R3 + (524))] = S.R15
        -- 0x00043084 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00043088 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4306c] = 8

EsoDoom.AotBlocks[0x4308c] = function(S)
        -- 0x0004308c ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00043090 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00043094 LW
        S.R15 = S.mem[(S.R14 + (112))] or 0
        -- 0x00043098 BNE
        if S.R13 ~= S.R11 then S.pc = 0x430d4 else S.pc = 0x4309c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4308c] = 4

EsoDoom.AotBlocks[0x4309c] = function(S)
        -- 0x0004309c LW
        S.R14 = S.mem[(S.R14 + (116))] or 0
        -- 0x000430a0 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x000430a4 JAL
        S.pc = 0x43068
        return
end
EsoDoom.AotBlockInsnCounts[0x4309c] = 3

EsoDoom.AotBlocks[0x430a8] = function(S)
        -- 0x000430a8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000430ac ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000430b0 JAL
        S.pc = 0x43034
        return
end
EsoDoom.AotBlockInsnCounts[0x430a8] = 3

EsoDoom.AotBlocks[0x430b4] = function(S)
        -- 0x000430b4 LW
        S.R13 = S.mem[(S.R14 + (108))] or 0
        -- 0x000430b8 LW
        S.R12 = S.mem[(S.R14 + (112))] or 0
        -- 0x000430bc LW
        S.R14 = S.mem[(S.R14 + (116))] or 0
        -- 0x000430c0 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x000430c4 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000430c8 JAL
        S.pc = 0x43068
        return
end
EsoDoom.AotBlockInsnCounts[0x430b4] = 6

EsoDoom.AotBlocks[0x430cc] = function(S)
        -- 0x000430cc ADDI
        S.R14 = BitAnd((S.R3 + (-1380)), 0xFFFFFFFF)
        -- 0x000430d0 JAL
        S.pc = 0x42f8c
        return
end
EsoDoom.AotBlockInsnCounts[0x430cc] = 2

EsoDoom.AotBlocks[0x430d4] = function(S)
        -- 0x000430d4 LW
        S.R14 = S.mem[(S.R14 + (116))] or 0
        -- 0x000430d8 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000430dc ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000430e0 SUB
        S.R12 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000430e4 BEQ
        if S.R13 == S.R11 then S.pc = 0x4306c else S.pc = 0x430e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x430d4] = 5

EsoDoom.AotBlocks[0x430e8] = function(S)
        -- 0x000430e8 JAL
        S.pc = 0x43068
        return
end
EsoDoom.AotBlockInsnCounts[0x430e8] = 1

EsoDoom.AotBlocks[0x430ec] = function(S)
        -- 0x000430ec LW
        S.R15 = S.mem[(S.R3 + (528))] or 0
        -- 0x000430f0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000430f4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000430f8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000430fc SW
        S.mem[(S.R3 + (528))] = S.R15
        -- 0x00043100 JAL
        S.R1 = 0x43104
        S.pc = 0x1f62c
        return
end
EsoDoom.AotBlockInsnCounts[0x430ec] = 6

EsoDoom.AotBlocks[0x43104] = function(S)
        -- 0x00043104 SW
        S.mem[(S.R3 + (472))] = S.R10
        -- 0x00043108 JAL
        S.R1 = 0x4310c
        S.pc = 0x42f48
        return
end
EsoDoom.AotBlockInsnCounts[0x43104] = 2

EsoDoom.AotBlocks[0x4310c] = function(S)
        -- 0x0004310c LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043110 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043114 LW
        S.R14 = S.mem[(S.R14 + (40))] or 0
        -- 0x00043118 SW
        S.mem[(S.R3 + (-1364))] = S.R14
        -- 0x0004311c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00043120 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4310c] = 6

EsoDoom.AotBlocks[0x43124] = function(S)
        -- 0x00043124 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043128 LW
        S.R13 = S.mem[(S.R14 + (56))] or 0
        -- 0x0004312c LW
        S.R15 = S.mem[(S.R14 + (228))] or 0
        -- 0x00043130 BEQ
        if S.R13 == S.R0 then S.pc = 0x43144 else S.pc = 0x43134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43124] = 4

EsoDoom.AotBlocks[0x43134] = function(S)
        -- 0x00043134 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 6), 0xFFFFFFFF)
        -- 0x00043138 ADDI
        S.R12 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0004313c SUB
        S.R13 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x00043140 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43224 else S.pc = 0x43144 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43134] = 4

EsoDoom.AotBlocks[0x43144] = function(S)
        -- 0x00043144 BEQ
        if S.R15 == S.R0 then S.pc = 0x43174 else S.pc = 0x43148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43144] = 1

EsoDoom.AotBlocks[0x43148] = function(S)
        -- 0x00043148 ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x0004314c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00043150 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00043154 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4320c else S.pc = 0x43158 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43148] = 4

EsoDoom.AotBlocks[0x43158] = function(S)
        -- 0x00043158 LW
        S.R13 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0004315c ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00043160 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00043164 BEQ
        if S.R13 == S.R14 then S.pc = 0x4322c else S.pc = 0x43168 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43158] = 4

EsoDoom.AotBlocks[0x43168] = function(S)
        -- 0x00043168 LW
        S.R13 = S.mem[(S.R3 + (468))] or 0
        -- 0x0004316c BNE
        if S.R13 ~= S.R15 then S.pc = 0x431b4 else S.pc = 0x43170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43168] = 2

EsoDoom.AotBlocks[0x43170] = function(S)
        -- 0x00043170 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43170] = 1

EsoDoom.AotBlocks[0x43174] = function(S)
        -- 0x00043174 LW
        S.R15 = S.mem[(S.R14 + (232))] or 0
        -- 0x00043178 BEQ
        if S.R15 == S.R0 then S.pc = 0x431f0 else S.pc = 0x4317c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43174] = 2

EsoDoom.AotBlocks[0x4317c] = function(S)
        -- 0x0004317c ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x00043180 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00043184 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00043188 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43238 else S.pc = 0x4318c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4317c] = 4

EsoDoom.AotBlocks[0x4318c] = function(S)
        -- 0x0004318c LW
        S.R13 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00043190 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00043194 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00043198 BNE
        if S.R13 ~= S.R14 then S.pc = 0x43168 else S.pc = 0x4319c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4318c] = 4

EsoDoom.AotBlocks[0x4319c] = function(S)
        -- 0x0004319c BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43168 else S.pc = 0x431a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4319c] = 1

EsoDoom.AotBlocks[0x431a0] = function(S)
        -- 0x000431a0 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000431a4 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43168 else S.pc = 0x431a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x431a0] = 2

EsoDoom.AotBlocks[0x431a8] = function(S)
        -- 0x000431a8 ADDI
        S.R15 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x000431ac LW
        S.R13 = S.mem[(S.R3 + (468))] or 0
        -- 0x000431b0 BEQ
        if S.R13 == S.R15 then S.pc = 0x43170 else S.pc = 0x431b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x431a8] = 3

EsoDoom.AotBlocks[0x431ac] = function(S)
        -- 0x000431ac LW
        S.R13 = S.mem[(S.R3 + (468))] or 0
        -- 0x000431b0 BEQ
        if S.R13 == S.R15 then S.pc = 0x43170 else S.pc = 0x431b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x431ac] = 2

EsoDoom.AotBlocks[0x431b4] = function(S)
        -- 0x000431b4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000431b8 SW
        S.mem[(S.R3 + (468))] = S.R15
        -- 0x000431bc LW
        S.R10 = S.mem[(S.R3 + (532))] or 0
        -- 0x000431c0 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000431c4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000431c8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000431cc JAL
        S.R1 = 0x431d0
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x431b4] = 7

EsoDoom.AotBlocks[0x431d0] = function(S)
        -- 0x000431d0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000431d4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000431d8 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000431dc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000431e0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000431e4 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x000431e8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000431ec JAL
        S.pc = 0x4b70c
        return
end
EsoDoom.AotBlockInsnCounts[0x431d0] = 8

EsoDoom.AotBlocks[0x431f0] = function(S)
        -- 0x000431f0 LW
        S.R15 = S.mem[(S.R14 + (64))] or 0
        -- 0x000431f4 ADDI
        S.R14 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x000431f8 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x431a8 else S.pc = 0x431fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x431f0] = 3

EsoDoom.AotBlocks[0x431fc] = function(S)
        -- 0x000431fc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x00043200 BEQ
        if S.R15 == S.R0 then S.pc = 0x43168 else S.pc = 0x43204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x431fc] = 2

EsoDoom.AotBlocks[0x43204] = function(S)
        -- 0x00043204 ADDI
        S.R15 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x00043208 JAL
        S.pc = 0x431ac
        return
end
EsoDoom.AotBlockInsnCounts[0x43204] = 2

EsoDoom.AotBlocks[0x4320c] = function(S)
        -- 0x0004320c ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00043210 LW
        S.R13 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00043214 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00043218 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004321c BNE
        if S.R13 ~= S.R14 then S.pc = 0x43168 else S.pc = 0x43220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4320c] = 5

EsoDoom.AotBlocks[0x43220] = function(S)
        -- 0x00043220 JAL
        S.pc = 0x4322c
        return
end
EsoDoom.AotBlockInsnCounts[0x43220] = 1

EsoDoom.AotBlocks[0x43224] = function(S)
        -- 0x00043224 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00043228 JAL
        S.pc = 0x43144
        return
end
EsoDoom.AotBlockInsnCounts[0x43224] = 2

EsoDoom.AotBlocks[0x4322c] = function(S)
        -- 0x0004322c BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43168 else S.pc = 0x43230 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4322c] = 1

EsoDoom.AotBlocks[0x43230] = function(S)
        -- 0x00043230 ADDI
        S.R15 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x00043234 JAL
        S.pc = 0x431ac
        return
end
EsoDoom.AotBlockInsnCounts[0x43230] = 2

EsoDoom.AotBlocks[0x43238] = function(S)
        -- 0x00043238 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004323c LW
        S.R13 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00043240 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00043244 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00043248 BNE
        if S.R13 ~= S.R14 then S.pc = 0x43168 else S.pc = 0x4324c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43238] = 5

EsoDoom.AotBlocks[0x4324c] = function(S)
        -- 0x0004324c JAL
        S.pc = 0x4319c
        return
end
EsoDoom.AotBlockInsnCounts[0x4324c] = 1

EsoDoom.AotBlocks[0x43250] = function(S)
        -- 0x00043250 LW
        S.R15 = S.mem[(S.R3 + (520))] or 0
        -- 0x00043254 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00043258 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004325c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00043260 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00043264 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00043268 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0004326c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00043270 BEQ
        if S.R15 == S.R0 then S.pc = 0x43284 else S.pc = 0x43274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43250] = 9

EsoDoom.AotBlocks[0x43254] = function(S)
        -- 0x00043254 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00043258 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004325c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00043260 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00043264 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00043268 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0004326c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00043270 BEQ
        if S.R15 == S.R0 then S.pc = 0x43284 else S.pc = 0x43274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43254] = 8

EsoDoom.AotBlocks[0x43274] = function(S)
        -- 0x00043274 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00043278 BNE
        if S.R15 ~= S.R0 then S.pc = 0x43380 else S.pc = 0x4327c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43274] = 2

EsoDoom.AotBlocks[0x4327c] = function(S)
        -- 0x0004327c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00043280 JAL
        S.pc = 0x43288
        return
end
EsoDoom.AotBlockInsnCounts[0x4327c] = 2

EsoDoom.AotBlocks[0x43284] = function(S)
        -- 0x00043284 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043288 LUI
        S.R10 = 0x4cb000
        -- 0x0004328c LUI
        S.R8 = 0x4cb000
        -- 0x00043290 ADDI
        S.R10 = BitAnd((S.R10 + (1964)), 0xFFFFFFFF)
        -- 0x00043294 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043298 ADDI
        S.R8 = BitAnd((S.R8 + (1424)), 0xFFFFFFFF)
        -- 0x0004329c LUI
        S.R18 = 0x4cb000
        -- 0x000432a0 SW
        S.mem[(S.R3 + (508))] = S.R12
        -- 0x000432a4 SW
        S.mem[(S.R3 + (504))] = S.R15
        -- 0x000432a8 ADDI
        S.R19 = BitAnd((S.R8 + (128)), 0xFFFFFFFF)
        -- 0x000432ac JAL
        S.R1 = 0x432b0
        S.pc = 0x41d50
        return
end
EsoDoom.AotBlockInsnCounts[0x43284] = 11

EsoDoom.AotBlocks[0x43288] = function(S)
        -- 0x00043288 LUI
        S.R10 = 0x4cb000
        -- 0x0004328c LUI
        S.R8 = 0x4cb000
        -- 0x00043290 ADDI
        S.R10 = BitAnd((S.R10 + (1964)), 0xFFFFFFFF)
        -- 0x00043294 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043298 ADDI
        S.R8 = BitAnd((S.R8 + (1424)), 0xFFFFFFFF)
        -- 0x0004329c LUI
        S.R18 = 0x4cb000
        -- 0x000432a0 SW
        S.mem[(S.R3 + (508))] = S.R12
        -- 0x000432a4 SW
        S.mem[(S.R3 + (504))] = S.R15
        -- 0x000432a8 ADDI
        S.R19 = BitAnd((S.R8 + (128)), 0xFFFFFFFF)
        -- 0x000432ac JAL
        S.R1 = 0x432b0
        S.pc = 0x41d50
        return
end
EsoDoom.AotBlockInsnCounts[0x43288] = 10

EsoDoom.AotBlocks[0x432b0] = function(S)
        -- 0x000432b0 ADDI
        S.R18 = BitAnd((S.R18 + (1296)), 0xFFFFFFFF)
        -- 0x000432b4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000432b8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000432bc JAL
        S.R1 = 0x432c0
        S.pc = 0x41d50
        return
end
EsoDoom.AotBlockInsnCounts[0x432b0] = 4

EsoDoom.AotBlocks[0x432b4] = function(S)
        -- 0x000432b4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000432b8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000432bc JAL
        S.R1 = 0x432c0
        S.pc = 0x41d50
        return
end
EsoDoom.AotBlockInsnCounts[0x432b4] = 3

EsoDoom.AotBlocks[0x432c0] = function(S)
        -- 0x000432c0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000432c4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000432c8 ADDI
        S.R8 = BitAnd((S.R8 + (32)), 0xFFFFFFFF)
        -- 0x000432cc JAL
        S.R1 = 0x432d0
        S.pc = 0x41d50
        return
end
EsoDoom.AotBlockInsnCounts[0x432c0] = 4

EsoDoom.AotBlocks[0x432d0] = function(S)
        -- 0x000432d0 ADDI
        S.R18 = BitAnd((S.R18 + (32)), 0xFFFFFFFF)
        -- 0x000432d4 BNE
        if S.R8 ~= S.R19 then S.pc = 0x432b4 else S.pc = 0x432d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x432d0] = 2

EsoDoom.AotBlocks[0x432d8] = function(S)
        -- 0x000432d8 LUI
        S.R10 = 0x4cb000
        -- 0x000432dc ADDI
        S.R10 = BitAnd((S.R10 + (1896)), 0xFFFFFFFF)
        -- 0x000432e0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000432e4 JAL
        S.R1 = 0x432e8
        S.pc = 0x41d8c
        return
end
EsoDoom.AotBlockInsnCounts[0x432d8] = 4

EsoDoom.AotBlocks[0x432e8] = function(S)
        -- 0x000432e8 LUI
        S.R10 = 0x4cb000
        -- 0x000432ec ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000432f0 ADDI
        S.R10 = BitAnd((S.R10 + (1552)), 0xFFFFFFFF)
        -- 0x000432f4 JAL
        S.R1 = 0x432f8
        S.pc = 0x41d8c
        return
end
EsoDoom.AotBlockInsnCounts[0x432e8] = 4

EsoDoom.AotBlocks[0x432f8] = function(S)
        -- 0x000432f8 LUI
        S.R10 = 0x4cb000
        -- 0x000432fc LUI
        S.R8 = 0x4cb000
        -- 0x00043300 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043304 ADDI
        S.R10 = BitAnd((S.R10 + (1868)), 0xFFFFFFFF)
        -- 0x00043308 ADDI
        S.R8 = BitAnd((S.R8 + (1700)), 0xFFFFFFFF)
        -- 0x0004330c JAL
        S.R1 = 0x43310
        S.pc = 0x41f94
        return
end
EsoDoom.AotBlockInsnCounts[0x432f8] = 6

EsoDoom.AotBlocks[0x43310] = function(S)
        -- 0x00043310 ADDI
        S.R18 = BitAnd((S.R8 + (168)), 0xFFFFFFFF)
        -- 0x00043314 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043318 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004331c ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x00043320 JAL
        S.R1 = 0x43324
        S.pc = 0x41e20
        return
end
EsoDoom.AotBlockInsnCounts[0x43310] = 5

EsoDoom.AotBlocks[0x43314] = function(S)
        -- 0x00043314 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043318 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004331c ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x00043320 JAL
        S.R1 = 0x43324
        S.pc = 0x41e20
        return
end
EsoDoom.AotBlockInsnCounts[0x43314] = 4

EsoDoom.AotBlocks[0x43324] = function(S)
        -- 0x00043324 BNE
        if S.R18 ~= S.R8 then S.pc = 0x43314 else S.pc = 0x43328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43324] = 1

EsoDoom.AotBlocks[0x43328] = function(S)
        -- 0x00043328 LUI
        S.R10 = 0x4cb000
        -- 0x0004332c LUI
        S.R8 = 0x4cb000
        -- 0x00043330 ADDI
        S.R10 = BitAnd((S.R10 + (1672)), 0xFFFFFFFF)
        -- 0x00043334 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043338 ADDI
        S.R8 = BitAnd((S.R8 + (1588)), 0xFFFFFFFF)
        -- 0x0004333c JAL
        S.R1 = 0x43340
        S.pc = 0x41e20
        return
end
EsoDoom.AotBlockInsnCounts[0x43328] = 6

EsoDoom.AotBlocks[0x43340] = function(S)
        -- 0x00043340 ADDI
        S.R18 = BitAnd((S.R8 + (84)), 0xFFFFFFFF)
        -- 0x00043344 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043348 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004334c ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x00043350 JAL
        S.R1 = 0x43354
        S.pc = 0x41e20
        return
end
EsoDoom.AotBlockInsnCounts[0x43340] = 5

EsoDoom.AotBlocks[0x43344] = function(S)
        -- 0x00043344 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043348 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004334c ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x00043350 JAL
        S.R1 = 0x43354
        S.pc = 0x41e20
        return
end
EsoDoom.AotBlockInsnCounts[0x43344] = 4

EsoDoom.AotBlocks[0x43354] = function(S)
        -- 0x00043354 BNE
        if S.R18 ~= S.R8 then S.pc = 0x43344 else S.pc = 0x43358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43354] = 1

EsoDoom.AotBlocks[0x43358] = function(S)
        -- 0x00043358 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004335c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00043360 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00043364 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043368 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004336c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00043370 LUI
        S.R10 = 0x4cb000
        -- 0x00043374 ADDI
        S.R10 = BitAnd((S.R10 + (1932)), 0xFFFFFFFF)
        -- 0x00043378 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004337c JAL
        S.pc = 0x41d50
        return
end
EsoDoom.AotBlockInsnCounts[0x43358] = 10

EsoDoom.AotBlocks[0x43380] = function(S)
        -- 0x00043380 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043384 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00043388 JAL
        S.pc = 0x43288
        return
end
EsoDoom.AotBlockInsnCounts[0x43380] = 3

EsoDoom.AotBlocks[0x4338c] = function(S)
        -- 0x0004338c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00043390 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00043394 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00043398 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0004339c BEQ
        if S.R10 == S.R0 then S.pc = 0x43404 else S.pc = 0x433a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4338c] = 5

EsoDoom.AotBlocks[0x433a0] = function(S)
        -- 0x000433a0 LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x000433a4 SLTU
        S.R15 = (S.R0 < S.R15) and 1 or 0
        -- 0x000433a8 LW
        S.R14 = S.mem[(S.R3 + (536))] or 0
        -- 0x000433ac SW
        S.mem[(S.R3 + (520))] = S.R15
        -- 0x000433b0 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x000433b4 SLTU
        S.R11 = (S.R0 < S.R11) and 1 or 0
        -- 0x000433b8 SW
        S.mem[(S.R3 + (536))] = S.R11
        -- 0x000433bc JAL
        S.R1 = 0x433c0
        S.pc = 0x43124
        return
end
EsoDoom.AotBlockInsnCounts[0x433a0] = 8

EsoDoom.AotBlocks[0x433a8] = function(S)
        -- 0x000433a8 LW
        S.R14 = S.mem[(S.R3 + (536))] or 0
        -- 0x000433ac SW
        S.mem[(S.R3 + (520))] = S.R15
        -- 0x000433b0 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x000433b4 SLTU
        S.R11 = (S.R0 < S.R11) and 1 or 0
        -- 0x000433b8 SW
        S.mem[(S.R3 + (536))] = S.R11
        -- 0x000433bc JAL
        S.R1 = 0x433c0
        S.pc = 0x43124
        return
end
EsoDoom.AotBlockInsnCounts[0x433a8] = 6

EsoDoom.AotBlocks[0x433c0] = function(S)
        -- 0x000433c0 LW
        S.R15 = S.mem[(S.R3 + (536))] or 0
        -- 0x000433c4 BEQ
        if S.R15 == S.R0 then S.pc = 0x433ec else S.pc = 0x433c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x433c0] = 2

EsoDoom.AotBlocks[0x433c8] = function(S)
        -- 0x000433c8 LW
        S.R15 = S.mem[(S.R3 + (520))] or 0
        -- 0x000433cc SW
        S.mem[(S.R3 + (536))] = S.R0
        -- 0x000433d0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4340c else S.pc = 0x433d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x433c8] = 3

EsoDoom.AotBlocks[0x433d4] = function(S)
        -- 0x000433d4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000433d8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000433dc LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000433e0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000433e4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000433e8 JAL
        S.pc = 0x43250
        return
end
EsoDoom.AotBlockInsnCounts[0x433d4] = 6

EsoDoom.AotBlocks[0x433ec] = function(S)
        -- 0x000433ec LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000433f0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000433f4 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000433f8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000433fc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00043400 JAL
        S.pc = 0x43250
        return
end
EsoDoom.AotBlockInsnCounts[0x433ec] = 6

EsoDoom.AotBlocks[0x43404] = function(S)
        -- 0x00043404 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00043408 JAL
        S.pc = 0x433a8
        return
end
EsoDoom.AotBlockInsnCounts[0x43404] = 2

EsoDoom.AotBlocks[0x4340c] = function(S)
        -- 0x0004340c LW
        S.R10 = S.mem[(S.R3 + (544))] or 0
        -- 0x00043410 JAL
        S.R1 = 0x43414
        S.pc = 0x442b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4340c] = 2

EsoDoom.AotBlocks[0x43414] = function(S)
        -- 0x00043414 LW
        S.R12 = S.mem[(S.R3 + (500))] or 0
        -- 0x00043418 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004341c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043420 JAL
        S.R1 = 0x43424
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x43414] = 4

EsoDoom.AotBlocks[0x43424] = function(S)
        -- 0x00043424 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00043428 BNE
        if S.R15 ~= S.R0 then S.pc = 0x43454 else S.pc = 0x4342c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43424] = 2

EsoDoom.AotBlocks[0x4342c] = function(S)
        -- 0x0004342c JAL
        S.R1 = 0x43430
        S.pc = 0x442c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4342c] = 1

EsoDoom.AotBlocks[0x43430] = function(S)
        -- 0x00043430 LW
        S.R12 = S.mem[(S.R3 + (544))] or 0
        -- 0x00043434 ADDI
        S.R16 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x00043438 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004343c ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00043440 ADDI
        S.R13 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00043444 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043448 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004344c JAL
        S.R1 = 0x43450
        S.pc = 0x43a08
        return
end
EsoDoom.AotBlockInsnCounts[0x43430] = 8

EsoDoom.AotBlocks[0x43434] = function(S)
        -- 0x00043434 ADDI
        S.R16 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x00043438 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004343c ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00043440 ADDI
        S.R13 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00043444 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043448 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004344c JAL
        S.R1 = 0x43450
        S.pc = 0x43a08
        return
end
EsoDoom.AotBlockInsnCounts[0x43434] = 7

EsoDoom.AotBlocks[0x43450] = function(S)
        -- 0x00043450 JAL
        S.pc = 0x433d4
        return
end
EsoDoom.AotBlockInsnCounts[0x43450] = 1

EsoDoom.AotBlocks[0x43454] = function(S)
        -- 0x00043454 LW
        S.R12 = S.mem[(S.R3 + (492))] or 0
        -- 0x00043458 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004345c ADDI
        S.R10 = BitAnd((S.R0 + (143)), 0xFFFFFFFF)
        -- 0x00043460 JAL
        S.R1 = 0x43464
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x43454] = 4

EsoDoom.AotBlocks[0x43464] = function(S)
        -- 0x00043464 JAL
        S.pc = 0x4342c
        return
end
EsoDoom.AotBlockInsnCounts[0x43464] = 1

EsoDoom.AotBlocks[0x43468] = function(S)
        -- 0x00043468 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0004346c SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00043470 LW
        S.R12 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043474 LUI
        S.R15 = 0x484000
        -- 0x00043478 ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0004347c LW
        S.R14 = S.mem[(S.R12 + (120))] or 0
        -- 0x00043480 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00043484 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00043488 SLLI
        S.R13 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0004348c ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00043490 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00043494 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00043498 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004349c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x000434a0 ADDI
        S.R14 = BitAnd((S.R14 + (41)), 0xFFFFFFFF)
        -- 0x000434a4 LUI
        S.R20 = 0x4cc000
        -- 0x000434a8 LUI
        S.R9 = 0x4cb000
        -- 0x000434ac SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000434b0 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x000434b4 ADDI
        S.R10 = BitAnd((S.R9 + (1964)), 0xFFFFFFFF)
        -- 0x000434b8 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x000434bc ADDI
        S.R13 = BitAnd((S.R20 + (-1820)), 0xFFFFFFFF)
        -- 0x000434c0 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000434c4 ADDI
        S.R12 = BitAnd((S.R0 + (171)), 0xFFFFFFFF)
        -- 0x000434c8 ADDI
        S.R11 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000434cc SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000434d0 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000434d4 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000434d8 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x000434dc SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x000434e0 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x000434e4 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x000434e8 SW
        S.mem[(S.R2 + (0))] = S.R26
        -- 0x000434ec JAL
        S.R1 = 0x434f0
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x43468] = 34

EsoDoom.AotBlocks[0x434f0] = function(S)
        -- 0x000434f0 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000434f4 LW
        S.R16 = S.mem[(S.R3 + (496))] or 0
        -- 0x000434f8 LW
        S.R15 = S.mem[(S.R14 + (120))] or 0
        -- 0x000434fc ADDI
        S.R9 = BitAnd((S.R9 + (1964)), 0xFFFFFFFF)
        -- 0x00043500 LUI
        S.R10 = 0x4cb000
        -- 0x00043504 SW
        S.mem[(S.R9 + (28))] = S.R15
        -- 0x00043508 ADDI
        S.R14 = BitAnd((S.R14 + (40)), 0xFFFFFFFF)
        -- 0x0004350c ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043510 ADDI
        S.R13 = BitAnd((S.R20 + (-1820)), 0xFFFFFFFF)
        -- 0x00043514 ADDI
        S.R10 = BitAnd((S.R10 + (1896)), 0xFFFFFFFF)
        -- 0x00043518 ADDI
        S.R12 = BitAnd((S.R0 + (171)), 0xFFFFFFFF)
        -- 0x0004351c ADDI
        S.R11 = BitAnd((S.R0 + (90)), 0xFFFFFFFF)
        -- 0x00043520 JAL
        S.R1 = 0x43524
        S.pc = 0x41d64
        return
end
EsoDoom.AotBlockInsnCounts[0x434f0] = 13

EsoDoom.AotBlocks[0x43524] = function(S)
        -- 0x00043524 LW
        S.R13 = S.mem[(S.R3 + (488))] or 0
        -- 0x00043528 LUI
        S.R10 = 0x4cb000
        -- 0x0004352c ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043530 ADDI
        S.R14 = BitAnd((S.R3 + (512)), 0xFFFFFFFF)
        -- 0x00043534 ADDI
        S.R10 = BitAnd((S.R10 + (1868)), 0xFFFFFFFF)
        -- 0x00043538 ADDI
        S.R12 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x0004353c ADDI
        S.R11 = BitAnd((S.R0 + (104)), 0xFFFFFFFF)
        -- 0x00043540 LUI
        S.R24 = 0x4cb000
        -- 0x00043544 LUI
        S.R23 = 0x4cb000
        -- 0x00043548 LUI
        S.R9 = 0xaaaab000
        -- 0x0004354c JAL
        S.R1 = 0x43550
        S.pc = 0x41f78
        return
end
EsoDoom.AotBlockInsnCounts[0x43524] = 11

EsoDoom.AotBlocks[0x43550] = function(S)
        -- 0x00043550 ADDI
        S.R24 = BitAnd((S.R24 + (1700)), 0xFFFFFFFF)
        -- 0x00043554 ADDI
        S.R23 = BitAnd((S.R23 + (1996)), 0xFFFFFFFF)
        -- 0x00043558 ADDI
        S.R18 = BitAnd((S.R3 + (508)), 0xFFFFFFFF)
        -- 0x0004355c ADDI
        S.R9 = BitAnd((S.R9 + (-1365)), 0xFFFFFFFF)
        -- 0x00043560 ADDI
        S.R26 = BitAnd((S.R0 + (132)), 0xFFFFFFFF)
        -- 0x00043564 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043568 ADDI
        S.R19 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004356c MULHU
        S.R11 = math.floor((S.R22 * S.R9) / 0x100000000)
        -- 0x00043570 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043574 ADDI
        S.R13 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00043578 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004357c ADD
        S.R14 = BitAnd((S.R14 + S.R26), 0xFFFFFFFF)
        -- 0x00043580 ADDI
        S.R15 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043584 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00043588 ADDI
        S.R24 = BitAnd((S.R24 + (28)), 0xFFFFFFFF)
        -- 0x0004358c ADDI
        S.R23 = BitAnd((S.R23 + (8)), 0xFFFFFFFF)
        -- 0x00043590 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x00043594 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xfffffffe)
        -- 0x00043598 ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0004359c SUB
        S.R11 = BitAnd((S.R22 - S.R11), 0xFFFFFFFF)
        -- 0x000435a0 SLLI
        S.R16 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000435a4 ADD
        S.R11 = BitAnd((S.R16 + S.R11), 0xFFFFFFFF)
        -- 0x000435a8 SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x000435ac ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xa)
        -- 0x000435b0 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x000435b4 ADDI
        S.R12 = BitAnd((S.R12 + (172)), 0xFFFFFFFF)
        -- 0x000435b8 ADDI
        S.R11 = BitAnd((S.R11 + (111)), 0xFFFFFFFF)
        -- 0x000435bc ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x000435c0 JAL
        S.R1 = 0x435c4
        S.pc = 0x41e00
        return
end
EsoDoom.AotBlockInsnCounts[0x43550] = 29

EsoDoom.AotBlocks[0x4356c] = function(S)
        -- 0x0004356c MULHU
        S.R11 = math.floor((S.R22 * S.R9) / 0x100000000)
        -- 0x00043570 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043574 ADDI
        S.R13 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00043578 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004357c ADD
        S.R14 = BitAnd((S.R14 + S.R26), 0xFFFFFFFF)
        -- 0x00043580 ADDI
        S.R15 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043584 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00043588 ADDI
        S.R24 = BitAnd((S.R24 + (28)), 0xFFFFFFFF)
        -- 0x0004358c ADDI
        S.R23 = BitAnd((S.R23 + (8)), 0xFFFFFFFF)
        -- 0x00043590 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x00043594 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xfffffffe)
        -- 0x00043598 ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0004359c SUB
        S.R11 = BitAnd((S.R22 - S.R11), 0xFFFFFFFF)
        -- 0x000435a0 SLLI
        S.R16 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000435a4 ADD
        S.R11 = BitAnd((S.R16 + S.R11), 0xFFFFFFFF)
        -- 0x000435a8 SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x000435ac ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xa)
        -- 0x000435b0 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x000435b4 ADDI
        S.R12 = BitAnd((S.R12 + (172)), 0xFFFFFFFF)
        -- 0x000435b8 ADDI
        S.R11 = BitAnd((S.R11 + (111)), 0xFFFFFFFF)
        -- 0x000435bc ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x000435c0 JAL
        S.R1 = 0x435c4
        S.pc = 0x41e00
        return
end
EsoDoom.AotBlockInsnCounts[0x4356c] = 22

EsoDoom.AotBlocks[0x435c4] = function(S)
        -- 0x000435c4 BNE
        if S.R22 ~= S.R19 then S.pc = 0x4356c else S.pc = 0x435c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x435c4] = 1

EsoDoom.AotBlocks[0x435c8] = function(S)
        -- 0x000435c8 LUI
        S.R10 = 0x4cb000
        -- 0x000435cc ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000435d0 ADDI
        S.R13 = BitAnd((S.R20 + (-1820)), 0xFFFFFFFF)
        -- 0x000435d4 ADDI
        S.R15 = BitAnd((S.R3 + (504)), 0xFFFFFFFF)
        -- 0x000435d8 ADDI
        S.R14 = BitAnd((S.R3 + (484)), 0xFFFFFFFF)
        -- 0x000435dc ADDI
        S.R10 = BitAnd((S.R10 + (1932)), 0xFFFFFFFF)
        -- 0x000435e0 ADDI
        S.R12 = BitAnd((S.R0 + (171)), 0xFFFFFFFF)
        -- 0x000435e4 ADDI
        S.R11 = BitAnd((S.R0 + (138)), 0xFFFFFFFF)
        -- 0x000435e8 JAL
        S.R1 = 0x435ec
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x435c8] = 9

EsoDoom.AotBlocks[0x435ec] = function(S)
        -- 0x000435ec LUI
        S.R13 = 0x4cb000
        -- 0x000435f0 LUI
        S.R10 = 0x4cb000
        -- 0x000435f4 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x000435f8 ADDI
        S.R14 = BitAnd((S.R3 + (476)), 0xFFFFFFFF)
        -- 0x000435fc ADDI
        S.R13 = BitAnd((S.R13 + (2044)), 0xFFFFFFFF)
        -- 0x00043600 ADDI
        S.R10 = BitAnd((S.R10 + (1672)), 0xFFFFFFFF)
        -- 0x00043604 ADDI
        S.R12 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x00043608 ADDI
        S.R11 = BitAnd((S.R0 + (143)), 0xFFFFFFFF)
        -- 0x0004360c JAL
        S.R1 = 0x43610
        S.pc = 0x41e00
        return
end
EsoDoom.AotBlockInsnCounts[0x435ec] = 9

EsoDoom.AotBlocks[0x43610] = function(S)
        -- 0x00043610 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043614 LW
        S.R16 = S.mem[(S.R3 + (496))] or 0
        -- 0x00043618 LUI
        S.R10 = 0x4cb000
        -- 0x0004361c ADDI
        S.R13 = BitAnd((S.R20 + (-1820)), 0xFFFFFFFF)
        -- 0x00043620 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043624 ADDI
        S.R14 = BitAnd((S.R14 + (44)), 0xFFFFFFFF)
        -- 0x00043628 ADDI
        S.R10 = BitAnd((S.R10 + (1552)), 0xFFFFFFFF)
        -- 0x0004362c ADDI
        S.R12 = BitAnd((S.R0 + (171)), 0xFFFFFFFF)
        -- 0x00043630 ADDI
        S.R11 = BitAnd((S.R0 + (221)), 0xFFFFFFFF)
        -- 0x00043634 JAL
        S.R1 = 0x43638
        S.pc = 0x41d64
        return
end
EsoDoom.AotBlockInsnCounts[0x43610] = 10

EsoDoom.AotBlocks[0x43638] = function(S)
        -- 0x00043638 LUI
        S.R9 = 0x4cc000
        -- 0x0004363c LUI
        S.R14 = 0x4cb000
        -- 0x00043640 LUI
        S.R10 = 0x4cb000
        -- 0x00043644 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043648 ADDI
        S.R13 = BitAnd((S.R9 + (-1884)), 0xFFFFFFFF)
        -- 0x0004364c ADDI
        S.R14 = BitAnd((S.R14 + (1248)), 0xFFFFFFFF)
        -- 0x00043650 ADDI
        S.R10 = BitAnd((S.R10 + (1588)), 0xFFFFFFFF)
        -- 0x00043654 ADDI
        S.R12 = BitAnd((S.R0 + (171)), 0xFFFFFFFF)
        -- 0x00043658 ADDI
        S.R11 = BitAnd((S.R0 + (239)), 0xFFFFFFFF)
        -- 0x0004365c JAL
        S.R1 = 0x43660
        S.pc = 0x41e00
        return
end
EsoDoom.AotBlockInsnCounts[0x43638] = 10

EsoDoom.AotBlocks[0x43660] = function(S)
        -- 0x00043660 LUI
        S.R14 = 0x4cb000
        -- 0x00043664 LUI
        S.R10 = 0x4cb000
        -- 0x00043668 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x0004366c ADDI
        S.R13 = BitAnd((S.R9 + (-1884)), 0xFFFFFFFF)
        -- 0x00043670 ADDI
        S.R14 = BitAnd((S.R14 + (1252)), 0xFFFFFFFF)
        -- 0x00043674 ADDI
        S.R10 = BitAnd((S.R10 + (1616)), 0xFFFFFFFF)
        -- 0x00043678 ADDI
        S.R12 = BitAnd((S.R0 + (181)), 0xFFFFFFFF)
        -- 0x0004367c ADDI
        S.R11 = BitAnd((S.R0 + (239)), 0xFFFFFFFF)
        -- 0x00043680 JAL
        S.R1 = 0x43684
        S.pc = 0x41e00
        return
end
EsoDoom.AotBlockInsnCounts[0x43660] = 9

EsoDoom.AotBlocks[0x43684] = function(S)
        -- 0x00043684 LUI
        S.R14 = 0x4cb000
        -- 0x00043688 LUI
        S.R10 = 0x4cb000
        -- 0x0004368c ADDI
        S.R13 = BitAnd((S.R9 + (-1884)), 0xFFFFFFFF)
        -- 0x00043690 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043694 ADDI
        S.R14 = BitAnd((S.R14 + (1256)), 0xFFFFFFFF)
        -- 0x00043698 ADDI
        S.R10 = BitAnd((S.R10 + (1644)), 0xFFFFFFFF)
        -- 0x0004369c ADDI
        S.R12 = BitAnd((S.R0 + (191)), 0xFFFFFFFF)
        -- 0x000436a0 ADDI
        S.R11 = BitAnd((S.R0 + (239)), 0xFFFFFFFF)
        -- 0x000436a4 JAL
        S.R1 = 0x436a8
        S.pc = 0x41e00
        return
end
EsoDoom.AotBlockInsnCounts[0x43684] = 9

EsoDoom.AotBlocks[0x436a8] = function(S)
        -- 0x000436a8 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000436ac LUI
        S.R9 = 0x4cc000
        -- 0x000436b0 LUI
        S.R10 = 0x4cb000
        -- 0x000436b4 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x000436b8 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x000436bc ADDI
        S.R14 = BitAnd((S.R14 + (164)), 0xFFFFFFFF)
        -- 0x000436c0 ADDI
        S.R10 = BitAnd((S.R10 + (1424)), 0xFFFFFFFF)
        -- 0x000436c4 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000436c8 ADDI
        S.R12 = BitAnd((S.R0 + (173)), 0xFFFFFFFF)
        -- 0x000436cc ADDI
        S.R11 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x000436d0 JAL
        S.R1 = 0x436d4
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x436a8] = 11

EsoDoom.AotBlocks[0x436d4] = function(S)
        -- 0x000436d4 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000436d8 LUI
        S.R10 = 0x4cb000
        -- 0x000436dc ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x000436e0 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x000436e4 ADDI
        S.R14 = BitAnd((S.R14 + (168)), 0xFFFFFFFF)
        -- 0x000436e8 ADDI
        S.R10 = BitAnd((S.R10 + (1456)), 0xFFFFFFFF)
        -- 0x000436ec ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000436f0 ADDI
        S.R12 = BitAnd((S.R0 + (179)), 0xFFFFFFFF)
        -- 0x000436f4 ADDI
        S.R11 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x000436f8 JAL
        S.R1 = 0x436fc
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x436d4] = 10

EsoDoom.AotBlocks[0x436fc] = function(S)
        -- 0x000436fc LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043700 LUI
        S.R10 = 0x4cb000
        -- 0x00043704 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043708 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x0004370c ADDI
        S.R14 = BitAnd((S.R14 + (172)), 0xFFFFFFFF)
        -- 0x00043710 ADDI
        S.R10 = BitAnd((S.R10 + (1488)), 0xFFFFFFFF)
        -- 0x00043714 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00043718 ADDI
        S.R12 = BitAnd((S.R0 + (191)), 0xFFFFFFFF)
        -- 0x0004371c ADDI
        S.R11 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x00043720 JAL
        S.R1 = 0x43724
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x436fc] = 10

EsoDoom.AotBlocks[0x43724] = function(S)
        -- 0x00043724 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043728 LUI
        S.R10 = 0x4cb000
        -- 0x0004372c ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043730 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x00043734 ADDI
        S.R14 = BitAnd((S.R14 + (176)), 0xFFFFFFFF)
        -- 0x00043738 ADDI
        S.R10 = BitAnd((S.R10 + (1520)), 0xFFFFFFFF)
        -- 0x0004373c ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00043740 ADDI
        S.R12 = BitAnd((S.R0 + (185)), 0xFFFFFFFF)
        -- 0x00043744 ADDI
        S.R11 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x00043748 JAL
        S.R1 = 0x4374c
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x43724] = 10

EsoDoom.AotBlocks[0x4374c] = function(S)
        -- 0x0004374c LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043750 LUI
        S.R10 = 0x4cb000
        -- 0x00043754 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043758 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x0004375c ADDI
        S.R14 = BitAnd((S.R14 + (180)), 0xFFFFFFFF)
        -- 0x00043760 ADDI
        S.R10 = BitAnd((S.R10 + (1296)), 0xFFFFFFFF)
        -- 0x00043764 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00043768 ADDI
        S.R12 = BitAnd((S.R0 + (173)), 0xFFFFFFFF)
        -- 0x0004376c ADDI
        S.R11 = BitAnd((S.R0 + (314)), 0xFFFFFFFF)
        -- 0x00043770 JAL
        S.R1 = 0x43774
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x4374c] = 10

EsoDoom.AotBlocks[0x43774] = function(S)
        -- 0x00043774 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043778 LUI
        S.R10 = 0x4cb000
        -- 0x0004377c ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043780 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x00043784 ADDI
        S.R14 = BitAnd((S.R14 + (184)), 0xFFFFFFFF)
        -- 0x00043788 ADDI
        S.R10 = BitAnd((S.R10 + (1328)), 0xFFFFFFFF)
        -- 0x0004378c ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00043790 ADDI
        S.R12 = BitAnd((S.R0 + (179)), 0xFFFFFFFF)
        -- 0x00043794 ADDI
        S.R11 = BitAnd((S.R0 + (314)), 0xFFFFFFFF)
        -- 0x00043798 JAL
        S.R1 = 0x4379c
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x43774] = 10

EsoDoom.AotBlocks[0x4379c] = function(S)
        -- 0x0004379c LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000437a0 LUI
        S.R10 = 0x4cb000
        -- 0x000437a4 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x000437a8 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x000437ac ADDI
        S.R14 = BitAnd((S.R14 + (188)), 0xFFFFFFFF)
        -- 0x000437b0 ADDI
        S.R10 = BitAnd((S.R10 + (1360)), 0xFFFFFFFF)
        -- 0x000437b4 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000437b8 ADDI
        S.R12 = BitAnd((S.R0 + (191)), 0xFFFFFFFF)
        -- 0x000437bc ADDI
        S.R11 = BitAnd((S.R0 + (314)), 0xFFFFFFFF)
        -- 0x000437c0 JAL
        S.R1 = 0x437c4
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x4379c] = 10

EsoDoom.AotBlocks[0x437c4] = function(S)
        -- 0x000437c4 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000437c8 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x000437cc LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000437d0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000437d4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000437d8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000437dc LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000437e0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000437e4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000437e8 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x000437ec LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x000437f0 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x000437f4 LW
        S.R26 = S.mem[(S.R2 + (0))] or 0
        -- 0x000437f8 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x000437fc LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00043800 LUI
        S.R10 = 0x4cb000
        -- 0x00043804 ADDI
        S.R14 = BitAnd((S.R14 + (192)), 0xFFFFFFFF)
        -- 0x00043808 ADDI
        S.R10 = BitAnd((S.R10 + (1392)), 0xFFFFFFFF)
        -- 0x0004380c ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00043810 ADDI
        S.R12 = BitAnd((S.R0 + (185)), 0xFFFFFFFF)
        -- 0x00043814 ADDI
        S.R11 = BitAnd((S.R0 + (314)), 0xFFFFFFFF)
        -- 0x00043818 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004381c JAL
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x437c4] = 23

EsoDoom.AotBlocks[0x43820] = function(S)
        -- 0x00043820 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00043824 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00043828 LW
        S.R15 = S.mem[(S.R3 + (-1368))] or 0
        -- 0x0004382c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00043830 BEQ
        if S.R15 == S.R0 then S.pc = 0x43904 else S.pc = 0x43834 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43820] = 5

EsoDoom.AotBlocks[0x43834] = function(S)
        -- 0x00043834 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00043838 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004383c LUI
        S.R15 = 0x498000
        -- 0x00043840 SLLI
        S.R13 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00043844 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00043848 SW
        S.mem[(S.R3 + (520))] = S.R11
        -- 0x0004384c SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00043850 ADDI
        S.R15 = BitAnd((S.R15 + (-44)), 0xFFFFFFFF)
        -- 0x00043854 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00043858 SW
        S.mem[(S.R3 + (476))] = S.R0
        -- 0x0004385c LW
        S.R30 = S.mem[(S.R15 + (0))] or 0
        -- 0x00043860 LW
        S.R29 = S.mem[(S.R15 + (4))] or 0
        -- 0x00043864 LW
        S.R28 = S.mem[(S.R15 + (8))] or 0
        -- 0x00043868 LW
        S.R6 = S.mem[(S.R15 + (12))] or 0
        -- 0x0004386c LW
        S.R17 = S.mem[(S.R15 + (16))] or 0
        -- 0x00043870 LW
        S.R16 = S.mem[(S.R15 + (20))] or 0
        -- 0x00043874 LW
        S.R10 = S.mem[(S.R15 + (24))] or 0
        -- 0x00043878 LW
        S.R12 = S.mem[(S.R15 + (28))] or 0
        -- 0x0004387c LUI
        S.R14 = 0x4cb000
        -- 0x00043880 ADDI
        S.R14 = BitAnd((S.R14 + (1260)), 0xFFFFFFFF)
        -- 0x00043884 SW
        S.mem[(S.R14 + (0))] = S.R30
        -- 0x00043888 SW
        S.mem[(S.R14 + (8))] = S.R28
        -- 0x0004388c SW
        S.mem[(S.R14 + (12))] = S.R6
        -- 0x00043890 SW
        S.mem[(S.R14 + (16))] = S.R17
        -- 0x00043894 SW
        S.mem[(S.R14 + (20))] = S.R16
        -- 0x00043898 SW
        S.mem[(S.R14 + (24))] = S.R10
        -- 0x0004389c SW
        S.mem[(S.R14 + (28))] = S.R12
        -- 0x000438a0 SW
        S.mem[(S.R14 + (4))] = S.R29
        -- 0x000438a4 LW
        S.R29 = S.mem[(S.R15 + (32))] or 0
        -- 0x000438a8 LUI
        S.R12 = 0x498000
        -- 0x000438ac ADDI
        S.R15 = BitAnd((S.R12 + (-172)), 0xFFFFFFFF)
        -- 0x000438b0 LUI
        S.R12 = 0x4cb000
        -- 0x000438b4 ADDI
        S.R12 = BitAnd((S.R12 + (1248)), 0xFFFFFFFF)
        -- 0x000438b8 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000438bc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000438c0 SW
        S.mem[(S.R3 + (540))] = S.R13
        -- 0x000438c4 SW
        S.mem[(S.R14 + (32))] = S.R29
        -- 0x000438c8 SW
        S.mem[(S.R3 + (536))] = S.R11
        -- 0x000438cc SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x000438d0 SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x000438d4 SW
        S.mem[(S.R12 + (8))] = S.R15
        -- 0x000438d8 SW
        S.mem[(S.R3 + (468))] = S.R15
        -- 0x000438dc SW
        S.mem[(S.R3 + (-1364))] = S.R15
        -- 0x000438e0 SW
        S.mem[(S.R3 + (528))] = S.R0
        -- 0x000438e4 SW
        S.mem[(S.R3 + (516))] = S.R0
        -- 0x000438e8 JAL
        S.R1 = 0x438ec
        S.pc = 0x41af8
        return
end
EsoDoom.AotBlockInsnCounts[0x43834] = 46

EsoDoom.AotBlocks[0x438ec] = function(S)
        -- 0x000438ec JAL
        S.R1 = 0x438f0
        S.pc = 0x43468
        return
end
EsoDoom.AotBlockInsnCounts[0x438ec] = 1

EsoDoom.AotBlocks[0x438f0] = function(S)
        -- 0x000438f0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000438f4 SW
        S.mem[(S.R3 + (-1368))] = S.R0
        -- 0x000438f8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000438fc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00043900 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x438f0] = 5

EsoDoom.AotBlocks[0x43904] = function(S)
        -- 0x00043904 LW
        S.R10 = S.mem[(S.R3 + (532))] or 0
        -- 0x00043908 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004390c JAL
        S.R1 = 0x43910
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x43904] = 3

EsoDoom.AotBlocks[0x43910] = function(S)
        -- 0x00043910 JAL
        S.R1 = 0x43914
        S.pc = 0x4b70c
        return
end
EsoDoom.AotBlockInsnCounts[0x43910] = 1

EsoDoom.AotBlocks[0x43914] = function(S)
        -- 0x00043914 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00043918 SW
        S.mem[(S.R3 + (-1368))] = S.R15
        -- 0x0004391c JAL
        S.pc = 0x43834
        return
end
EsoDoom.AotBlockInsnCounts[0x43914] = 3

EsoDoom.AotBlocks[0x43920] = function(S)
        -- 0x00043920 LUI
        S.R10 = 0x64000
        -- 0x00043924 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00043928 ADDI
        S.R10 = BitAnd((S.R10 + (-224)), 0xFFFFFFFF)
        -- 0x0004392c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00043930 JAL
        S.R1 = 0x43934
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x43920] = 5

EsoDoom.AotBlocks[0x43934] = function(S)
        -- 0x00043934 SW
        S.mem[(S.R3 + (532))] = S.R10
        -- 0x00043938 JAL
        S.R1 = 0x4393c
        S.pc = 0x420ec
        return
end
EsoDoom.AotBlockInsnCounts[0x43934] = 2

EsoDoom.AotBlocks[0x4393c] = function(S)
        -- 0x0004393c LUI
        S.R10 = 0x3000
        -- 0x00043940 ADDI
        S.R10 = BitAnd((S.R10 + (-2048)), 0xFFFFFFFF)
        -- 0x00043944 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043948 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004394c JAL
        S.R1 = 0x43950
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x4393c] = 5

EsoDoom.AotBlocks[0x43950] = function(S)
        -- 0x00043950 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043954 SW
        S.mem[(S.R3 + (544))] = S.R10
        -- 0x00043958 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004395c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43950] = 4

EsoDoom.AotBlocks[0x43960] = function(S)
        -- 0x00043960 ADDI
        S.R15 = BitAnd((S.R0 + (511)), 0xFFFFFFFF)
        -- 0x00043964 BGEU
        if S.R15 >= S.R11 then S.pc = 0x4398c else S.pc = 0x43968 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43960] = 2

EsoDoom.AotBlocks[0x43968] = function(S)
        -- 0x00043968 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004396c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 8), 0xFFFFFFFF)
        -- 0x00043970 DIVU
        do local a = S.R10; local b = S.R11; local r
          if b == 0 then r = 0xFFFFFFFF
          else r = math.floor(a / b) end
          S.R10 = r end
        -- 0x00043974 LUI
        S.R15 = 0x1000
        -- 0x00043978 ADDI
        S.R15 = BitAnd((S.R15 + (-2048)), 0xFFFFFFFF)
        -- 0x0004397c BLTU
        if S.R15 < S.R10 then S.pc = 0x43984 else S.pc = 0x43980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43968] = 6

EsoDoom.AotBlocks[0x43980] = function(S)
        -- 0x00043980 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43980] = 1

EsoDoom.AotBlocks[0x43984] = function(S)
        -- 0x00043984 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00043988 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43984] = 2

EsoDoom.AotBlocks[0x4398c] = function(S)
        -- 0x0004398c LUI
        S.R10 = 0x1000
        -- 0x00043990 ADDI
        S.R10 = BitAnd((S.R10 + (-2048)), 0xFFFFFFFF)
        -- 0x00043994 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4398c] = 3

EsoDoom.AotBlocks[0x43998] = function(S)
        -- 0x00043998 LW
        S.R14 = S.mem[(S.R3 + (552))] or 0
        -- 0x0004399c LW
        S.R15 = S.mem[(S.R3 + (752))] or 0
        -- 0x000439a0 BEQ
        if S.R14 == S.R15 then S.pc = 0x439a8 else S.pc = 0x439a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43998] = 3

EsoDoom.AotBlocks[0x439a4] = function(S)
        -- 0x000439a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x439a4] = 1

EsoDoom.AotBlocks[0x439a8] = function(S)
        -- 0x000439a8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000439ac LUI
        S.R14 = 0x4cc000
        -- 0x000439b0 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x000439b4 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000439b8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000439bc ADDI
        S.R10 = BitAnd((S.R14 + (-1780)), 0xFFFFFFFF)
        -- 0x000439c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000439c4 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000439c8 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x000439cc SW
        S.mem[(S.R2 + (0))] = S.R11
        -- 0x000439d0 JAL
        S.R1 = 0x439d4
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x439a8] = 11

EsoDoom.AotBlocks[0x439d4] = function(S)
        -- 0x000439d4 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x000439d8 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x000439dc LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x000439e0 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000439e4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000439e8 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x000439ec ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000439f0 LUI
        S.R14 = 0x4cc000
        -- 0x000439f4 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000439f8 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x000439fc ADDI
        S.R10 = BitAnd((S.R14 + (-1780)), 0xFFFFFFFF)
        -- 0x00043a00 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00043a04 JAL
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x439d4] = 13

EsoDoom.AotBlocks[0x43a08] = function(S)
        -- 0x00043a08 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00043a0c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00043a10 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00043a14 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x00043a18 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R20), 0xFFFFFFFF)
        -- 0x00043a1c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00043a20 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00043a24 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00043a28 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00043a2c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00043a30 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00043a34 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00043a38 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00043a3c ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00043a40 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00043a44 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00043a48 ADDI
        S.R22 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00043a4c ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00043a50 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43a60 else S.pc = 0x43a54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43a08] = 19

EsoDoom.AotBlocks[0x43a54] = function(S)
        -- 0x00043a54 ADD
        S.R14 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x00043a58 ADDI
        S.R13 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00043a5c BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43af4 else S.pc = 0x43a60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43a54] = 3

EsoDoom.AotBlocks[0x43a60] = function(S)
        -- 0x00043a60 LUI
        S.R10 = 0x6a000
        -- 0x00043a64 ADDI
        S.R10 = BitAnd((S.R10 + (296)), 0xFFFFFFFF)
        -- 0x00043a68 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00043a6c JAL
        S.R1 = 0x43a70
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x43a60] = 4

EsoDoom.AotBlocks[0x43a70] = function(S)
        -- 0x00043a70 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043a74 LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043a78 LW
        S.R12 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043a7c BEQ
        if S.R9 == S.R12 then S.pc = 0x43b14 else S.pc = 0x43a80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43a70] = 4

EsoDoom.AotBlocks[0x43a74] = function(S)
        -- 0x00043a74 LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043a78 LW
        S.R12 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043a7c BEQ
        if S.R9 == S.R12 then S.pc = 0x43b14 else S.pc = 0x43a80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43a74] = 3

EsoDoom.AotBlocks[0x43a80] = function(S)
        -- 0x00043a80 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43acc else S.pc = 0x43a84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43a80] = 1

EsoDoom.AotBlocks[0x43a84] = function(S)
        -- 0x00043a84 SLLI
        S.R11 = BitAnd((S.R20 * 4), 0xFFFFFFFF)
        -- 0x00043a88 SLLI
        S.R14 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00043a8c ADD
        S.R11 = BitAnd((S.R11 + S.R20), 0xFFFFFFFF)
        -- 0x00043a90 ADD
        S.R14 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x00043a94 SLLI
        S.R11 = BitAnd((S.R11 * 64), 0xFFFFFFFF)
        -- 0x00043a98 SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x00043a9c ADD
        S.R15 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x00043aa0 ADD
        S.R11 = BitAnd((S.R11 + S.R21), 0xFFFFFFFF)
        -- 0x00043aa4 ADD
        S.R18 = BitAnd((S.R22 + S.R11), 0xFFFFFFFF)
        -- 0x00043aa8 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00043aac ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043ab0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043ab4 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00043ab8 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00043abc JAL
        S.R1 = 0x43ac0
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x43a84] = 15

EsoDoom.AotBlocks[0x43aac] = function(S)
        -- 0x00043aac ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043ab0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043ab4 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00043ab8 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00043abc JAL
        S.R1 = 0x43ac0
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x43aac] = 5

EsoDoom.AotBlocks[0x43ac0] = function(S)
        -- 0x00043ac0 ADDI
        S.R18 = BitAnd((S.R18 + (320)), 0xFFFFFFFF)
        -- 0x00043ac4 ADDI
        S.R9 = BitAnd((S.R9 + (320)), 0xFFFFFFFF)
        -- 0x00043ac8 BNE
        if S.R8 ~= S.R0 then S.pc = 0x43aac else S.pc = 0x43acc end
        return
end
EsoDoom.AotBlockInsnCounts[0x43ac0] = 3

EsoDoom.AotBlocks[0x43acc] = function(S)
        -- 0x00043acc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00043ad0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00043ad4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00043ad8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00043adc LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00043ae0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00043ae4 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00043ae8 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00043aec ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00043af0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43acc] = 10

EsoDoom.AotBlocks[0x43af4] = function(S)
        -- 0x00043af4 ADD
        S.R14 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x00043af8 ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00043afc BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43a60 else S.pc = 0x43b00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43af4] = 3

EsoDoom.AotBlocks[0x43b00] = function(S)
        -- 0x00043b00 ADD
        S.R14 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00043b04 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43a60 else S.pc = 0x43b08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43b00] = 2

EsoDoom.AotBlocks[0x43b08] = function(S)
        -- 0x00043b08 ADD
        S.R14 = BitAnd((S.R8 + S.R16), 0xFFFFFFFF)
        -- 0x00043b0c BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43a74 else S.pc = 0x43b10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43b08] = 2

EsoDoom.AotBlocks[0x43b10] = function(S)
        -- 0x00043b10 JAL
        S.pc = 0x43a60
        return
end
EsoDoom.AotBlockInsnCounts[0x43b10] = 1

EsoDoom.AotBlocks[0x43b14] = function(S)
        -- 0x00043b14 LUI
        S.R9 = 0x4cc000
        -- 0x00043b18 ADDI
        S.R10 = BitAnd((S.R9 + (-1780)), 0xFFFFFFFF)
        -- 0x00043b1c ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00043b20 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043b24 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00043b28 JAL
        S.R1 = 0x43b2c
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x43b14] = 6

EsoDoom.AotBlocks[0x43b2c] = function(S)
        -- 0x00043b2c LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043b30 ADD
        S.R11 = BitAnd((S.R19 + S.R18), 0xFFFFFFFF)
        -- 0x00043b34 ADDI
        S.R10 = BitAnd((S.R9 + (-1780)), 0xFFFFFFFF)
        -- 0x00043b38 ADD
        S.R12 = BitAnd((S.R8 + S.R16), 0xFFFFFFFF)
        -- 0x00043b3c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00043b40 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00043b44 JAL
        S.R1 = 0x43b48
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x43b2c] = 7

EsoDoom.AotBlocks[0x43b48] = function(S)
        -- 0x00043b48 LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043b4c LW
        S.R14 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043b50 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043b54 BNE
        if S.R9 ~= S.R14 then S.pc = 0x43a80 else S.pc = 0x43b58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43b48] = 4

EsoDoom.AotBlocks[0x43b58] = function(S)
        -- 0x00043b58 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043b5c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00043b60 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00043b64 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00043b68 ADDI
        S.R15 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043b6c ADDI
        S.R13 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00043b70 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00043b74 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00043b78 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00043b7c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00043b80 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00043b84 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00043b88 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00043b8c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00043b90 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00043b94 JAL
        S.pc = 0x4ba3c
        return
end
EsoDoom.AotBlockInsnCounts[0x43b58] = 16

EsoDoom.AotBlocks[0x43b98] = function(S)
        -- 0x00043b98 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00043b9c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00043ba0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00043ba4 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00043ba8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00043bac LBU
        do local a = S.R12 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043bb0 ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00043bb4 LBU
        do local a = S.R12 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043bb8 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043bbc LBU
        do local a = S.R12 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043bc0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043bc4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043bc8 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00043bcc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00043bd0 LW
        S.R13 = S.mem[(S.R3 + (548))] or 0
        -- 0x00043bd4 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043bd8 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043bdc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00043be0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043be4 SUB
        S.R18 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00043be8 SUB
        S.R9 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00043bec BEQ
        if S.R13 == S.R0 then S.pc = 0x43c04 else S.pc = 0x43bf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43b98] = 22

EsoDoom.AotBlocks[0x43bf0] = function(S)
        -- 0x00043bf0 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043bf4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043bf8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043bfc JALR
        do local t = S.R13 + (0); S.R1 = 0x43c00; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43bf0] = 4

EsoDoom.AotBlocks[0x43c04] = function(S)
        -- 0x00043c04 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c08 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c0c LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c10 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c14 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00043c18 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00043c1c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00043c20 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00043c24 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00043c28 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043c2c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R18, S.R9), 0xFFFFFFFF)
        -- 0x00043c30 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00043c34 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00043c38 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43c48 else S.pc = 0x43c3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43c04] = 14

EsoDoom.AotBlocks[0x43c3c] = function(S)
        -- 0x00043c3c ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00043c40 ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00043c44 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43d28 else S.pc = 0x43c48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43c3c] = 3

EsoDoom.AotBlocks[0x43c48] = function(S)
        -- 0x00043c48 LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c4c LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c50 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c54 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c58 SLLI
        S.R16 = BitAnd((S.R16 * 256), 0xFFFFFFFF)
        -- 0x00043c5c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043c60 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R11), 0xFFFFFFFF)
        -- 0x00043c64 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00043c68 SLLI
        S.R16 = BitAnd((S.R16 * 65536), 0xFFFFFFFF)
        -- 0x00043c6c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043c70 LUI
        S.R10 = 0x6a000
        -- 0x00043c74 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043c78 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043c7c SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 16), 0xFFFFFFFF)
        -- 0x00043c80 ADDI
        S.R10 = BitAnd((S.R10 + (312)), 0xFFFFFFFF)
        -- 0x00043c84 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043c88 JAL
        S.R1 = 0x43c8c
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x43c48] = 17

EsoDoom.AotBlocks[0x43c8c] = function(S)
        -- 0x00043c8c LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c90 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c94 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c98 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c9c SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00043ca0 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00043ca4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00043ca8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00043cac SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00043cb0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043cb4 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00043cb8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00043cbc LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043cc0 LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043cc4 BEQ
        if S.R12 == S.R11 then S.pc = 0x43d38 else S.pc = 0x43cc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43c8c] = 15

EsoDoom.AotBlocks[0x43cbc] = function(S)
        -- 0x00043cbc LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043cc0 LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043cc4 BEQ
        if S.R12 == S.R11 then S.pc = 0x43d38 else S.pc = 0x43cc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43cbc] = 3

EsoDoom.AotBlocks[0x43cc8] = function(S)
        -- 0x00043cc8 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00043ccc ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00043cd0 SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x00043cd4 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00043cd8 ADDI
        S.R16 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043cdc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00043ce0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00043ce4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00043ce8 SUB
        S.R11 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00043cec ADD
        S.R13 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00043cf0 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043cf4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00043cf8 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00043cfc ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043d00 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043d04 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043d08 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00043d0c JAL
        S.pc = 0x4b9e0
        return
end
EsoDoom.AotBlockInsnCounts[0x43cc8] = 18

EsoDoom.AotBlocks[0x43d28] = function(S)
        -- 0x00043d28 ADD
        S.R15 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x00043d2c ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00043d30 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43cbc else S.pc = 0x43d34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43d28] = 3

EsoDoom.AotBlocks[0x43d34] = function(S)
        -- 0x00043d34 JAL
        S.pc = 0x43c48
        return
end
EsoDoom.AotBlockInsnCounts[0x43d34] = 1

EsoDoom.AotBlocks[0x43d38] = function(S)
        -- 0x00043d38 LUI
        S.R17 = 0x4cc000
        -- 0x00043d3c ADDI
        S.R10 = BitAnd((S.R17 + (-1780)), 0xFFFFFFFF)
        -- 0x00043d40 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043d44 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043d48 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00043d4c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00043d50 JAL
        S.R1 = 0x43d54
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x43d38] = 7

EsoDoom.AotBlocks[0x43d54] = function(S)
        -- 0x00043d54 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043d58 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00043d5c LUI
        S.R17 = 0x4cc000
        -- 0x00043d60 ADD
        S.R12 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x00043d64 ADD
        S.R11 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00043d68 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00043d6c ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00043d70 ADDI
        S.R10 = BitAnd((S.R17 + (-1780)), 0xFFFFFFFF)
        -- 0x00043d74 JAL
        S.R1 = 0x43d78
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x43d54] = 9

EsoDoom.AotBlocks[0x43d78] = function(S)
        -- 0x00043d78 LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043d7c LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043d80 JAL
        S.pc = 0x43cc8
        return
end
EsoDoom.AotBlockInsnCounts[0x43d78] = 3

EsoDoom.AotBlocks[0x43d84] = function(S)
        -- 0x00043d84 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00043d88 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00043d8c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00043d90 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00043d94 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00043d98 LBU
        do local a = S.R12 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043d9c ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00043da0 LBU
        do local a = S.R12 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043da4 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043da8 LBU
        do local a = S.R12 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043dac SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043db0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043db4 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00043db8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00043dbc LW
        S.R13 = S.mem[(S.R3 + (548))] or 0
        -- 0x00043dc0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043dc4 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043dc8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00043dcc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043dd0 SUB
        S.R18 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00043dd4 SUB
        S.R9 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00043dd8 BEQ
        if S.R13 == S.R0 then S.pc = 0x43df0 else S.pc = 0x43ddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x43d84] = 22

EsoDoom.AotBlocks[0x43ddc] = function(S)
        -- 0x00043ddc ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043de0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043de4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043de8 JALR
        do local t = S.R13 + (0); S.R1 = 0x43dec; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43ddc] = 4

EsoDoom.AotBlocks[0x43df0] = function(S)
        -- 0x00043df0 BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43e18 else S.pc = 0x43df4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43df0] = 1

EsoDoom.AotBlocks[0x43df4] = function(S)
        -- 0x00043df4 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043df8 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043dfc ADDI
        S.R15 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00043e00 SLLI
        S.R17 = BitAnd((S.R17 * 256), 0xFFFFFFFF)
        -- 0x00043e04 OR
        S.R17 = BitAnd(EsoDoom.BitOr(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00043e08 SLLI
        S.R17 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x00043e0c SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 16), 0xFFFFFFFF)
        -- 0x00043e10 ADD
        S.R14 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00043e14 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43f34 else S.pc = 0x43e18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43df4] = 9

EsoDoom.AotBlocks[0x43e18] = function(S)
        -- 0x00043e18 LUI
        S.R10 = 0x6a000
        -- 0x00043e1c ADDI
        S.R10 = BitAnd((S.R10 + (396)), 0xFFFFFFFF)
        -- 0x00043e20 JAL
        S.R1 = 0x43e24
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x43e18] = 3

EsoDoom.AotBlocks[0x43e24] = function(S)
        -- 0x00043e24 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e28 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e2c LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e30 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e34 SLLI
        S.R17 = BitAnd((S.R17 * 256), 0xFFFFFFFF)
        -- 0x00043e38 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043e3c OR
        S.R17 = BitAnd(EsoDoom.BitOr(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x00043e40 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00043e44 SLLI
        S.R17 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x00043e48 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043e4c SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 16), 0xFFFFFFFF)
        -- 0x00043e50 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043e54 LW
        S.R14 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043e58 LW
        S.R12 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043e5c BEQ
        if S.R14 == S.R12 then S.pc = 0x43f60 else S.pc = 0x43e60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43e24] = 15

EsoDoom.AotBlocks[0x43e54] = function(S)
        -- 0x00043e54 LW
        S.R14 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043e58 LW
        S.R12 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043e5c BEQ
        if S.R14 == S.R12 then S.pc = 0x43f60 else S.pc = 0x43e60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43e54] = 3

EsoDoom.AotBlocks[0x43e60] = function(S)
        -- 0x00043e60 BGE
        do local a = S.R0; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43f1c else S.pc = 0x43e64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43e60] = 1

EsoDoom.AotBlocks[0x43e64] = function(S)
        -- 0x00043e64 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00043e68 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00043e6c SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x00043e70 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00043e74 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00043e78 ADD
        S.R17 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00043e7c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00043e80 ADDI
        S.R6 = BitAnd((S.R17 + (-1)), 0xFFFFFFFF)
        -- 0x00043e84 ADDI
        S.R16 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00043e88 SUB
        S.R15 = BitAnd((S.R6 - S.R10), 0xFFFFFFFF)
        -- 0x00043e8c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00043e90 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00043e94 LBU
        do local a = S.R15 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e98 LBU
        do local a = S.R15 + (8); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e9c LBU
        do local a = S.R15 + (10); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ea0 LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ea4 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00043ea8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00043eac SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043eb0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043eb4 SLLI
        S.R11 = BitAnd((S.R11 * 16777216), 0xFFFFFFFF)
        -- 0x00043eb8 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00043ebc ADD
        S.R11 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x00043ec0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ec4 BEQ
        if S.R15 == S.R16 then S.pc = 0x43f14 else S.pc = 0x43ec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43e64] = 25

EsoDoom.AotBlocks[0x43e88] = function(S)
        -- 0x00043e88 SUB
        S.R15 = BitAnd((S.R6 - S.R10), 0xFFFFFFFF)
        -- 0x00043e8c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00043e90 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00043e94 LBU
        do local a = S.R15 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e98 LBU
        do local a = S.R15 + (8); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e9c LBU
        do local a = S.R15 + (10); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ea0 LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ea4 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00043ea8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00043eac SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043eb0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043eb4 SLLI
        S.R11 = BitAnd((S.R11 * 16777216), 0xFFFFFFFF)
        -- 0x00043eb8 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00043ebc ADD
        S.R11 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x00043ec0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ec4 BEQ
        if S.R15 == S.R16 then S.pc = 0x43f14 else S.pc = 0x43ec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43e88] = 16

EsoDoom.AotBlocks[0x43ec8] = function(S)
        -- 0x00043ec8 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ecc BEQ
        if S.R13 == S.R0 then S.pc = 0x43f04 else S.pc = 0x43ed0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43ec8] = 2

EsoDoom.AotBlocks[0x43ed0] = function(S)
        -- 0x00043ed0 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00043ed4 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00043ed8 ADDI
        S.R13 = BitAnd((S.R13 + (3)), 0xFFFFFFFF)
        -- 0x00043edc SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x00043ee0 ADD
        S.R13 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00043ee4 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00043ee8 ADDI
        S.R15 = BitAnd((S.R11 + (3)), 0xFFFFFFFF)
        -- 0x00043eec LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ef0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00043ef4 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x00043ef8 SB
        do local a = S.R14 + (-320)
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
        -- 0x00043efc BNE
        if S.R15 ~= S.R13 then S.pc = 0x43eec else S.pc = 0x43f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43ed0] = 12

EsoDoom.AotBlocks[0x43eec] = function(S)
        -- 0x00043eec LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ef0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00043ef4 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x00043ef8 SB
        do local a = S.R14 + (-320)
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
        -- 0x00043efc BNE
        if S.R15 ~= S.R13 then S.pc = 0x43eec else S.pc = 0x43f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43eec] = 5

EsoDoom.AotBlocks[0x43f00] = function(S)
        -- 0x00043f00 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f04 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00043f08 ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00043f0c LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f10 BNE
        if S.R15 ~= S.R16 then S.pc = 0x43ec8 else S.pc = 0x43f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f00] = 5

EsoDoom.AotBlocks[0x43f04] = function(S)
        -- 0x00043f04 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00043f08 ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00043f0c LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f10 BNE
        if S.R15 ~= S.R16 then S.pc = 0x43ec8 else S.pc = 0x43f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f04] = 4

EsoDoom.AotBlocks[0x43f14] = function(S)
        -- 0x00043f14 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00043f18 BNE
        if S.R10 ~= S.R17 then S.pc = 0x43e88 else S.pc = 0x43f1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f14] = 2

EsoDoom.AotBlocks[0x43f1c] = function(S)
        -- 0x00043f1c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00043f20 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00043f24 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00043f28 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00043f2c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00043f30 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f1c] = 6

EsoDoom.AotBlocks[0x43f34] = function(S)
        -- 0x00043f34 BLT
        do local a = S.R18; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43e18 else S.pc = 0x43f38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f34] = 1

EsoDoom.AotBlocks[0x43f38] = function(S)
        -- 0x00043f38 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f3c LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f40 ADDI
        S.R14 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00043f44 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043f48 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043f4c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043f50 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043f54 ADD
        S.R13 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00043f58 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43e54 else S.pc = 0x43f5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f38] = 9

EsoDoom.AotBlocks[0x43f3c] = function(S)
        -- 0x00043f3c LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f40 ADDI
        S.R14 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00043f44 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043f48 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043f4c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043f50 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043f54 ADD
        S.R13 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00043f58 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43e54 else S.pc = 0x43f5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f3c] = 8

EsoDoom.AotBlocks[0x43f5c] = function(S)
        -- 0x00043f5c JAL
        S.pc = 0x43e18
        return
end
EsoDoom.AotBlockInsnCounts[0x43f5c] = 1

EsoDoom.AotBlocks[0x43f60] = function(S)
        -- 0x00043f60 LUI
        S.R14 = 0x4cc000
        -- 0x00043f64 ADDI
        S.R10 = BitAnd((S.R14 + (-1780)), 0xFFFFFFFF)
        -- 0x00043f68 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043f6c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043f70 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00043f74 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00043f78 JAL
        S.R1 = 0x43f7c
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x43f60] = 7

EsoDoom.AotBlocks[0x43f7c] = function(S)
        -- 0x00043f7c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043f80 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00043f84 LUI
        S.R14 = 0x4cc000
        -- 0x00043f88 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00043f8c ADD
        S.R17 = BitAnd((S.R9 + S.R17), 0xFFFFFFFF)
        -- 0x00043f90 ADDI
        S.R12 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00043f94 ADDI
        S.R11 = BitAnd((S.R17 + (-1)), 0xFFFFFFFF)
        -- 0x00043f98 ADDI
        S.R10 = BitAnd((S.R14 + (-1780)), 0xFFFFFFFF)
        -- 0x00043f9c JAL
        S.R1 = 0x43fa0
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x43f7c] = 9

EsoDoom.AotBlocks[0x43fa0] = function(S)
        -- 0x00043fa0 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043fa4 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043fa8 SLLI
        S.R17 = BitAnd((S.R17 * 256), 0xFFFFFFFF)
        -- 0x00043fac OR
        S.R17 = BitAnd(EsoDoom.BitOr(S.R17, S.R15), 0xFFFFFFFF)
        -- 0x00043fb0 SLLI
        S.R17 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x00043fb4 LW
        S.R14 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043fb8 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 16), 0xFFFFFFFF)
        -- 0x00043fbc JAL
        S.pc = 0x43e60
        return
end
EsoDoom.AotBlockInsnCounts[0x43fa0] = 8

EsoDoom.AotBlocks[0x43fc0] = function(S)
        -- 0x00043fc0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00043fc4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00043fc8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00043fcc SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00043fd0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00043fd4 LBU
        do local a = S.R12 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043fd8 ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00043fdc LBU
        do local a = S.R12 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043fe0 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043fe4 LBU
        do local a = S.R12 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043fe8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043fec OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043ff0 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00043ff4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00043ff8 LW
        S.R13 = S.mem[(S.R3 + (548))] or 0
        -- 0x00043ffc SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00044000 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00044004 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00044008 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004400c SUB
        S.R18 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00044010 SUB
        S.R9 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00044014 BEQ
        if S.R13 == S.R0 then S.pc = 0x4402c else S.pc = 0x44018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43fc0] = 22

EsoDoom.AotBlocks[0x44000] = function(S)
        -- 0x00044000 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00044004 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00044008 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004400c SUB
        S.R18 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00044010 SUB
        S.R9 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00044014 BEQ
        if S.R13 == S.R0 then S.pc = 0x4402c else S.pc = 0x44018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44000] = 6

EsoDoom.AotBlocks[0x44018] = function(S)
        -- 0x00044018 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004401c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044020 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044024 JALR
        do local t = S.R13 + (0); S.R1 = 0x44028; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44018] = 4

EsoDoom.AotBlocks[0x4402c] = function(S)
        -- 0x0004402c LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00044030 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00044034 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00044038 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004403c SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00044040 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00044044 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00044048 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0004404c SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00044050 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00044054 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R18, S.R9), 0xFFFFFFFF)
        -- 0x00044058 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0004405c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00044060 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44070 else S.pc = 0x44064 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4402c] = 14

EsoDoom.AotBlocks[0x44064] = function(S)
        -- 0x00044064 ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00044068 ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0004406c BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44150 else S.pc = 0x44070 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44064] = 3

EsoDoom.AotBlocks[0x44070] = function(S)
        -- 0x00044070 LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00044074 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00044078 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004407c LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00044080 SLLI
        S.R16 = BitAnd((S.R16 * 256), 0xFFFFFFFF)
        -- 0x00044084 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00044088 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R11), 0xFFFFFFFF)
        -- 0x0004408c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00044090 SLLI
        S.R16 = BitAnd((S.R16 * 65536), 0xFFFFFFFF)
        -- 0x00044094 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00044098 LUI
        S.R10 = 0x6a000
        -- 0x0004409c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000440a0 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000440a4 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 16), 0xFFFFFFFF)
        -- 0x000440a8 ADDI
        S.R10 = BitAnd((S.R10 + (312)), 0xFFFFFFFF)
        -- 0x000440ac ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000440b0 JAL
        S.R1 = 0x440b4
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x44070] = 17

EsoDoom.AotBlocks[0x440b4] = function(S)
        -- 0x000440b4 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000440b8 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000440bc LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000440c0 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000440c4 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x000440c8 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000440cc OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x000440d0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x000440d4 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x000440d8 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000440dc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000440e0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000440e4 LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x000440e8 LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x000440ec BEQ
        if S.R12 == S.R11 then S.pc = 0x44160 else S.pc = 0x440f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x440b4] = 15

EsoDoom.AotBlocks[0x440e4] = function(S)
        -- 0x000440e4 LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x000440e8 LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x000440ec BEQ
        if S.R12 == S.R11 then S.pc = 0x44160 else S.pc = 0x440f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x440e4] = 3

EsoDoom.AotBlocks[0x440f0] = function(S)
        -- 0x000440f0 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x000440f4 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x000440f8 SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x000440fc ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00044100 ADDI
        S.R16 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044104 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00044108 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004410c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00044110 SUB
        S.R11 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00044114 ADD
        S.R13 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00044118 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004411c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00044120 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00044124 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044128 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004412c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044130 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00044134 JAL
        S.pc = 0x4b9e0
        return
end
EsoDoom.AotBlockInsnCounts[0x440f0] = 18

EsoDoom.AotBlocks[0x44150] = function(S)
        -- 0x00044150 ADD
        S.R15 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x00044154 ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00044158 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x440e4 else S.pc = 0x4415c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44150] = 3

EsoDoom.AotBlocks[0x4415c] = function(S)
        -- 0x0004415c JAL
        S.pc = 0x44070
        return
end
EsoDoom.AotBlockInsnCounts[0x4415c] = 1

EsoDoom.AotBlocks[0x44160] = function(S)
        -- 0x00044160 LUI
        S.R17 = 0x4cc000
        -- 0x00044164 ADDI
        S.R10 = BitAnd((S.R17 + (-1780)), 0xFFFFFFFF)
        -- 0x00044168 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004416c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044170 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00044174 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00044178 JAL
        S.R1 = 0x4417c
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x44160] = 7

EsoDoom.AotBlocks[0x4417c] = function(S)
        -- 0x0004417c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00044180 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00044184 LUI
        S.R17 = 0x4cc000
        -- 0x00044188 ADD
        S.R12 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0004418c ADD
        S.R11 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00044190 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00044194 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00044198 ADDI
        S.R10 = BitAnd((S.R17 + (-1780)), 0xFFFFFFFF)
        -- 0x0004419c JAL
        S.R1 = 0x441a0
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x4417c] = 9

EsoDoom.AotBlocks[0x441a0] = function(S)
        -- 0x000441a0 LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x000441a4 LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x000441a8 JAL
        S.pc = 0x440f0
        return
end
EsoDoom.AotBlockInsnCounts[0x441a0] = 3

EsoDoom.AotBlocks[0x441ac] = function(S)
        -- 0x000441ac ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000441b0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000441b4 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x000441b8 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x000441bc SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x000441c0 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x000441c4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000441c8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000441cc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x000441d0 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000441d4 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000441d8 ADDI
        S.R18 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000441dc ADDI
        S.R19 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000441e0 ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000441e4 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x441f4 else S.pc = 0x441e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x441ac] = 15

EsoDoom.AotBlocks[0x441e8] = function(S)
        -- 0x000441e8 ADD
        S.R15 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000441ec ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x000441f0 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44268 else S.pc = 0x441f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x441e8] = 3

EsoDoom.AotBlocks[0x441f4] = function(S)
        -- 0x000441f4 LUI
        S.R10 = 0x6a000
        -- 0x000441f8 ADDI
        S.R10 = BitAnd((S.R10 + (420)), 0xFFFFFFFF)
        -- 0x000441fc JAL
        S.R1 = 0x44200
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x441f4] = 3

EsoDoom.AotBlocks[0x44200] = function(S)
        -- 0x00044200 LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x00044204 LW
        S.R14 = S.mem[(S.R3 + (752))] or 0
        -- 0x00044208 BEQ
        if S.R9 == S.R14 then S.pc = 0x44280 else S.pc = 0x4420c end
        return
end
EsoDoom.AotBlockInsnCounts[0x44200] = 3

EsoDoom.AotBlocks[0x4420c] = function(S)
        -- 0x0004420c BEQ
        if S.R8 == S.R0 then S.pc = 0x44244 else S.pc = 0x44210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4420c] = 1

EsoDoom.AotBlocks[0x44210] = function(S)
        -- 0x00044210 SLLI
        S.R10 = BitAnd((S.R20 * 4), 0xFFFFFFFF)
        -- 0x00044214 ADD
        S.R10 = BitAnd((S.R10 + S.R20), 0xFFFFFFFF)
        -- 0x00044218 SLLI
        S.R10 = BitAnd((S.R10 * 64), 0xFFFFFFFF)
        -- 0x0004421c ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00044220 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00044224 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00044228 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004422c ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00044230 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00044234 JAL
        S.R1 = 0x44238
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x44210] = 10

EsoDoom.AotBlocks[0x44224] = function(S)
        -- 0x00044224 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00044228 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004422c ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00044230 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00044234 JAL
        S.R1 = 0x44238
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x44224] = 5

EsoDoom.AotBlocks[0x44238] = function(S)
        -- 0x00044238 ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x0004423c ADDI
        S.R9 = BitAnd((S.R9 + (320)), 0xFFFFFFFF)
        -- 0x00044240 BNE
        if S.R8 ~= S.R0 then S.pc = 0x44224 else S.pc = 0x44244 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44238] = 3

EsoDoom.AotBlocks[0x44244] = function(S)
        -- 0x00044244 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00044248 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004424c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00044250 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00044254 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00044258 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004425c LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00044260 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00044264 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44244] = 9

EsoDoom.AotBlocks[0x44268] = function(S)
        -- 0x00044268 ADD
        S.R15 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x0004426c ADDI
        S.R14 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00044270 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x441f4 else S.pc = 0x44274 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44268] = 3

EsoDoom.AotBlocks[0x44274] = function(S)
        -- 0x00044274 LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x00044278 LW
        S.R14 = S.mem[(S.R3 + (752))] or 0
        -- 0x0004427c BNE
        if S.R9 ~= S.R14 then S.pc = 0x4420c else S.pc = 0x44280 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44274] = 3

EsoDoom.AotBlocks[0x44280] = function(S)
        -- 0x00044280 LUI
        S.R9 = 0x4cc000
        -- 0x00044284 ADDI
        S.R10 = BitAnd((S.R9 + (-1780)), 0xFFFFFFFF)
        -- 0x00044288 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004428c ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044290 JAL
        S.R1 = 0x44294
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x44280] = 5

EsoDoom.AotBlocks[0x44294] = function(S)
        -- 0x00044294 ADD
        S.R12 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x00044298 ADD
        S.R11 = BitAnd((S.R21 + S.R19), 0xFFFFFFFF)
        -- 0x0004429c ADDI
        S.R10 = BitAnd((S.R9 + (-1780)), 0xFFFFFFFF)
        -- 0x000442a0 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000442a4 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x000442a8 JAL
        S.R1 = 0x442ac
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x44294] = 6

EsoDoom.AotBlocks[0x442ac] = function(S)
        -- 0x000442ac LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x000442b0 JAL
        S.pc = 0x4420c
        return
end
EsoDoom.AotBlockInsnCounts[0x442ac] = 2

EsoDoom.AotBlocks[0x442b4] = function(S)
        -- 0x000442b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x442b4] = 1

EsoDoom.AotBlocks[0x442b8] = function(S)
        -- 0x000442b8 SW
        S.mem[(S.R3 + (552))] = S.R10
        -- 0x000442bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x442b8] = 2

EsoDoom.AotBlocks[0x442c0] = function(S)
        -- 0x000442c0 LW
        S.R14 = S.mem[(S.R3 + (752))] or 0
        -- 0x000442c4 SW
        S.mem[(S.R3 + (552))] = S.R14
        -- 0x000442c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x442c0] = 3

EsoDoom.AotBlocks[0x442cc] = function(S)
        -- 0x000442cc ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000442d0 ADDI
        S.R12 = BitAnd((S.R0 + (119)), 0xFFFFFFFF)
        -- 0x000442d4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000442d8 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000442dc ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000442e0 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000442e4 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000442e8 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000442ec SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000442f0 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000442f4 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x000442f8 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x000442fc JAL
        S.R1 = 0x44300
        S.pc = 0x4b784
        return
end
EsoDoom.AotBlockInsnCounts[0x442cc] = 13

EsoDoom.AotBlocks[0x442fc] = function(S)
        -- 0x000442fc JAL
        S.R1 = 0x44300
        S.pc = 0x4b784
        return
end
EsoDoom.AotBlockInsnCounts[0x442fc] = 1

EsoDoom.AotBlocks[0x44300] = function(S)
        -- 0x00044300 ADDI
        S.R12 = BitAnd((S.R0 + (85)), 0xFFFFFFFF)
        -- 0x00044304 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00044308 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004430c ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00044310 JAL
        S.R1 = 0x44314
        S.pc = 0x4b784
        return
end
EsoDoom.AotBlockInsnCounts[0x44300] = 5

EsoDoom.AotBlocks[0x44314] = function(S)
        -- 0x00044314 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044318 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004431c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00044320 ADDI
        S.R10 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00044324 JAL
        S.R1 = 0x44328
        S.pc = 0x4b784
        return
end
EsoDoom.AotBlockInsnCounts[0x44314] = 5

EsoDoom.AotBlocks[0x44328] = function(S)
        -- 0x00044328 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004432c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044330 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00044334 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044338 JAL
        S.R1 = 0x4433c
        S.pc = 0x4b784
        return
end
EsoDoom.AotBlockInsnCounts[0x44328] = 5

EsoDoom.AotBlocks[0x4433c] = function(S)
        -- 0x0004433c ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00044340 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044344 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00044348 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004434c JAL
        S.R1 = 0x44350
        S.pc = 0x4b784
        return
end
EsoDoom.AotBlockInsnCounts[0x4433c] = 5

EsoDoom.AotBlocks[0x44350] = function(S)
        -- 0x00044350 ADDI
        S.R12 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00044354 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00044358 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004435c ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00044360 JAL
        S.R1 = 0x44364
        S.pc = 0x4b784
        return
end
EsoDoom.AotBlockInsnCounts[0x44350] = 5

EsoDoom.AotBlocks[0x44364] = function(S)
        -- 0x00044364 LW
        S.R15 = S.mem[(S.R3 + (760))] or 0
        -- 0x00044368 BEQ
        if S.R15 == S.R0 then S.pc = 0x444fc else S.pc = 0x4436c end
        return
end
EsoDoom.AotBlockInsnCounts[0x44364] = 2

EsoDoom.AotBlocks[0x4436c] = function(S)
        -- 0x0004436c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00044370 FLW
        S.fpu.flw(13, S.R3 + (-1828))
        -- 0x00044374 FLW
        S.fpu.flw(15, S.R3 + (-1348))
        -- 0x00044378 LUI
        S.R15 = 0x491000
        -- 0x0004437c FLD
        S.fpu.fld(14, S.R15 + (1168))
        -- 0x00044380 OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 4)
        -- 0x00044384 OP_FP
        S.fpu.op_fp(15, 2, 15, 15, 16)
        -- 0x00044388 OP_FP
        S.fpu.op_fp(15, 0, 15, 0, 33)
        -- 0x0004438c OP_FP
        S.fpu.op_fp(15, 1, 15, 14, 81)
        -- 0x00044390 BNE
        if S.R15 ~= S.R0 then S.pc = 0x44520 else S.pc = 0x44394 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4436c] = 10

EsoDoom.AotBlocks[0x44394] = function(S)
        -- 0x00044394 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00044398 LW
        S.R21 = S.mem[(S.R3 + (752))] or 0
        -- 0x0004439c LUI
        S.R14 = 0x2000
        -- 0x000443a0 LUI
        S.R15 = 0x1000
        -- 0x000443a4 ADDI
        S.R15 = BitAnd((S.R15 + (894)), 0xFFFFFFFF)
        -- 0x000443a8 ADDI
        S.R14 = BitAnd((S.R14 + (-322)), 0xFFFFFFFF)
        -- 0x000443ac SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x000443b0 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000443b4 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000443b8 ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0xff)
        -- 0x000443bc ADD
        S.R21 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x000443c0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000443c4 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x000443c8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000443cc JAL
        S.R1 = 0x443d0
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x44394] = 15

EsoDoom.AotBlocks[0x443c0] = function(S)
        -- 0x000443c0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000443c4 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x000443c8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000443cc JAL
        S.R1 = 0x443d0
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x443c0] = 4

EsoDoom.AotBlocks[0x443d0] = function(S)
        -- 0x000443d0 ADDI
        S.R15 = BitAnd((S.R10 + (320)), 0xFFFFFFFF)
        -- 0x000443d4 BNE
        if S.R15 ~= S.R21 then S.pc = 0x443c0 else S.pc = 0x443d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x443d0] = 2

EsoDoom.AotBlocks[0x443d8] = function(S)
        -- 0x000443d8 LW
        S.R9 = S.mem[(S.R3 + (752))] or 0
        -- 0x000443dc LUI
        S.R10 = 0x1000
        -- 0x000443e0 ADDI
        S.R10 = BitAnd((S.R10 + (894)), 0xFFFFFFFF)
        -- 0x000443e4 ANDI
        S.R11 = EsoDoom.BitAnd(S.R8, 0xff)
        -- 0x000443e8 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x000443ec ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x000443f0 JAL
        S.R1 = 0x443f4
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x443d8] = 7

EsoDoom.AotBlocks[0x443f4] = function(S)
        -- 0x000443f4 LUI
        S.R10 = 0x2000
        -- 0x000443f8 ADDI
        S.R10 = BitAnd((S.R10 + (-642)), 0xFFFFFFFF)
        -- 0x000443fc ANDI
        S.R11 = EsoDoom.BitAnd(S.R8, 0xff)
        -- 0x00044400 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00044404 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x00044408 JAL
        S.R1 = 0x4440c
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x443f4] = 6

EsoDoom.AotBlocks[0x4440c] = function(S)
        -- 0x0004440c LUI
        S.R14 = 0x1000
        -- 0x00044410 ADD
        S.R14 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x00044414 LUI
        S.R21 = 0x2000
        -- 0x00044418 SB
        do local a = S.R14 + (1214)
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
        -- 0x0004441c SB
        do local a = S.R14 + (1534)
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
        -- 0x00044420 SB
        do local a = S.R14 + (1854)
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
        -- 0x00044424 ADD
        S.R15 = BitAnd((S.R9 + S.R21), 0xFFFFFFFF)
        -- 0x00044428 SB
        do local a = S.R15 + (-1922)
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
        -- 0x0004442c SB
        do local a = S.R15 + (-1602)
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
        -- 0x00044430 SB
        do local a = S.R15 + (-1282)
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
        -- 0x00044434 SB
        do local a = S.R15 + (-962)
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
        -- 0x00044438 LW
        S.R13 = S.mem[(S.R3 + (-1352))] or 0
        -- 0x0004443c SB
        do local a = S.R14 + (1333)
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
        -- 0x00044440 SB
        do local a = S.R14 + (1653)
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
        -- 0x00044444 SB
        do local a = S.R14 + (1973)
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
        -- 0x00044448 SB
        do local a = S.R15 + (-1803)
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
        -- 0x0004444c SB
        do local a = S.R15 + (-1483)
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
        -- 0x00044450 SB
        do local a = S.R15 + (-1163)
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
        -- 0x00044454 SB
        do local a = S.R15 + (-843)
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
        -- 0x00044458 BLT
        do local a = S.R18; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44474 else S.pc = 0x4445c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4440c] = 20

EsoDoom.AotBlocks[0x4445c] = function(S)
        -- 0x0004445c SUB
        S.R18 = BitAnd((S.R18 - S.R13), 0xFFFFFFFF)
        -- 0x00044460 OP_FP
        S.fpu.op_fp(15, 7, 18, 0, 104)
        -- 0x00044464 FLW
        S.fpu.flw(14, S.R3 + (-1348))
        -- 0x00044468 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 12)
        -- 0x0004446c OP_FP
        S.fpu.op_fp(18, 1, 15, 0, 96)
        -- 0x00044470 ADD
        S.R18 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x00044474 SLLI
        S.R8 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00044478 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0004447c SLLI
        S.R8 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x00044480 DIV
        do local a = S.R8; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R8 = r end
        -- 0x00044484 ADDI
        S.R15 = BitAnd((S.R0 + (119)), 0xFFFFFFFF)
        -- 0x00044488 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004448c BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44494 else S.pc = 0x44490 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4445c] = 13

EsoDoom.AotBlocks[0x44474] = function(S)
        -- 0x00044474 SLLI
        S.R8 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00044478 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0004447c SLLI
        S.R8 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x00044480 DIV
        do local a = S.R8; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R8 = r end
        -- 0x00044484 ADDI
        S.R15 = BitAnd((S.R0 + (119)), 0xFFFFFFFF)
        -- 0x00044488 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004448c BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44494 else S.pc = 0x44490 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44474] = 7

EsoDoom.AotBlocks[0x44490] = function(S)
        -- 0x00044490 ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00044494 LUI
        S.R15 = 0x2000
        -- 0x00044498 ADDI
        S.R15 = BitAnd((S.R15 + (-1921)), 0xFFFFFFFF)
        -- 0x0004449c ANDI
        S.R11 = EsoDoom.BitAnd(S.R22, 0xff)
        -- 0x000444a0 ADD
        S.R10 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000444a4 ADDI
        S.R12 = BitAnd((S.R0 + (118)), 0xFFFFFFFF)
        -- 0x000444a8 JAL
        S.R1 = 0x444ac
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x44490] = 7

EsoDoom.AotBlocks[0x44494] = function(S)
        -- 0x00044494 LUI
        S.R15 = 0x2000
        -- 0x00044498 ADDI
        S.R15 = BitAnd((S.R15 + (-1921)), 0xFFFFFFFF)
        -- 0x0004449c ANDI
        S.R11 = EsoDoom.BitAnd(S.R22, 0xff)
        -- 0x000444a0 ADD
        S.R10 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000444a4 ADDI
        S.R12 = BitAnd((S.R0 + (118)), 0xFFFFFFFF)
        -- 0x000444a8 JAL
        S.R1 = 0x444ac
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x44494] = 6

EsoDoom.AotBlocks[0x444ac] = function(S)
        -- 0x000444ac ADDI
        S.R14 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x000444b0 BLT
        do local a = S.R14; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44528 else S.pc = 0x444b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x444ac] = 2

EsoDoom.AotBlocks[0x444b4] = function(S)
        -- 0x000444b4 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x444c4 else S.pc = 0x444b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x444b4] = 1

EsoDoom.AotBlocks[0x444b8] = function(S)
        -- 0x000444b8 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000444bc ANDI
        S.R11 = EsoDoom.BitAnd(S.R23, 0xff)
        -- 0x000444c0 JAL
        S.R1 = 0x444c4
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x444b8] = 3

EsoDoom.AotBlocks[0x444c4] = function(S)
        -- 0x000444c4 LUI
        S.R15 = 0x1000
        -- 0x000444c8 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000444cc LUI
        S.R14 = 0x2000
        -- 0x000444d0 SB
        do local a = S.R15 + (1254)
          local v = S.R19; local m = a % 4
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
        -- 0x000444d4 SB
        do local a = S.R15 + (1574)
          local v = S.R19; local m = a % 4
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
        -- 0x000444d8 SB
        do local a = S.R15 + (1894)
          local v = S.R19; local m = a % 4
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
        -- 0x000444dc ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x000444e0 SB
        do local a = S.R9 + (-1882)
          local v = S.R19; local m = a % 4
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
        -- 0x000444e4 SB
        do local a = S.R9 + (-1562)
          local v = S.R19; local m = a % 4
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
        -- 0x000444e8 SB
        do local a = S.R9 + (-1242)
          local v = S.R19; local m = a % 4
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
        -- 0x000444ec SB
        do local a = S.R9 + (-922)
          local v = S.R19; local m = a % 4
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
        -- 0x000444f0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000444f4 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000444f8 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x000444fc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00044500 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00044504 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00044508 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004450c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00044510 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00044514 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00044518 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004451c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x444c4] = 23

EsoDoom.AotBlocks[0x444fc] = function(S)
        -- 0x000444fc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00044500 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00044504 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00044508 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004450c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00044510 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00044514 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00044518 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004451c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x444fc] = 9

EsoDoom.AotBlocks[0x44520] = function(S)
        -- 0x00044520 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00044524 JAL
        S.pc = 0x444fc
        return
end
EsoDoom.AotBlockInsnCounts[0x44520] = 2

EsoDoom.AotBlocks[0x44528] = function(S)
        -- 0x00044528 ANDI
        S.R11 = EsoDoom.BitAnd(S.R23, 0xff)
        -- 0x0004452c ADDI
        S.R12 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x00044530 JAL
        S.R1 = 0x44534
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x44528] = 3

EsoDoom.AotBlocks[0x44534] = function(S)
        -- 0x00044534 ADDI
        S.R15 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x00044538 BEQ
        if S.R8 == S.R15 then S.pc = 0x444c4 else S.pc = 0x4453c end
        return
end
EsoDoom.AotBlockInsnCounts[0x44534] = 2

EsoDoom.AotBlocks[0x4453c] = function(S)
        -- 0x0004453c LUI
        S.R10 = 0x2000
        -- 0x00044540 ADDI
        S.R10 = BitAnd((S.R10 + (-1882)), 0xFFFFFFFF)
        -- 0x00044544 ADDI
        S.R12 = BitAnd((S.R18 + (-40)), 0xFFFFFFFF)
        -- 0x00044548 ANDI
        S.R11 = EsoDoom.BitAnd(S.R24, 0xff)
        -- 0x0004454c ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00044550 JAL
        S.R1 = 0x44554
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4453c] = 6

EsoDoom.AotBlocks[0x44554] = function(S)
        -- 0x00044554 JAL
        S.pc = 0x444c4
        return
end
EsoDoom.AotBlockInsnCounts[0x44554] = 1

EsoDoom.AotBlocks[0x44558] = function(S)
        -- 0x00044558 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0004455c SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00044560 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044564 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00044568 LUI
        S.R9 = 0x7c000
        -- 0x0004456c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044570 ADDI
        S.R9 = BitAnd((S.R9 + (-1012)), 0xFFFFFFFF)
        -- 0x00044574 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00044578 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0004457c ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00044580 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044584 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4465c else S.pc = 0x44588 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44558] = 12

EsoDoom.AotBlocks[0x44588] = function(S)
        -- 0x00044588 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0004458c LUI
        S.R22 = 0x7c000
        -- 0x00044590 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00044594 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00044598 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0004459c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x000445a0 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x000445a4 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000445a8 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x000445ac ADDI
        S.R22 = BitAnd((S.R22 + (-1028)), 0xFFFFFFFF)
        -- 0x000445b0 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000445b4 ADDI
        S.R23 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000445b8 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000445bc ADDI
        S.R19 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000445c0 JAL
        S.pc = 0x445e0
        return
end
EsoDoom.AotBlockInsnCounts[0x44588] = 15

EsoDoom.AotBlocks[0x445c4] = function(S)
        -- 0x000445c4 BEQ
        if S.R15 == S.R18 then S.pc = 0x44670 else S.pc = 0x445c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x445c4] = 1

EsoDoom.AotBlocks[0x445c8] = function(S)
        -- 0x000445c8 BNE
        if S.R15 ~= S.R19 then S.pc = 0x445d8 else S.pc = 0x445cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x445c8] = 1

EsoDoom.AotBlocks[0x445cc] = function(S)
        -- 0x000445cc LW
        S.R15 = S.mem[(S.R3 + (680))] or 0
        -- 0x000445d0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000445d4 SW
        S.mem[(S.R8 + (40))] = S.R15
        -- 0x000445d8 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x000445dc BGE
        do local a = S.R20; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4463c else S.pc = 0x445e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x445cc] = 5

EsoDoom.AotBlocks[0x445d8] = function(S)
        -- 0x000445d8 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x000445dc BGE
        do local a = S.R20; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4463c else S.pc = 0x445e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x445d8] = 2

EsoDoom.AotBlocks[0x445e0] = function(S)
        -- 0x000445e0 ADD
        S.R14 = BitAnd((S.R22 + S.R13), 0xFFFFFFFF)
        -- 0x000445e4 LW
        S.R8 = S.mem[(S.R14 + (0))] or 0
        -- 0x000445e8 SLLI
        S.R15 = BitAnd((S.R20 * 8), 0xFFFFFFFF)
        -- 0x000445ec SUB
        S.R15 = BitAnd((S.R15 - S.R20), 0xFFFFFFFF)
        -- 0x000445f0 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x000445f4 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000445f8 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000445fc SW
        S.mem[(S.R8 + (48))] = S.R23
        -- 0x00044600 BNE
        if S.R15 ~= S.R0 then S.pc = 0x445c4 else S.pc = 0x44604 end
        return
end
EsoDoom.AotBlockInsnCounts[0x445e0] = 9

EsoDoom.AotBlocks[0x44604] = function(S)
        -- 0x00044604 LW
        S.R21 = S.mem[(S.R3 + (680))] or 0
        -- 0x00044608 JAL
        S.R1 = 0x4460c
        S.pc = 0x1f62c
        return
end
EsoDoom.AotBlockInsnCounts[0x44604] = 2

EsoDoom.AotBlocks[0x4460c] = function(S)
        -- 0x0004460c LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x00044610 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00044614 REM
        do local a = S.R10; local b = S.R14; local r
          if b == 0 then r = a
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local rem = a % b
            if rem < 0 then rem = rem + 0x100000000 end
            r = rem
          end
          S.R10 = r end
        -- 0x00044618 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x0004461c ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00044620 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044624 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00044628 ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x0004462c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044630 ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00044634 SW
        S.mem[(S.R8 + (40))] = S.R10
        -- 0x00044638 BLT
        do local a = S.R20; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x445e0 else S.pc = 0x4463c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4460c] = 12

EsoDoom.AotBlocks[0x44614] = function(S)
        -- 0x00044614 REM
        do local a = S.R10; local b = S.R14; local r
          if b == 0 then r = a
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local rem = a % b
            if rem < 0 then rem = rem + 0x100000000 end
            r = rem
          end
          S.R10 = r end
        -- 0x00044618 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x0004461c ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00044620 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044624 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00044628 ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x0004462c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044630 ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00044634 SW
        S.mem[(S.R8 + (40))] = S.R10
        -- 0x00044638 BLT
        do local a = S.R20; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x445e0 else S.pc = 0x4463c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44614] = 10

EsoDoom.AotBlocks[0x4463c] = function(S)
        -- 0x0004463c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00044640 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00044644 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00044648 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004464c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00044650 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00044654 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00044658 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004465c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00044660 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00044664 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00044668 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004466c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4463c] = 13

EsoDoom.AotBlocks[0x4465c] = function(S)
        -- 0x0004465c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00044660 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00044664 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00044668 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004466c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4465c] = 5

EsoDoom.AotBlocks[0x44670] = function(S)
        -- 0x00044670 LW
        S.R21 = S.mem[(S.R3 + (680))] or 0
        -- 0x00044674 LW
        S.R15 = S.mem[(S.R8 + (24))] or 0
        -- 0x00044678 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0004467c ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00044680 JAL
        S.R1 = 0x44684
        S.pc = 0x1f62c
        return
end
EsoDoom.AotBlockInsnCounts[0x44670] = 5

EsoDoom.AotBlocks[0x44684] = function(S)
        -- 0x00044684 LW
        S.R14 = S.mem[(S.R8 + (20))] or 0
        -- 0x00044688 JAL
        S.pc = 0x44614
        return
end
EsoDoom.AotBlockInsnCounts[0x44684] = 2

