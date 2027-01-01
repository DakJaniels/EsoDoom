-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x2d134] = function(S)
        -- 0x0002d134 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002d138 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002d13c SW
        S.mem[(S.R8 + (268))] = S.R15
        -- 0x0002d140 SW
        S.mem[(S.R8 + (272))] = S.R12
        -- 0x0002d144 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002d148 BEQ
        if S.R13 == S.R0 then S.pc = 0x2d15c else S.pc = 0x2d14c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d134] = 6

EsoDoom.AotBlocks[0x2d14c] = function(S)
        -- 0x0002d14c LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002d150 SW
        S.mem[(S.R8 + (276))] = S.R16
        -- 0x0002d154 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002d158 SW
        S.mem[(S.R8 + (280))] = S.R13
        -- 0x0002d15c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002d160 BEQ
        if S.R14 == S.R0 then S.pc = 0x2d174 else S.pc = 0x2d164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d14c] = 6

EsoDoom.AotBlocks[0x2d15c] = function(S)
        -- 0x0002d15c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002d160 BEQ
        if S.R14 == S.R0 then S.pc = 0x2d174 else S.pc = 0x2d164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d15c] = 2

EsoDoom.AotBlocks[0x2d164] = function(S)
        -- 0x0002d164 JALR
        do local t = S.R14 + (0); S.R1 = 0x2d168; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d164] = 1

EsoDoom.AotBlocks[0x2d174] = function(S)
        -- 0x0002d174 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002d178 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2d1a0 else S.pc = 0x2d17c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d174] = 2

EsoDoom.AotBlocks[0x2d17c] = function(S)
        -- 0x0002d17c SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002d180 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002d184 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002d188 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002d18c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d190 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002d194 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d198 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2d134 else S.pc = 0x2d19c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d17c] = 8

EsoDoom.AotBlocks[0x2d19c] = function(S)
        -- 0x0002d19c SW
        S.mem[(S.R8 + (268))] = S.R0
        -- 0x0002d1a0 LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002d1a4 LUI
        S.R12 = 0x4000000
        -- 0x0002d1a8 LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002d1ac ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d1b0 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d1b4 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d1b8 JAL
        S.R1 = 0x2d1bc
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d19c] = 8

EsoDoom.AotBlocks[0x2d1a0] = function(S)
        -- 0x0002d1a0 LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002d1a4 LUI
        S.R12 = 0x4000000
        -- 0x0002d1a8 LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002d1ac ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d1b0 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d1b4 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d1b8 JAL
        S.R1 = 0x2d1bc
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d1a0] = 7

EsoDoom.AotBlocks[0x2d1bc] = function(S)
        -- 0x0002d1bc LW
        S.R14 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002d1c0 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002d1c4 BEQ
        if S.R14 == S.R0 then S.pc = 0x2d25c else S.pc = 0x2d1c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d1bc] = 3

EsoDoom.AotBlocks[0x2d1c8] = function(S)
        -- 0x0002d1c8 LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002d1cc LW
        S.R8 = S.mem[(S.R8 + (208))] or 0
        -- 0x0002d1d0 JAL
        S.R1 = 0x2d1d4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2d1c8] = 3

EsoDoom.AotBlocks[0x2d1d4] = function(S)
        -- 0x0002d1d4 LUI
        S.R15 = 0x55555000
        -- 0x0002d1d8 ADDI
        S.R15 = BitAnd((S.R15 + (1366)), 0xFFFFFFFF)
        -- 0x0002d1dc MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0002d1e0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0002d1e4 LW
        S.R11 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002d1e8 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002d1ec SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002d1f0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002d1f4 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0002d1f8 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0002d1fc SLLI
        S.R14 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0002d200 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0002d204 BNE
        if S.R8 ~= S.R0 then S.pc = 0x2d230 else S.pc = 0x2d208 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d1d4] = 13

EsoDoom.AotBlocks[0x2d208] = function(S)
        -- 0x0002d208 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002d20c LW
        S.R13 = S.mem[(S.R3 + (-292))] or 0
        -- 0x0002d210 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d214 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002d218 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002d21c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d220 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002d224 LUI
        S.R12 = 0x8000000
        -- 0x0002d228 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002d22c JAL
        S.pc = 0x283c4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d208] = 10

EsoDoom.AotBlocks[0x2d230] = function(S)
        -- 0x0002d230 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0002d234 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0002d238 JAL
        S.R1 = 0x2d23c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2d230] = 3

EsoDoom.AotBlocks[0x2d23c] = function(S)
        -- 0x0002d23c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d240 JAL
        S.R1 = 0x2d244
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2d23c] = 2

EsoDoom.AotBlocks[0x2d244] = function(S)
        -- 0x0002d244 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d248 SUB
        S.R8 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x0002d24c SLLI
        S.R8 = BitAnd((S.R8 * 262144), 0xFFFFFFFF)
        -- 0x0002d250 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002d254 ADD
        S.R11 = BitAnd((S.R11 + S.R8), 0xFFFFFFFF)
        -- 0x0002d258 JAL
        S.pc = 0x2d208
        return
end
EsoDoom.AotBlockInsnCounts[0x2d244] = 6

EsoDoom.AotBlocks[0x2d25c] = function(S)
        -- 0x0002d25c LUI
        S.R12 = 0x4000000
        -- 0x0002d260 ADD
        S.R11 = BitAnd((S.R19 + S.R12), 0xFFFFFFFF)
        -- 0x0002d264 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d268 JAL
        S.R1 = 0x2d26c
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d25c] = 4

EsoDoom.AotBlocks[0x2d26c] = function(S)
        -- 0x0002d26c LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002d270 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002d274 LUI
        S.R12 = 0x4000000
        -- 0x0002d278 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2d1c8 else S.pc = 0x2d27c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d26c] = 4

EsoDoom.AotBlocks[0x2d27c] = function(S)
        -- 0x0002d27c SUB
        S.R11 = BitAnd((S.R19 - S.R12), 0xFFFFFFFF)
        -- 0x0002d280 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d284 JAL
        S.R1 = 0x2d288
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d27c] = 3

EsoDoom.AotBlocks[0x2d288] = function(S)
        -- 0x0002d288 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002d28c JAL
        S.pc = 0x2d1c8
        return
end
EsoDoom.AotBlockInsnCounts[0x2d288] = 2

EsoDoom.AotBlocks[0x2d290] = function(S)
        -- 0x0002d290 SW
        S.mem[(S.R10 + (240))] = S.R0
        -- 0x0002d294 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d290] = 2

EsoDoom.AotBlocks[0x2d298] = function(S)
        -- 0x0002d298 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d29c SW
        S.mem[(S.R10 + (240))] = S.R15
        -- 0x0002d2a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d298] = 3

EsoDoom.AotBlocks[0x2d2a4] = function(S)
        -- 0x0002d2a4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002d2a8 SW
        S.mem[(S.R10 + (240))] = S.R15
        -- 0x0002d2ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d2a4] = 3

EsoDoom.AotBlocks[0x2d2b0] = function(S)
        -- 0x0002d2b0 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002d2b4 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0002d2b8 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0002d2bc LUI
        S.R21 = 0x40000000
        -- 0x0002d2c0 LUI
        S.R22 = 0x199a000
        -- 0x0002d2c4 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002d2c8 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002d2cc SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002d2d0 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0002d2d4 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002d2d8 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002d2dc SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002d2e0 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d2e4 ADDI
        S.R22 = BitAnd((S.R22 + (-1639)), 0xFFFFFFFF)
        -- 0x0002d2e8 ADDI
        S.R21 = BitAnd((S.R21 + (-24)), 0xFFFFFFFF)
        -- 0x0002d2ec ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002d2f0 LUI
        S.R23 = 0xe0000000
        -- 0x0002d2f4 JAL
        S.pc = 0x2d300
        return
end
EsoDoom.AotBlockInsnCounts[0x2d2b0] = 18

EsoDoom.AotBlocks[0x2d2f8] = function(S)
        -- 0x0002d2f8 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x0002d2fc BEQ
        if S.R18 == S.R21 then S.pc = 0x2d37c else S.pc = 0x2d300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d2f8] = 2

EsoDoom.AotBlocks[0x2d300] = function(S)
        -- 0x0002d300 LW
        S.R11 = S.mem[(S.R19 + (32))] or 0
        -- 0x0002d304 LW
        S.R10 = S.mem[(S.R19 + (120))] or 0
        -- 0x0002d308 LUI
        S.R12 = 0x4000000
        -- 0x0002d30c ADD
        S.R11 = BitAnd((S.R11 + S.R23), 0xFFFFFFFF)
        -- 0x0002d310 ADD
        S.R11 = BitAnd((S.R11 + S.R18), 0xFFFFFFFF)
        -- 0x0002d314 JAL
        S.R1 = 0x2d318
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d300] = 6

EsoDoom.AotBlocks[0x2d318] = function(S)
        -- 0x0002d318 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002d31c BEQ
        if S.R15 == S.R0 then S.pc = 0x2d2f8 else S.pc = 0x2d320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d318] = 2

EsoDoom.AotBlocks[0x2d320] = function(S)
        -- 0x0002d320 LW
        S.R14 = S.mem[(S.R15 + (68))] or 0
        -- 0x0002d324 LW
        S.R12 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002d328 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002d32c LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d330 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0002d334 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0002d338 ADDI
        S.R13 = BitAnd((S.R0 + (42)), 0xFFFFFFFF)
        -- 0x0002d33c JAL
        S.R1 = 0x2d340
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x2d320] = 8

EsoDoom.AotBlocks[0x2d340] = function(S)
        -- 0x0002d340 ADDI
        S.R8 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0002d344 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002d348 JAL
        S.R1 = 0x2d34c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2d340] = 3

EsoDoom.AotBlocks[0x2d348] = function(S)
        -- 0x0002d348 JAL
        S.R1 = 0x2d34c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2d348] = 1

EsoDoom.AotBlocks[0x2d34c] = function(S)
        -- 0x0002d34c ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7)
        -- 0x0002d350 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0002d354 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0002d358 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0002d35c BNE
        if S.R8 ~= S.R0 then S.pc = 0x2d348 else S.pc = 0x2d360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d34c] = 5

EsoDoom.AotBlocks[0x2d360] = function(S)
        -- 0x0002d360 LW
        S.R12 = S.mem[(S.R19 + (120))] or 0
        -- 0x0002d364 LW
        S.R10 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002d368 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d36c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d370 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x0002d374 JAL
        S.R1 = 0x2d378
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x2d360] = 6

EsoDoom.AotBlocks[0x2d378] = function(S)
        -- 0x0002d378 BNE
        if S.R18 ~= S.R21 then S.pc = 0x2d300 else S.pc = 0x2d37c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d378] = 1

EsoDoom.AotBlocks[0x2d37c] = function(S)
        -- 0x0002d37c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002d380 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002d384 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002d388 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002d38c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d390 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002d394 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002d398 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002d39c LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d3a0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002d3a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d37c] = 11

EsoDoom.AotBlocks[0x2d3a8] = function(S)
        -- 0x0002d3a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d3a8] = 1

EsoDoom.AotBlocks[0x2d3ac] = function(S)
        -- 0x0002d3ac LW
        S.R13 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002d3b0 LUI
        S.R15 = 0x484000
        -- 0x0002d3b4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002d3b8 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002d3bc ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002d3c0 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002d3c4 ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002d3c8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002d3cc SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002d3d0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002d3d4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002d3d8 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0002d3dc LUI
        S.R14 = 0x800000
        -- 0x0002d3e0 LUI
        S.R18 = 0x488000
        -- 0x0002d3e4 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002d3e8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d3ec SW
        S.mem[(S.R10 + (268))] = S.R0
        -- 0x0002d3f0 SW
        S.mem[(S.R10 + (124))] = S.R12
        -- 0x0002d3f4 SW
        S.mem[(S.R10 + (264))] = S.R14
        -- 0x0002d3f8 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002d3fc JAL
        S.pc = 0x2d448
        return
end
EsoDoom.AotBlockInsnCounts[0x2d3ac] = 21

EsoDoom.AotBlocks[0x2d400] = function(S)
        -- 0x0002d400 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002d404 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002d408 SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002d40c SW
        S.mem[(S.R8 + (256))] = S.R12
        -- 0x0002d410 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002d414 BEQ
        if S.R13 == S.R0 then S.pc = 0x2d428 else S.pc = 0x2d418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d400] = 6

EsoDoom.AotBlocks[0x2d418] = function(S)
        -- 0x0002d418 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002d41c SW
        S.mem[(S.R8 + (260))] = S.R16
        -- 0x0002d420 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002d424 SW
        S.mem[(S.R8 + (264))] = S.R13
        -- 0x0002d428 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002d42c BEQ
        if S.R14 == S.R0 then S.pc = 0x2d440 else S.pc = 0x2d430 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d418] = 6

EsoDoom.AotBlocks[0x2d428] = function(S)
        -- 0x0002d428 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002d42c BEQ
        if S.R14 == S.R0 then S.pc = 0x2d440 else S.pc = 0x2d430 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d428] = 2

EsoDoom.AotBlocks[0x2d430] = function(S)
        -- 0x0002d430 JALR
        do local t = S.R14 + (0); S.R1 = 0x2d434; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d430] = 1

EsoDoom.AotBlocks[0x2d440] = function(S)
        -- 0x0002d440 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002d444 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2d46c else S.pc = 0x2d448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d440] = 2

EsoDoom.AotBlocks[0x2d448] = function(S)
        -- 0x0002d448 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002d44c SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002d450 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002d454 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002d458 ADDI
        S.R11 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0002d45c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002d460 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d464 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2d400 else S.pc = 0x2d468 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d448] = 8

EsoDoom.AotBlocks[0x2d468] = function(S)
        -- 0x0002d468 SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002d46c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d470 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002d474 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002d478 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002d47c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d468] = 6

EsoDoom.AotBlocks[0x2d46c] = function(S)
        -- 0x0002d46c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d470 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002d474 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002d478 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002d47c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d46c] = 5

EsoDoom.AotBlocks[0x2d480] = function(S)
        -- 0x0002d480 LW
        S.R13 = S.mem[(S.R10 + (252))] or 0
        -- 0x0002d484 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002d488 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002d48c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d490 BEQ
        if S.R13 == S.R0 then S.pc = 0x2d4ac else S.pc = 0x2d494 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d480] = 5

EsoDoom.AotBlocks[0x2d494] = function(S)
        -- 0x0002d494 LW
        S.R14 = S.mem[(S.R10 + (256))] or 0
        -- 0x0002d498 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002d49c BEQ
        if S.R14 == S.R12 then S.pc = 0x2d4ac else S.pc = 0x2d4a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d494] = 3

EsoDoom.AotBlocks[0x2d4a0] = function(S)
        -- 0x0002d4a0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0002d4a4 SW
        S.mem[(S.R10 + (256))] = S.R14
        -- 0x0002d4a8 BEQ
        if S.R14 == S.R0 then S.pc = 0x2d4e8 else S.pc = 0x2d4ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4a0] = 3

EsoDoom.AotBlocks[0x2d4ac] = function(S)
        -- 0x0002d4ac LW
        S.R13 = S.mem[(S.R15 + (268))] or 0
        -- 0x0002d4b0 BEQ
        if S.R13 == S.R0 then S.pc = 0x2d4cc else S.pc = 0x2d4b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4ac] = 2

EsoDoom.AotBlocks[0x2d4b4] = function(S)
        -- 0x0002d4b4 LW
        S.R14 = S.mem[(S.R15 + (272))] or 0
        -- 0x0002d4b8 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002d4bc BEQ
        if S.R14 == S.R12 then S.pc = 0x2d4cc else S.pc = 0x2d4c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4b4] = 3

EsoDoom.AotBlocks[0x2d4c0] = function(S)
        -- 0x0002d4c0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0002d4c4 SW
        S.mem[(S.R15 + (272))] = S.R14
        -- 0x0002d4c8 BEQ
        if S.R14 == S.R0 then S.pc = 0x2d500 else S.pc = 0x2d4cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4c0] = 3

EsoDoom.AotBlocks[0x2d4cc] = function(S)
        -- 0x0002d4cc LW
        S.R13 = S.mem[(S.R15 + (264))] or 0
        -- 0x0002d4d0 LW
        S.R14 = S.mem[(S.R15 + (260))] or 0
        -- 0x0002d4d4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d4d8 SW
        S.mem[(S.R15 + (280))] = S.R13
        -- 0x0002d4dc SW
        S.mem[(S.R15 + (276))] = S.R14
        -- 0x0002d4e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002d4e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4cc] = 7

EsoDoom.AotBlocks[0x2d4e8] = function(S)
        -- 0x0002d4e8 LW
        S.R12 = S.mem[(S.R13 + (16))] or 0
        -- 0x0002d4ec ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002d4f0 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0002d4f4 JAL
        S.R1 = 0x2d4f8
        S.pc = 0x2bcb8
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4e8] = 4

EsoDoom.AotBlocks[0x2d4f8] = function(S)
        -- 0x0002d4f8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d4fc JAL
        S.pc = 0x2d4ac
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4f8] = 2

EsoDoom.AotBlocks[0x2d500] = function(S)
        -- 0x0002d500 LW
        S.R12 = S.mem[(S.R13 + (16))] or 0
        -- 0x0002d504 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d508 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d50c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002d510 JAL
        S.R1 = 0x2d514
        S.pc = 0x2bcb8
        return
end
EsoDoom.AotBlockInsnCounts[0x2d500] = 5

EsoDoom.AotBlocks[0x2d514] = function(S)
        -- 0x0002d514 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d518 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d51c LW
        S.R13 = S.mem[(S.R15 + (264))] or 0
        -- 0x0002d520 LW
        S.R14 = S.mem[(S.R15 + (260))] or 0
        -- 0x0002d524 SW
        S.mem[(S.R15 + (280))] = S.R13
        -- 0x0002d528 SW
        S.mem[(S.R15 + (276))] = S.R14
        -- 0x0002d52c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002d530 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d514] = 8

EsoDoom.AotBlocks[0x2d534] = function(S)
        -- 0x0002d534 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002d538 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0002d53c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d540 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d544 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002d548 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d54c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d550 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d554 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002d558 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002d55c SB
        do local a = S.R2 + (15)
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
        -- 0x0002d560 JAL
        S.R1 = 0x2d564
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d534] = 12

EsoDoom.AotBlocks[0x2d564] = function(S)
        -- 0x0002d564 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d568 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d56c BEQ
        if S.R10 == S.R0 then S.pc = 0x2d600 else S.pc = 0x2d570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d564] = 3

EsoDoom.AotBlocks[0x2d570] = function(S)
        -- 0x0002d570 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d574 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d578 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 8), 0xFFFFFFFF)
        -- 0x0002d57c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d580 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d584 SB
        do local a = S.R2 + (15)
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
        -- 0x0002d588 JAL
        S.R1 = 0x2d58c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d570] = 7

EsoDoom.AotBlocks[0x2d58c] = function(S)
        -- 0x0002d58c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d590 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d594 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d628 else S.pc = 0x2d598 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d58c] = 3

EsoDoom.AotBlocks[0x2d598] = function(S)
        -- 0x0002d598 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d59c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d5a0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0002d5a4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d5a8 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d5ac SB
        do local a = S.R2 + (15)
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
        -- 0x0002d5b0 JAL
        S.R1 = 0x2d5b4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d598] = 7

EsoDoom.AotBlocks[0x2d5b4] = function(S)
        -- 0x0002d5b4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d5b8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d5bc BEQ
        if S.R10 == S.R0 then S.pc = 0x2d650 else S.pc = 0x2d5c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d5b4] = 3

EsoDoom.AotBlocks[0x2d5c0] = function(S)
        -- 0x0002d5c0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d5c4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d5c8 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 24), 0xFFFFFFFF)
        -- 0x0002d5cc ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d5d0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d5d4 SB
        do local a = S.R2 + (15)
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
        -- 0x0002d5d8 JAL
        S.R1 = 0x2d5dc
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d5c0] = 7

EsoDoom.AotBlocks[0x2d5dc] = function(S)
        -- 0x0002d5dc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d5e0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d5e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d678 else S.pc = 0x2d5e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d5dc] = 3

EsoDoom.AotBlocks[0x2d5e8] = function(S)
        -- 0x0002d5e8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d5ec LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002d5f0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002d5f4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002d5f8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002d5fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d5e8] = 6

EsoDoom.AotBlocks[0x2d600] = function(S)
        -- 0x0002d600 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d604 LUI
        S.R10 = 0x69000
        -- 0x0002d608 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002d60c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d610 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002d614 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d618 JAL
        S.R1 = 0x2d61c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d600] = 7

EsoDoom.AotBlocks[0x2d61c] = function(S)
        -- 0x0002d61c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d620 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d624 JAL
        S.pc = 0x2d570
        return
end
EsoDoom.AotBlockInsnCounts[0x2d61c] = 3

EsoDoom.AotBlocks[0x2d628] = function(S)
        -- 0x0002d628 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d62c LUI
        S.R10 = 0x69000
        -- 0x0002d630 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002d634 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d638 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002d63c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d640 JAL
        S.R1 = 0x2d644
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d628] = 7

EsoDoom.AotBlocks[0x2d644] = function(S)
        -- 0x0002d644 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d648 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d64c JAL
        S.pc = 0x2d598
        return
end
EsoDoom.AotBlockInsnCounts[0x2d644] = 3

EsoDoom.AotBlocks[0x2d650] = function(S)
        -- 0x0002d650 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d654 LUI
        S.R10 = 0x69000
        -- 0x0002d658 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002d65c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d660 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002d664 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d668 JAL
        S.R1 = 0x2d66c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d650] = 7

EsoDoom.AotBlocks[0x2d66c] = function(S)
        -- 0x0002d66c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d670 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d674 JAL
        S.pc = 0x2d5c0
        return
end
EsoDoom.AotBlockInsnCounts[0x2d66c] = 3

EsoDoom.AotBlocks[0x2d678] = function(S)
        -- 0x0002d678 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d67c LUI
        S.R10 = 0x69000
        -- 0x0002d680 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002d684 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d688 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002d68c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d690 JAL
        S.R1 = 0x2d694
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d678] = 7

EsoDoom.AotBlocks[0x2d694] = function(S)
        -- 0x0002d694 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d698 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002d69c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d6a0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d6a4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002d6a8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002d6ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002d6b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d694] = 8

EsoDoom.AotBlocks[0x2d6b4] = function(S)
        -- 0x0002d6b4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002d6b8 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002d6bc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d6c0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d6c4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d6c8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d6cc SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002d6d0 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002d6d4 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002d6d8 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002d6dc SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002d6e0 JAL
        S.R1 = 0x2d6e4
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2d6b4] = 12

EsoDoom.AotBlocks[0x2d6e0] = function(S)
        -- 0x0002d6e0 JAL
        S.R1 = 0x2d6e4
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2d6e0] = 1

EsoDoom.AotBlocks[0x2d6e4] = function(S)
        -- 0x0002d6e4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d6e8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d6ec BEQ
        if S.R10 == S.R0 then S.pc = 0x2d798 else S.pc = 0x2d6f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d6e4] = 3

EsoDoom.AotBlocks[0x2d6f0] = function(S)
        -- 0x0002d6f0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d6f4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d6f8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d6fc ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d700 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002d704 JAL
        S.R1 = 0x2d708
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2d6f0] = 6

EsoDoom.AotBlocks[0x2d708] = function(S)
        -- 0x0002d708 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d70c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d710 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d7c0 else S.pc = 0x2d714 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d708] = 3

EsoDoom.AotBlocks[0x2d714] = function(S)
        -- 0x0002d714 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d718 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d71c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d720 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d724 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R19 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002d728 JAL
        S.R1 = 0x2d72c
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2d714] = 6

EsoDoom.AotBlocks[0x2d72c] = function(S)
        -- 0x0002d72c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d730 SLLI
        S.R19 = BitAnd((S.R19 * 256), 0xFFFFFFFF)
        -- 0x0002d734 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d738 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d7e8 else S.pc = 0x2d73c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d72c] = 4

EsoDoom.AotBlocks[0x2d73c] = function(S)
        -- 0x0002d73c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d740 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d744 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d748 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d74c LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002d750 JAL
        S.R1 = 0x2d754
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2d73c] = 6

EsoDoom.AotBlocks[0x2d754] = function(S)
        -- 0x0002d754 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d758 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x0002d75c OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R19), 0xFFFFFFFF)
        -- 0x0002d760 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d764 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x0002d768 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d810 else S.pc = 0x2d76c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d754] = 6

EsoDoom.AotBlocks[0x2d76c] = function(S)
        -- 0x0002d76c LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002d770 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002d774 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002d778 SLLI
        S.R10 = BitAnd((S.R10 * 16777216), 0xFFFFFFFF)
        -- 0x0002d77c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R8), 0xFFFFFFFF)
        -- 0x0002d780 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002d784 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002d788 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d78c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002d790 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002d794 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d76c] = 11

EsoDoom.AotBlocks[0x2d798] = function(S)
        -- 0x0002d798 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d79c LUI
        S.R10 = 0x6a000
        -- 0x0002d7a0 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002d7a4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d7a8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002d7ac ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d7b0 JAL
        S.R1 = 0x2d7b4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d798] = 7

EsoDoom.AotBlocks[0x2d7b4] = function(S)
        -- 0x0002d7b4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d7b8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d7bc JAL
        S.pc = 0x2d6f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2d7b4] = 3

EsoDoom.AotBlocks[0x2d7c0] = function(S)
        -- 0x0002d7c0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d7c4 LUI
        S.R10 = 0x6a000
        -- 0x0002d7c8 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002d7cc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d7d0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002d7d4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d7d8 JAL
        S.R1 = 0x2d7dc
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d7c0] = 7

EsoDoom.AotBlocks[0x2d7dc] = function(S)
        -- 0x0002d7dc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d7e0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d7e4 JAL
        S.pc = 0x2d714
        return
end
EsoDoom.AotBlockInsnCounts[0x2d7dc] = 3

EsoDoom.AotBlocks[0x2d7e8] = function(S)
        -- 0x0002d7e8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d7ec LUI
        S.R10 = 0x6a000
        -- 0x0002d7f0 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002d7f4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d7f8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002d7fc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d800 JAL
        S.R1 = 0x2d804
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d7e8] = 7

EsoDoom.AotBlocks[0x2d804] = function(S)
        -- 0x0002d804 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d808 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d80c JAL
        S.pc = 0x2d73c
        return
end
EsoDoom.AotBlockInsnCounts[0x2d804] = 3

EsoDoom.AotBlocks[0x2d810] = function(S)
        -- 0x0002d810 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d814 LUI
        S.R10 = 0x6a000
        -- 0x0002d818 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002d81c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d820 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002d824 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d828 JAL
        S.R1 = 0x2d82c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d810] = 7

EsoDoom.AotBlocks[0x2d82c] = function(S)
        -- 0x0002d82c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d830 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d834 JAL
        S.pc = 0x2d76c
        return
end
EsoDoom.AotBlockInsnCounts[0x2d82c] = 3

EsoDoom.AotBlocks[0x2d838] = function(S)
        -- 0x0002d838 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002d83c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002d840 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d844 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002d848 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002d84c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002d850 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002d854 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002d858 JAL
        S.R1 = 0x2d85c
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d838] = 9

EsoDoom.AotBlocks[0x2d85c] = function(S)
        -- 0x0002d85c LW
        S.R10 = S.mem[(S.R8 + (4))] or 0
        -- 0x0002d860 JAL
        S.R1 = 0x2d864
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d85c] = 2

EsoDoom.AotBlocks[0x2d864] = function(S)
        -- 0x0002d864 LW
        S.R10 = S.mem[(S.R8 + (8))] or 0
        -- 0x0002d868 JAL
        S.R1 = 0x2d86c
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d864] = 2

EsoDoom.AotBlocks[0x2d86c] = function(S)
        -- 0x0002d86c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d870 LW
        S.R9 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002d874 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d878 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d87c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d880 SB
        do local a = S.R2 + (15)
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
        -- 0x0002d884 JAL
        S.R1 = 0x2d888
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d86c] = 7

EsoDoom.AotBlocks[0x2d888] = function(S)
        -- 0x0002d888 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d88c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d890 BEQ
        if S.R10 == S.R0 then S.pc = 0x2da14 else S.pc = 0x2d894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d888] = 3

EsoDoom.AotBlocks[0x2d894] = function(S)
        -- 0x0002d894 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d898 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d89c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 8), 0xFFFFFFFF)
        -- 0x0002d8a0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d8a4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d8a8 SB
        do local a = S.R2 + (15)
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
        -- 0x0002d8ac JAL
        S.R1 = 0x2d8b0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d894] = 7

EsoDoom.AotBlocks[0x2d8a8] = function(S)
        -- 0x0002d8a8 SB
        do local a = S.R2 + (15)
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
        -- 0x0002d8ac JAL
        S.R1 = 0x2d8b0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8a8] = 2

EsoDoom.AotBlocks[0x2d8b0] = function(S)
        -- 0x0002d8b0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d8b4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d8b8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2da3c else S.pc = 0x2d8bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8b0] = 3

EsoDoom.AotBlocks[0x2d8bc] = function(S)
        -- 0x0002d8bc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d8c0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d8c4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x0002d8c8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d8cc ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d8d0 SB
        do local a = S.R2 + (15)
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
        -- 0x0002d8d4 JAL
        S.R1 = 0x2d8d8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8bc] = 7

EsoDoom.AotBlocks[0x2d8d8] = function(S)
        -- 0x0002d8d8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d8dc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d8e0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2da64 else S.pc = 0x2d8e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8d8] = 3

EsoDoom.AotBlocks[0x2d8e4] = function(S)
        -- 0x0002d8e4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d8e8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d8ec SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 24), 0xFFFFFFFF)
        -- 0x0002d8f0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d8f4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d8f8 SB
        do local a = S.R2 + (15)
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
        -- 0x0002d8fc JAL
        S.R1 = 0x2d900
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8e4] = 7

EsoDoom.AotBlocks[0x2d900] = function(S)
        -- 0x0002d900 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d904 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d908 BEQ
        if S.R10 == S.R0 then S.pc = 0x2da8c else S.pc = 0x2d90c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d900] = 3

EsoDoom.AotBlocks[0x2d90c] = function(S)
        -- 0x0002d90c LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0002d910 LW
        S.R9 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002d914 LUI
        S.R15 = 0xba2e9000
        -- 0x0002d918 ADDI
        S.R15 = BitAnd((S.R15 + (-1117)), 0xFFFFFFFF)
        -- 0x0002d91c SUB
        S.R9 = BitAnd((S.R9 - S.R14), 0xFFFFFFFF)
        -- 0x0002d920 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 3), 0xFFFFFFFF)
        -- 0x0002d924 MUL
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R9 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002d928 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d92c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d930 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d934 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d938 SB
        do local a = S.R2 + (15)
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
        -- 0x0002d93c JAL
        S.R1 = 0x2d940
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d90c] = 13

EsoDoom.AotBlocks[0x2d940] = function(S)
        -- 0x0002d940 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d944 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d948 BEQ
        if S.R10 == S.R0 then S.pc = 0x2dab4 else S.pc = 0x2d94c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d940] = 3

EsoDoom.AotBlocks[0x2d94c] = function(S)
        -- 0x0002d94c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d950 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d954 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 8), 0xFFFFFFFF)
        -- 0x0002d958 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d95c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d960 SB
        do local a = S.R2 + (15)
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
        -- 0x0002d964 JAL
        S.R1 = 0x2d968
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d94c] = 7

EsoDoom.AotBlocks[0x2d968] = function(S)
        -- 0x0002d968 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d96c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d970 BEQ
        if S.R10 == S.R0 then S.pc = 0x2dadc else S.pc = 0x2d974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d968] = 3

EsoDoom.AotBlocks[0x2d974] = function(S)
        -- 0x0002d974 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d978 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d97c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x0002d980 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d984 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d988 SB
        do local a = S.R2 + (15)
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
        -- 0x0002d98c JAL
        S.R1 = 0x2d990
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d974] = 7

EsoDoom.AotBlocks[0x2d990] = function(S)
        -- 0x0002d990 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d994 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d998 BEQ
        if S.R10 == S.R0 then S.pc = 0x2db04 else S.pc = 0x2d99c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d990] = 3

EsoDoom.AotBlocks[0x2d99c] = function(S)
        -- 0x0002d99c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d9a0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d9a4 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 24), 0xFFFFFFFF)
        -- 0x0002d9a8 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d9ac ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d9b0 SB
        do local a = S.R2 + (15)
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
        -- 0x0002d9b4 JAL
        S.R1 = 0x2d9b8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d99c] = 7

EsoDoom.AotBlocks[0x2d9b8] = function(S)
        -- 0x0002d9b8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d9bc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d9c0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2db2c else S.pc = 0x2d9c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9b8] = 3

EsoDoom.AotBlocks[0x2d9c4] = function(S)
        -- 0x0002d9c4 LW
        S.R10 = S.mem[(S.R8 + (20))] or 0
        -- 0x0002d9c8 JAL
        S.R1 = 0x2d9cc
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9c4] = 2

EsoDoom.AotBlocks[0x2d9cc] = function(S)
        -- 0x0002d9cc LW
        S.R10 = S.mem[(S.R8 + (24))] or 0
        -- 0x0002d9d0 JAL
        S.R1 = 0x2d9d4
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9cc] = 2

EsoDoom.AotBlocks[0x2d9d4] = function(S)
        -- 0x0002d9d4 LW
        S.R10 = S.mem[(S.R8 + (28))] or 0
        -- 0x0002d9d8 JAL
        S.R1 = 0x2d9dc
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9d4] = 2

EsoDoom.AotBlocks[0x2d9dc] = function(S)
        -- 0x0002d9dc LW
        S.R10 = S.mem[(S.R8 + (32))] or 0
        -- 0x0002d9e0 JAL
        S.R1 = 0x2d9e4
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9dc] = 2

EsoDoom.AotBlocks[0x2d9e4] = function(S)
        -- 0x0002d9e4 LW
        S.R10 = S.mem[(S.R8 + (36))] or 0
        -- 0x0002d9e8 JAL
        S.R1 = 0x2d9ec
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9e4] = 2

EsoDoom.AotBlocks[0x2d9ec] = function(S)
        -- 0x0002d9ec LW
        S.R10 = S.mem[(S.R8 + (40))] or 0
        -- 0x0002d9f0 JAL
        S.R1 = 0x2d9f4
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9ec] = 2

EsoDoom.AotBlocks[0x2d9f4] = function(S)
        -- 0x0002d9f4 LW
        S.R10 = S.mem[(S.R8 + (44))] or 0
        -- 0x0002d9f8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002d9fc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002da00 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002da04 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002da08 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002da0c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002da10 JAL
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9f4] = 8

EsoDoom.AotBlocks[0x2da14] = function(S)
        -- 0x0002da14 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002da18 LUI
        S.R10 = 0x69000
        -- 0x0002da1c ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002da20 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002da24 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002da28 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da2c JAL
        S.R1 = 0x2da30
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2da14] = 7

EsoDoom.AotBlocks[0x2da30] = function(S)
        -- 0x0002da30 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da34 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002da38 JAL
        S.pc = 0x2d894
        return
end
EsoDoom.AotBlockInsnCounts[0x2da30] = 3

EsoDoom.AotBlocks[0x2da3c] = function(S)
        -- 0x0002da3c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002da40 LUI
        S.R10 = 0x69000
        -- 0x0002da44 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002da48 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002da4c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002da50 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da54 JAL
        S.R1 = 0x2da58
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2da3c] = 7

EsoDoom.AotBlocks[0x2da58] = function(S)
        -- 0x0002da58 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da5c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002da60 JAL
        S.pc = 0x2d8bc
        return
end
EsoDoom.AotBlockInsnCounts[0x2da58] = 3

EsoDoom.AotBlocks[0x2da64] = function(S)
        -- 0x0002da64 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002da68 LUI
        S.R10 = 0x69000
        -- 0x0002da6c ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002da70 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002da74 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002da78 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da7c JAL
        S.R1 = 0x2da80
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2da64] = 7

EsoDoom.AotBlocks[0x2da80] = function(S)
        -- 0x0002da80 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da84 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002da88 JAL
        S.pc = 0x2d8e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2da80] = 3

EsoDoom.AotBlocks[0x2da8c] = function(S)
        -- 0x0002da8c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002da90 LUI
        S.R10 = 0x69000
        -- 0x0002da94 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002da98 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002da9c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002daa0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002daa4 JAL
        S.R1 = 0x2daa8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2da8c] = 7

EsoDoom.AotBlocks[0x2daa8] = function(S)
        -- 0x0002daa8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002daac SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002dab0 JAL
        S.pc = 0x2d90c
        return
end
EsoDoom.AotBlockInsnCounts[0x2daa8] = 3

EsoDoom.AotBlocks[0x2dab4] = function(S)
        -- 0x0002dab4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002dab8 LUI
        S.R10 = 0x69000
        -- 0x0002dabc ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002dac0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002dac4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002dac8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dacc JAL
        S.R1 = 0x2dad0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dab4] = 7

EsoDoom.AotBlocks[0x2dad0] = function(S)
        -- 0x0002dad0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dad4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002dad8 JAL
        S.pc = 0x2d94c
        return
end
EsoDoom.AotBlockInsnCounts[0x2dad0] = 3

EsoDoom.AotBlocks[0x2dadc] = function(S)
        -- 0x0002dadc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002dae0 LUI
        S.R10 = 0x69000
        -- 0x0002dae4 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002dae8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002daec ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002daf0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002daf4 JAL
        S.R1 = 0x2daf8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dadc] = 7

EsoDoom.AotBlocks[0x2daf8] = function(S)
        -- 0x0002daf8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dafc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002db00 JAL
        S.pc = 0x2d974
        return
end
EsoDoom.AotBlockInsnCounts[0x2daf8] = 3

EsoDoom.AotBlocks[0x2db04] = function(S)
        -- 0x0002db04 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002db08 LUI
        S.R10 = 0x69000
        -- 0x0002db0c ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002db10 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002db14 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002db18 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002db1c JAL
        S.R1 = 0x2db20
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2db04] = 7

EsoDoom.AotBlocks[0x2db20] = function(S)
        -- 0x0002db20 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002db24 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002db28 JAL
        S.pc = 0x2d99c
        return
end
EsoDoom.AotBlockInsnCounts[0x2db20] = 3

EsoDoom.AotBlocks[0x2db2c] = function(S)
        -- 0x0002db2c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002db30 LUI
        S.R10 = 0x69000
        -- 0x0002db34 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002db38 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002db3c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002db40 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002db44 JAL
        S.R1 = 0x2db48
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2db2c] = 7

EsoDoom.AotBlocks[0x2db48] = function(S)
        -- 0x0002db48 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002db4c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002db50 JAL
        S.pc = 0x2d9c4
        return
end
EsoDoom.AotBlockInsnCounts[0x2db48] = 3

EsoDoom.AotBlocks[0x2db54] = function(S)
        -- 0x0002db54 LW
        S.R10 = S.mem[(S.R3 + (-280))] or 0
        -- 0x0002db58 BEQ
        if S.R10 == S.R0 then S.pc = 0x2db60 else S.pc = 0x2db5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2db54] = 2

EsoDoom.AotBlocks[0x2db5c] = function(S)
        -- 0x0002db5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2db5c] = 1

EsoDoom.AotBlocks[0x2db60] = function(S)
        -- 0x0002db60 LW
        S.R10 = S.mem[(S.R3 + (-1004))] or 0
        -- 0x0002db64 LUI
        S.R11 = 0x6a000
        -- 0x0002db68 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002db6c ADDI
        S.R11 = BitAnd((S.R11 + (-1972)), 0xFFFFFFFF)
        -- 0x0002db70 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002db74 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002db78 JAL
        S.R1 = 0x2db7c
        S.pc = 0x1f3dc
        return
end
EsoDoom.AotBlockInsnCounts[0x2db60] = 7

EsoDoom.AotBlocks[0x2db7c] = function(S)
        -- 0x0002db7c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002db80 SW
        S.mem[(S.R3 + (-280))] = S.R10
        -- 0x0002db84 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002db88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2db7c] = 4

EsoDoom.AotBlocks[0x2db8c] = function(S)
        -- 0x0002db8c ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0002db90 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0002db94 LW
        S.R15 = S.mem[(S.R3 + (-284))] or 0
        -- 0x0002db98 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0002db9c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0002dba0 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0002dba4 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002dba8 BEQ
        if S.R15 == S.R0 then S.pc = 0x2dbf8 else S.pc = 0x2dbac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2db8c] = 8

EsoDoom.AotBlocks[0x2dbac] = function(S)
        -- 0x0002dbac LUI
        S.R12 = 0x6a000
        -- 0x0002dbb0 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002dbb4 ADDI
        S.R12 = BitAnd((S.R12 + (-1960)), 0xFFFFFFFF)
        -- 0x0002dbb8 ADDI
        S.R11 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0002dbbc JAL
        S.R1 = 0x2dbc0
        S.pc = 0x533a8
        return
end
EsoDoom.AotBlockInsnCounts[0x2dbac] = 5

EsoDoom.AotBlocks[0x2dbc0] = function(S)
        -- 0x0002dbc0 LW
        S.R13 = S.mem[(S.R3 + (-1004))] or 0
        -- 0x0002dbc4 LW
        S.R11 = S.mem[(S.R3 + (-288))] or 0
        -- 0x0002dbc8 LW
        S.R10 = S.mem[(S.R3 + (-284))] or 0
        -- 0x0002dbcc LUI
        S.R12 = 0x6a000
        -- 0x0002dbd0 ADDI
        S.R14 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002dbd4 ADDI
        S.R12 = BitAnd((S.R12 + (-1944)), 0xFFFFFFFF)
        -- 0x0002dbd8 JAL
        S.R1 = 0x2dbdc
        S.pc = 0x1f584
        return
end
EsoDoom.AotBlockInsnCounts[0x2dbc0] = 7

EsoDoom.AotBlocks[0x2dbdc] = function(S)
        -- 0x0002dbdc LW
        S.R10 = S.mem[(S.R3 + (-284))] or 0
        -- 0x0002dbe0 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0002dbe4 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0002dbe8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0002dbec LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0002dbf0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0002dbf4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dbdc] = 7

EsoDoom.AotBlocks[0x2dbf8] = function(S)
        -- 0x0002dbf8 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0002dbfc LW
        S.R10 = S.mem[(S.R3 + (-1004))] or 0
        -- 0x0002dc00 JAL
        S.R1 = 0x2dc04
        S.pc = 0x54aac
        return
end
EsoDoom.AotBlockInsnCounts[0x2dbf8] = 3

EsoDoom.AotBlocks[0x2dc04] = function(S)
        -- 0x0002dc04 ADDI
        S.R10 = BitAnd((S.R10 + (32)), 0xFFFFFFFF)
        -- 0x0002dc08 SW
        S.mem[(S.R3 + (-288))] = S.R10
        -- 0x0002dc0c JAL
        S.R1 = 0x2dc10
        S.pc = 0x4bcc8
        return
end
EsoDoom.AotBlockInsnCounts[0x2dc04] = 3

EsoDoom.AotBlocks[0x2dc10] = function(S)
        -- 0x0002dc10 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002dc14 SW
        S.mem[(S.R3 + (-284))] = S.R10
        -- 0x0002dc18 JAL
        S.pc = 0x2dbac
        return
end
EsoDoom.AotBlockInsnCounts[0x2dc10] = 3

EsoDoom.AotBlocks[0x2dc1c] = function(S)
        -- 0x0002dc1c ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0002dc20 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0002dc24 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0002dc28 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0002dc2c SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0002dc30 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0002dc34 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0002dc38 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0002dc3c SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0002dc40 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0002dc44 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002dc48 BEQ
        if S.R15 == S.R0 then S.pc = 0x2e048 else S.pc = 0x2dc4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dc1c] = 12

EsoDoom.AotBlocks[0x2dc4c] = function(S)
        -- 0x0002dc4c LUI
        S.R14 = 0x69000
        -- 0x0002dc50 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002dc54 ADDI
        S.R23 = BitAnd((S.R14 + (2012)), 0xFFFFFFFF)
        -- 0x0002dc58 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002dc5c ADDI
        S.R8 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002dc60 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dc64 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dc68 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dc6c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dc70 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002dc74 SB
        do local a = S.R2 + (16)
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
        -- 0x0002dc78 JAL
        S.R1 = 0x2dc7c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dc4c] = 12

EsoDoom.AotBlocks[0x2dc64] = function(S)
        -- 0x0002dc64 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dc68 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dc6c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dc70 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002dc74 SB
        do local a = S.R2 + (16)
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
        -- 0x0002dc78 JAL
        S.R1 = 0x2dc7c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dc64] = 6

EsoDoom.AotBlocks[0x2dc7c] = function(S)
        -- 0x0002dc7c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002dc80 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002dc84 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ded0 else S.pc = 0x2dc88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dc7c] = 3

EsoDoom.AotBlocks[0x2dc88] = function(S)
        -- 0x0002dc88 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0002dc8c ADD
        S.R15 = BitAnd((S.R20 + S.R9), 0xFFFFFFFF)
        -- 0x0002dc90 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002dc94 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2dc64 else S.pc = 0x2dc98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dc88] = 4

EsoDoom.AotBlocks[0x2dc98] = function(S)
        -- 0x0002dc98 ADDI
        S.R15 = BitAnd((S.R0 + (23)), 0xFFFFFFFF)
        -- 0x0002dc9c BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2dcdc else S.pc = 0x2dca0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dc98] = 2

EsoDoom.AotBlocks[0x2dca0] = function(S)
        -- 0x0002dca0 LUI
        S.R21 = 0x69000
        -- 0x0002dca4 ADDI
        S.R21 = BitAnd((S.R21 + (2012)), 0xFFFFFFFF)
        -- 0x0002dca8 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dcac ADDI
        S.R20 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0002dcb0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dcb4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dcb8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dcbc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002dcc0 SB
        do local a = S.R2 + (16)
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
        -- 0x0002dcc4 JAL
        S.R1 = 0x2dcc8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dca0] = 10

EsoDoom.AotBlocks[0x2dcb0] = function(S)
        -- 0x0002dcb0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dcb4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dcb8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dcbc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002dcc0 SB
        do local a = S.R2 + (16)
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
        -- 0x0002dcc4 JAL
        S.R1 = 0x2dcc8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dcb0] = 6

EsoDoom.AotBlocks[0x2dcc8] = function(S)
        -- 0x0002dcc8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002dccc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002dcd0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2df00 else S.pc = 0x2dcd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dcc8] = 3

EsoDoom.AotBlocks[0x2dcd4] = function(S)
        -- 0x0002dcd4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0002dcd8 BNE
        if S.R9 ~= S.R20 then S.pc = 0x2dcb0 else S.pc = 0x2dcdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dcd4] = 2

EsoDoom.AotBlocks[0x2dcdc] = function(S)
        -- 0x0002dcdc SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0002dce0 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x0002dce4 SW
        S.mem[(S.R8 + (8))] = S.R0
        -- 0x0002dce8 SW
        S.mem[(S.R8 + (12))] = S.R0
        -- 0x0002dcec JAL
        S.R1 = 0x2dcf0
        S.pc = 0x18eb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dcdc] = 5

EsoDoom.AotBlocks[0x2dcf0] = function(S)
        -- 0x0002dcf0 LUI
        S.R12 = 0x6a000
        -- 0x0002dcf4 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002dcf8 ADDI
        S.R12 = BitAnd((S.R12 + (-1936)), 0xFFFFFFFF)
        -- 0x0002dcfc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002dd00 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0002dd04 LUI
        S.R9 = 0x69000
        -- 0x0002dd08 JAL
        S.R1 = 0x2dd0c
        S.pc = 0x1f584
        return
end
EsoDoom.AotBlockInsnCounts[0x2dcf0] = 7

EsoDoom.AotBlocks[0x2dd0c] = function(S)
        -- 0x0002dd0c ADDI
        S.R9 = BitAnd((S.R9 + (2012)), 0xFFFFFFFF)
        -- 0x0002dd10 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dd14 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002dd18 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dd1c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dd20 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dd24 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002dd28 SB
        do local a = S.R2 + (15)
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
        -- 0x0002dd2c JAL
        S.R1 = 0x2dd30
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd0c] = 9

EsoDoom.AotBlocks[0x2dd14] = function(S)
        -- 0x0002dd14 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002dd18 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dd1c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dd20 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dd24 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002dd28 SB
        do local a = S.R2 + (15)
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
        -- 0x0002dd2c JAL
        S.R1 = 0x2dd30
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd14] = 7

EsoDoom.AotBlocks[0x2dd30] = function(S)
        -- 0x0002dd30 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002dd34 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002dd38 BEQ
        if S.R10 == S.R0 then S.pc = 0x2dea4 else S.pc = 0x2dd3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd30] = 3

EsoDoom.AotBlocks[0x2dd3c] = function(S)
        -- 0x0002dd3c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0002dd40 ADDI
        S.R15 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002dd44 BNE
        if S.R15 ~= S.R8 then S.pc = 0x2dd14 else S.pc = 0x2dd48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd3c] = 3

EsoDoom.AotBlocks[0x2dd48] = function(S)
        -- 0x0002dd48 LW
        S.R15 = S.mem[(S.R3 + (-716))] or 0
        -- 0x0002dd4c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dd50 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dd54 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dd58 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002dd5c SB
        do local a = S.R2 + (15)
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
        -- 0x0002dd60 JAL
        S.R1 = 0x2dd64
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd48] = 7

EsoDoom.AotBlocks[0x2dd64] = function(S)
        -- 0x0002dd64 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002dd68 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002dd6c BEQ
        if S.R10 == S.R0 then S.pc = 0x2df58 else S.pc = 0x2dd70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd64] = 3

EsoDoom.AotBlocks[0x2dd70] = function(S)
        -- 0x0002dd70 LW
        S.R15 = S.mem[(S.R3 + (-724))] or 0
        -- 0x0002dd74 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dd78 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dd7c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dd80 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002dd84 SB
        do local a = S.R2 + (15)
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
        -- 0x0002dd88 JAL
        S.R1 = 0x2dd8c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd70] = 7

EsoDoom.AotBlocks[0x2dd8c] = function(S)
        -- 0x0002dd8c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002dd90 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002dd94 BEQ
        if S.R10 == S.R0 then S.pc = 0x2df80 else S.pc = 0x2dd98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd8c] = 3

EsoDoom.AotBlocks[0x2dd98] = function(S)
        -- 0x0002dd98 LW
        S.R15 = S.mem[(S.R3 + (-728))] or 0
        -- 0x0002dd9c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dda0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dda4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dda8 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002ddac SB
        do local a = S.R2 + (15)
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
        -- 0x0002ddb0 JAL
        S.R1 = 0x2ddb4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd98] = 7

EsoDoom.AotBlocks[0x2ddb4] = function(S)
        -- 0x0002ddb4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002ddb8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002ddbc BEQ
        if S.R10 == S.R0 then S.pc = 0x2dfa8 else S.pc = 0x2ddc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ddb4] = 3

EsoDoom.AotBlocks[0x2ddc0] = function(S)
        -- 0x0002ddc0 LUI
        S.R8 = 0x498000
        -- 0x0002ddc4 ADDI
        S.R8 = BitAnd((S.R8 + (980)), 0xFFFFFFFF)
        -- 0x0002ddc8 ADDI
        S.R9 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0002ddcc LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002ddd0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ddd4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ddd8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dddc ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002dde0 SB
        do local a = S.R2 + (15)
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
        -- 0x0002dde4 JAL
        S.R1 = 0x2dde8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ddc0] = 10

EsoDoom.AotBlocks[0x2ddcc] = function(S)
        -- 0x0002ddcc LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002ddd0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ddd4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ddd8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dddc ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002dde0 SB
        do local a = S.R2 + (15)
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
        -- 0x0002dde4 JAL
        S.R1 = 0x2dde8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ddcc] = 7

EsoDoom.AotBlocks[0x2dde8] = function(S)
        -- 0x0002dde8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002ddec OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002ddf0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2df28 else S.pc = 0x2ddf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dde8] = 3

EsoDoom.AotBlocks[0x2ddf4] = function(S)
        -- 0x0002ddf4 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0002ddf8 BNE
        if S.R9 ~= S.R8 then S.pc = 0x2ddcc else S.pc = 0x2ddfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ddf4] = 2

EsoDoom.AotBlocks[0x2ddfc] = function(S)
        -- 0x0002ddfc LH
        do local a = S.R3 + (-110); local m = a % 4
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
        -- 0x0002de00 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002de04 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002de08 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002de0c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002de10 SB
        do local a = S.R2 + (15)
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
        -- 0x0002de14 JAL
        S.R1 = 0x2de18
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ddfc] = 7

EsoDoom.AotBlocks[0x2de18] = function(S)
        -- 0x0002de18 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002de1c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002de20 BEQ
        if S.R10 == S.R0 then S.pc = 0x2dfd0 else S.pc = 0x2de24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2de18] = 3

EsoDoom.AotBlocks[0x2de24] = function(S)
        -- 0x0002de24 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x0002de28 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002de2c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002de30 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x0002de34 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002de38 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002de3c SB
        do local a = S.R2 + (15)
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
        -- 0x0002de40 JAL
        S.R1 = 0x2de44
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2de24] = 8

EsoDoom.AotBlocks[0x2de44] = function(S)
        -- 0x0002de44 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002de48 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002de4c BEQ
        if S.R10 == S.R0 then S.pc = 0x2dff8 else S.pc = 0x2de50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2de44] = 3

EsoDoom.AotBlocks[0x2de50] = function(S)
        -- 0x0002de50 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x0002de54 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002de58 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002de5c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002de60 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002de64 SB
        do local a = S.R2 + (15)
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
        -- 0x0002de68 JAL
        S.R1 = 0x2de6c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2de50] = 7

EsoDoom.AotBlocks[0x2de6c] = function(S)
        -- 0x0002de6c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002de70 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002de74 BEQ
        if S.R10 == S.R0 then S.pc = 0x2e020 else S.pc = 0x2de78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2de6c] = 3

EsoDoom.AotBlocks[0x2de78] = function(S)
        -- 0x0002de78 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0002de7c LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0002de80 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0002de84 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0002de88 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0002de8c LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0002de90 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0002de94 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0002de98 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002de9c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0002dea0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2de78] = 11

EsoDoom.AotBlocks[0x2dea4] = function(S)
        -- 0x0002dea4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002dea8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002deac ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002deb0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002deb4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002deb8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0002debc JAL
        S.R1 = 0x2dec0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dea4] = 7

EsoDoom.AotBlocks[0x2dec0] = function(S)
        -- 0x0002dec0 ADDI
        S.R15 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002dec4 SW
        S.mem[(S.R3 + (-276))] = S.R21
        -- 0x0002dec8 BNE
        if S.R15 ~= S.R8 then S.pc = 0x2dd14 else S.pc = 0x2decc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dec0] = 3

EsoDoom.AotBlocks[0x2decc] = function(S)
        -- 0x0002decc JAL
        S.pc = 0x2dd48
        return
end
EsoDoom.AotBlockInsnCounts[0x2decc] = 1

EsoDoom.AotBlocks[0x2ded0] = function(S)
        -- 0x0002ded0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ded4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ded8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dedc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002dee0 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0002dee4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0002dee8 JAL
        S.R1 = 0x2deec
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ded0] = 7

EsoDoom.AotBlocks[0x2deec] = function(S)
        -- 0x0002deec ADD
        S.R15 = BitAnd((S.R20 + S.R9), 0xFFFFFFFF)
        -- 0x0002def0 SW
        S.mem[(S.R3 + (-276))] = S.R22
        -- 0x0002def4 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002def8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2dc64 else S.pc = 0x2defc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2deec] = 4

EsoDoom.AotBlocks[0x2defc] = function(S)
        -- 0x0002defc JAL
        S.pc = 0x2dc98
        return
end
EsoDoom.AotBlockInsnCounts[0x2defc] = 1

EsoDoom.AotBlocks[0x2df00] = function(S)
        -- 0x0002df00 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002df04 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002df08 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002df0c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002df10 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002df14 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0002df18 JAL
        S.R1 = 0x2df1c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2df00] = 7

EsoDoom.AotBlocks[0x2df1c] = function(S)
        -- 0x0002df1c SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x0002df20 BNE
        if S.R9 ~= S.R20 then S.pc = 0x2dcb0 else S.pc = 0x2df24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2df1c] = 2

EsoDoom.AotBlocks[0x2df24] = function(S)
        -- 0x0002df24 JAL
        S.pc = 0x2dcdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2df24] = 1

EsoDoom.AotBlocks[0x2df28] = function(S)
        -- 0x0002df28 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002df2c LUI
        S.R10 = 0x69000
        -- 0x0002df30 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002df34 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002df38 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002df3c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002df40 JAL
        S.R1 = 0x2df44
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2df28] = 7

EsoDoom.AotBlocks[0x2df44] = function(S)
        -- 0x0002df44 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002df48 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0002df4c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002df50 BNE
        if S.R9 ~= S.R8 then S.pc = 0x2ddcc else S.pc = 0x2df54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2df44] = 4

EsoDoom.AotBlocks[0x2df54] = function(S)
        -- 0x0002df54 JAL
        S.pc = 0x2ddfc
        return
end
EsoDoom.AotBlockInsnCounts[0x2df54] = 1

EsoDoom.AotBlocks[0x2df58] = function(S)
        -- 0x0002df58 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002df5c LUI
        S.R10 = 0x69000
        -- 0x0002df60 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002df64 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002df68 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002df6c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002df70 JAL
        S.R1 = 0x2df74
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2df58] = 7

EsoDoom.AotBlocks[0x2df74] = function(S)
        -- 0x0002df74 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002df78 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002df7c JAL
        S.pc = 0x2dd70
        return
end
EsoDoom.AotBlockInsnCounts[0x2df74] = 3

EsoDoom.AotBlocks[0x2df80] = function(S)
        -- 0x0002df80 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002df84 LUI
        S.R10 = 0x69000
        -- 0x0002df88 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002df8c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002df90 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002df94 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002df98 JAL
        S.R1 = 0x2df9c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2df80] = 7

EsoDoom.AotBlocks[0x2df9c] = function(S)
        -- 0x0002df9c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dfa0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002dfa4 JAL
        S.pc = 0x2dd98
        return
end
EsoDoom.AotBlockInsnCounts[0x2df9c] = 3

EsoDoom.AotBlocks[0x2dfa8] = function(S)
        -- 0x0002dfa8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002dfac LUI
        S.R10 = 0x69000
        -- 0x0002dfb0 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002dfb4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002dfb8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002dfbc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dfc0 JAL
        S.R1 = 0x2dfc4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dfa8] = 7

EsoDoom.AotBlocks[0x2dfc4] = function(S)
        -- 0x0002dfc4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dfc8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002dfcc JAL
        S.pc = 0x2ddc0
        return
end
EsoDoom.AotBlockInsnCounts[0x2dfc4] = 3

EsoDoom.AotBlocks[0x2dfd0] = function(S)
        -- 0x0002dfd0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002dfd4 LUI
        S.R10 = 0x69000
        -- 0x0002dfd8 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002dfdc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002dfe0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002dfe4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dfe8 JAL
        S.R1 = 0x2dfec
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dfd0] = 7

EsoDoom.AotBlocks[0x2dfec] = function(S)
        -- 0x0002dfec ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dff0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002dff4 JAL
        S.pc = 0x2de24
        return
end
EsoDoom.AotBlockInsnCounts[0x2dfec] = 3

EsoDoom.AotBlocks[0x2dff8] = function(S)
        -- 0x0002dff8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002dffc LUI
        S.R10 = 0x69000
        -- 0x0002e000 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002e004 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e008 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002e00c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e010 JAL
        S.R1 = 0x2e014
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dff8] = 7

EsoDoom.AotBlocks[0x2e014] = function(S)
        -- 0x0002e014 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e018 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002e01c JAL
        S.pc = 0x2de50
        return
end
EsoDoom.AotBlockInsnCounts[0x2e014] = 3

EsoDoom.AotBlocks[0x2e020] = function(S)
        -- 0x0002e020 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e024 LUI
        S.R10 = 0x69000
        -- 0x0002e028 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002e02c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e030 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002e034 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e038 JAL
        S.R1 = 0x2e03c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e020] = 7

EsoDoom.AotBlocks[0x2e03c] = function(S)
        -- 0x0002e03c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e040 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002e044 JAL
        S.pc = 0x2de78
        return
end
EsoDoom.AotBlockInsnCounts[0x2e03c] = 3

EsoDoom.AotBlocks[0x2e048] = function(S)
        -- 0x0002e048 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002e04c ADDI
        S.R8 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002e050 JAL
        S.pc = 0x2dca0
        return
end
EsoDoom.AotBlockInsnCounts[0x2e048] = 3

EsoDoom.AotBlocks[0x2e054] = function(S)
        -- 0x0002e054 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0002e058 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0002e05c LUI
        S.R19 = 0x6a000
        -- 0x0002e060 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0002e064 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0002e068 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0002e06c SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0002e070 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0002e074 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0002e078 ADDI
        S.R19 = BitAnd((S.R19 + (-2036)), 0xFFFFFFFF)
        -- 0x0002e07c ADDI
        S.R8 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0002e080 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e084 JAL
        S.pc = 0x2e090
        return
end
EsoDoom.AotBlockInsnCounts[0x2e054] = 13

EsoDoom.AotBlocks[0x2e088] = function(S)
        -- 0x0002e088 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0002e08c BEQ
        if S.R8 == S.R0 then S.pc = 0x2e0d4 else S.pc = 0x2e090 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e088] = 2

EsoDoom.AotBlocks[0x2e090] = function(S)
        -- 0x0002e090 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e094 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e098 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e09c ADDI
        S.R10 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002e0a0 JAL
        S.R1 = 0x2e0a4
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2e090] = 5

EsoDoom.AotBlocks[0x2e0a4] = function(S)
        -- 0x0002e0a4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e0a8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e0ac BNE
        if S.R10 ~= S.R0 then S.pc = 0x2e088 else S.pc = 0x2e0b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e0a4] = 3

EsoDoom.AotBlocks[0x2e0b0] = function(S)
        -- 0x0002e0b0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e0b4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e0b8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e0bc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e0c0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002e0c4 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0002e0c8 JAL
        S.R1 = 0x2e0cc
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e0b0] = 7

EsoDoom.AotBlocks[0x2e0cc] = function(S)
        -- 0x0002e0cc SW
        S.mem[(S.R3 + (-276))] = S.R21
        -- 0x0002e0d0 BNE
        if S.R8 ~= S.R0 then S.pc = 0x2e090 else S.pc = 0x2e0d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e0cc] = 2

EsoDoom.AotBlocks[0x2e0d4] = function(S)
        -- 0x0002e0d4 LUI
        S.R19 = 0x6a000
        -- 0x0002e0d8 ADDI
        S.R19 = BitAnd((S.R19 + (-2036)), 0xFFFFFFFF)
        -- 0x0002e0dc ADDI
        S.R8 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002e0e0 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e0e4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e0e8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e0ec ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e0f0 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002e0f4 JAL
        S.R1 = 0x2e0f8
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2e0d4] = 9

EsoDoom.AotBlocks[0x2e0e4] = function(S)
        -- 0x0002e0e4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e0e8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e0ec ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e0f0 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002e0f4 JAL
        S.R1 = 0x2e0f8
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2e0e4] = 5

EsoDoom.AotBlocks[0x2e0f8] = function(S)
        -- 0x0002e0f8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e0fc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e100 BEQ
        if S.R10 == S.R0 then S.pc = 0x2e17c else S.pc = 0x2e104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e0f8] = 3

EsoDoom.AotBlocks[0x2e104] = function(S)
        -- 0x0002e104 LBU
        do local a = S.R2 + (16); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e108 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0002e10c SB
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
        -- 0x0002e110 ADDI
        S.R15 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002e114 BNE
        if S.R15 ~= S.R8 then S.pc = 0x2e0e4 else S.pc = 0x2e118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e104] = 5

EsoDoom.AotBlocks[0x2e118] = function(S)
        -- 0x0002e118 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0002e11c SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0002e120 SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x0002e124 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0002e128 JAL
        S.R1 = 0x2e12c
        S.pc = 0x18eb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e118] = 5

EsoDoom.AotBlocks[0x2e12c] = function(S)
        -- 0x0002e12c LUI
        S.R12 = 0x6a000
        -- 0x0002e130 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002e134 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0002e138 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002e13c ADDI
        S.R12 = BitAnd((S.R12 + (-1936)), 0xFFFFFFFF)
        -- 0x0002e140 JAL
        S.R1 = 0x2e144
        S.pc = 0x1f584
        return
end
EsoDoom.AotBlockInsnCounts[0x2e12c] = 6

EsoDoom.AotBlocks[0x2e144] = function(S)
        -- 0x0002e144 ADDI
        S.R11 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002e148 ADDI
        S.R10 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002e14c JAL
        S.R1 = 0x2e150
        S.pc = 0x54b38
        return
end
EsoDoom.AotBlockInsnCounts[0x2e144] = 3

EsoDoom.AotBlocks[0x2e150] = function(S)
        -- 0x0002e150 BEQ
        if S.R10 == S.R0 then S.pc = 0x2e1b0 else S.pc = 0x2e154 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e150] = 1

EsoDoom.AotBlocks[0x2e154] = function(S)
        -- 0x0002e154 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002e158 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0002e15c LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0002e160 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0002e164 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0002e168 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0002e16c LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0002e170 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0002e174 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0002e178 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e154] = 10

EsoDoom.AotBlocks[0x2e158] = function(S)
        -- 0x0002e158 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0002e15c LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0002e160 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0002e164 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0002e168 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0002e16c LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0002e170 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0002e174 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0002e178 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e158] = 9

EsoDoom.AotBlocks[0x2e17c] = function(S)
        -- 0x0002e17c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e180 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e184 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e188 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e18c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002e190 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0002e194 JAL
        S.R1 = 0x2e198
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e17c] = 7

EsoDoom.AotBlocks[0x2e198] = function(S)
        -- 0x0002e198 LBU
        do local a = S.R2 + (16); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e19c SW
        S.mem[(S.R3 + (-276))] = S.R21
        -- 0x0002e1a0 SB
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
        -- 0x0002e1a4 ADDI
        S.R15 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002e1a8 BNE
        if S.R8 ~= S.R15 then S.pc = 0x2e0e4 else S.pc = 0x2e1ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e198] = 5

EsoDoom.AotBlocks[0x2e1ac] = function(S)
        -- 0x0002e1ac JAL
        S.pc = 0x2e118
        return
end
EsoDoom.AotBlockInsnCounts[0x2e1ac] = 1

EsoDoom.AotBlocks[0x2e1b0] = function(S)
        -- 0x0002e1b0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e1b4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e1b8 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e1bc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e1c0 JAL
        S.R1 = 0x2e1c4
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2e1b0] = 5

EsoDoom.AotBlocks[0x2e1c4] = function(S)
        -- 0x0002e1c4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e1c8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e1cc BEQ
        if S.R10 == S.R0 then S.pc = 0x2e324 else S.pc = 0x2e1d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e1c4] = 3

EsoDoom.AotBlocks[0x2e1d0] = function(S)
        -- 0x0002e1d0 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e1d4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e1d8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e1dc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e1e0 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e1e4 SW
        S.mem[(S.R3 + (-716))] = S.R14
        -- 0x0002e1e8 JAL
        S.R1 = 0x2e1ec
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2e1d0] = 7

EsoDoom.AotBlocks[0x2e1ec] = function(S)
        -- 0x0002e1ec LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e1f0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e1f4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2e3ec else S.pc = 0x2e1f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e1ec] = 3

EsoDoom.AotBlocks[0x2e1f8] = function(S)
        -- 0x0002e1f8 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e1fc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e200 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e204 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e208 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e20c SW
        S.mem[(S.R3 + (-724))] = S.R14
        -- 0x0002e210 JAL
        S.R1 = 0x2e214
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2e1f8] = 7

EsoDoom.AotBlocks[0x2e214] = function(S)
        -- 0x0002e214 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e218 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e21c BEQ
        if S.R10 == S.R0 then S.pc = 0x2e3c4 else S.pc = 0x2e220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e214] = 3

EsoDoom.AotBlocks[0x2e220] = function(S)
        -- 0x0002e220 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e224 LUI
        S.R8 = 0x498000
        -- 0x0002e228 ADDI
        S.R8 = BitAnd((S.R8 + (980)), 0xFFFFFFFF)
        -- 0x0002e22c ADDI
        S.R19 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0002e230 SW
        S.mem[(S.R3 + (-728))] = S.R14
        -- 0x0002e234 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e238 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e23c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e240 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e244 JAL
        S.R1 = 0x2e248
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2e220] = 10

EsoDoom.AotBlocks[0x2e234] = function(S)
        -- 0x0002e234 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e238 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e23c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e240 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e244 JAL
        S.R1 = 0x2e248
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2e234] = 5

EsoDoom.AotBlocks[0x2e248] = function(S)
        -- 0x0002e248 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e24c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e250 BEQ
        if S.R10 == S.R0 then S.pc = 0x2e2ec else S.pc = 0x2e254 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e248] = 3

EsoDoom.AotBlocks[0x2e254] = function(S)
        -- 0x0002e254 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e258 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0002e25c SW
        S.mem[(S.R8 + (-4))] = S.R15
        -- 0x0002e260 BNE
        if S.R19 ~= S.R8 then S.pc = 0x2e234 else S.pc = 0x2e264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e254] = 4

EsoDoom.AotBlocks[0x2e264] = function(S)
        -- 0x0002e264 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e268 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e26c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e270 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e274 JAL
        S.R1 = 0x2e278
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2e264] = 5

EsoDoom.AotBlocks[0x2e278] = function(S)
        -- 0x0002e278 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e27c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e280 BEQ
        if S.R10 == S.R0 then S.pc = 0x2e39c else S.pc = 0x2e284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e278] = 3

EsoDoom.AotBlocks[0x2e284] = function(S)
        -- 0x0002e284 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e288 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e28c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e290 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e294 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e298 JAL
        S.R1 = 0x2e29c
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2e284] = 6

EsoDoom.AotBlocks[0x2e29c] = function(S)
        -- 0x0002e29c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e2a0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e2a4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2e374 else S.pc = 0x2e2a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e29c] = 3

EsoDoom.AotBlocks[0x2e2a8] = function(S)
        -- 0x0002e2a8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e2ac ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e2b0 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e2b4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e2b8 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R18 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e2bc JAL
        S.R1 = 0x2e2c0
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2e2a8] = 6

EsoDoom.AotBlocks[0x2e2c0] = function(S)
        -- 0x0002e2c0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e2c4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e2c8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2e34c else S.pc = 0x2e2cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e2c0] = 3

EsoDoom.AotBlocks[0x2e2cc] = function(S)
        -- 0x0002e2cc LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e2d0 SLLI
        S.R15 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x0002e2d4 SLLI
        S.R18 = BitAnd((S.R18 * 256), 0xFFFFFFFF)
        -- 0x0002e2d8 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0002e2dc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002e2e0 SW
        S.mem[(S.R3 + (-112))] = S.R15
        -- 0x0002e2e4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e2e8 JAL
        S.pc = 0x2e158
        return
end
EsoDoom.AotBlockInsnCounts[0x2e2cc] = 8

EsoDoom.AotBlocks[0x2e2ec] = function(S)
        -- 0x0002e2ec LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e2f0 LUI
        S.R10 = 0x6a000
        -- 0x0002e2f4 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002e2f8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e2fc ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e300 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e304 JAL
        S.R1 = 0x2e308
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e2ec] = 7

EsoDoom.AotBlocks[0x2e308] = function(S)
        -- 0x0002e308 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e30c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e310 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002e314 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0002e318 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0002e31c BNE
        if S.R19 ~= S.R8 then S.pc = 0x2e234 else S.pc = 0x2e320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e308] = 6

EsoDoom.AotBlocks[0x2e320] = function(S)
        -- 0x0002e320 JAL
        S.pc = 0x2e264
        return
end
EsoDoom.AotBlockInsnCounts[0x2e320] = 1

EsoDoom.AotBlocks[0x2e324] = function(S)
        -- 0x0002e324 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e328 LUI
        S.R10 = 0x6a000
        -- 0x0002e32c ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002e330 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e334 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e338 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e33c JAL
        S.R1 = 0x2e340
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e324] = 7

EsoDoom.AotBlocks[0x2e340] = function(S)
        -- 0x0002e340 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e344 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002e348 JAL
        S.pc = 0x2e1d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2e340] = 3

EsoDoom.AotBlocks[0x2e34c] = function(S)
        -- 0x0002e34c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e350 LUI
        S.R10 = 0x6a000
        -- 0x0002e354 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002e358 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e35c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e360 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e364 JAL
        S.R1 = 0x2e368
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e34c] = 7

EsoDoom.AotBlocks[0x2e368] = function(S)
        -- 0x0002e368 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e36c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002e370 JAL
        S.pc = 0x2e2cc
        return
end
EsoDoom.AotBlockInsnCounts[0x2e368] = 3

EsoDoom.AotBlocks[0x2e374] = function(S)
        -- 0x0002e374 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e378 LUI
        S.R10 = 0x6a000
        -- 0x0002e37c ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002e380 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e384 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e388 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e38c JAL
        S.R1 = 0x2e390
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e374] = 7

EsoDoom.AotBlocks[0x2e390] = function(S)
        -- 0x0002e390 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e394 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002e398 JAL
        S.pc = 0x2e2a8
        return
end
EsoDoom.AotBlockInsnCounts[0x2e390] = 3

EsoDoom.AotBlocks[0x2e39c] = function(S)
        -- 0x0002e39c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e3a0 LUI
        S.R10 = 0x6a000
        -- 0x0002e3a4 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002e3a8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e3ac ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e3b0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e3b4 JAL
        S.R1 = 0x2e3b8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e39c] = 7

EsoDoom.AotBlocks[0x2e3b8] = function(S)
        -- 0x0002e3b8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e3bc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002e3c0 JAL
        S.pc = 0x2e284
        return
end
EsoDoom.AotBlockInsnCounts[0x2e3b8] = 3

EsoDoom.AotBlocks[0x2e3c4] = function(S)
        -- 0x0002e3c4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e3c8 LUI
        S.R10 = 0x6a000
        -- 0x0002e3cc ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002e3d0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e3d4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e3d8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e3dc JAL
        S.R1 = 0x2e3e0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e3c4] = 7

EsoDoom.AotBlocks[0x2e3e0] = function(S)
        -- 0x0002e3e0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e3e4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002e3e8 JAL
        S.pc = 0x2e220
        return
end
EsoDoom.AotBlockInsnCounts[0x2e3e0] = 3

EsoDoom.AotBlocks[0x2e3ec] = function(S)
        -- 0x0002e3ec LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e3f0 LUI
        S.R10 = 0x6a000
        -- 0x0002e3f4 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002e3f8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e3fc ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e400 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e404 JAL
        S.R1 = 0x2e408
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e3ec] = 7

EsoDoom.AotBlocks[0x2e408] = function(S)
        -- 0x0002e408 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e40c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002e410 JAL
        S.pc = 0x2e1f8
        return
end
EsoDoom.AotBlockInsnCounts[0x2e408] = 3

EsoDoom.AotBlocks[0x2e414] = function(S)
        -- 0x0002e414 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e418 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002e41c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e420 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e424 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e428 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002e42c JAL
        S.R1 = 0x2e430
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2e414] = 7

EsoDoom.AotBlocks[0x2e430] = function(S)
        -- 0x0002e430 LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e434 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x0002e438 BEQ
        if S.R10 == S.R0 then S.pc = 0x2e454 else S.pc = 0x2e43c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e430] = 3

EsoDoom.AotBlocks[0x2e43c] = function(S)
        -- 0x0002e43c LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e440 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002e444 ADDI
        S.R10 = BitAnd((S.R10 + (-29)), 0xFFFFFFFF)
        -- 0x0002e448 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x0002e44c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002e450 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e43c] = 6

EsoDoom.AotBlocks[0x2e454] = function(S)
        -- 0x0002e454 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e458 LUI
        S.R10 = 0x6a000
        -- 0x0002e45c ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002e460 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002e464 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e468 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e46c JAL
        S.R1 = 0x2e470
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e454] = 7

EsoDoom.AotBlocks[0x2e470] = function(S)
        -- 0x0002e470 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e474 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002e478 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e47c SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002e480 ADDI
        S.R10 = BitAnd((S.R10 + (-29)), 0xFFFFFFFF)
        -- 0x0002e484 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x0002e488 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002e48c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e470] = 8

EsoDoom.AotBlocks[0x2e490] = function(S)
        -- 0x0002e490 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e494 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002e498 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e49c ADDI
        S.R15 = BitAnd((S.R0 + (29)), 0xFFFFFFFF)
        -- 0x0002e4a0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e4a4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e4a8 SB
        do local a = S.R2 + (15)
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
        -- 0x0002e4ac SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002e4b0 JAL
        S.R1 = 0x2e4b4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e490] = 9

EsoDoom.AotBlocks[0x2e4b4] = function(S)
        -- 0x0002e4b4 LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e4b8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x0002e4bc BEQ
        if S.R10 == S.R0 then S.pc = 0x2e4cc else S.pc = 0x2e4c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e4b4] = 3

EsoDoom.AotBlocks[0x2e4c0] = function(S)
        -- 0x0002e4c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002e4c4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002e4c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e4c0] = 3

EsoDoom.AotBlocks[0x2e4cc] = function(S)
        -- 0x0002e4cc LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e4d0 LUI
        S.R10 = 0x69000
        -- 0x0002e4d4 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002e4d8 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002e4dc ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002e4e0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e4e4 JAL
        S.R1 = 0x2e4e8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e4cc] = 7

EsoDoom.AotBlocks[0x2e4e8] = function(S)
        -- 0x0002e4e8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002e4ec ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e4f0 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002e4f4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002e4f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e4e8] = 5

EsoDoom.AotBlocks[0x2e4fc] = function(S)
        -- 0x0002e4fc ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x0002e500 SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x0002e504 LUI
        S.R14 = 0x488000
        -- 0x0002e508 LUI
        S.R20 = 0x498000
        -- 0x0002e50c LUI
        S.R15 = 0xb6db7000
        -- 0x0002e510 ADDI
        S.R20 = BitAnd((S.R20 + (-172)), 0xFFFFFFFF)
        -- 0x0002e514 SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x0002e518 SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x0002e51c LUI
        S.R22 = 0x69000
        -- 0x0002e520 LUI
        S.R25 = 0x498000
        -- 0x0002e524 ADDI
        S.R14 = BitAnd((S.R14 + (-1456)), 0xFFFFFFFF)
        -- 0x0002e528 ADDI
        S.R15 = BitAnd((S.R15 + (-585)), 0xFFFFFFFF)
        -- 0x0002e52c SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x0002e530 SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x0002e534 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0002e538 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x0002e53c SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0002e540 SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x0002e544 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0002e548 SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x0002e54c SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x0002e550 SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0002e554 ADDI
        S.R24 = BitAnd((S.R20 + (164)), 0xFFFFFFFF)
        -- 0x0002e558 ADDI
        S.R23 = BitAnd((S.R20 + (24)), 0xFFFFFFFF)
        -- 0x0002e55c ADDI
        S.R25 = BitAnd((S.R25 + (980)), 0xFFFFFFFF)
        -- 0x0002e560 ADDI
        S.R22 = BitAnd((S.R22 + (2012)), 0xFFFFFFFF)
        -- 0x0002e564 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0002e568 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002e56c LW
        S.R15 = S.mem[(S.R25 + (0))] or 0
        -- 0x0002e570 BEQ
        if S.R15 == S.R0 then S.pc = 0x2eaa8 else S.pc = 0x2e574 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e4fc] = 30

EsoDoom.AotBlocks[0x2e56c] = function(S)
        -- 0x0002e56c LW
        S.R15 = S.mem[(S.R25 + (0))] or 0
        -- 0x0002e570 BEQ
        if S.R15 == S.R0 then S.pc = 0x2eaa8 else S.pc = 0x2e574 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e56c] = 2

EsoDoom.AotBlocks[0x2e574] = function(S)
        -- 0x0002e574 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e578 JAL
        S.R1 = 0x2e57c
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x2e574] = 2

EsoDoom.AotBlocks[0x2e57c] = function(S)
        -- 0x0002e57c SUB
        S.R19 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0002e580 ANDI
        S.R19 = EsoDoom.BitAnd(S.R19, 0x3)
        -- 0x0002e584 BEQ
        if S.R19 == S.R0 then S.pc = 0x2f0d0 else S.pc = 0x2e588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e57c] = 3

EsoDoom.AotBlocks[0x2e588] = function(S)
        -- 0x0002e588 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e58c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e590 ADDI
        S.R18 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x0002e594 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e598 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e59c SB
        do local a = S.R2 + (31)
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
        -- 0x0002e5a0 JAL
        S.R1 = 0x2e5a4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e588] = 7

EsoDoom.AotBlocks[0x2e5a4] = function(S)
        -- 0x0002e5a4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e5a8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e5ac BEQ
        if S.R10 == S.R0 then S.pc = 0x2f218 else S.pc = 0x2e5b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e5a4] = 3

EsoDoom.AotBlocks[0x2e5b0] = function(S)
        -- 0x0002e5b0 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e5b4 BEQ
        if S.R19 == S.R21 then S.pc = 0x2e608 else S.pc = 0x2e5b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e5b0] = 2

EsoDoom.AotBlocks[0x2e5b8] = function(S)
        -- 0x0002e5b8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e5bc ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002e5c0 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002e5c4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e5c8 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e5cc JAL
        S.R1 = 0x2e5d0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e5b8] = 6

EsoDoom.AotBlocks[0x2e5d0] = function(S)
        -- 0x0002e5d0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e5d4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e5d8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f240 else S.pc = 0x2e5dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e5d0] = 3

EsoDoom.AotBlocks[0x2e5dc] = function(S)
        -- 0x0002e5dc ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002e5e0 BNE
        if S.R19 ~= S.R15 then S.pc = 0x2e608 else S.pc = 0x2e5e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e5dc] = 2

EsoDoom.AotBlocks[0x2e5e4] = function(S)
        -- 0x0002e5e4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e5e8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e5ec ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e5f0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e5f4 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e5f8 JAL
        S.R1 = 0x2e5fc
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e5e4] = 6

EsoDoom.AotBlocks[0x2e5fc] = function(S)
        -- 0x0002e5fc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e600 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e604 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f264 else S.pc = 0x2e608 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e5fc] = 3

EsoDoom.AotBlocks[0x2e608] = function(S)
        -- 0x0002e608 LW
        S.R10 = S.mem[(S.R20 + (0))] or 0
        -- 0x0002e60c JAL
        S.R1 = 0x2e610
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e608] = 2

EsoDoom.AotBlocks[0x2e610] = function(S)
        -- 0x0002e610 LW
        S.R10 = S.mem[(S.R20 + (4))] or 0
        -- 0x0002e614 JAL
        S.R1 = 0x2e618
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e610] = 2

EsoDoom.AotBlocks[0x2e618] = function(S)
        -- 0x0002e618 LBU
        do local a = S.R20 + (8); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e61c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e620 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e624 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e628 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e62c SB
        do local a = S.R2 + (31)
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
        -- 0x0002e630 JAL
        S.R1 = 0x2e634
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e618] = 7

EsoDoom.AotBlocks[0x2e634] = function(S)
        -- 0x0002e634 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e638 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e63c BEQ
        if S.R10 == S.R0 then S.pc = 0x2f1f0 else S.pc = 0x2e640 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e634] = 3

EsoDoom.AotBlocks[0x2e640] = function(S)
        -- 0x0002e640 LBU
        do local a = S.R20 + (9); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e644 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e648 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e64c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e650 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e654 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e658 JAL
        S.R1 = 0x2e65c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e640] = 7

EsoDoom.AotBlocks[0x2e65c] = function(S)
        -- 0x0002e65c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e660 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e664 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f1c8 else S.pc = 0x2e668 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e65c] = 3

EsoDoom.AotBlocks[0x2e668] = function(S)
        -- 0x0002e668 LH
        do local a = S.R20 + (10); local m = a % 4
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
        -- 0x0002e66c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e670 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e674 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e678 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e67c SB
        do local a = S.R2 + (31)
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
        -- 0x0002e680 JAL
        S.R1 = 0x2e684
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e668] = 7

EsoDoom.AotBlocks[0x2e684] = function(S)
        -- 0x0002e684 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e688 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e68c BEQ
        if S.R10 == S.R0 then S.pc = 0x2f1a0 else S.pc = 0x2e690 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e684] = 3

EsoDoom.AotBlocks[0x2e690] = function(S)
        -- 0x0002e690 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e694 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e698 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x0002e69c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e6a0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e6a4 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e6a8 JAL
        S.R1 = 0x2e6ac
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e690] = 7

EsoDoom.AotBlocks[0x2e6ac] = function(S)
        -- 0x0002e6ac LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e6b0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e6b4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f178 else S.pc = 0x2e6b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e6ac] = 3

EsoDoom.AotBlocks[0x2e6b8] = function(S)
        -- 0x0002e6b8 LBU
        do local a = S.R20 + (14); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e6bc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e6c0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e6c4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e6c8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e6cc SB
        do local a = S.R2 + (31)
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
        -- 0x0002e6d0 JAL
        S.R1 = 0x2e6d4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e6b8] = 7

EsoDoom.AotBlocks[0x2e6d4] = function(S)
        -- 0x0002e6d4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e6d8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e6dc BEQ
        if S.R10 == S.R0 then S.pc = 0x2f150 else S.pc = 0x2e6e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e6d4] = 3

EsoDoom.AotBlocks[0x2e6e0] = function(S)
        -- 0x0002e6e0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e6e4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e6e8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e6ec ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e6f0 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e6f4 JAL
        S.R1 = 0x2e6f8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e6e0] = 6

EsoDoom.AotBlocks[0x2e6f8] = function(S)
        -- 0x0002e6f8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e6fc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e700 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f128 else S.pc = 0x2e704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e6f8] = 3

EsoDoom.AotBlocks[0x2e704] = function(S)
        -- 0x0002e704 LBU
        do local a = S.R20 + (12); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e708 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e70c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e710 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e714 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e718 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e71c JAL
        S.R1 = 0x2e720
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e704] = 7

EsoDoom.AotBlocks[0x2e720] = function(S)
        -- 0x0002e720 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e724 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e728 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f100 else S.pc = 0x2e72c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e720] = 3

EsoDoom.AotBlocks[0x2e72c] = function(S)
        -- 0x0002e72c LBU
        do local a = S.R20 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e730 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e734 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e738 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e73c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e740 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e744 JAL
        S.R1 = 0x2e748
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e72c] = 7

EsoDoom.AotBlocks[0x2e748] = function(S)
        -- 0x0002e748 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e74c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e750 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f0d8 else S.pc = 0x2e754 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e748] = 3

EsoDoom.AotBlocks[0x2e754] = function(S)
        -- 0x0002e754 LW
        S.R10 = S.mem[(S.R20 + (24))] or 0
        -- 0x0002e758 ADDI
        S.R21 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002e75c JAL
        S.R1 = 0x2e760
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e754] = 3

EsoDoom.AotBlocks[0x2e760] = function(S)
        -- 0x0002e760 LW
        S.R10 = S.mem[(S.R20 + (28))] or 0
        -- 0x0002e764 JAL
        S.R1 = 0x2e768
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e760] = 2

EsoDoom.AotBlocks[0x2e768] = function(S)
        -- 0x0002e768 LW
        S.R10 = S.mem[(S.R20 + (32))] or 0
        -- 0x0002e76c JAL
        S.R1 = 0x2e770
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e768] = 2

EsoDoom.AotBlocks[0x2e770] = function(S)
        -- 0x0002e770 LW
        S.R10 = S.mem[(S.R20 + (36))] or 0
        -- 0x0002e774 JAL
        S.R1 = 0x2e778
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e770] = 2

EsoDoom.AotBlocks[0x2e778] = function(S)
        -- 0x0002e778 LW
        S.R10 = S.mem[(S.R20 + (40))] or 0
        -- 0x0002e77c JAL
        S.R1 = 0x2e780
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e778] = 2

EsoDoom.AotBlocks[0x2e780] = function(S)
        -- 0x0002e780 LW
        S.R10 = S.mem[(S.R20 + (44))] or 0
        -- 0x0002e784 JAL
        S.R1 = 0x2e788
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e780] = 2

EsoDoom.AotBlocks[0x2e788] = function(S)
        -- 0x0002e788 LW
        S.R10 = S.mem[(S.R20 + (48))] or 0
        -- 0x0002e78c JAL
        S.R1 = 0x2e790
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e788] = 2

EsoDoom.AotBlocks[0x2e790] = function(S)
        -- 0x0002e790 LW
        S.R19 = S.mem[(S.R21 + (52))] or 0
        -- 0x0002e794 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e798 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e79c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e7a0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e7a4 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e7a8 JAL
        S.R1 = 0x2e7ac
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e790] = 7

EsoDoom.AotBlocks[0x2e7ac] = function(S)
        -- 0x0002e7ac LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e7b0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e7b4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ee84 else S.pc = 0x2e7b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e7ac] = 3

EsoDoom.AotBlocks[0x2e7b8] = function(S)
        -- 0x0002e7b8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e7bc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e7c0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x0002e7c4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e7c8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e7cc SB
        do local a = S.R2 + (31)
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
        -- 0x0002e7d0 JAL
        S.R1 = 0x2e7d4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e7b8] = 7

EsoDoom.AotBlocks[0x2e7d4] = function(S)
        -- 0x0002e7d4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e7d8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e7dc BEQ
        if S.R10 == S.R0 then S.pc = 0x2eecc else S.pc = 0x2e7e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e7d4] = 3

EsoDoom.AotBlocks[0x2e7e0] = function(S)
        -- 0x0002e7e0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e7e4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e7e8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x0002e7ec ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e7f0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e7f4 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e7f8 JAL
        S.R1 = 0x2e7fc
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e7e0] = 7

EsoDoom.AotBlocks[0x2e7fc] = function(S)
        -- 0x0002e7fc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e800 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e804 BEQ
        if S.R10 == S.R0 then S.pc = 0x2eea8 else S.pc = 0x2e808 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e7fc] = 3

EsoDoom.AotBlocks[0x2e808] = function(S)
        -- 0x0002e808 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e80c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e810 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 24), 0xFFFFFFFF)
        -- 0x0002e814 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e818 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e81c SB
        do local a = S.R2 + (31)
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
        -- 0x0002e820 JAL
        S.R1 = 0x2e824
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e808] = 7

EsoDoom.AotBlocks[0x2e824] = function(S)
        -- 0x0002e824 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e828 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e82c BEQ
        if S.R10 == S.R0 then S.pc = 0x2ee2c else S.pc = 0x2e830 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e824] = 3

EsoDoom.AotBlocks[0x2e830] = function(S)
        -- 0x0002e830 ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x0002e834 BNE
        if S.R23 ~= S.R21 then S.pc = 0x2e790 else S.pc = 0x2e838 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e830] = 2

EsoDoom.AotBlocks[0x2e838] = function(S)
        -- 0x0002e838 ADDI
        S.R21 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002e83c LW
        S.R19 = S.mem[(S.R21 + (76))] or 0
        -- 0x0002e840 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e844 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e848 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e84c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e850 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e854 JAL
        S.R1 = 0x2e858
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e838] = 8

EsoDoom.AotBlocks[0x2e83c] = function(S)
        -- 0x0002e83c LW
        S.R19 = S.mem[(S.R21 + (76))] or 0
        -- 0x0002e840 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e844 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e848 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e84c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e850 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e854 JAL
        S.R1 = 0x2e858
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e83c] = 7

EsoDoom.AotBlocks[0x2e858] = function(S)
        -- 0x0002e858 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e85c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e860 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ee08 else S.pc = 0x2e864 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e858] = 3

EsoDoom.AotBlocks[0x2e864] = function(S)
        -- 0x0002e864 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e868 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e86c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x0002e870 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e874 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e878 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e87c JAL
        S.R1 = 0x2e880
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e864] = 7

EsoDoom.AotBlocks[0x2e880] = function(S)
        -- 0x0002e880 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e884 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e888 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ede4 else S.pc = 0x2e88c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e880] = 3

EsoDoom.AotBlocks[0x2e88c] = function(S)
        -- 0x0002e88c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e890 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e894 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x0002e898 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e89c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e8a0 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e8a4 JAL
        S.R1 = 0x2e8a8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e88c] = 7

EsoDoom.AotBlocks[0x2e8a8] = function(S)
        -- 0x0002e8a8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e8ac OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e8b0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2edc0 else S.pc = 0x2e8b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e8a8] = 3

EsoDoom.AotBlocks[0x2e8b4] = function(S)
        -- 0x0002e8b4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e8b8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e8bc SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 24), 0xFFFFFFFF)
        -- 0x0002e8c0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e8c4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e8c8 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e8cc JAL
        S.R1 = 0x2e8d0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e8b4] = 7

EsoDoom.AotBlocks[0x2e8d0] = function(S)
        -- 0x0002e8d0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e8d4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e8d8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ee58 else S.pc = 0x2e8dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e8d0] = 3

EsoDoom.AotBlocks[0x2e8dc] = function(S)
        -- 0x0002e8dc ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x0002e8e0 BNE
        if S.R23 ~= S.R21 then S.pc = 0x2e83c else S.pc = 0x2e8e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e8dc] = 2

EsoDoom.AotBlocks[0x2e8e4] = function(S)
        -- 0x0002e8e4 LW
        S.R10 = S.mem[(S.R20 + (100))] or 0
        -- 0x0002e8e8 ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002e8ec ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002e8f0 JAL
        S.R1 = 0x2e8f4
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e8e4] = 4

EsoDoom.AotBlocks[0x2e8f4] = function(S)
        -- 0x0002e8f4 ADDI
        S.R27 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002e8f8 LW
        S.R19 = S.mem[(S.R26 + (104))] or 0
        -- 0x0002e8fc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e900 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e904 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e908 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e90c SB
        do local a = S.R2 + (31)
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
        -- 0x0002e910 JAL
        S.R1 = 0x2e914
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e8f4] = 8

EsoDoom.AotBlocks[0x2e8f8] = function(S)
        -- 0x0002e8f8 LW
        S.R19 = S.mem[(S.R26 + (104))] or 0
        -- 0x0002e8fc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e900 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e904 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e908 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e90c SB
        do local a = S.R2 + (31)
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
        -- 0x0002e910 JAL
        S.R1 = 0x2e914
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e8f8] = 7

EsoDoom.AotBlocks[0x2e910] = function(S)
        -- 0x0002e910 JAL
        S.R1 = 0x2e914
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e910] = 1

EsoDoom.AotBlocks[0x2e914] = function(S)
        -- 0x0002e914 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e918 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e91c BEQ
        if S.R10 == S.R0 then S.pc = 0x2ef6c else S.pc = 0x2e920 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e914] = 3

EsoDoom.AotBlocks[0x2e920] = function(S)
        -- 0x0002e920 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e924 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e928 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x0002e92c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e930 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e934 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e938 JAL
        S.R1 = 0x2e93c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e920] = 7

EsoDoom.AotBlocks[0x2e93c] = function(S)
        -- 0x0002e93c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e940 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e944 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ef48 else S.pc = 0x2e948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e93c] = 3

EsoDoom.AotBlocks[0x2e948] = function(S)
        -- 0x0002e948 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e94c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e950 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x0002e954 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e958 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e95c SB
        do local a = S.R2 + (31)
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
        -- 0x0002e960 JAL
        S.R1 = 0x2e964
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e948] = 7

EsoDoom.AotBlocks[0x2e964] = function(S)
        -- 0x0002e964 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e968 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e96c BEQ
        if S.R10 == S.R0 then S.pc = 0x2ef24 else S.pc = 0x2e970 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e964] = 3

EsoDoom.AotBlocks[0x2e970] = function(S)
        -- 0x0002e970 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e974 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e978 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 24), 0xFFFFFFFF)
        -- 0x0002e97c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e980 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e984 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e988 JAL
        S.R1 = 0x2e98c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e970] = 7

EsoDoom.AotBlocks[0x2e98c] = function(S)
        -- 0x0002e98c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e990 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e994 BEQ
        if S.R10 == S.R0 then S.pc = 0x2eef0 else S.pc = 0x2e998 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e98c] = 3

EsoDoom.AotBlocks[0x2e998] = function(S)
        -- 0x0002e998 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0002e99c BEQ
        if S.R21 == S.R27 then S.pc = 0x2eb00 else S.pc = 0x2e9a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e998] = 2

EsoDoom.AotBlocks[0x2e9a0] = function(S)
        -- 0x0002e9a0 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x0002e9a4 JAL
        S.pc = 0x2e8f8
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9a0] = 2

EsoDoom.AotBlocks[0x2e9a8] = function(S)
        -- 0x0002e9a8 LW
        S.R10 = S.mem[(S.R20 + (196))] or 0
        -- 0x0002e9ac ADDI
        S.R8 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002e9b0 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002e9b4 JAL
        S.R1 = 0x2e9b8
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9a8] = 4

EsoDoom.AotBlocks[0x2e9b8] = function(S)
        -- 0x0002e9b8 LW
        S.R10 = S.mem[(S.R20 + (200))] or 0
        -- 0x0002e9bc ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e9c0 JAL
        S.R1 = 0x2e9c4
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9b8] = 3

EsoDoom.AotBlocks[0x2e9c4] = function(S)
        -- 0x0002e9c4 LW
        S.R10 = S.mem[(S.R20 + (204))] or 0
        -- 0x0002e9c8 JAL
        S.R1 = 0x2e9cc
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9c4] = 2

EsoDoom.AotBlocks[0x2e9cc] = function(S)
        -- 0x0002e9cc LW
        S.R10 = S.mem[(S.R20 + (208))] or 0
        -- 0x0002e9d0 JAL
        S.R1 = 0x2e9d4
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9cc] = 2

EsoDoom.AotBlocks[0x2e9d4] = function(S)
        -- 0x0002e9d4 LW
        S.R10 = S.mem[(S.R20 + (212))] or 0
        -- 0x0002e9d8 JAL
        S.R1 = 0x2e9dc
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9d4] = 2

EsoDoom.AotBlocks[0x2e9dc] = function(S)
        -- 0x0002e9dc LW
        S.R10 = S.mem[(S.R20 + (216))] or 0
        -- 0x0002e9e0 JAL
        S.R1 = 0x2e9e4
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9dc] = 2

EsoDoom.AotBlocks[0x2e9e4] = function(S)
        -- 0x0002e9e4 LW
        S.R10 = S.mem[(S.R20 + (220))] or 0
        -- 0x0002e9e8 JAL
        S.R1 = 0x2e9ec
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9e4] = 2

EsoDoom.AotBlocks[0x2e9ec] = function(S)
        -- 0x0002e9ec LW
        S.R10 = S.mem[(S.R20 + (224))] or 0
        -- 0x0002e9f0 JAL
        S.R1 = 0x2e9f4
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9ec] = 2

EsoDoom.AotBlocks[0x2e9f4] = function(S)
        -- 0x0002e9f4 LW
        S.R10 = S.mem[(S.R20 + (228))] or 0
        -- 0x0002e9f8 JAL
        S.R1 = 0x2e9fc
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9f4] = 2

EsoDoom.AotBlocks[0x2e9fc] = function(S)
        -- 0x0002e9fc LW
        S.R10 = S.mem[(S.R20 + (232))] or 0
        -- 0x0002ea00 JAL
        S.R1 = 0x2ea04
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9fc] = 2

EsoDoom.AotBlocks[0x2ea04] = function(S)
        -- 0x0002ea04 LW
        S.R10 = S.mem[(S.R20 + (236))] or 0
        -- 0x0002ea08 JAL
        S.R1 = 0x2ea0c
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea04] = 2

EsoDoom.AotBlocks[0x2ea0c] = function(S)
        -- 0x0002ea0c LW
        S.R10 = S.mem[(S.R20 + (240))] or 0
        -- 0x0002ea10 JAL
        S.R1 = 0x2ea14
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea0c] = 2

EsoDoom.AotBlocks[0x2ea14] = function(S)
        -- 0x0002ea14 LW
        S.R10 = S.mem[(S.R20 + (244))] or 0
        -- 0x0002ea18 JAL
        S.R1 = 0x2ea1c
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea14] = 2

EsoDoom.AotBlocks[0x2ea1c] = function(S)
        -- 0x0002ea1c LW
        S.R10 = S.mem[(S.R20 + (248))] or 0
        -- 0x0002ea20 JAL
        S.R1 = 0x2ea24
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea1c] = 2

EsoDoom.AotBlocks[0x2ea24] = function(S)
        -- 0x0002ea24 LW
        S.R15 = S.mem[(S.R8 + (252))] or 0
        -- 0x0002ea28 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002ea2c SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002ea30 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x0002ea34 BEQ
        if S.R15 == S.R0 then S.pc = 0x2ea7c else S.pc = 0x2ea38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea24] = 5

EsoDoom.AotBlocks[0x2ea38] = function(S)
        -- 0x0002ea38 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002ea3c MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002ea40 JAL
        S.R1 = 0x2ea44
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea38] = 3

EsoDoom.AotBlocks[0x2ea44] = function(S)
        -- 0x0002ea44 LW
        S.R10 = S.mem[(S.R8 + (256))] or 0
        -- 0x0002ea48 JAL
        S.R1 = 0x2ea4c
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea44] = 2

EsoDoom.AotBlocks[0x2ea4c] = function(S)
        -- 0x0002ea4c LW
        S.R10 = S.mem[(S.R8 + (260))] or 0
        -- 0x0002ea50 JAL
        S.R1 = 0x2ea54
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea4c] = 2

EsoDoom.AotBlocks[0x2ea54] = function(S)
        -- 0x0002ea54 LW
        S.R10 = S.mem[(S.R8 + (264))] or 0
        -- 0x0002ea58 JAL
        S.R1 = 0x2ea5c
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea54] = 2

EsoDoom.AotBlocks[0x2ea5c] = function(S)
        -- 0x0002ea5c BEQ
        if S.R18 == S.R9 then S.pc = 0x2eaa0 else S.pc = 0x2ea60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea5c] = 1

EsoDoom.AotBlocks[0x2ea60] = function(S)
        -- 0x0002ea60 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002ea64 LW
        S.R15 = S.mem[(S.R8 + (268))] or 0
        -- 0x0002ea68 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0002ea6c ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ea70 SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002ea74 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x0002ea78 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2ea38 else S.pc = 0x2ea7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea60] = 7

EsoDoom.AotBlocks[0x2ea7c] = function(S)
        -- 0x0002ea7c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002ea80 JAL
        S.R1 = 0x2ea84
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea7c] = 2

EsoDoom.AotBlocks[0x2ea84] = function(S)
        -- 0x0002ea84 LW
        S.R10 = S.mem[(S.R8 + (256))] or 0
        -- 0x0002ea88 JAL
        S.R1 = 0x2ea8c
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea84] = 2

EsoDoom.AotBlocks[0x2ea8c] = function(S)
        -- 0x0002ea8c LW
        S.R10 = S.mem[(S.R8 + (260))] or 0
        -- 0x0002ea90 JAL
        S.R1 = 0x2ea94
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea8c] = 2

EsoDoom.AotBlocks[0x2ea94] = function(S)
        -- 0x0002ea94 LW
        S.R10 = S.mem[(S.R8 + (264))] or 0
        -- 0x0002ea98 JAL
        S.R1 = 0x2ea9c
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea94] = 2

EsoDoom.AotBlocks[0x2ea9c] = function(S)
        -- 0x0002ea9c BEQ
        if S.R18 == S.R0 then S.pc = 0x2ea60 else S.pc = 0x2eaa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea9c] = 1

EsoDoom.AotBlocks[0x2eaa0] = function(S)
        -- 0x0002eaa0 LW
        S.R10 = S.mem[(S.R20 + (284))] or 0
        -- 0x0002eaa4 JAL
        S.R1 = 0x2eaa8
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2eaa0] = 2

EsoDoom.AotBlocks[0x2eaa8] = function(S)
        -- 0x0002eaa8 LUI
        S.R15 = 0x498000
        -- 0x0002eaac ADDI
        S.R20 = BitAnd((S.R20 + (288)), 0xFFFFFFFF)
        -- 0x0002eab0 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x0002eab4 ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x0002eab8 ADDI
        S.R24 = BitAnd((S.R24 + (288)), 0xFFFFFFFF)
        -- 0x0002eabc ADDI
        S.R23 = BitAnd((S.R23 + (288)), 0xFFFFFFFF)
        -- 0x0002eac0 BNE
        if S.R20 ~= S.R15 then S.pc = 0x2e56c else S.pc = 0x2eac4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2eaa8] = 7

EsoDoom.AotBlocks[0x2eac4] = function(S)
        -- 0x0002eac4 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0002eac8 LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0002eacc LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0002ead0 LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x0002ead4 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x0002ead8 LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x0002eadc LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x0002eae0 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0002eae4 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x0002eae8 LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0002eaec LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0002eaf0 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x0002eaf4 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002eaf8 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0002eafc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2eac4] = 15

EsoDoom.AotBlocks[0x2eb00] = function(S)
        -- 0x0002eb00 LW
        S.R10 = S.mem[(S.R20 + (120))] or 0
        -- 0x0002eb04 ADDI
        S.R21 = BitAnd((S.R20 + (128)), 0xFFFFFFFF)
        -- 0x0002eb08 ADDI
        S.R27 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eb0c JAL
        S.R1 = 0x2eb10
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb00] = 4

EsoDoom.AotBlocks[0x2eb10] = function(S)
        -- 0x0002eb10 LW
        S.R10 = S.mem[(S.R20 + (124))] or 0
        -- 0x0002eb14 JAL
        S.R1 = 0x2eb18
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb10] = 2

EsoDoom.AotBlocks[0x2eb18] = function(S)
        -- 0x0002eb18 LW
        S.R19 = S.mem[(S.R21 + (0))] or 0
        -- 0x0002eb1c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002eb20 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eb24 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002eb28 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002eb2c SB
        do local a = S.R2 + (31)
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
        -- 0x0002eb30 JAL
        S.R1 = 0x2eb34
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb18] = 7

EsoDoom.AotBlocks[0x2eb34] = function(S)
        -- 0x0002eb34 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002eb38 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002eb3c BEQ
        if S.R10 == S.R0 then S.pc = 0x2ecc4 else S.pc = 0x2eb40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb34] = 3

EsoDoom.AotBlocks[0x2eb40] = function(S)
        -- 0x0002eb40 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002eb44 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eb48 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x0002eb4c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002eb50 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002eb54 SB
        do local a = S.R2 + (31)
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
        -- 0x0002eb58 JAL
        S.R1 = 0x2eb5c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb40] = 7

EsoDoom.AotBlocks[0x2eb5c] = function(S)
        -- 0x0002eb5c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002eb60 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002eb64 BEQ
        if S.R10 == S.R0 then S.pc = 0x2eca4 else S.pc = 0x2eb68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb5c] = 3

EsoDoom.AotBlocks[0x2eb68] = function(S)
        -- 0x0002eb68 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002eb6c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eb70 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x0002eb74 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002eb78 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002eb7c SB
        do local a = S.R2 + (31)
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
        -- 0x0002eb80 JAL
        S.R1 = 0x2eb84
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb68] = 7

EsoDoom.AotBlocks[0x2eb84] = function(S)
        -- 0x0002eb84 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002eb88 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002eb8c BEQ
        if S.R10 == S.R0 then S.pc = 0x2ece4 else S.pc = 0x2eb90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb84] = 3

EsoDoom.AotBlocks[0x2eb90] = function(S)
        -- 0x0002eb90 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002eb94 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eb98 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 24), 0xFFFFFFFF)
        -- 0x0002eb9c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002eba0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002eba4 SB
        do local a = S.R2 + (31)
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
        -- 0x0002eba8 JAL
        S.R1 = 0x2ebac
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb90] = 7

EsoDoom.AotBlocks[0x2ebac] = function(S)
        -- 0x0002ebac LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002ebb0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002ebb4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ec7c else S.pc = 0x2ebb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ebac] = 3

EsoDoom.AotBlocks[0x2ebb8] = function(S)
        -- 0x0002ebb8 ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x0002ebbc BNE
        if S.R24 ~= S.R21 then S.pc = 0x2eb18 else S.pc = 0x2ebc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ebb8] = 2

EsoDoom.AotBlocks[0x2ebc0] = function(S)
        -- 0x0002ebc0 ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002ebc4 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002ebc8 ADDI
        S.R27 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002ebcc LW
        S.R19 = S.mem[(S.R26 + (164))] or 0
        -- 0x0002ebd0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ebd4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ebd8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ebdc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ebe0 SB
        do local a = S.R2 + (31)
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
        -- 0x0002ebe4 JAL
        S.R1 = 0x2ebe8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ebc0] = 10

EsoDoom.AotBlocks[0x2ebcc] = function(S)
        -- 0x0002ebcc LW
        S.R19 = S.mem[(S.R26 + (164))] or 0
        -- 0x0002ebd0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ebd4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ebd8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ebdc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ebe0 SB
        do local a = S.R2 + (31)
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
        -- 0x0002ebe4 JAL
        S.R1 = 0x2ebe8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ebcc] = 7

EsoDoom.AotBlocks[0x2ebe8] = function(S)
        -- 0x0002ebe8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002ebec OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002ebf0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f0ac else S.pc = 0x2ebf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ebe8] = 3

EsoDoom.AotBlocks[0x2ebf4] = function(S)
        -- 0x0002ebf4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ebf8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ebfc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x0002ec00 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ec04 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ec08 SB
        do local a = S.R2 + (31)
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
        -- 0x0002ec0c JAL
        S.R1 = 0x2ec10
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ebf4] = 7

EsoDoom.AotBlocks[0x2ec10] = function(S)
        -- 0x0002ec10 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002ec14 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002ec18 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f088 else S.pc = 0x2ec1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec10] = 3

EsoDoom.AotBlocks[0x2ec1c] = function(S)
        -- 0x0002ec1c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ec20 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ec24 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x0002ec28 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ec2c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ec30 SB
        do local a = S.R2 + (31)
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
        -- 0x0002ec34 JAL
        S.R1 = 0x2ec38
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec1c] = 7

EsoDoom.AotBlocks[0x2ec38] = function(S)
        -- 0x0002ec38 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002ec3c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002ec40 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f064 else S.pc = 0x2ec44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec38] = 3

EsoDoom.AotBlocks[0x2ec44] = function(S)
        -- 0x0002ec44 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ec48 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ec4c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 24), 0xFFFFFFFF)
        -- 0x0002ec50 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ec54 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ec58 SB
        do local a = S.R2 + (31)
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
        -- 0x0002ec5c JAL
        S.R1 = 0x2ec60
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec44] = 7

EsoDoom.AotBlocks[0x2ec60] = function(S)
        -- 0x0002ec60 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002ec64 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002ec68 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f030 else S.pc = 0x2ec6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec60] = 3

EsoDoom.AotBlocks[0x2ec6c] = function(S)
        -- 0x0002ec6c ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0002ec70 BEQ
        if S.R21 == S.R27 then S.pc = 0x2ed04 else S.pc = 0x2ec74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec6c] = 2

EsoDoom.AotBlocks[0x2ec74] = function(S)
        -- 0x0002ec74 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x0002ec78 JAL
        S.pc = 0x2ebcc
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec74] = 2

EsoDoom.AotBlocks[0x2ec7c] = function(S)
        -- 0x0002ec7c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ec80 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ec84 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ec88 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ec8c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ec90 ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x0002ec94 JAL
        S.R1 = 0x2ec98
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec7c] = 7

EsoDoom.AotBlocks[0x2ec98] = function(S)
        -- 0x0002ec98 SW
        S.mem[(S.R3 + (-276))] = S.R27
        -- 0x0002ec9c BNE
        if S.R24 ~= S.R21 then S.pc = 0x2eb18 else S.pc = 0x2eca0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec98] = 2

EsoDoom.AotBlocks[0x2eca0] = function(S)
        -- 0x0002eca0 JAL
        S.pc = 0x2ebc0
        return
end
EsoDoom.AotBlockInsnCounts[0x2eca0] = 1

EsoDoom.AotBlocks[0x2eca4] = function(S)
        -- 0x0002eca4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002eca8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ecac ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ecb0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ecb4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ecb8 JAL
        S.R1 = 0x2ecbc
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2eca4] = 6

EsoDoom.AotBlocks[0x2ecbc] = function(S)
        -- 0x0002ecbc SW
        S.mem[(S.R3 + (-276))] = S.R27
        -- 0x0002ecc0 JAL
        S.pc = 0x2eb68
        return
end
EsoDoom.AotBlockInsnCounts[0x2ecbc] = 2

EsoDoom.AotBlocks[0x2ecc4] = function(S)
        -- 0x0002ecc4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ecc8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002eccc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ecd0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ecd4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ecd8 JAL
        S.R1 = 0x2ecdc
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ecc4] = 6

EsoDoom.AotBlocks[0x2ecdc] = function(S)
        -- 0x0002ecdc SW
        S.mem[(S.R3 + (-276))] = S.R27
        -- 0x0002ece0 JAL
        S.pc = 0x2eb40
        return
end
EsoDoom.AotBlockInsnCounts[0x2ecdc] = 2

EsoDoom.AotBlocks[0x2ece4] = function(S)
        -- 0x0002ece4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ece8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ecec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ecf0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ecf4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ecf8 JAL
        S.R1 = 0x2ecfc
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ece4] = 6

EsoDoom.AotBlocks[0x2ecfc] = function(S)
        -- 0x0002ecfc SW
        S.mem[(S.R3 + (-276))] = S.R27
        -- 0x0002ed00 JAL
        S.pc = 0x2eb90
        return
end
EsoDoom.AotBlockInsnCounts[0x2ecfc] = 2

EsoDoom.AotBlocks[0x2ed04] = function(S)
        -- 0x0002ed04 ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002ed08 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002ed0c ADDI
        S.R27 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002ed10 LW
        S.R19 = S.mem[(S.R26 + (180))] or 0
        -- 0x0002ed14 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ed18 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ed1c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ed20 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ed24 SB
        do local a = S.R2 + (31)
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
        -- 0x0002ed28 JAL
        S.R1 = 0x2ed2c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed04] = 10

EsoDoom.AotBlocks[0x2ed10] = function(S)
        -- 0x0002ed10 LW
        S.R19 = S.mem[(S.R26 + (180))] or 0
        -- 0x0002ed14 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ed18 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ed1c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ed20 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ed24 SB
        do local a = S.R2 + (31)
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
        -- 0x0002ed28 JAL
        S.R1 = 0x2ed2c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed10] = 7

EsoDoom.AotBlocks[0x2ed2c] = function(S)
        -- 0x0002ed2c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002ed30 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002ed34 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f00c else S.pc = 0x2ed38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed2c] = 3

EsoDoom.AotBlocks[0x2ed38] = function(S)
        -- 0x0002ed38 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ed3c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ed40 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x0002ed44 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ed48 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ed4c SB
        do local a = S.R2 + (31)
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
        -- 0x0002ed50 JAL
        S.R1 = 0x2ed54
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed38] = 7

EsoDoom.AotBlocks[0x2ed54] = function(S)
        -- 0x0002ed54 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002ed58 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002ed5c BEQ
        if S.R10 == S.R0 then S.pc = 0x2efe8 else S.pc = 0x2ed60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed54] = 3

EsoDoom.AotBlocks[0x2ed60] = function(S)
        -- 0x0002ed60 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ed64 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ed68 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x0002ed6c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ed70 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ed74 SB
        do local a = S.R2 + (31)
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
        -- 0x0002ed78 JAL
        S.R1 = 0x2ed7c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed60] = 7

EsoDoom.AotBlocks[0x2ed7c] = function(S)
        -- 0x0002ed7c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002ed80 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002ed84 BEQ
        if S.R10 == S.R0 then S.pc = 0x2efc4 else S.pc = 0x2ed88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed7c] = 3

EsoDoom.AotBlocks[0x2ed88] = function(S)
        -- 0x0002ed88 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ed8c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ed90 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 24), 0xFFFFFFFF)
        -- 0x0002ed94 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ed98 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ed9c SB
        do local a = S.R2 + (31)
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
        -- 0x0002eda0 JAL
        S.R1 = 0x2eda4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed88] = 7

EsoDoom.AotBlocks[0x2eda4] = function(S)
        -- 0x0002eda4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002eda8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002edac BEQ
        if S.R10 == S.R0 then S.pc = 0x2ef90 else S.pc = 0x2edb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2eda4] = 3

EsoDoom.AotBlocks[0x2edb0] = function(S)
        -- 0x0002edb0 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0002edb4 BEQ
        if S.R21 == S.R27 then S.pc = 0x2e9a8 else S.pc = 0x2edb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2edb0] = 2

EsoDoom.AotBlocks[0x2edb8] = function(S)
        -- 0x0002edb8 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x0002edbc JAL
        S.pc = 0x2ed10
        return
end
EsoDoom.AotBlockInsnCounts[0x2edb8] = 2

EsoDoom.AotBlocks[0x2edc0] = function(S)
        -- 0x0002edc0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002edc4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002edc8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002edcc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002edd0 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002edd4 JAL
        S.R1 = 0x2edd8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2edc0] = 6

EsoDoom.AotBlocks[0x2edd8] = function(S)
        -- 0x0002edd8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eddc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ede0 JAL
        S.pc = 0x2e8b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2edd8] = 3

EsoDoom.AotBlocks[0x2ede4] = function(S)
        -- 0x0002ede4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ede8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002edec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002edf0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002edf4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002edf8 JAL
        S.R1 = 0x2edfc
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ede4] = 6

EsoDoom.AotBlocks[0x2edfc] = function(S)
        -- 0x0002edfc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ee00 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ee04 JAL
        S.pc = 0x2e88c
        return
end
EsoDoom.AotBlockInsnCounts[0x2edfc] = 3

EsoDoom.AotBlocks[0x2ee08] = function(S)
        -- 0x0002ee08 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ee0c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ee10 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ee14 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ee18 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ee1c JAL
        S.R1 = 0x2ee20
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee08] = 6

EsoDoom.AotBlocks[0x2ee20] = function(S)
        -- 0x0002ee20 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ee24 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ee28 JAL
        S.pc = 0x2e864
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee20] = 3

EsoDoom.AotBlocks[0x2ee2c] = function(S)
        -- 0x0002ee2c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ee30 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ee34 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ee38 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ee3c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ee40 ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x0002ee44 JAL
        S.R1 = 0x2ee48
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee2c] = 7

EsoDoom.AotBlocks[0x2ee48] = function(S)
        -- 0x0002ee48 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ee4c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ee50 BNE
        if S.R23 ~= S.R21 then S.pc = 0x2e790 else S.pc = 0x2ee54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee48] = 3

EsoDoom.AotBlocks[0x2ee54] = function(S)
        -- 0x0002ee54 JAL
        S.pc = 0x2e838
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee54] = 1

EsoDoom.AotBlocks[0x2ee58] = function(S)
        -- 0x0002ee58 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ee5c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ee60 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ee64 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ee68 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ee6c ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x0002ee70 JAL
        S.R1 = 0x2ee74
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee58] = 7

EsoDoom.AotBlocks[0x2ee74] = function(S)
        -- 0x0002ee74 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ee78 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ee7c BNE
        if S.R23 ~= S.R21 then S.pc = 0x2e83c else S.pc = 0x2ee80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee74] = 3

EsoDoom.AotBlocks[0x2ee80] = function(S)
        -- 0x0002ee80 JAL
        S.pc = 0x2e8e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee80] = 1

EsoDoom.AotBlocks[0x2ee84] = function(S)
        -- 0x0002ee84 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ee88 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ee8c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ee90 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ee94 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ee98 JAL
        S.R1 = 0x2ee9c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee84] = 6

EsoDoom.AotBlocks[0x2ee9c] = function(S)
        -- 0x0002ee9c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eea0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002eea4 JAL
        S.pc = 0x2e7b8
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee9c] = 3

EsoDoom.AotBlocks[0x2eea8] = function(S)
        -- 0x0002eea8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002eeac ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002eeb0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eeb4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002eeb8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002eebc JAL
        S.R1 = 0x2eec0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2eea8] = 6

EsoDoom.AotBlocks[0x2eec0] = function(S)
        -- 0x0002eec0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eec4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002eec8 JAL
        S.pc = 0x2e808
        return
end
EsoDoom.AotBlockInsnCounts[0x2eec0] = 3

EsoDoom.AotBlocks[0x2eecc] = function(S)
        -- 0x0002eecc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002eed0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002eed4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eed8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002eedc ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002eee0 JAL
        S.R1 = 0x2eee4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2eecc] = 6

EsoDoom.AotBlocks[0x2eee4] = function(S)
        -- 0x0002eee4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eee8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002eeec JAL
        S.pc = 0x2e7e0
        return
end
EsoDoom.AotBlockInsnCounts[0x2eee4] = 3

EsoDoom.AotBlocks[0x2eef0] = function(S)
        -- 0x0002eef0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002eef4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002eef8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eefc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ef00 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ef04 JAL
        S.R1 = 0x2ef08
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2eef0] = 6

EsoDoom.AotBlocks[0x2ef08] = function(S)
        -- 0x0002ef08 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ef0c ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x0002ef10 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ef14 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002ef18 BEQ
        if S.R21 == S.R15 then S.pc = 0x2eb00 else S.pc = 0x2ef1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef08] = 5

EsoDoom.AotBlocks[0x2ef1c] = function(S)
        -- 0x0002ef1c ADD
        S.R26 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x0002ef20 JAL
        S.pc = 0x2e8f8
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef1c] = 2

EsoDoom.AotBlocks[0x2ef24] = function(S)
        -- 0x0002ef24 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ef28 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ef2c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ef30 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ef34 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ef38 JAL
        S.R1 = 0x2ef3c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef24] = 6

EsoDoom.AotBlocks[0x2ef3c] = function(S)
        -- 0x0002ef3c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ef40 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ef44 JAL
        S.pc = 0x2e970
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef3c] = 3

EsoDoom.AotBlocks[0x2ef48] = function(S)
        -- 0x0002ef48 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ef4c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ef50 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ef54 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ef58 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ef5c JAL
        S.R1 = 0x2ef60
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef48] = 6

EsoDoom.AotBlocks[0x2ef60] = function(S)
        -- 0x0002ef60 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ef64 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ef68 JAL
        S.pc = 0x2e948
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef60] = 3

EsoDoom.AotBlocks[0x2ef6c] = function(S)
        -- 0x0002ef6c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ef70 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ef74 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ef78 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ef7c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ef80 JAL
        S.R1 = 0x2ef84
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef6c] = 6

EsoDoom.AotBlocks[0x2ef84] = function(S)
        -- 0x0002ef84 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ef88 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ef8c JAL
        S.pc = 0x2e920
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef84] = 3

EsoDoom.AotBlocks[0x2ef90] = function(S)
        -- 0x0002ef90 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ef94 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ef98 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ef9c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002efa0 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002efa4 JAL
        S.R1 = 0x2efa8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef90] = 6

EsoDoom.AotBlocks[0x2efa8] = function(S)
        -- 0x0002efa8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002efac ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x0002efb0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002efb4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002efb8 BEQ
        if S.R21 == S.R15 then S.pc = 0x2e9a8 else S.pc = 0x2efbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2efa8] = 5

EsoDoom.AotBlocks[0x2efbc] = function(S)
        -- 0x0002efbc ADD
        S.R26 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x0002efc0 JAL
        S.pc = 0x2ed10
        return
end
EsoDoom.AotBlockInsnCounts[0x2efbc] = 2

EsoDoom.AotBlocks[0x2efc4] = function(S)
        -- 0x0002efc4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002efc8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002efcc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002efd0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002efd4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002efd8 JAL
        S.R1 = 0x2efdc
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2efc4] = 6

EsoDoom.AotBlocks[0x2efdc] = function(S)
        -- 0x0002efdc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002efe0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002efe4 JAL
        S.pc = 0x2ed88
        return
end
EsoDoom.AotBlockInsnCounts[0x2efdc] = 3

EsoDoom.AotBlocks[0x2efe8] = function(S)
        -- 0x0002efe8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002efec ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002eff0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eff4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002eff8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002effc JAL
        S.R1 = 0x2f000
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2efe8] = 6

EsoDoom.AotBlocks[0x2f000] = function(S)
        -- 0x0002f000 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f004 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f008 JAL
        S.pc = 0x2ed60
        return
end
EsoDoom.AotBlockInsnCounts[0x2f000] = 3

EsoDoom.AotBlocks[0x2f00c] = function(S)
        -- 0x0002f00c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f010 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f014 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f018 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f01c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002f020 JAL
        S.R1 = 0x2f024
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f00c] = 6

EsoDoom.AotBlocks[0x2f024] = function(S)
        -- 0x0002f024 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f028 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f02c JAL
        S.pc = 0x2ed38
        return
end
EsoDoom.AotBlockInsnCounts[0x2f024] = 3

EsoDoom.AotBlocks[0x2f030] = function(S)
        -- 0x0002f030 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f034 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f038 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f03c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f040 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002f044 JAL
        S.R1 = 0x2f048
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f030] = 6

EsoDoom.AotBlocks[0x2f048] = function(S)
        -- 0x0002f048 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f04c ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x0002f050 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f054 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002f058 BEQ
        if S.R21 == S.R15 then S.pc = 0x2ed04 else S.pc = 0x2f05c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f048] = 5

EsoDoom.AotBlocks[0x2f05c] = function(S)
        -- 0x0002f05c ADD
        S.R26 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x0002f060 JAL
        S.pc = 0x2ebcc
        return
end
EsoDoom.AotBlockInsnCounts[0x2f05c] = 2

EsoDoom.AotBlocks[0x2f064] = function(S)
        -- 0x0002f064 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f068 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f06c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f070 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f074 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002f078 JAL
        S.R1 = 0x2f07c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f064] = 6

EsoDoom.AotBlocks[0x2f07c] = function(S)
        -- 0x0002f07c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f080 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f084 JAL
        S.pc = 0x2ec44
        return
end
EsoDoom.AotBlockInsnCounts[0x2f07c] = 3

EsoDoom.AotBlocks[0x2f088] = function(S)
        -- 0x0002f088 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f08c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f090 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f094 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f098 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002f09c JAL
        S.R1 = 0x2f0a0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f088] = 6

EsoDoom.AotBlocks[0x2f0a0] = function(S)
        -- 0x0002f0a0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f0a4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f0a8 JAL
        S.pc = 0x2ec1c
        return
end
EsoDoom.AotBlockInsnCounts[0x2f0a0] = 3

EsoDoom.AotBlocks[0x2f0ac] = function(S)
        -- 0x0002f0ac LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f0b0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f0b4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f0b8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f0bc ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002f0c0 JAL
        S.R1 = 0x2f0c4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f0ac] = 6

EsoDoom.AotBlocks[0x2f0c4] = function(S)
        -- 0x0002f0c4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f0c8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f0cc JAL
        S.pc = 0x2ebf4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f0c4] = 3

EsoDoom.AotBlocks[0x2f0d0] = function(S)
        -- 0x0002f0d0 ADDI
        S.R18 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x0002f0d4 JAL
        S.pc = 0x2e608
        return
end
EsoDoom.AotBlockInsnCounts[0x2f0d0] = 2

EsoDoom.AotBlocks[0x2f0d8] = function(S)
        -- 0x0002f0d8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f0dc LUI
        S.R10 = 0x69000
        -- 0x0002f0e0 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002f0e4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f0e8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f0ec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f0f0 JAL
        S.R1 = 0x2f0f4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f0d8] = 7

EsoDoom.AotBlocks[0x2f0f4] = function(S)
        -- 0x0002f0f4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f0f8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f0fc JAL
        S.pc = 0x2e754
        return
end
EsoDoom.AotBlockInsnCounts[0x2f0f4] = 3

EsoDoom.AotBlocks[0x2f100] = function(S)
        -- 0x0002f100 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f104 LUI
        S.R10 = 0x69000
        -- 0x0002f108 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002f10c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f110 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f114 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f118 JAL
        S.R1 = 0x2f11c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f100] = 7

EsoDoom.AotBlocks[0x2f11c] = function(S)
        -- 0x0002f11c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f120 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f124 JAL
        S.pc = 0x2e72c
        return
end
EsoDoom.AotBlockInsnCounts[0x2f11c] = 3

EsoDoom.AotBlocks[0x2f128] = function(S)
        -- 0x0002f128 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f12c LUI
        S.R10 = 0x69000
        -- 0x0002f130 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002f134 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f138 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f13c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f140 JAL
        S.R1 = 0x2f144
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f128] = 7

EsoDoom.AotBlocks[0x2f144] = function(S)
        -- 0x0002f144 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f148 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f14c JAL
        S.pc = 0x2e704
        return
end
EsoDoom.AotBlockInsnCounts[0x2f144] = 3

EsoDoom.AotBlocks[0x2f150] = function(S)
        -- 0x0002f150 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f154 LUI
        S.R10 = 0x69000
        -- 0x0002f158 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002f15c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f160 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f164 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f168 JAL
        S.R1 = 0x2f16c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f150] = 7

EsoDoom.AotBlocks[0x2f16c] = function(S)
        -- 0x0002f16c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f170 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f174 JAL
        S.pc = 0x2e6e0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f16c] = 3

EsoDoom.AotBlocks[0x2f178] = function(S)
        -- 0x0002f178 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f17c LUI
        S.R10 = 0x69000
        -- 0x0002f180 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002f184 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f188 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f18c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f190 JAL
        S.R1 = 0x2f194
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f178] = 7

EsoDoom.AotBlocks[0x2f194] = function(S)
        -- 0x0002f194 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f198 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f19c JAL
        S.pc = 0x2e6b8
        return
end
EsoDoom.AotBlockInsnCounts[0x2f194] = 3

EsoDoom.AotBlocks[0x2f1a0] = function(S)
        -- 0x0002f1a0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f1a4 LUI
        S.R10 = 0x69000
        -- 0x0002f1a8 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002f1ac LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f1b0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f1b4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f1b8 JAL
        S.R1 = 0x2f1bc
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f1a0] = 7

EsoDoom.AotBlocks[0x2f1bc] = function(S)
        -- 0x0002f1bc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f1c0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f1c4 JAL
        S.pc = 0x2e690
        return
end
EsoDoom.AotBlockInsnCounts[0x2f1bc] = 3

EsoDoom.AotBlocks[0x2f1c8] = function(S)
        -- 0x0002f1c8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f1cc LUI
        S.R10 = 0x69000
        -- 0x0002f1d0 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002f1d4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f1d8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f1dc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f1e0 JAL
        S.R1 = 0x2f1e4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f1c8] = 7

EsoDoom.AotBlocks[0x2f1e4] = function(S)
        -- 0x0002f1e4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f1e8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f1ec JAL
        S.pc = 0x2e668
        return
end
EsoDoom.AotBlockInsnCounts[0x2f1e4] = 3

EsoDoom.AotBlocks[0x2f1f0] = function(S)
        -- 0x0002f1f0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f1f4 LUI
        S.R10 = 0x69000
        -- 0x0002f1f8 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002f1fc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f200 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f204 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f208 JAL
        S.R1 = 0x2f20c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f1f0] = 7

EsoDoom.AotBlocks[0x2f20c] = function(S)
        -- 0x0002f20c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f210 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f214 JAL
        S.pc = 0x2e640
        return
end
EsoDoom.AotBlockInsnCounts[0x2f20c] = 3

EsoDoom.AotBlocks[0x2f218] = function(S)
        -- 0x0002f218 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f21c LUI
        S.R10 = 0x69000
        -- 0x0002f220 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002f224 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f228 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f22c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f230 JAL
        S.R1 = 0x2f234
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f218] = 7

EsoDoom.AotBlocks[0x2f234] = function(S)
        -- 0x0002f234 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f238 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f23c JAL
        S.pc = 0x2e5b0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f234] = 3

EsoDoom.AotBlocks[0x2f240] = function(S)
        -- 0x0002f240 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f244 LUI
        S.R10 = 0x69000
        -- 0x0002f248 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002f24c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f250 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f254 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002f258 JAL
        S.R1 = 0x2f25c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f240] = 7

EsoDoom.AotBlocks[0x2f25c] = function(S)
        -- 0x0002f25c SW
        S.mem[(S.R3 + (-276))] = S.R21
        -- 0x0002f260 JAL
        S.pc = 0x2e5dc
        return
end
EsoDoom.AotBlockInsnCounts[0x2f25c] = 2

EsoDoom.AotBlocks[0x2f264] = function(S)
        -- 0x0002f264 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f268 LUI
        S.R10 = 0x69000
        -- 0x0002f26c ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002f270 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f274 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f278 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f27c JAL
        S.R1 = 0x2f280
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f264] = 7

EsoDoom.AotBlocks[0x2f280] = function(S)
        -- 0x0002f280 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f284 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f288 JAL
        S.pc = 0x2e608
        return
end
EsoDoom.AotBlockInsnCounts[0x2f280] = 3

EsoDoom.AotBlocks[0x2f28c] = function(S)
        -- 0x0002f28c ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x0002f290 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0002f294 LUI
        S.R14 = 0x498000
        -- 0x0002f298 LUI
        S.R19 = 0x498000
        -- 0x0002f29c LUI
        S.R15 = 0x488000
        -- 0x0002f2a0 ADDI
        S.R19 = BitAnd((S.R19 + (-172)), 0xFFFFFFFF)
        -- 0x0002f2a4 SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x0002f2a8 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0002f2ac LUI
        S.R22 = 0x6a000
        -- 0x0002f2b0 ADDI
        S.R15 = BitAnd((S.R15 + (-1456)), 0xFFFFFFFF)
        -- 0x0002f2b4 SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x0002f2b8 SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x0002f2bc SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x0002f2c0 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0002f2c4 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x0002f2c8 SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0002f2cc SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x0002f2d0 SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x0002f2d4 SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x0002f2d8 SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x0002f2dc SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0002f2e0 ADDI
        S.R25 = BitAnd((S.R19 + (164)), 0xFFFFFFFF)
        -- 0x0002f2e4 ADDI
        S.R24 = BitAnd((S.R19 + (24)), 0xFFFFFFFF)
        -- 0x0002f2e8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0002f2ec ADDI
        S.R22 = BitAnd((S.R22 + (-2036)), 0xFFFFFFFF)
        -- 0x0002f2f0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002f2f4 ADDI
        S.R26 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002f2f8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002f2fc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002f300 BEQ
        if S.R15 == S.R0 then S.pc = 0x2f878 else S.pc = 0x2f304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f28c] = 30

EsoDoom.AotBlocks[0x2f2f8] = function(S)
        -- 0x0002f2f8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002f2fc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002f300 BEQ
        if S.R15 == S.R0 then S.pc = 0x2f878 else S.pc = 0x2f304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f2f8] = 3

EsoDoom.AotBlocks[0x2f304] = function(S)
        -- 0x0002f304 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f308 JAL
        S.R1 = 0x2f30c
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x2f304] = 2

EsoDoom.AotBlocks[0x2f30c] = function(S)
        -- 0x0002f30c SUB
        S.R20 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0002f310 ANDI
        S.R20 = EsoDoom.BitAnd(S.R20, 0x3)
        -- 0x0002f314 BEQ
        if S.R20 == S.R0 then S.pc = 0x2fec0 else S.pc = 0x2f318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f30c] = 3

EsoDoom.AotBlocks[0x2f314] = function(S)
        -- 0x0002f314 BEQ
        if S.R20 == S.R0 then S.pc = 0x2fec0 else S.pc = 0x2f318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f314] = 1

EsoDoom.AotBlocks[0x2f318] = function(S)
        -- 0x0002f318 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f31c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f320 ADDI
        S.R18 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x0002f324 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f328 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f32c JAL
        S.R1 = 0x2f330
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f318] = 6

EsoDoom.AotBlocks[0x2f330] = function(S)
        -- 0x0002f330 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f334 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f338 BEQ
        if S.R10 == S.R0 then S.pc = 0x30008 else S.pc = 0x2f33c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f330] = 3

EsoDoom.AotBlocks[0x2f33c] = function(S)
        -- 0x0002f33c ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f340 BEQ
        if S.R20 == S.R21 then S.pc = 0x2f38c else S.pc = 0x2f344 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f33c] = 2

EsoDoom.AotBlocks[0x2f344] = function(S)
        -- 0x0002f344 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f348 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002f34c ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002f350 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f354 JAL
        S.R1 = 0x2f358
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f344] = 5

EsoDoom.AotBlocks[0x2f358] = function(S)
        -- 0x0002f358 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f35c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f360 BEQ
        if S.R10 == S.R0 then S.pc = 0x30030 else S.pc = 0x2f364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f358] = 3

EsoDoom.AotBlocks[0x2f364] = function(S)
        -- 0x0002f364 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002f368 BNE
        if S.R20 ~= S.R15 then S.pc = 0x2f38c else S.pc = 0x2f36c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f364] = 2

EsoDoom.AotBlocks[0x2f36c] = function(S)
        -- 0x0002f36c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f370 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f374 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f378 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f37c JAL
        S.R1 = 0x2f380
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f36c] = 5

EsoDoom.AotBlocks[0x2f380] = function(S)
        -- 0x0002f380 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f384 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f388 BEQ
        if S.R10 == S.R0 then S.pc = 0x30054 else S.pc = 0x2f38c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f380] = 3

EsoDoom.AotBlocks[0x2f38c] = function(S)
        -- 0x0002f38c JAL
        S.R1 = 0x2f390
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f38c] = 1

EsoDoom.AotBlocks[0x2f390] = function(S)
        -- 0x0002f390 SW
        S.mem[(S.R19 + (0))] = S.R10
        -- 0x0002f394 JAL
        S.R1 = 0x2f398
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f390] = 2

EsoDoom.AotBlocks[0x2f398] = function(S)
        -- 0x0002f398 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f39c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f3a0 SW
        S.mem[(S.R19 + (4))] = S.R10
        -- 0x0002f3a4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f3a8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f3ac JAL
        S.R1 = 0x2f3b0
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f398] = 6

EsoDoom.AotBlocks[0x2f3b0] = function(S)
        -- 0x0002f3b0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f3b4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f3b8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ffe0 else S.pc = 0x2f3bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f3b0] = 3

EsoDoom.AotBlocks[0x2f3bc] = function(S)
        -- 0x0002f3bc LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f3c0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f3c4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f3c8 SB
        do local a = S.R19 + (8)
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
        -- 0x0002f3cc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f3d0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f3d4 JAL
        S.R1 = 0x2f3d8
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f3bc] = 7

EsoDoom.AotBlocks[0x2f3d8] = function(S)
        -- 0x0002f3d8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f3dc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f3e0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ffb8 else S.pc = 0x2f3e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f3d8] = 3

EsoDoom.AotBlocks[0x2f3e4] = function(S)
        -- 0x0002f3e4 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f3e8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f3ec ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f3f0 SB
        do local a = S.R19 + (9)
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
        -- 0x0002f3f4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f3f8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f3fc JAL
        S.R1 = 0x2f400
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f3e4] = 7

EsoDoom.AotBlocks[0x2f400] = function(S)
        -- 0x0002f400 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f404 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f408 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ff90 else S.pc = 0x2f40c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f400] = 3

EsoDoom.AotBlocks[0x2f40c] = function(S)
        -- 0x0002f40c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f410 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f414 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f418 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f41c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f420 JAL
        S.R1 = 0x2f424
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f40c] = 6

EsoDoom.AotBlocks[0x2f424] = function(S)
        -- 0x0002f424 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f428 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f42c BEQ
        if S.R10 == S.R0 then S.pc = 0x2ff68 else S.pc = 0x2f430 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f424] = 3

EsoDoom.AotBlocks[0x2f430] = function(S)
        -- 0x0002f430 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f434 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f438 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f43c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0002f440 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002f444 SH
        do local a = S.R19 + (10)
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
        -- 0x0002f448 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f44c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f450 JAL
        S.R1 = 0x2f454
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f430] = 9

EsoDoom.AotBlocks[0x2f454] = function(S)
        -- 0x0002f454 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f458 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f45c BEQ
        if S.R10 == S.R0 then S.pc = 0x2ff40 else S.pc = 0x2f460 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f454] = 3

EsoDoom.AotBlocks[0x2f460] = function(S)
        -- 0x0002f460 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f464 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f468 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f46c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f470 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f474 JAL
        S.R1 = 0x2f478
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f460] = 6

EsoDoom.AotBlocks[0x2f478] = function(S)
        -- 0x0002f478 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f47c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f480 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ff18 else S.pc = 0x2f484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f478] = 3

EsoDoom.AotBlocks[0x2f484] = function(S)
        -- 0x0002f484 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f488 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f48c SB
        do local a = S.R19 + (14)
          local v = S.R20; local m = a % 4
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
        -- 0x0002f490 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f494 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f498 JAL
        S.R1 = 0x2f49c
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f484] = 6

EsoDoom.AotBlocks[0x2f49c] = function(S)
        -- 0x0002f49c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f4a0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f4a4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fef0 else S.pc = 0x2f4a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f49c] = 3

EsoDoom.AotBlocks[0x2f4a8] = function(S)
        -- 0x0002f4a8 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f4ac LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f4b0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f4b4 SB
        do local a = S.R19 + (12)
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
        -- 0x0002f4b8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f4bc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f4c0 JAL
        S.R1 = 0x2f4c4
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f4a8] = 7

EsoDoom.AotBlocks[0x2f4c4] = function(S)
        -- 0x0002f4c4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f4c8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f4cc BEQ
        if S.R10 == S.R0 then S.pc = 0x2fec8 else S.pc = 0x2f4d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f4c4] = 3

EsoDoom.AotBlocks[0x2f4d0] = function(S)
        -- 0x0002f4d0 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f4d4 ADDI
        S.R20 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002f4d8 SB
        do local a = S.R19 + (13)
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
        -- 0x0002f4dc JAL
        S.R1 = 0x2f4e0
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f4d0] = 4

EsoDoom.AotBlocks[0x2f4e0] = function(S)
        -- 0x0002f4e0 SW
        S.mem[(S.R19 + (24))] = S.R10
        -- 0x0002f4e4 JAL
        S.R1 = 0x2f4e8
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f4e0] = 2

EsoDoom.AotBlocks[0x2f4e8] = function(S)
        -- 0x0002f4e8 SW
        S.mem[(S.R19 + (28))] = S.R10
        -- 0x0002f4ec JAL
        S.R1 = 0x2f4f0
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f4e8] = 2

EsoDoom.AotBlocks[0x2f4f0] = function(S)
        -- 0x0002f4f0 SW
        S.mem[(S.R19 + (32))] = S.R10
        -- 0x0002f4f4 JAL
        S.R1 = 0x2f4f8
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f4f0] = 2

EsoDoom.AotBlocks[0x2f4f8] = function(S)
        -- 0x0002f4f8 SW
        S.mem[(S.R19 + (36))] = S.R10
        -- 0x0002f4fc JAL
        S.R1 = 0x2f500
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f4f8] = 2

EsoDoom.AotBlocks[0x2f500] = function(S)
        -- 0x0002f500 SW
        S.mem[(S.R19 + (40))] = S.R10
        -- 0x0002f504 JAL
        S.R1 = 0x2f508
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f500] = 2

EsoDoom.AotBlocks[0x2f508] = function(S)
        -- 0x0002f508 SW
        S.mem[(S.R19 + (44))] = S.R10
        -- 0x0002f50c JAL
        S.R1 = 0x2f510
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f508] = 2

EsoDoom.AotBlocks[0x2f510] = function(S)
        -- 0x0002f510 SW
        S.mem[(S.R19 + (48))] = S.R10
        -- 0x0002f514 JAL
        S.pc = 0x2f5ac
        return
end
EsoDoom.AotBlockInsnCounts[0x2f510] = 2

EsoDoom.AotBlocks[0x2f518] = function(S)
        -- 0x0002f518 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f51c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f520 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f524 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f528 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R23 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f52c JAL
        S.R1 = 0x2f530
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f518] = 6

EsoDoom.AotBlocks[0x2f530] = function(S)
        -- 0x0002f530 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f534 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f538 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fcc0 else S.pc = 0x2f53c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f530] = 3

EsoDoom.AotBlocks[0x2f53c] = function(S)
        -- 0x0002f53c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f540 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f544 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f548 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f54c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R21 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f550 JAL
        S.R1 = 0x2f554
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f53c] = 6

EsoDoom.AotBlocks[0x2f554] = function(S)
        -- 0x0002f554 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f558 SLLI
        S.R21 = BitAnd((S.R21 * 256), 0xFFFFFFFF)
        -- 0x0002f55c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f560 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fc9c else S.pc = 0x2f564 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f554] = 4

EsoDoom.AotBlocks[0x2f564] = function(S)
        -- 0x0002f564 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f568 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f56c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f570 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002f574 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f578 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f57c OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002f580 JAL
        S.R1 = 0x2f584
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f564] = 8

EsoDoom.AotBlocks[0x2f584] = function(S)
        -- 0x0002f584 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f588 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R23), 0xFFFFFFFF)
        -- 0x0002f58c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f590 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fce4 else S.pc = 0x2f594 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f584] = 4

EsoDoom.AotBlocks[0x2f594] = function(S)
        -- 0x0002f594 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f598 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002f59c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002f5a0 SW
        S.mem[(S.R20 + (52))] = S.R15
        -- 0x0002f5a4 ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0002f5a8 BEQ
        if S.R24 == S.R20 then S.pc = 0x2f8d8 else S.pc = 0x2f5ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f594] = 6

EsoDoom.AotBlocks[0x2f598] = function(S)
        -- 0x0002f598 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002f59c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002f5a0 SW
        S.mem[(S.R20 + (52))] = S.R15
        -- 0x0002f5a4 ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0002f5a8 BEQ
        if S.R24 == S.R20 then S.pc = 0x2f8d8 else S.pc = 0x2f5ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f598] = 5

EsoDoom.AotBlocks[0x2f5ac] = function(S)
        -- 0x0002f5ac LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f5b0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f5b4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f5b8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f5bc JAL
        S.R1 = 0x2f5c0
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f5ac] = 5

EsoDoom.AotBlocks[0x2f5c0] = function(S)
        -- 0x0002f5c0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f5c4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f5c8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x2f518 else S.pc = 0x2f5cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f5c0] = 3

EsoDoom.AotBlocks[0x2f5cc] = function(S)
        -- 0x0002f5cc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f5d0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002f5d4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f5d8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f5dc ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002f5e0 JAL
        S.R1 = 0x2f5e4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f5cc] = 6

EsoDoom.AotBlocks[0x2f5e4] = function(S)
        -- 0x0002f5e4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f5e8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f5ec JAL
        S.pc = 0x2f518
        return
end
EsoDoom.AotBlockInsnCounts[0x2f5e4] = 3

EsoDoom.AotBlocks[0x2f5f0] = function(S)
        -- 0x0002f5f0 ADDI
        S.R23 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002f5f4 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002f5f8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f5fc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f600 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f604 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f608 JAL
        S.R1 = 0x2f60c
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f5f0] = 7

EsoDoom.AotBlocks[0x2f5f8] = function(S)
        -- 0x0002f5f8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f5fc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f600 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f604 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f608 JAL
        S.R1 = 0x2f60c
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f5f8] = 5

EsoDoom.AotBlocks[0x2f60c] = function(S)
        -- 0x0002f60c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f610 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f614 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fe54 else S.pc = 0x2f618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f60c] = 3

EsoDoom.AotBlocks[0x2f618] = function(S)
        -- 0x0002f618 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f61c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f620 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f624 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f628 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f62c JAL
        S.R1 = 0x2f630
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f618] = 6

EsoDoom.AotBlocks[0x2f630] = function(S)
        -- 0x0002f630 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f634 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f638 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fe30 else S.pc = 0x2f63c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f630] = 3

EsoDoom.AotBlocks[0x2f63c] = function(S)
        -- 0x0002f63c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f640 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f644 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f648 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f64c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f650 JAL
        S.R1 = 0x2f654
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f63c] = 6

EsoDoom.AotBlocks[0x2f654] = function(S)
        -- 0x0002f654 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f658 SLLI
        S.R20 = BitAnd((S.R20 * 256), 0xFFFFFFFF)
        -- 0x0002f65c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f660 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fe0c else S.pc = 0x2f664 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f654] = 4

EsoDoom.AotBlocks[0x2f664] = function(S)
        -- 0x0002f664 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f668 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f66c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f670 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002f674 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f678 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f67c OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002f680 JAL
        S.R1 = 0x2f684
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f664] = 8

EsoDoom.AotBlocks[0x2f684] = function(S)
        -- 0x0002f684 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f688 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x0002f68c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f690 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fc1c else S.pc = 0x2f694 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f684] = 4

EsoDoom.AotBlocks[0x2f694] = function(S)
        -- 0x0002f694 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f698 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0002f69c SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002f6a0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002f6a4 SW
        S.mem[(S.R23 + (164))] = S.R15
        -- 0x0002f6a8 BNE
        if S.R21 ~= S.R26 then S.pc = 0x2fc54 else S.pc = 0x2f6ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f694] = 6

EsoDoom.AotBlocks[0x2f6ac] = function(S)
        -- 0x0002f6ac ADDI
        S.R23 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002f6b0 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002f6b4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f6b8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f6bc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f6c0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f6c4 JAL
        S.R1 = 0x2f6c8
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6ac] = 7

EsoDoom.AotBlocks[0x2f6b4] = function(S)
        -- 0x0002f6b4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f6b8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f6bc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f6c0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f6c4 JAL
        S.R1 = 0x2f6c8
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6b4] = 5

EsoDoom.AotBlocks[0x2f6c8] = function(S)
        -- 0x0002f6c8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f6cc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f6d0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fde8 else S.pc = 0x2f6d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6c8] = 3

EsoDoom.AotBlocks[0x2f6d4] = function(S)
        -- 0x0002f6d4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f6d8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f6dc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f6e0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f6e4 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f6e8 JAL
        S.R1 = 0x2f6ec
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6d4] = 6

EsoDoom.AotBlocks[0x2f6ec] = function(S)
        -- 0x0002f6ec LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f6f0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f6f4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fda0 else S.pc = 0x2f6f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6ec] = 3

EsoDoom.AotBlocks[0x2f6f8] = function(S)
        -- 0x0002f6f8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f6fc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f700 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f704 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f708 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f70c JAL
        S.R1 = 0x2f710
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6f8] = 6

EsoDoom.AotBlocks[0x2f710] = function(S)
        -- 0x0002f710 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f714 SLLI
        S.R20 = BitAnd((S.R20 * 256), 0xFFFFFFFF)
        -- 0x0002f718 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f71c BEQ
        if S.R10 == S.R0 then S.pc = 0x2fd7c else S.pc = 0x2f720 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f710] = 4

EsoDoom.AotBlocks[0x2f720] = function(S)
        -- 0x0002f720 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f724 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f728 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f72c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002f730 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f734 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f738 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002f73c JAL
        S.R1 = 0x2f740
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f720] = 8

EsoDoom.AotBlocks[0x2f740] = function(S)
        -- 0x0002f740 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f744 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x0002f748 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f74c BEQ
        if S.R10 == S.R0 then S.pc = 0x2fc5c else S.pc = 0x2f750 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f740] = 4

EsoDoom.AotBlocks[0x2f750] = function(S)
        -- 0x0002f750 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f754 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0002f758 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002f75c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002f760 SW
        S.mem[(S.R23 + (180))] = S.R15
        -- 0x0002f764 BNE
        if S.R21 ~= S.R26 then S.pc = 0x2fc94 else S.pc = 0x2f768 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f750] = 6

EsoDoom.AotBlocks[0x2f768] = function(S)
        -- 0x0002f768 JAL
        S.R1 = 0x2f76c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f768] = 1

EsoDoom.AotBlocks[0x2f76c] = function(S)
        -- 0x0002f76c SW
        S.mem[(S.R19 + (196))] = S.R10
        -- 0x0002f770 JAL
        S.R1 = 0x2f774
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f76c] = 2

EsoDoom.AotBlocks[0x2f774] = function(S)
        -- 0x0002f774 SW
        S.mem[(S.R19 + (200))] = S.R10
        -- 0x0002f778 JAL
        S.R1 = 0x2f77c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f774] = 2

EsoDoom.AotBlocks[0x2f77c] = function(S)
        -- 0x0002f77c SW
        S.mem[(S.R19 + (204))] = S.R10
        -- 0x0002f780 JAL
        S.R1 = 0x2f784
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f77c] = 2

EsoDoom.AotBlocks[0x2f784] = function(S)
        -- 0x0002f784 SW
        S.mem[(S.R19 + (208))] = S.R10
        -- 0x0002f788 JAL
        S.R1 = 0x2f78c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f784] = 2

EsoDoom.AotBlocks[0x2f78c] = function(S)
        -- 0x0002f78c SW
        S.mem[(S.R19 + (212))] = S.R10
        -- 0x0002f790 JAL
        S.R1 = 0x2f794
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f78c] = 2

EsoDoom.AotBlocks[0x2f794] = function(S)
        -- 0x0002f794 SW
        S.mem[(S.R19 + (216))] = S.R10
        -- 0x0002f798 JAL
        S.R1 = 0x2f79c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f794] = 2

EsoDoom.AotBlocks[0x2f79c] = function(S)
        -- 0x0002f79c SW
        S.mem[(S.R19 + (220))] = S.R10
        -- 0x0002f7a0 JAL
        S.R1 = 0x2f7a4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f79c] = 2

EsoDoom.AotBlocks[0x2f7a4] = function(S)
        -- 0x0002f7a4 SW
        S.mem[(S.R19 + (224))] = S.R10
        -- 0x0002f7a8 JAL
        S.R1 = 0x2f7ac
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f7a4] = 2

EsoDoom.AotBlocks[0x2f7ac] = function(S)
        -- 0x0002f7ac SW
        S.mem[(S.R19 + (228))] = S.R10
        -- 0x0002f7b0 JAL
        S.R1 = 0x2f7b4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f7ac] = 2

EsoDoom.AotBlocks[0x2f7b4] = function(S)
        -- 0x0002f7b4 SW
        S.mem[(S.R19 + (232))] = S.R10
        -- 0x0002f7b8 JAL
        S.R1 = 0x2f7bc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f7b4] = 2

EsoDoom.AotBlocks[0x2f7bc] = function(S)
        -- 0x0002f7bc SW
        S.mem[(S.R19 + (236))] = S.R10
        -- 0x0002f7c0 JAL
        S.R1 = 0x2f7c4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f7bc] = 2

EsoDoom.AotBlocks[0x2f7c4] = function(S)
        -- 0x0002f7c4 SW
        S.mem[(S.R19 + (240))] = S.R10
        -- 0x0002f7c8 JAL
        S.R1 = 0x2f7cc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f7c4] = 2

EsoDoom.AotBlocks[0x2f7cc] = function(S)
        -- 0x0002f7cc SW
        S.mem[(S.R19 + (244))] = S.R10
        -- 0x0002f7d0 JAL
        S.R1 = 0x2f7d4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f7cc] = 2

EsoDoom.AotBlocks[0x2f7d4] = function(S)
        -- 0x0002f7d4 SW
        S.mem[(S.R19 + (248))] = S.R10
        -- 0x0002f7d8 JAL
        S.R1 = 0x2f7dc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f7d4] = 2

EsoDoom.AotBlocks[0x2f7dc] = function(S)
        -- 0x0002f7dc LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002f7e0 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0002f7e4 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0002f7e8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002f7ec ADDI
        S.R8 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002f7f0 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002f7f4 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f7f8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002f7fc BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2f844 else S.pc = 0x2f800 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f7dc] = 9

EsoDoom.AotBlocks[0x2f800] = function(S)
        -- 0x0002f800 SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002f804 JAL
        S.R1 = 0x2f808
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f800] = 2

EsoDoom.AotBlocks[0x2f808] = function(S)
        -- 0x0002f808 SW
        S.mem[(S.R8 + (256))] = S.R10
        -- 0x0002f80c JAL
        S.R1 = 0x2f810
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f808] = 2

EsoDoom.AotBlocks[0x2f810] = function(S)
        -- 0x0002f810 SW
        S.mem[(S.R8 + (260))] = S.R10
        -- 0x0002f814 JAL
        S.R1 = 0x2f818
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f810] = 2

EsoDoom.AotBlocks[0x2f818] = function(S)
        -- 0x0002f818 SW
        S.mem[(S.R8 + (264))] = S.R10
        -- 0x0002f81c BEQ
        if S.R9 == S.R18 then S.pc = 0x2f864 else S.pc = 0x2f820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f818] = 2

EsoDoom.AotBlocks[0x2f820] = function(S)
        -- 0x0002f820 JAL
        S.R1 = 0x2f824
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f820] = 1

EsoDoom.AotBlocks[0x2f824] = function(S)
        -- 0x0002f824 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002f828 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0002f82c SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0002f830 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002f834 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0002f838 ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f83c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002f840 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2f800 else S.pc = 0x2f844 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f824] = 8

EsoDoom.AotBlocks[0x2f844] = function(S)
        -- 0x0002f844 SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002f848 JAL
        S.R1 = 0x2f84c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f844] = 2

EsoDoom.AotBlocks[0x2f84c] = function(S)
        -- 0x0002f84c SW
        S.mem[(S.R8 + (256))] = S.R10
        -- 0x0002f850 JAL
        S.R1 = 0x2f854
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f84c] = 2

EsoDoom.AotBlocks[0x2f854] = function(S)
        -- 0x0002f854 SW
        S.mem[(S.R8 + (260))] = S.R10
        -- 0x0002f858 JAL
        S.R1 = 0x2f85c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f854] = 2

EsoDoom.AotBlocks[0x2f85c] = function(S)
        -- 0x0002f85c SW
        S.mem[(S.R8 + (264))] = S.R10
        -- 0x0002f860 BEQ
        if S.R9 == S.R0 then S.pc = 0x2f820 else S.pc = 0x2f864 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f85c] = 2

EsoDoom.AotBlocks[0x2f864] = function(S)
        -- 0x0002f864 JAL
        S.R1 = 0x2f868
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f864] = 1

EsoDoom.AotBlocks[0x2f868] = function(S)
        -- 0x0002f868 SW
        S.mem[(S.R19 + (284))] = S.R10
        -- 0x0002f86c SW
        S.mem[(S.R19 + (0))] = S.R0
        -- 0x0002f870 SW
        S.mem[(S.R19 + (224))] = S.R0
        -- 0x0002f874 SW
        S.mem[(S.R19 + (236))] = S.R0
        -- 0x0002f878 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002f87c ADDI
        S.R19 = BitAnd((S.R19 + (288)), 0xFFFFFFFF)
        -- 0x0002f880 ADDI
        S.R25 = BitAnd((S.R25 + (288)), 0xFFFFFFFF)
        -- 0x0002f884 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0002f888 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0002f88c LUI
        S.R15 = 0x498000
        -- 0x0002f890 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x0002f894 ADDI
        S.R24 = BitAnd((S.R24 + (288)), 0xFFFFFFFF)
        -- 0x0002f898 BNE
        if S.R15 ~= S.R19 then S.pc = 0x2f2f8 else S.pc = 0x2f89c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f868] = 13

EsoDoom.AotBlocks[0x2f878] = function(S)
        -- 0x0002f878 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002f87c ADDI
        S.R19 = BitAnd((S.R19 + (288)), 0xFFFFFFFF)
        -- 0x0002f880 ADDI
        S.R25 = BitAnd((S.R25 + (288)), 0xFFFFFFFF)
        -- 0x0002f884 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0002f888 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0002f88c LUI
        S.R15 = 0x498000
        -- 0x0002f890 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x0002f894 ADDI
        S.R24 = BitAnd((S.R24 + (288)), 0xFFFFFFFF)
        -- 0x0002f898 BNE
        if S.R15 ~= S.R19 then S.pc = 0x2f2f8 else S.pc = 0x2f89c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f878] = 9

EsoDoom.AotBlocks[0x2f89c] = function(S)
        -- 0x0002f89c LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0002f8a0 LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0002f8a4 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0002f8a8 LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x0002f8ac LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x0002f8b0 LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x0002f8b4 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x0002f8b8 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0002f8bc LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x0002f8c0 LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0002f8c4 LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0002f8c8 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x0002f8cc LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002f8d0 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0002f8d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f89c] = 15

EsoDoom.AotBlocks[0x2f8d8] = function(S)
        -- 0x0002f8d8 ADDI
        S.R20 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002f8dc JAL
        S.pc = 0x2f974
        return
end
EsoDoom.AotBlockInsnCounts[0x2f8d8] = 2

EsoDoom.AotBlocks[0x2f8e0] = function(S)
        -- 0x0002f8e0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f8e4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f8e8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f8ec ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f8f0 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R23 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f8f4 JAL
        S.R1 = 0x2f8f8
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f8e0] = 6

EsoDoom.AotBlocks[0x2f8f8] = function(S)
        -- 0x0002f8f8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f8fc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f900 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fd58 else S.pc = 0x2f904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f8f8] = 3

EsoDoom.AotBlocks[0x2f904] = function(S)
        -- 0x0002f904 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f908 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f90c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f910 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f914 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R21 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f918 JAL
        S.R1 = 0x2f91c
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f904] = 6

EsoDoom.AotBlocks[0x2f91c] = function(S)
        -- 0x0002f91c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f920 SLLI
        S.R21 = BitAnd((S.R21 * 256), 0xFFFFFFFF)
        -- 0x0002f924 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f928 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fd34 else S.pc = 0x2f92c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f91c] = 4

EsoDoom.AotBlocks[0x2f92c] = function(S)
        -- 0x0002f92c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f930 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f934 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f938 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002f93c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f940 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f944 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002f948 JAL
        S.R1 = 0x2f94c
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f92c] = 8

EsoDoom.AotBlocks[0x2f94c] = function(S)
        -- 0x0002f94c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f950 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R23), 0xFFFFFFFF)
        -- 0x0002f954 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f958 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fd0c else S.pc = 0x2f95c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f94c] = 4

EsoDoom.AotBlocks[0x2f95c] = function(S)
        -- 0x0002f95c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f960 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002f964 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002f968 SW
        S.mem[(S.R20 + (76))] = S.R15
        -- 0x0002f96c ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0002f970 BEQ
        if S.R24 == S.R20 then S.pc = 0x2f9b8 else S.pc = 0x2f974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f95c] = 6

EsoDoom.AotBlocks[0x2f960] = function(S)
        -- 0x0002f960 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002f964 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002f968 SW
        S.mem[(S.R20 + (76))] = S.R15
        -- 0x0002f96c ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0002f970 BEQ
        if S.R24 == S.R20 then S.pc = 0x2f9b8 else S.pc = 0x2f974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f960] = 5

EsoDoom.AotBlocks[0x2f974] = function(S)
        -- 0x0002f974 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f978 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f97c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f980 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f984 JAL
        S.R1 = 0x2f988
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f974] = 5

EsoDoom.AotBlocks[0x2f988] = function(S)
        -- 0x0002f988 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f98c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f990 BNE
        if S.R10 ~= S.R0 then S.pc = 0x2f8e0 else S.pc = 0x2f994 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f988] = 3

EsoDoom.AotBlocks[0x2f994] = function(S)
        -- 0x0002f994 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f998 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002f99c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f9a0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f9a4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002f9a8 JAL
        S.R1 = 0x2f9ac
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f994] = 6

EsoDoom.AotBlocks[0x2f9ac] = function(S)
        -- 0x0002f9ac ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f9b0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f9b4 JAL
        S.pc = 0x2f8e0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f9ac] = 3

EsoDoom.AotBlocks[0x2f9b8] = function(S)
        -- 0x0002f9b8 JAL
        S.R1 = 0x2f9bc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f9b8] = 1

EsoDoom.AotBlocks[0x2f9bc] = function(S)
        -- 0x0002f9bc SW
        S.mem[(S.R19 + (100))] = S.R10
        -- 0x0002f9c0 ADDI
        S.R23 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002f9c4 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002f9c8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f9cc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f9d0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f9d4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f9d8 JAL
        S.R1 = 0x2f9dc
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f9bc] = 8

EsoDoom.AotBlocks[0x2f9c8] = function(S)
        -- 0x0002f9c8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f9cc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f9d0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f9d4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f9d8 JAL
        S.R1 = 0x2f9dc
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f9c8] = 5

EsoDoom.AotBlocks[0x2f9dc] = function(S)
        -- 0x0002f9dc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f9e0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f9e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fdc4 else S.pc = 0x2f9e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f9dc] = 3

EsoDoom.AotBlocks[0x2f9e8] = function(S)
        -- 0x0002f9e8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f9ec ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f9f0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f9f4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f9f8 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f9fc JAL
        S.R1 = 0x2fa00
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2f9e8] = 6

EsoDoom.AotBlocks[0x2fa00] = function(S)
        -- 0x0002fa00 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002fa04 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002fa08 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fe9c else S.pc = 0x2fa0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa00] = 3

EsoDoom.AotBlocks[0x2fa0c] = function(S)
        -- 0x0002fa0c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002fa10 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fa14 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002fa18 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002fa1c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fa20 JAL
        S.R1 = 0x2fa24
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa0c] = 6

EsoDoom.AotBlocks[0x2fa24] = function(S)
        -- 0x0002fa24 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002fa28 SLLI
        S.R20 = BitAnd((S.R20 * 256), 0xFFFFFFFF)
        -- 0x0002fa2c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002fa30 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fe78 else S.pc = 0x2fa34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa24] = 4

EsoDoom.AotBlocks[0x2fa34] = function(S)
        -- 0x0002fa34 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fa38 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002fa3c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fa40 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002fa44 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002fa48 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002fa4c OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002fa50 JAL
        S.R1 = 0x2fa54
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa34] = 8

EsoDoom.AotBlocks[0x2fa54] = function(S)
        -- 0x0002fa54 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002fa58 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x0002fa5c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002fa60 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fa84 else S.pc = 0x2fa64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa54] = 4

EsoDoom.AotBlocks[0x2fa64] = function(S)
        -- 0x0002fa64 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fa68 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0002fa6c SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002fa70 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002fa74 SW
        S.mem[(S.R23 + (104))] = S.R15
        -- 0x0002fa78 BEQ
        if S.R21 == S.R26 then S.pc = 0x2fabc else S.pc = 0x2fa7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa64] = 6

EsoDoom.AotBlocks[0x2fa7c] = function(S)
        -- 0x0002fa7c ADDI
        S.R23 = BitAnd((S.R23 + (4)), 0xFFFFFFFF)
        -- 0x0002fa80 JAL
        S.pc = 0x2f9c8
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa7c] = 2

EsoDoom.AotBlocks[0x2fa84] = function(S)
        -- 0x0002fa84 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fa88 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fa8c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fa90 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fa94 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fa98 JAL
        S.R1 = 0x2fa9c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa84] = 6

EsoDoom.AotBlocks[0x2fa9c] = function(S)
        -- 0x0002fa9c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002faa0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002faa4 ADD
        S.R21 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x0002faa8 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002faac OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002fab0 SW
        S.mem[(S.R23 + (104))] = S.R15
        -- 0x0002fab4 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002fab8 BNE
        if S.R21 ~= S.R26 then S.pc = 0x2fa7c else S.pc = 0x2fabc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa9c] = 8

EsoDoom.AotBlocks[0x2fabc] = function(S)
        -- 0x0002fabc JAL
        S.R1 = 0x2fac0
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fabc] = 1

EsoDoom.AotBlocks[0x2fac0] = function(S)
        -- 0x0002fac0 SW
        S.mem[(S.R19 + (120))] = S.R10
        -- 0x0002fac4 JAL
        S.R1 = 0x2fac8
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fac0] = 2

EsoDoom.AotBlocks[0x2fac8] = function(S)
        -- 0x0002fac8 SW
        S.mem[(S.R19 + (124))] = S.R10
        -- 0x0002facc ADDI
        S.R20 = BitAnd((S.R19 + (128)), 0xFFFFFFFF)
        -- 0x0002fad0 JAL
        S.pc = 0x2fb68
        return
end
EsoDoom.AotBlockInsnCounts[0x2fac8] = 3

EsoDoom.AotBlocks[0x2fad4] = function(S)
        -- 0x0002fad4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002fad8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fadc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002fae0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002fae4 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R23 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fae8 JAL
        S.R1 = 0x2faec
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2fad4] = 6

EsoDoom.AotBlocks[0x2faec] = function(S)
        -- 0x0002faec LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002faf0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002faf4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fbf8 else S.pc = 0x2faf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2faec] = 3

EsoDoom.AotBlocks[0x2faf8] = function(S)
        -- 0x0002faf8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002fafc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fb00 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002fb04 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002fb08 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R21 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fb0c JAL
        S.R1 = 0x2fb10
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2faf8] = 6

EsoDoom.AotBlocks[0x2fb10] = function(S)
        -- 0x0002fb10 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002fb14 SLLI
        S.R21 = BitAnd((S.R21 * 256), 0xFFFFFFFF)
        -- 0x0002fb18 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002fb1c BEQ
        if S.R10 == S.R0 then S.pc = 0x2fbd4 else S.pc = 0x2fb20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fb10] = 4

EsoDoom.AotBlocks[0x2fb20] = function(S)
        -- 0x0002fb20 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fb24 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002fb28 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fb2c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002fb30 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002fb34 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002fb38 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002fb3c JAL
        S.R1 = 0x2fb40
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2fb20] = 8

EsoDoom.AotBlocks[0x2fb40] = function(S)
        -- 0x0002fb40 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002fb44 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R23), 0xFFFFFFFF)
        -- 0x0002fb48 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002fb4c BEQ
        if S.R10 == S.R0 then S.pc = 0x2fbac else S.pc = 0x2fb50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fb40] = 4

EsoDoom.AotBlocks[0x2fb50] = function(S)
        -- 0x0002fb50 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fb54 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002fb58 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002fb5c SW
        S.mem[(S.R20 + (0))] = S.R15
        -- 0x0002fb60 ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0002fb64 BEQ
        if S.R25 == S.R20 then S.pc = 0x2f5f0 else S.pc = 0x2fb68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fb50] = 6

EsoDoom.AotBlocks[0x2fb54] = function(S)
        -- 0x0002fb54 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002fb58 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002fb5c SW
        S.mem[(S.R20 + (0))] = S.R15
        -- 0x0002fb60 ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0002fb64 BEQ
        if S.R25 == S.R20 then S.pc = 0x2f5f0 else S.pc = 0x2fb68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fb54] = 5

EsoDoom.AotBlocks[0x2fb68] = function(S)
        -- 0x0002fb68 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002fb6c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fb70 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002fb74 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002fb78 JAL
        S.R1 = 0x2fb7c
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x2fb68] = 5

EsoDoom.AotBlocks[0x2fb7c] = function(S)
        -- 0x0002fb7c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002fb80 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002fb84 BNE
        if S.R10 ~= S.R0 then S.pc = 0x2fad4 else S.pc = 0x2fb88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fb7c] = 3

EsoDoom.AotBlocks[0x2fb88] = function(S)
        -- 0x0002fb88 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fb8c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fb90 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fb94 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fb98 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fb9c JAL
        S.R1 = 0x2fba0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fb88] = 6

EsoDoom.AotBlocks[0x2fba0] = function(S)
        -- 0x0002fba0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fba4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fba8 JAL
        S.pc = 0x2fad4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fba0] = 3

EsoDoom.AotBlocks[0x2fbac] = function(S)
        -- 0x0002fbac LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fbb0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fbb4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fbb8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fbbc ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fbc0 JAL
        S.R1 = 0x2fbc4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fbac] = 6

EsoDoom.AotBlocks[0x2fbc4] = function(S)
        -- 0x0002fbc4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fbc8 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fbcc SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002fbd0 JAL
        S.pc = 0x2fb54
        return
end
EsoDoom.AotBlockInsnCounts[0x2fbc4] = 4

EsoDoom.AotBlocks[0x2fbd4] = function(S)
        -- 0x0002fbd4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fbd8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fbdc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fbe0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fbe4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fbe8 JAL
        S.R1 = 0x2fbec
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fbd4] = 6

EsoDoom.AotBlocks[0x2fbec] = function(S)
        -- 0x0002fbec ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fbf0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fbf4 JAL
        S.pc = 0x2fb20
        return
end
EsoDoom.AotBlockInsnCounts[0x2fbec] = 3

EsoDoom.AotBlocks[0x2fbf8] = function(S)
        -- 0x0002fbf8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fbfc ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fc00 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fc04 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fc08 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fc0c JAL
        S.R1 = 0x2fc10
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fbf8] = 6

EsoDoom.AotBlocks[0x2fc10] = function(S)
        -- 0x0002fc10 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fc14 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fc18 JAL
        S.pc = 0x2faf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2fc10] = 3

EsoDoom.AotBlocks[0x2fc1c] = function(S)
        -- 0x0002fc1c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fc20 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fc24 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fc28 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fc2c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fc30 JAL
        S.R1 = 0x2fc34
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fc1c] = 6

EsoDoom.AotBlocks[0x2fc34] = function(S)
        -- 0x0002fc34 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fc38 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fc3c ADD
        S.R21 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x0002fc40 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002fc44 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002fc48 SW
        S.mem[(S.R23 + (164))] = S.R15
        -- 0x0002fc4c SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002fc50 BEQ
        if S.R21 == S.R26 then S.pc = 0x2f6ac else S.pc = 0x2fc54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fc34] = 8

EsoDoom.AotBlocks[0x2fc54] = function(S)
        -- 0x0002fc54 ADDI
        S.R23 = BitAnd((S.R23 + (4)), 0xFFFFFFFF)
        -- 0x0002fc58 JAL
        S.pc = 0x2f5f8
        return
end
EsoDoom.AotBlockInsnCounts[0x2fc54] = 2

EsoDoom.AotBlocks[0x2fc5c] = function(S)
        -- 0x0002fc5c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fc60 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fc64 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fc68 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fc6c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fc70 JAL
        S.R1 = 0x2fc74
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fc5c] = 6

EsoDoom.AotBlocks[0x2fc74] = function(S)
        -- 0x0002fc74 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fc78 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fc7c ADD
        S.R21 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x0002fc80 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002fc84 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002fc88 SW
        S.mem[(S.R23 + (180))] = S.R15
        -- 0x0002fc8c SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002fc90 BEQ
        if S.R21 == S.R26 then S.pc = 0x2f768 else S.pc = 0x2fc94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fc74] = 8

EsoDoom.AotBlocks[0x2fc94] = function(S)
        -- 0x0002fc94 ADDI
        S.R23 = BitAnd((S.R23 + (4)), 0xFFFFFFFF)
        -- 0x0002fc98 JAL
        S.pc = 0x2f6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fc94] = 2

EsoDoom.AotBlocks[0x2fc9c] = function(S)
        -- 0x0002fc9c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fca0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fca4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fca8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fcac ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fcb0 JAL
        S.R1 = 0x2fcb4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fc9c] = 6

EsoDoom.AotBlocks[0x2fcb4] = function(S)
        -- 0x0002fcb4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fcb8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fcbc JAL
        S.pc = 0x2f564
        return
end
EsoDoom.AotBlockInsnCounts[0x2fcb4] = 3

EsoDoom.AotBlocks[0x2fcc0] = function(S)
        -- 0x0002fcc0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fcc4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fcc8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fccc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fcd0 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fcd4 JAL
        S.R1 = 0x2fcd8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fcc0] = 6

EsoDoom.AotBlocks[0x2fcd8] = function(S)
        -- 0x0002fcd8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fcdc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fce0 JAL
        S.pc = 0x2f53c
        return
end
EsoDoom.AotBlockInsnCounts[0x2fcd8] = 3

EsoDoom.AotBlocks[0x2fce4] = function(S)
        -- 0x0002fce4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fce8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fcec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fcf0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fcf4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fcf8 JAL
        S.R1 = 0x2fcfc
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fce4] = 6

EsoDoom.AotBlocks[0x2fcfc] = function(S)
        -- 0x0002fcfc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fd00 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fd04 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002fd08 JAL
        S.pc = 0x2f598
        return
end
EsoDoom.AotBlockInsnCounts[0x2fcfc] = 4

EsoDoom.AotBlocks[0x2fd0c] = function(S)
        -- 0x0002fd0c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fd10 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fd14 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fd18 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fd1c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fd20 JAL
        S.R1 = 0x2fd24
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fd0c] = 6

EsoDoom.AotBlocks[0x2fd24] = function(S)
        -- 0x0002fd24 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fd28 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fd2c SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002fd30 JAL
        S.pc = 0x2f960
        return
end
EsoDoom.AotBlockInsnCounts[0x2fd24] = 4

EsoDoom.AotBlocks[0x2fd34] = function(S)
        -- 0x0002fd34 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fd38 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fd3c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fd40 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fd44 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fd48 JAL
        S.R1 = 0x2fd4c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fd34] = 6

EsoDoom.AotBlocks[0x2fd4c] = function(S)
        -- 0x0002fd4c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fd50 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fd54 JAL
        S.pc = 0x2f92c
        return
end
EsoDoom.AotBlockInsnCounts[0x2fd4c] = 3

EsoDoom.AotBlocks[0x2fd58] = function(S)
        -- 0x0002fd58 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fd5c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fd60 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fd64 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fd68 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fd6c JAL
        S.R1 = 0x2fd70
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fd58] = 6

EsoDoom.AotBlocks[0x2fd70] = function(S)
        -- 0x0002fd70 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fd74 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fd78 JAL
        S.pc = 0x2f904
        return
end
EsoDoom.AotBlockInsnCounts[0x2fd70] = 3

EsoDoom.AotBlocks[0x2fd7c] = function(S)
        -- 0x0002fd7c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fd80 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fd84 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fd88 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fd8c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fd90 JAL
        S.R1 = 0x2fd94
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fd7c] = 6

EsoDoom.AotBlocks[0x2fd94] = function(S)
        -- 0x0002fd94 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fd98 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fd9c JAL
        S.pc = 0x2f720
        return
end
EsoDoom.AotBlockInsnCounts[0x2fd94] = 3

EsoDoom.AotBlocks[0x2fda0] = function(S)
        -- 0x0002fda0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fda4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fda8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fdac LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fdb0 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fdb4 JAL
        S.R1 = 0x2fdb8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fda0] = 6

EsoDoom.AotBlocks[0x2fdb8] = function(S)
        -- 0x0002fdb8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fdbc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fdc0 JAL
        S.pc = 0x2f6f8
        return
end
EsoDoom.AotBlockInsnCounts[0x2fdb8] = 3

EsoDoom.AotBlocks[0x2fdc4] = function(S)
        -- 0x0002fdc4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fdc8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fdcc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fdd0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fdd4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fdd8 JAL
        S.R1 = 0x2fddc
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fdc4] = 6

EsoDoom.AotBlocks[0x2fddc] = function(S)
        -- 0x0002fddc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fde0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fde4 JAL
        S.pc = 0x2f9e8
        return
end
EsoDoom.AotBlockInsnCounts[0x2fddc] = 3

EsoDoom.AotBlocks[0x2fde8] = function(S)
        -- 0x0002fde8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fdec ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fdf0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fdf4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fdf8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fdfc JAL
        S.R1 = 0x2fe00
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fde8] = 6

EsoDoom.AotBlocks[0x2fe00] = function(S)
        -- 0x0002fe00 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fe04 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fe08 JAL
        S.pc = 0x2f6d4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe00] = 3

EsoDoom.AotBlocks[0x2fe0c] = function(S)
        -- 0x0002fe0c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fe10 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fe14 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fe18 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fe1c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fe20 JAL
        S.R1 = 0x2fe24
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe0c] = 6

EsoDoom.AotBlocks[0x2fe24] = function(S)
        -- 0x0002fe24 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fe28 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fe2c JAL
        S.pc = 0x2f664
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe24] = 3

EsoDoom.AotBlocks[0x2fe30] = function(S)
        -- 0x0002fe30 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fe34 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fe38 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fe3c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fe40 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fe44 JAL
        S.R1 = 0x2fe48
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe30] = 6

EsoDoom.AotBlocks[0x2fe48] = function(S)
        -- 0x0002fe48 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fe4c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fe50 JAL
        S.pc = 0x2f63c
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe48] = 3

EsoDoom.AotBlocks[0x2fe54] = function(S)
        -- 0x0002fe54 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fe58 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fe5c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fe60 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fe64 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fe68 JAL
        S.R1 = 0x2fe6c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe54] = 6

EsoDoom.AotBlocks[0x2fe6c] = function(S)
        -- 0x0002fe6c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fe70 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fe74 JAL
        S.pc = 0x2f618
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe6c] = 3

EsoDoom.AotBlocks[0x2fe78] = function(S)
        -- 0x0002fe78 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fe7c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fe80 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fe84 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fe88 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fe8c JAL
        S.R1 = 0x2fe90
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe78] = 6

EsoDoom.AotBlocks[0x2fe90] = function(S)
        -- 0x0002fe90 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fe94 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fe98 JAL
        S.pc = 0x2fa34
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe90] = 3

EsoDoom.AotBlocks[0x2fe9c] = function(S)
        -- 0x0002fe9c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fea0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fea4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fea8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002feac ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002feb0 JAL
        S.R1 = 0x2feb4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe9c] = 6

EsoDoom.AotBlocks[0x2feb4] = function(S)
        -- 0x0002feb4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002feb8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002febc JAL
        S.pc = 0x2fa0c
        return
end
EsoDoom.AotBlockInsnCounts[0x2feb4] = 3

EsoDoom.AotBlocks[0x2fec0] = function(S)
        -- 0x0002fec0 ADDI
        S.R18 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x0002fec4 JAL
        S.pc = 0x2f38c
        return
end
EsoDoom.AotBlockInsnCounts[0x2fec0] = 2

EsoDoom.AotBlocks[0x2fec8] = function(S)
        -- 0x0002fec8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fecc LUI
        S.R10 = 0x6a000
        -- 0x0002fed0 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002fed4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fed8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fedc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fee0 JAL
        S.R1 = 0x2fee4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fec8] = 7

EsoDoom.AotBlocks[0x2fee4] = function(S)
        -- 0x0002fee4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fee8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002feec JAL
        S.pc = 0x2f4d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2fee4] = 3

EsoDoom.AotBlocks[0x2fef0] = function(S)
        -- 0x0002fef0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fef4 LUI
        S.R10 = 0x6a000
        -- 0x0002fef8 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002fefc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ff00 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002ff04 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ff08 JAL
        S.R1 = 0x2ff0c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fef0] = 7

EsoDoom.AotBlocks[0x2ff00] = function(S)
        -- 0x0002ff00 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002ff04 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ff08 JAL
        S.R1 = 0x2ff0c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff00] = 3

EsoDoom.AotBlocks[0x2ff0c] = function(S)
        -- 0x0002ff0c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ff10 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ff14 JAL
        S.pc = 0x2f4a8
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff0c] = 3

EsoDoom.AotBlocks[0x2ff18] = function(S)
        -- 0x0002ff18 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ff1c LUI
        S.R10 = 0x6a000
        -- 0x0002ff20 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002ff24 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ff28 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002ff2c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ff30 JAL
        S.R1 = 0x2ff34
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff18] = 7

EsoDoom.AotBlocks[0x2ff34] = function(S)
        -- 0x0002ff34 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ff38 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ff3c JAL
        S.pc = 0x2f484
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff34] = 3

EsoDoom.AotBlocks[0x2ff40] = function(S)
        -- 0x0002ff40 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ff44 LUI
        S.R10 = 0x6a000
        -- 0x0002ff48 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002ff4c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ff50 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002ff54 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ff58 JAL
        S.R1 = 0x2ff5c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff40] = 7

EsoDoom.AotBlocks[0x2ff5c] = function(S)
        -- 0x0002ff5c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ff60 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ff64 JAL
        S.pc = 0x2f460
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff5c] = 3

EsoDoom.AotBlocks[0x2ff68] = function(S)
        -- 0x0002ff68 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ff6c LUI
        S.R10 = 0x6a000
        -- 0x0002ff70 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002ff74 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ff78 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002ff7c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ff80 JAL
        S.R1 = 0x2ff84
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff68] = 7

EsoDoom.AotBlocks[0x2ff84] = function(S)
        -- 0x0002ff84 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ff88 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ff8c JAL
        S.pc = 0x2f430
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff84] = 3

EsoDoom.AotBlocks[0x2ff90] = function(S)
        -- 0x0002ff90 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ff94 LUI
        S.R10 = 0x6a000
        -- 0x0002ff98 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002ff9c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ffa0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002ffa4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ffa8 JAL
        S.R1 = 0x2ffac
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff90] = 7

EsoDoom.AotBlocks[0x2ffac] = function(S)
        -- 0x0002ffac ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ffb0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ffb4 JAL
        S.pc = 0x2f40c
        return
end
EsoDoom.AotBlockInsnCounts[0x2ffac] = 3

EsoDoom.AotBlocks[0x2ffb8] = function(S)
        -- 0x0002ffb8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ffbc LUI
        S.R10 = 0x6a000
        -- 0x0002ffc0 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002ffc4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ffc8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002ffcc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ffd0 JAL
        S.R1 = 0x2ffd4
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ffb8] = 7

EsoDoom.AotBlocks[0x2ffd4] = function(S)
        -- 0x0002ffd4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ffd8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ffdc JAL
        S.pc = 0x2f3e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ffd4] = 3

EsoDoom.AotBlocks[0x2ffe0] = function(S)
        -- 0x0002ffe0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ffe4 LUI
        S.R10 = 0x6a000
        -- 0x0002ffe8 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0002ffec LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fff0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fff4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fff8 JAL
        S.R1 = 0x2fffc
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ffe0] = 7

EsoDoom.AotBlocks[0x2fffc] = function(S)
        -- 0x0002fffc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030000 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00030004 JAL
        S.pc = 0x2f3bc
        return
end
EsoDoom.AotBlockInsnCounts[0x2fffc] = 3

EsoDoom.AotBlocks[0x30000] = function(S)
        -- 0x00030000 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00030004 JAL
        S.pc = 0x2f3bc
        return
end
EsoDoom.AotBlockInsnCounts[0x30000] = 2

EsoDoom.AotBlocks[0x30004] = function(S)
        -- 0x00030004 JAL
        S.pc = 0x2f3bc
        return
end
EsoDoom.AotBlockInsnCounts[0x30004] = 1

EsoDoom.AotBlocks[0x30008] = function(S)
        -- 0x00030008 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003000c LUI
        S.R10 = 0x6a000
        -- 0x00030010 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x00030014 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030018 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0003001c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030020 JAL
        S.R1 = 0x30024
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30008] = 7

EsoDoom.AotBlocks[0x3000c] = function(S)
        -- 0x0003000c LUI
        S.R10 = 0x6a000
        -- 0x00030010 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x00030014 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030018 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0003001c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030020 JAL
        S.R1 = 0x30024
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x3000c] = 6

EsoDoom.AotBlocks[0x30010] = function(S)
        -- 0x00030010 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x00030014 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030018 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0003001c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030020 JAL
        S.R1 = 0x30024
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30010] = 5

EsoDoom.AotBlocks[0x3001c] = function(S)
        -- 0x0003001c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030020 JAL
        S.R1 = 0x30024
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x3001c] = 2

EsoDoom.AotBlocks[0x30020] = function(S)
        -- 0x00030020 JAL
        S.R1 = 0x30024
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30020] = 1

EsoDoom.AotBlocks[0x30024] = function(S)
        -- 0x00030024 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030028 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0003002c JAL
        S.pc = 0x2f33c
        return
end
EsoDoom.AotBlockInsnCounts[0x30024] = 3

EsoDoom.AotBlocks[0x3002c] = function(S)
        -- 0x0003002c JAL
        S.pc = 0x2f33c
        return
end
EsoDoom.AotBlockInsnCounts[0x3002c] = 1

EsoDoom.AotBlocks[0x30030] = function(S)
        -- 0x00030030 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030034 LUI
        S.R10 = 0x6a000
        -- 0x00030038 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x0003003c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030040 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00030044 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00030048 JAL
        S.R1 = 0x3004c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30030] = 7

EsoDoom.AotBlocks[0x3004c] = function(S)
        -- 0x0003004c SW
        S.mem[(S.R3 + (-276))] = S.R21
        -- 0x00030050 JAL
        S.pc = 0x2f364
        return
end
EsoDoom.AotBlockInsnCounts[0x3004c] = 2

EsoDoom.AotBlocks[0x30054] = function(S)
        -- 0x00030054 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030058 LUI
        S.R10 = 0x6a000
        -- 0x0003005c ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x00030060 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030064 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00030068 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003006c JAL
        S.R1 = 0x30070
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30054] = 7

EsoDoom.AotBlocks[0x30058] = function(S)
        -- 0x00030058 LUI
        S.R10 = 0x6a000
        -- 0x0003005c ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x00030060 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030064 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00030068 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003006c JAL
        S.R1 = 0x30070
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30058] = 6

EsoDoom.AotBlocks[0x30070] = function(S)
        -- 0x00030070 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030074 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00030078 JAL
        S.pc = 0x2f38c
        return
end
EsoDoom.AotBlockInsnCounts[0x30070] = 3

EsoDoom.AotBlocks[0x3007c] = function(S)
        -- 0x0003007c ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x00030080 SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x00030084 LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00030088 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0003008c SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x00030090 SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x00030094 SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x00030098 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0003009c SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x000300a0 SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x000300a4 SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x000300a8 SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x000300ac SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x000300b0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x30338 else S.pc = 0x300b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3007c] = 14

EsoDoom.AotBlocks[0x30080] = function(S)
        -- 0x00030080 SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x00030084 LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00030088 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0003008c SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x00030090 SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x00030094 SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x00030098 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0003009c SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x000300a0 SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x000300a4 SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x000300a8 SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x000300ac SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x000300b0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x30338 else S.pc = 0x300b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x30080] = 13

EsoDoom.AotBlocks[0x300a8] = function(S)
        -- 0x000300a8 SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x000300ac SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x000300b0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x30338 else S.pc = 0x300b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x300a8] = 3

EsoDoom.AotBlocks[0x300b4] = function(S)
        -- 0x000300b4 LW
        S.R19 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000300b8 LUI
        S.R22 = 0x69000
        -- 0x000300bc ADDI
        S.R22 = BitAnd((S.R22 + (2012)), 0xFFFFFFFF)
        -- 0x000300c0 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000300c4 ADDI
        S.R9 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x000300c8 ADDI
        S.R24 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000300cc LH
        do local a = S.R19 + (2); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R20 = h end
        -- 0x000300d0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000300d4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000300d8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000300dc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000300e0 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x000300e4 JAL
        S.R1 = 0x300e8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x300b4] = 13

EsoDoom.AotBlocks[0x300c0] = function(S)
        -- 0x000300c0 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000300c4 ADDI
        S.R9 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x000300c8 ADDI
        S.R24 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000300cc LH
        do local a = S.R19 + (2); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R20 = h end
        -- 0x000300d0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000300d4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000300d8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000300dc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000300e0 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x000300e4 JAL
        S.R1 = 0x300e8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x300c0] = 10

EsoDoom.AotBlocks[0x300cc] = function(S)
        -- 0x000300cc LH
        do local a = S.R19 + (2); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R20 = h end
        -- 0x000300d0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000300d4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000300d8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000300dc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000300e0 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x000300e4 JAL
        S.R1 = 0x300e8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x300cc] = 7

EsoDoom.AotBlocks[0x300e8] = function(S)
        -- 0x000300e8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000300ec OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000300f0 BEQ
        if S.R10 == S.R0 then S.pc = 0x308e8 else S.pc = 0x300f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x300e8] = 3

EsoDoom.AotBlocks[0x300f4] = function(S)
        -- 0x000300f4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000300f8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000300fc SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 8), 0xFFFFFFFF)
        -- 0x00030100 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030104 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030108 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x0003010c JAL
        S.R1 = 0x30110
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x300f4] = 7

EsoDoom.AotBlocks[0x30110] = function(S)
        -- 0x00030110 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030114 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030118 BEQ
        if S.R10 == S.R0 then S.pc = 0x30928 else S.pc = 0x3011c end
        return
end
EsoDoom.AotBlockInsnCounts[0x30110] = 3

EsoDoom.AotBlocks[0x3011c] = function(S)
        -- 0x0003011c LH
        do local a = S.R19 + (6); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R20 = h end
        -- 0x00030120 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030124 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030128 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003012c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030130 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x00030134 JAL
        S.R1 = 0x30138
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x3011c] = 7

EsoDoom.AotBlocks[0x30138] = function(S)
        -- 0x00030138 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003013c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030140 BEQ
        if S.R10 == S.R0 then S.pc = 0x30908 else S.pc = 0x30144 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30138] = 3

EsoDoom.AotBlocks[0x30144] = function(S)
        -- 0x00030144 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030148 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003014c SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 8), 0xFFFFFFFF)
        -- 0x00030150 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030154 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030158 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x0003015c JAL
        S.R1 = 0x30160
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30144] = 7

EsoDoom.AotBlocks[0x30160] = function(S)
        -- 0x00030160 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030164 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030168 BEQ
        if S.R10 == S.R0 then S.pc = 0x309a8 else S.pc = 0x3016c end
        return
end
EsoDoom.AotBlockInsnCounts[0x30160] = 3

EsoDoom.AotBlocks[0x30164] = function(S)
        -- 0x00030164 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030168 BEQ
        if S.R10 == S.R0 then S.pc = 0x309a8 else S.pc = 0x3016c end
        return
end
EsoDoom.AotBlockInsnCounts[0x30164] = 2

EsoDoom.AotBlocks[0x3016c] = function(S)
        -- 0x0003016c LH
        do local a = S.R19 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R20 = h end
        -- 0x00030170 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030174 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030178 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003017c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030180 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x00030184 JAL
        S.R1 = 0x30188
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x3016c] = 7

EsoDoom.AotBlocks[0x30180] = function(S)
        -- 0x00030180 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x00030184 JAL
        S.R1 = 0x30188
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30180] = 2

EsoDoom.AotBlocks[0x30184] = function(S)
        -- 0x00030184 JAL
        S.R1 = 0x30188
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30184] = 1

EsoDoom.AotBlocks[0x30188] = function(S)
        -- 0x00030188 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003018c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030190 BEQ
        if S.R10 == S.R0 then S.pc = 0x30988 else S.pc = 0x30194 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30188] = 3

EsoDoom.AotBlocks[0x3018c] = function(S)
        -- 0x0003018c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030190 BEQ
        if S.R10 == S.R0 then S.pc = 0x30988 else S.pc = 0x30194 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3018c] = 2

EsoDoom.AotBlocks[0x30194] = function(S)
        -- 0x00030194 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030198 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003019c SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 8), 0xFFFFFFFF)
        -- 0x000301a0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000301a4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000301a8 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x000301ac JAL
        S.R1 = 0x301b0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30194] = 7

EsoDoom.AotBlocks[0x301b0] = function(S)
        -- 0x000301b0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000301b4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000301b8 BEQ
        if S.R10 == S.R0 then S.pc = 0x30968 else S.pc = 0x301bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x301b0] = 3

EsoDoom.AotBlocks[0x301bc] = function(S)
        -- 0x000301bc LH
        do local a = S.R19 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R20 = h end
        -- 0x000301c0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000301c4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000301c8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000301cc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000301d0 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x000301d4 JAL
        S.R1 = 0x301d8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x301bc] = 7

EsoDoom.AotBlocks[0x301d4] = function(S)
        -- 0x000301d4 JAL
        S.R1 = 0x301d8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x301d4] = 1

EsoDoom.AotBlocks[0x301d8] = function(S)
        -- 0x000301d8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000301dc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000301e0 BEQ
        if S.R10 == S.R0 then S.pc = 0x30948 else S.pc = 0x301e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x301d8] = 3

EsoDoom.AotBlocks[0x301e4] = function(S)
        -- 0x000301e4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000301e8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000301ec SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 8), 0xFFFFFFFF)
        -- 0x000301f0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000301f4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000301f8 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x000301fc JAL
        S.R1 = 0x30200
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x301e4] = 7

EsoDoom.AotBlocks[0x301ec] = function(S)
        -- 0x000301ec SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 8), 0xFFFFFFFF)
        -- 0x000301f0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000301f4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000301f8 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x000301fc JAL
        S.R1 = 0x30200
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x301ec] = 5

EsoDoom.AotBlocks[0x30200] = function(S)
        -- 0x00030200 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030204 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030208 BEQ
        if S.R10 == S.R0 then S.pc = 0x30808 else S.pc = 0x3020c end
        return
end
EsoDoom.AotBlockInsnCounts[0x30200] = 3

EsoDoom.AotBlocks[0x3020c] = function(S)
        -- 0x0003020c LH
        do local a = S.R19 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R20 = h end
        -- 0x00030210 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030214 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030218 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003021c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030220 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x00030224 JAL
        S.R1 = 0x30228
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x3020c] = 7

EsoDoom.AotBlocks[0x30210] = function(S)
        -- 0x00030210 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030214 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030218 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003021c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030220 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x00030224 JAL
        S.R1 = 0x30228
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30210] = 6

EsoDoom.AotBlocks[0x30228] = function(S)
        -- 0x00030228 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003022c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030230 BEQ
        if S.R10 == S.R0 then S.pc = 0x307e8 else S.pc = 0x30234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30228] = 3

EsoDoom.AotBlocks[0x30234] = function(S)
        -- 0x00030234 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030238 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003023c SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 8), 0xFFFFFFFF)
        -- 0x00030240 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030244 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030248 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x0003024c JAL
        S.R1 = 0x30250
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30234] = 7

EsoDoom.AotBlocks[0x30250] = function(S)
        -- 0x00030250 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030254 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030258 BEQ
        if S.R10 == S.R0 then S.pc = 0x307c8 else S.pc = 0x3025c end
        return
end
EsoDoom.AotBlockInsnCounts[0x30250] = 3

EsoDoom.AotBlocks[0x3025c] = function(S)
        -- 0x0003025c LH
        do local a = S.R19 + (14); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R20 = h end
        -- 0x00030260 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030264 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030268 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003026c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030270 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x00030274 JAL
        S.R1 = 0x30278
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x3025c] = 7

EsoDoom.AotBlocks[0x30278] = function(S)
        -- 0x00030278 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003027c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030280 BEQ
        if S.R10 == S.R0 then S.pc = 0x307a8 else S.pc = 0x30284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30278] = 3

EsoDoom.AotBlocks[0x30284] = function(S)
        -- 0x00030284 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030288 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003028c SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 8), 0xFFFFFFFF)
        -- 0x00030290 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030294 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030298 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x0003029c JAL
        S.R1 = 0x302a0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30284] = 7

EsoDoom.AotBlocks[0x302a0] = function(S)
        -- 0x000302a0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000302a4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000302a8 BEQ
        if S.R10 == S.R0 then S.pc = 0x30788 else S.pc = 0x302ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x302a0] = 3

EsoDoom.AotBlocks[0x302ac] = function(S)
        -- 0x000302ac LH
        do local a = S.R19 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R20 = h end
        -- 0x000302b0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000302b4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000302b8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000302bc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000302c0 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x000302c4 JAL
        S.R1 = 0x302c8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x302ac] = 7

EsoDoom.AotBlocks[0x302c8] = function(S)
        -- 0x000302c8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000302cc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000302d0 BEQ
        if S.R10 == S.R0 then S.pc = 0x30768 else S.pc = 0x302d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x302c8] = 3

EsoDoom.AotBlocks[0x302d4] = function(S)
        -- 0x000302d4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000302d8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000302dc SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 8), 0xFFFFFFFF)
        -- 0x000302e0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000302e4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000302e8 SB
        do local a = S.R2 + (31)
          local v = S.R20; local m = a % 4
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
        -- 0x000302ec JAL
        S.R1 = 0x302f0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x302d4] = 7

EsoDoom.AotBlocks[0x302f0] = function(S)
        -- 0x000302f0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000302f4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000302f8 BEQ
        if S.R10 == S.R0 then S.pc = 0x30310 else S.pc = 0x302fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x302f0] = 3

EsoDoom.AotBlocks[0x302fc] = function(S)
        -- 0x000302fc LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00030300 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00030304 BGE
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x30338 else S.pc = 0x30308 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x302fc] = 3

EsoDoom.AotBlocks[0x30308] = function(S)
        -- 0x00030308 ADDI
        S.R19 = BitAnd((S.R19 + (88)), 0xFFFFFFFF)
        -- 0x0003030c JAL
        S.pc = 0x300cc
        return
end
EsoDoom.AotBlockInsnCounts[0x30308] = 2

EsoDoom.AotBlocks[0x30310] = function(S)
        -- 0x00030310 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030314 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030318 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003031c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030320 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00030324 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00030328 JAL
        S.R1 = 0x3032c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30310] = 7

EsoDoom.AotBlocks[0x3032c] = function(S)
        -- 0x0003032c LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00030330 SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x00030334 BLT
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x30308 else S.pc = 0x30338 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3032c] = 3

EsoDoom.AotBlocks[0x30338] = function(S)
        -- 0x00030338 LW
        S.R15 = S.mem[(S.R3 + (-212))] or 0
        -- 0x0003033c BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x309d0 else S.pc = 0x30340 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x30338] = 2

EsoDoom.AotBlocks[0x30340] = function(S)
        -- 0x00030340 LW
        S.R21 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00030344 LUI
        S.R15 = 0x69000
        -- 0x00030348 ADDI
        S.R15 = BitAnd((S.R15 + (2012)), 0xFFFFFFFF)
        -- 0x0003034c SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x00030350 SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x00030354 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00030358 ADDI
        S.R21 = BitAnd((S.R21 + (26)), 0xFFFFFFFF)
        -- 0x0003035c ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00030360 ADDI
        S.R9 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x00030364 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030368 JAL
        S.pc = 0x304ec
        return
end
EsoDoom.AotBlockInsnCounts[0x30340] = 11

EsoDoom.AotBlocks[0x3036c] = function(S)
        -- 0x0003036c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030370 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030374 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 8), 0xFFFFFFFF)
        -- 0x00030378 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003037c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030380 SB
        do local a = S.R2 + (31)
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
        -- 0x00030384 JAL
        S.R1 = 0x30388
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x3036c] = 7

EsoDoom.AotBlocks[0x30370] = function(S)
        -- 0x00030370 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030374 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 8), 0xFFFFFFFF)
        -- 0x00030378 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003037c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030380 SB
        do local a = S.R2 + (31)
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
        -- 0x00030384 JAL
        S.R1 = 0x30388
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30370] = 6

EsoDoom.AotBlocks[0x30388] = function(S)
        -- 0x00030388 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003038c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030390 BEQ
        if S.R10 == S.R0 then S.pc = 0x30728 else S.pc = 0x30394 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30388] = 3

EsoDoom.AotBlocks[0x30394] = function(S)
        -- 0x00030394 LH
        do local a = S.R19 + (6); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R27 = h end
        -- 0x00030398 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003039c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000303a0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000303a4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000303a8 SB
        do local a = S.R2 + (31)
          local v = S.R27; local m = a % 4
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
        -- 0x000303ac JAL
        S.R1 = 0x303b0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30394] = 7

EsoDoom.AotBlocks[0x303b0] = function(S)
        -- 0x000303b0 LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000303b4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x000303b8 BEQ
        if S.R10 == S.R0 then S.pc = 0x30748 else S.pc = 0x303bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x303b0] = 3

EsoDoom.AotBlocks[0x303bc] = function(S)
        -- 0x000303bc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000303c0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000303c4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 8), 0xFFFFFFFF)
        -- 0x000303c8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000303cc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000303d0 SB
        do local a = S.R2 + (31)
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
        -- 0x000303d4 JAL
        S.R1 = 0x303d8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x303bc] = 7

EsoDoom.AotBlocks[0x303d8] = function(S)
        -- 0x000303d8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000303dc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000303e0 BEQ
        if S.R10 == S.R0 then S.pc = 0x30708 else S.pc = 0x303e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x303d8] = 3

EsoDoom.AotBlocks[0x303e4] = function(S)
        -- 0x000303e4 LH
        do local a = S.R19 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R27 = h end
        -- 0x000303e8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000303ec ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000303f0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000303f4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000303f8 SB
        do local a = S.R2 + (31)
          local v = S.R27; local m = a % 4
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
        -- 0x000303fc JAL
        S.R1 = 0x30400
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x303e4] = 7

EsoDoom.AotBlocks[0x303f0] = function(S)
        -- 0x000303f0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000303f4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000303f8 SB
        do local a = S.R2 + (31)
          local v = S.R27; local m = a % 4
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
        -- 0x000303fc JAL
        S.R1 = 0x30400
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x303f0] = 4

EsoDoom.AotBlocks[0x30400] = function(S)
        -- 0x00030400 LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030404 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00030408 BEQ
        if S.R10 == S.R0 then S.pc = 0x306e8 else S.pc = 0x3040c end
        return
end
EsoDoom.AotBlockInsnCounts[0x30400] = 3

EsoDoom.AotBlocks[0x3040c] = function(S)
        -- 0x0003040c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030410 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030414 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 8), 0xFFFFFFFF)
        -- 0x00030418 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003041c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030420 SB
        do local a = S.R2 + (31)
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
        -- 0x00030424 JAL
        S.R1 = 0x30428
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x3040c] = 7

EsoDoom.AotBlocks[0x30428] = function(S)
        -- 0x00030428 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003042c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030430 BEQ
        if S.R10 == S.R0 then S.pc = 0x306c8 else S.pc = 0x30434 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30428] = 3

EsoDoom.AotBlocks[0x30434] = function(S)
        -- 0x00030434 LH
        do local a = S.R19 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R27 = h end
        -- 0x00030438 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003043c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030440 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030444 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030448 SB
        do local a = S.R2 + (31)
          local v = S.R27; local m = a % 4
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
        -- 0x0003044c JAL
        S.R1 = 0x30450
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30434] = 7

EsoDoom.AotBlocks[0x30450] = function(S)
        -- 0x00030450 LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030454 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00030458 BEQ
        if S.R10 == S.R0 then S.pc = 0x306a8 else S.pc = 0x3045c end
        return
end
EsoDoom.AotBlockInsnCounts[0x30450] = 3

EsoDoom.AotBlocks[0x3045c] = function(S)
        -- 0x0003045c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030460 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030464 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 8), 0xFFFFFFFF)
        -- 0x00030468 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003046c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030470 SB
        do local a = S.R2 + (31)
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
        -- 0x00030474 JAL
        S.R1 = 0x30478
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x3045c] = 7

EsoDoom.AotBlocks[0x30478] = function(S)
        -- 0x00030478 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003047c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030480 BEQ
        if S.R10 == S.R0 then S.pc = 0x30688 else S.pc = 0x30484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30478] = 3

EsoDoom.AotBlocks[0x30484] = function(S)
        -- 0x00030484 LH
        do local a = S.R19 + (12); local m = a % 4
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
        -- 0x00030488 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003048c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030490 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030494 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030498 SB
        do local a = S.R2 + (31)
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
        -- 0x0003049c JAL
        S.R1 = 0x304a0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30484] = 7

EsoDoom.AotBlocks[0x304a0] = function(S)
        -- 0x000304a0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000304a4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000304a8 BEQ
        if S.R10 == S.R0 then S.pc = 0x30668 else S.pc = 0x304ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x304a0] = 3

EsoDoom.AotBlocks[0x304ac] = function(S)
        -- 0x000304ac LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000304b0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000304b4 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x000304b8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000304bc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000304c0 SB
        do local a = S.R2 + (31)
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
        -- 0x000304c4 JAL
        S.R1 = 0x304c8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x304ac] = 7

EsoDoom.AotBlocks[0x304c8] = function(S)
        -- 0x000304c8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000304cc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000304d0 BEQ
        if S.R10 == S.R0 then S.pc = 0x30648 else S.pc = 0x304d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x304c8] = 3

EsoDoom.AotBlocks[0x304d4] = function(S)
        -- 0x000304d4 ADDI
        S.R20 = BitAnd((S.R20 + (2)), 0xFFFFFFFF)
        -- 0x000304d8 BNE
        if S.R21 ~= S.R20 then S.pc = 0x305e4 else S.pc = 0x304dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x304d4] = 2

EsoDoom.AotBlocks[0x304dc] = function(S)
        -- 0x000304dc LW
        S.R15 = S.mem[(S.R3 + (-212))] or 0
        -- 0x000304e0 ADDI
        S.R24 = BitAnd((S.R24 + (1)), 0xFFFFFFFF)
        -- 0x000304e4 ADDI
        S.R21 = BitAnd((S.R21 + (64)), 0xFFFFFFFF)
        -- 0x000304e8 BGE
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x309c8 else S.pc = 0x304ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x304dc] = 4

EsoDoom.AotBlocks[0x304ec] = function(S)
        -- 0x000304ec LH
        do local a = S.R21 + (-10); local m = a % 4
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
        -- 0x000304f0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000304f4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000304f8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000304fc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030500 SB
        do local a = S.R2 + (31)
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
        -- 0x00030504 JAL
        S.R1 = 0x30508
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x304ec] = 7

EsoDoom.AotBlocks[0x30508] = function(S)
        -- 0x00030508 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003050c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030510 BEQ
        if S.R10 == S.R0 then S.pc = 0x308c8 else S.pc = 0x30514 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30508] = 3

EsoDoom.AotBlocks[0x30514] = function(S)
        -- 0x00030514 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030518 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003051c SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x00030520 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030524 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030528 SB
        do local a = S.R2 + (31)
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
        -- 0x0003052c JAL
        S.R1 = 0x30530
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30514] = 7

EsoDoom.AotBlocks[0x30530] = function(S)
        -- 0x00030530 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030534 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030538 BEQ
        if S.R10 == S.R0 then S.pc = 0x308a8 else S.pc = 0x3053c end
        return
end
EsoDoom.AotBlockInsnCounts[0x30530] = 3

EsoDoom.AotBlocks[0x3053c] = function(S)
        -- 0x0003053c LH
        do local a = S.R21 + (-8); local m = a % 4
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
        -- 0x00030540 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030544 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030548 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003054c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030550 SB
        do local a = S.R2 + (31)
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
        -- 0x00030554 JAL
        S.R1 = 0x30558
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x3053c] = 7

EsoDoom.AotBlocks[0x30558] = function(S)
        -- 0x00030558 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003055c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030560 BEQ
        if S.R10 == S.R0 then S.pc = 0x30888 else S.pc = 0x30564 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30558] = 3

EsoDoom.AotBlocks[0x30564] = function(S)
        -- 0x00030564 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030568 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003056c SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x00030570 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030574 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030578 SB
        do local a = S.R2 + (31)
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
        -- 0x0003057c JAL
        S.R1 = 0x30580
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30564] = 7

EsoDoom.AotBlocks[0x30580] = function(S)
        -- 0x00030580 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030584 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030588 BEQ
        if S.R10 == S.R0 then S.pc = 0x30868 else S.pc = 0x3058c end
        return
end
EsoDoom.AotBlockInsnCounts[0x30580] = 3

EsoDoom.AotBlocks[0x3058c] = function(S)
        -- 0x0003058c LH
        do local a = S.R21 + (-6); local m = a % 4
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
        -- 0x00030590 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030594 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030598 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003059c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000305a0 SB
        do local a = S.R2 + (31)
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
        -- 0x000305a4 JAL
        S.R1 = 0x305a8
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x3058c] = 7

EsoDoom.AotBlocks[0x305a8] = function(S)
        -- 0x000305a8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000305ac OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000305b0 BEQ
        if S.R10 == S.R0 then S.pc = 0x30848 else S.pc = 0x305b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x305a8] = 3

EsoDoom.AotBlocks[0x305b4] = function(S)
        -- 0x000305b4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000305b8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000305bc SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x000305c0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000305c4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000305c8 SB
        do local a = S.R2 + (31)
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
        -- 0x000305cc JAL
        S.R1 = 0x305d0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x305b4] = 7

EsoDoom.AotBlocks[0x305d0] = function(S)
        -- 0x000305d0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000305d4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000305d8 BEQ
        if S.R10 == S.R0 then S.pc = 0x30828 else S.pc = 0x305dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x305d0] = 3

EsoDoom.AotBlocks[0x305dc] = function(S)
        -- 0x000305dc ADDI
        S.R20 = BitAnd((S.R21 + (-4)), 0xFFFFFFFF)
        -- 0x000305e0 ADDI
        S.R25 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000305e4 LH
        do local a = S.R20 + (0); local m = a % 4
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
        -- 0x000305e8 BEQ
        if S.R14 == S.R25 then S.pc = 0x304d4 else S.pc = 0x305ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x305dc] = 4

EsoDoom.AotBlocks[0x305e4] = function(S)
        -- 0x000305e4 LH
        do local a = S.R20 + (0); local m = a % 4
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
        -- 0x000305e8 BEQ
        if S.R14 == S.R25 then S.pc = 0x304d4 else S.pc = 0x305ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x305e4] = 2

EsoDoom.AotBlocks[0x305ec] = function(S)
        -- 0x000305ec SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000305f0 LW
        S.R19 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000305f4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000305f8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000305fc ADD
        S.R19 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00030600 LH
        do local a = S.R19 + (2); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R27 = h end
        -- 0x00030604 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030608 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003060c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030610 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030614 SB
        do local a = S.R2 + (31)
          local v = S.R27; local m = a % 4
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
        -- 0x00030618 JAL
        S.R1 = 0x3061c
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x305ec] = 12

EsoDoom.AotBlocks[0x3061c] = function(S)
        -- 0x0003061c LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030620 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00030624 BNE
        if S.R10 ~= S.R0 then S.pc = 0x3036c else S.pc = 0x30628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3061c] = 3

EsoDoom.AotBlocks[0x30628] = function(S)
        -- 0x00030628 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003062c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00030630 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030634 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x00030638 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003063c JAL
        S.R1 = 0x30640
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30628] = 6

EsoDoom.AotBlocks[0x30640] = function(S)
        -- 0x00030640 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030644 JAL
        S.pc = 0x3036c
        return
end
EsoDoom.AotBlockInsnCounts[0x30640] = 2

EsoDoom.AotBlocks[0x30648] = function(S)
        -- 0x00030648 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003064c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00030650 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030654 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030658 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003065c JAL
        S.R1 = 0x30660
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30648] = 6

EsoDoom.AotBlocks[0x30660] = function(S)
        -- 0x00030660 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030664 JAL
        S.pc = 0x304d4
        return
end
EsoDoom.AotBlockInsnCounts[0x30660] = 2

EsoDoom.AotBlocks[0x30668] = function(S)
        -- 0x00030668 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003066c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00030670 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030674 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030678 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003067c JAL
        S.R1 = 0x30680
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30668] = 6

EsoDoom.AotBlocks[0x30680] = function(S)
        -- 0x00030680 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030684 JAL
        S.pc = 0x304ac
        return
end
EsoDoom.AotBlockInsnCounts[0x30680] = 2

EsoDoom.AotBlocks[0x30688] = function(S)
        -- 0x00030688 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003068c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00030690 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030694 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030698 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003069c JAL
        S.R1 = 0x306a0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30688] = 6

EsoDoom.AotBlocks[0x306a0] = function(S)
        -- 0x000306a0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000306a4 JAL
        S.pc = 0x30484
        return
end
EsoDoom.AotBlockInsnCounts[0x306a0] = 2

EsoDoom.AotBlocks[0x306a8] = function(S)
        -- 0x000306a8 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000306ac LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000306b0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000306b4 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x000306b8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000306bc JAL
        S.R1 = 0x306c0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x306a8] = 6

EsoDoom.AotBlocks[0x306c0] = function(S)
        -- 0x000306c0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000306c4 JAL
        S.pc = 0x3045c
        return
end
EsoDoom.AotBlockInsnCounts[0x306c0] = 2

EsoDoom.AotBlocks[0x306c8] = function(S)
        -- 0x000306c8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000306cc LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000306d0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000306d4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000306d8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000306dc JAL
        S.R1 = 0x306e0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x306c8] = 6

EsoDoom.AotBlocks[0x306e0] = function(S)
        -- 0x000306e0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000306e4 JAL
        S.pc = 0x30434
        return
end
EsoDoom.AotBlockInsnCounts[0x306e0] = 2

EsoDoom.AotBlocks[0x306e8] = function(S)
        -- 0x000306e8 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000306ec LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000306f0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000306f4 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x000306f8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000306fc JAL
        S.R1 = 0x30700
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x306e8] = 6

EsoDoom.AotBlocks[0x30700] = function(S)
        -- 0x00030700 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030704 JAL
        S.pc = 0x3040c
        return
end
EsoDoom.AotBlockInsnCounts[0x30700] = 2

EsoDoom.AotBlocks[0x30708] = function(S)
        -- 0x00030708 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003070c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00030710 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030714 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030718 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003071c JAL
        S.R1 = 0x30720
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30708] = 6

EsoDoom.AotBlocks[0x30720] = function(S)
        -- 0x00030720 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030724 JAL
        S.pc = 0x303e4
        return
end
EsoDoom.AotBlockInsnCounts[0x30720] = 2

EsoDoom.AotBlocks[0x30728] = function(S)
        -- 0x00030728 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003072c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00030730 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030734 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030738 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003073c JAL
        S.R1 = 0x30740
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30728] = 6

EsoDoom.AotBlocks[0x30740] = function(S)
        -- 0x00030740 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030744 JAL
        S.pc = 0x30394
        return
end
EsoDoom.AotBlockInsnCounts[0x30740] = 2

EsoDoom.AotBlocks[0x30748] = function(S)
        -- 0x00030748 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003074c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00030750 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030754 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x00030758 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003075c JAL
        S.R1 = 0x30760
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30748] = 6

EsoDoom.AotBlocks[0x30760] = function(S)
        -- 0x00030760 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030764 JAL
        S.pc = 0x303bc
        return
end
EsoDoom.AotBlockInsnCounts[0x30760] = 2

EsoDoom.AotBlocks[0x30768] = function(S)
        -- 0x00030768 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003076c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030770 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030774 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030778 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0003077c JAL
        S.R1 = 0x30780
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30768] = 6

EsoDoom.AotBlocks[0x30780] = function(S)
        -- 0x00030780 SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x00030784 JAL
        S.pc = 0x302d4
        return
end
EsoDoom.AotBlockInsnCounts[0x30780] = 2

EsoDoom.AotBlocks[0x30788] = function(S)
        -- 0x00030788 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003078c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030790 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030794 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030798 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0003079c JAL
        S.R1 = 0x307a0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30788] = 6

EsoDoom.AotBlocks[0x307a0] = function(S)
        -- 0x000307a0 SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x000307a4 JAL
        S.pc = 0x302ac
        return
end
EsoDoom.AotBlockInsnCounts[0x307a0] = 2

EsoDoom.AotBlocks[0x307a8] = function(S)
        -- 0x000307a8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000307ac ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000307b0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000307b4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000307b8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000307bc JAL
        S.R1 = 0x307c0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x307a8] = 6

EsoDoom.AotBlocks[0x307c0] = function(S)
        -- 0x000307c0 SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x000307c4 JAL
        S.pc = 0x30284
        return
end
EsoDoom.AotBlockInsnCounts[0x307c0] = 2

EsoDoom.AotBlocks[0x307c8] = function(S)
        -- 0x000307c8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000307cc ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000307d0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000307d4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000307d8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000307dc JAL
        S.R1 = 0x307e0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x307c8] = 6

EsoDoom.AotBlocks[0x307dc] = function(S)
        -- 0x000307dc JAL
        S.R1 = 0x307e0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x307dc] = 1

EsoDoom.AotBlocks[0x307e0] = function(S)
        -- 0x000307e0 SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x000307e4 JAL
        S.pc = 0x3025c
        return
end
EsoDoom.AotBlockInsnCounts[0x307e0] = 2

EsoDoom.AotBlocks[0x307e8] = function(S)
        -- 0x000307e8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000307ec ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000307f0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000307f4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000307f8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000307fc JAL
        S.R1 = 0x30800
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x307e8] = 6

EsoDoom.AotBlocks[0x307ec] = function(S)
        -- 0x000307ec ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000307f0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000307f4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000307f8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000307fc JAL
        S.R1 = 0x30800
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x307ec] = 5

EsoDoom.AotBlocks[0x30800] = function(S)
        -- 0x00030800 SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x00030804 JAL
        S.pc = 0x30234
        return
end
EsoDoom.AotBlockInsnCounts[0x30800] = 2

EsoDoom.AotBlocks[0x30808] = function(S)
        -- 0x00030808 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003080c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030810 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030814 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030818 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0003081c JAL
        S.R1 = 0x30820
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30808] = 6

EsoDoom.AotBlocks[0x30820] = function(S)
        -- 0x00030820 SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x00030824 JAL
        S.pc = 0x3020c
        return
end
EsoDoom.AotBlockInsnCounts[0x30820] = 2

EsoDoom.AotBlocks[0x30828] = function(S)
        -- 0x00030828 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003082c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00030830 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030834 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030838 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003083c JAL
        S.R1 = 0x30840
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30828] = 6

EsoDoom.AotBlocks[0x30840] = function(S)
        -- 0x00030840 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030844 JAL
        S.pc = 0x305dc
        return
end
EsoDoom.AotBlockInsnCounts[0x30840] = 2

EsoDoom.AotBlocks[0x30848] = function(S)
        -- 0x00030848 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003084c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00030850 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030854 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030858 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003085c JAL
        S.R1 = 0x30860
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30848] = 6

EsoDoom.AotBlocks[0x30860] = function(S)
        -- 0x00030860 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030864 JAL
        S.pc = 0x305b4
        return
end
EsoDoom.AotBlockInsnCounts[0x30860] = 2

EsoDoom.AotBlocks[0x30868] = function(S)
        -- 0x00030868 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003086c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00030870 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030874 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030878 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003087c JAL
        S.R1 = 0x30880
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30868] = 6

EsoDoom.AotBlocks[0x30880] = function(S)
        -- 0x00030880 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030884 JAL
        S.pc = 0x3058c
        return
end
EsoDoom.AotBlockInsnCounts[0x30880] = 2

EsoDoom.AotBlocks[0x30888] = function(S)
        -- 0x00030888 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003088c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00030890 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030894 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030898 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003089c JAL
        S.R1 = 0x308a0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30888] = 6

EsoDoom.AotBlocks[0x308a0] = function(S)
        -- 0x000308a0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000308a4 JAL
        S.pc = 0x30564
        return
end
EsoDoom.AotBlockInsnCounts[0x308a0] = 2

EsoDoom.AotBlocks[0x308a8] = function(S)
        -- 0x000308a8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000308ac LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000308b0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000308b4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000308b8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000308bc JAL
        S.R1 = 0x308c0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x308a8] = 6

EsoDoom.AotBlocks[0x308c0] = function(S)
        -- 0x000308c0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000308c4 JAL
        S.pc = 0x3053c
        return
end
EsoDoom.AotBlockInsnCounts[0x308c0] = 2

EsoDoom.AotBlocks[0x308c8] = function(S)
        -- 0x000308c8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000308cc LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000308d0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000308d4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000308d8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000308dc JAL
        S.R1 = 0x308e0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x308c8] = 6

EsoDoom.AotBlocks[0x308e0] = function(S)
        -- 0x000308e0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000308e4 JAL
        S.pc = 0x30514
        return
end
EsoDoom.AotBlockInsnCounts[0x308e0] = 2

EsoDoom.AotBlocks[0x308e8] = function(S)
        -- 0x000308e8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000308ec ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000308f0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000308f4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000308f8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000308fc JAL
        S.R1 = 0x30900
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x308e8] = 6

EsoDoom.AotBlocks[0x30900] = function(S)
        -- 0x00030900 SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x00030904 JAL
        S.pc = 0x300f4
        return
end
EsoDoom.AotBlockInsnCounts[0x30900] = 2

EsoDoom.AotBlocks[0x30908] = function(S)
        -- 0x00030908 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003090c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030910 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030914 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030918 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0003091c JAL
        S.R1 = 0x30920
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30908] = 6

EsoDoom.AotBlocks[0x30920] = function(S)
        -- 0x00030920 SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x00030924 JAL
        S.pc = 0x30144
        return
end
EsoDoom.AotBlockInsnCounts[0x30920] = 2

EsoDoom.AotBlocks[0x30928] = function(S)
        -- 0x00030928 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003092c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030930 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030934 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030938 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0003093c JAL
        S.R1 = 0x30940
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30928] = 6

EsoDoom.AotBlocks[0x30940] = function(S)
        -- 0x00030940 SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x00030944 JAL
        S.pc = 0x3011c
        return
end
EsoDoom.AotBlockInsnCounts[0x30940] = 2

EsoDoom.AotBlocks[0x30948] = function(S)
        -- 0x00030948 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003094c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030950 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030954 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030958 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0003095c JAL
        S.R1 = 0x30960
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30948] = 6

EsoDoom.AotBlocks[0x30960] = function(S)
        -- 0x00030960 SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x00030964 JAL
        S.pc = 0x301e4
        return
end
EsoDoom.AotBlockInsnCounts[0x30960] = 2

EsoDoom.AotBlocks[0x30968] = function(S)
        -- 0x00030968 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003096c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030970 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030974 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030978 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0003097c JAL
        S.R1 = 0x30980
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30968] = 6

EsoDoom.AotBlocks[0x30980] = function(S)
        -- 0x00030980 SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x00030984 JAL
        S.pc = 0x301bc
        return
end
EsoDoom.AotBlockInsnCounts[0x30980] = 2

EsoDoom.AotBlocks[0x30988] = function(S)
        -- 0x00030988 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003098c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030990 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030994 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030998 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0003099c JAL
        S.R1 = 0x309a0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x30988] = 6

EsoDoom.AotBlocks[0x309a0] = function(S)
        -- 0x000309a0 SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x000309a4 JAL
        S.pc = 0x30194
        return
end
EsoDoom.AotBlockInsnCounts[0x309a0] = 2

EsoDoom.AotBlocks[0x309a8] = function(S)
        -- 0x000309a8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000309ac ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000309b0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000309b4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000309b8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000309bc JAL
        S.R1 = 0x309c0
        S.pc = 0x52fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x309a8] = 6

EsoDoom.AotBlocks[0x309c0] = function(S)
        -- 0x000309c0 SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x000309c4 JAL
        S.pc = 0x3016c
        return
end
EsoDoom.AotBlockInsnCounts[0x309c0] = 2

EsoDoom.AotBlocks[0x309c8] = function(S)
        -- 0x000309c8 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x000309cc LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x000309d0 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x000309d4 LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x000309d8 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x000309dc LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x000309e0 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x000309e4 LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x000309e8 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x000309ec LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x000309f0 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x000309f4 LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x000309f8 LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x000309fc ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00030a00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x309c8] = 15

EsoDoom.AotBlocks[0x309d0] = function(S)
        -- 0x000309d0 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x000309d4 LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x000309d8 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x000309dc LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x000309e0 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x000309e4 LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x000309e8 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x000309ec LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x000309f0 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x000309f4 LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x000309f8 LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x000309fc ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00030a00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x309d0] = 13

EsoDoom.AotBlocks[0x30a04] = function(S)
        -- 0x00030a04 ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x00030a08 SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x00030a0c LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00030a10 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x00030a14 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x00030a18 SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x00030a1c SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x00030a20 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x00030a24 SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x00030a28 SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x00030a2c SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x00030a30 SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x00030a34 SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x00030a38 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x30d04 else S.pc = 0x30a3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x30a04] = 14

EsoDoom.AotBlocks[0x30a3c] = function(S)
        -- 0x00030a3c LW
        S.R19 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00030a40 LUI
        S.R21 = 0x6a000
        -- 0x00030a44 ADDI
        S.R21 = BitAnd((S.R21 + (-2036)), 0xFFFFFFFF)
        -- 0x00030a48 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00030a4c ADDI
        S.R9 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x00030a50 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030a54 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030a58 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030a5c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030a60 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030a64 JAL
        S.R1 = 0x30a68
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x30a3c] = 11

EsoDoom.AotBlocks[0x30a54] = function(S)
        -- 0x00030a54 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030a58 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030a5c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030a60 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030a64 JAL
        S.R1 = 0x30a68
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x30a54] = 5

EsoDoom.AotBlocks[0x30a68] = function(S)
        -- 0x00030a68 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030a6c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030a70 BEQ
        if S.R10 == S.R0 then S.pc = 0x312dc else S.pc = 0x30a74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30a68] = 3

EsoDoom.AotBlocks[0x30a74] = function(S)
        -- 0x00030a74 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030a78 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030a7c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030a80 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030a84 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030a88 JAL
        S.R1 = 0x30a8c
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x30a74] = 6

EsoDoom.AotBlocks[0x30a8c] = function(S)
        -- 0x00030a8c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030a90 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030a94 BEQ
        if S.R10 == S.R0 then S.pc = 0x3131c else S.pc = 0x30a98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30a8c] = 3

EsoDoom.AotBlocks[0x30a98] = function(S)
        -- 0x00030a98 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030a9c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030aa0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030aa4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030aa8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R25), 0xFFFFFFFF)
        -- 0x00030aac SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00030ab0 SW
        S.mem[(S.R19 + (0))] = S.R15
        -- 0x00030ab4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030ab8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030abc JAL
        S.R1 = 0x30ac0
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x30a98] = 10

EsoDoom.AotBlocks[0x30ac0] = function(S)
        -- 0x00030ac0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030ac4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030ac8 BEQ
        if S.R10 == S.R0 then S.pc = 0x312fc else S.pc = 0x30acc end
        return
end
EsoDoom.AotBlockInsnCounts[0x30ac0] = 3

EsoDoom.AotBlocks[0x30acc] = function(S)
        -- 0x00030acc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030ad0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030ad4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030ad8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030adc LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030ae0 JAL
        S.R1 = 0x30ae4
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x30acc] = 6

EsoDoom.AotBlocks[0x30ae4] = function(S)
        -- 0x00030ae4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030ae8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030aec BEQ
        if S.R10 == S.R0 then S.pc = 0x3139c else S.pc = 0x30af0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30ae4] = 3

EsoDoom.AotBlocks[0x30af0] = function(S)
        -- 0x00030af0 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030af4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030af8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030afc SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030b00 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R25), 0xFFFFFFFF)
        -- 0x00030b04 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00030b08 SW
        S.mem[(S.R19 + (4))] = S.R15
        -- 0x00030b0c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030b10 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030b14 JAL
        S.R1 = 0x30b18
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x30af0] = 10

EsoDoom.AotBlocks[0x30b18] = function(S)
        -- 0x00030b18 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030b1c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030b20 BEQ
        if S.R10 == S.R0 then S.pc = 0x3137c else S.pc = 0x30b24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30b18] = 3

EsoDoom.AotBlocks[0x30b24] = function(S)
        -- 0x00030b24 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030b28 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030b2c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030b30 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030b34 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030b38 JAL
        S.R1 = 0x30b3c
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x30b24] = 6

EsoDoom.AotBlocks[0x30b3c] = function(S)
        -- 0x00030b3c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030b40 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030b44 BEQ
        if S.R10 == S.R0 then S.pc = 0x3135c else S.pc = 0x30b48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30b3c] = 3

EsoDoom.AotBlocks[0x30b48] = function(S)
        -- 0x00030b48 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030b4c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030b50 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030b54 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030b58 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R25), 0xFFFFFFFF)
        -- 0x00030b5c SH
        do local a = S.R19 + (8)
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
        -- 0x00030b60 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030b64 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030b68 JAL
        S.R1 = 0x30b6c
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x30b48] = 9

EsoDoom.AotBlocks[0x30b6c] = function(S)
        -- 0x00030b6c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030b70 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030b74 BEQ
        if S.R10 == S.R0 then S.pc = 0x3133c else S.pc = 0x30b78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30b6c] = 3

EsoDoom.AotBlocks[0x30b78] = function(S)
        -- 0x00030b78 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030b7c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030b80 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030b84 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030b88 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030b8c JAL
        S.R1 = 0x30b90
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x30b78] = 6

EsoDoom.AotBlocks[0x30b90] = function(S)
        -- 0x00030b90 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030b94 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030b98 BEQ
        if S.R10 == S.R0 then S.pc = 0x311fc else S.pc = 0x30b9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x30b90] = 3

EsoDoom.AotBlocks[0x30b9c] = function(S)
        -- 0x00030b9c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030ba0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030ba4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030ba8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030bac OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R25), 0xFFFFFFFF)
        -- 0x00030bb0 SH
        do local a = S.R19 + (10)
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
        -- 0x00030bb4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030bb8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030bbc JAL
        S.R1 = 0x30bc0
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x30b9c] = 9

EsoDoom.AotBlocks[0x30bc0] = function(S)
        -- 0x00030bc0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030bc4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030bc8 BEQ
        if S.R10 == S.R0 then S.pc = 0x311dc else S.pc = 0x30bcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x30bc0] = 3

EsoDoom.AotBlocks[0x30bcc] = function(S)
        -- 0x00030bcc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030bd0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030bd4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030bd8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030bdc LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030be0 JAL
        S.R1 = 0x30be4
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x30bcc] = 6

EsoDoom.AotBlocks[0x30be4] = function(S)
        -- 0x00030be4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030be8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030bec BEQ
        if S.R10 == S.R0 then S.pc = 0x311bc else S.pc = 0x30bf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30be4] = 3

EsoDoom.AotBlocks[0x30bf0] = function(S)
        -- 0x00030bf0 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030bf4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030bf8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030bfc SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030c00 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R25), 0xFFFFFFFF)
        -- 0x00030c04 SH
        do local a = S.R19 + (12)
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
        -- 0x00030c08 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030c0c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030c10 JAL
        S.R1 = 0x30c14
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x30bf0] = 9

EsoDoom.AotBlocks[0x30c14] = function(S)
        -- 0x00030c14 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030c18 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030c1c BEQ
        if S.R10 == S.R0 then S.pc = 0x3119c else S.pc = 0x30c20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30c14] = 3

EsoDoom.AotBlocks[0x30c20] = function(S)
        -- 0x00030c20 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030c24 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030c28 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030c2c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030c30 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030c34 JAL
        S.R1 = 0x30c38
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x30c20] = 6

EsoDoom.AotBlocks[0x30c30] = function(S)
        -- 0x00030c30 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030c34 JAL
        S.R1 = 0x30c38
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x30c30] = 2

EsoDoom.AotBlocks[0x30c38] = function(S)
        -- 0x00030c38 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030c3c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030c40 BEQ
        if S.R10 == S.R0 then S.pc = 0x3117c else S.pc = 0x30c44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30c38] = 3

EsoDoom.AotBlocks[0x30c44] = function(S)
        -- 0x00030c44 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030c48 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030c4c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030c50 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030c54 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R25), 0xFFFFFFFF)
        -- 0x00030c58 SH
        do local a = S.R19 + (14)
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
        -- 0x00030c5c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030c60 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030c64 JAL
        S.R1 = 0x30c68
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x30c44] = 9

EsoDoom.AotBlocks[0x30c68] = function(S)
        -- 0x00030c68 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030c6c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030c70 BEQ
        if S.R10 == S.R0 then S.pc = 0x3115c else S.pc = 0x30c74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30c68] = 3

EsoDoom.AotBlocks[0x30c74] = function(S)
        -- 0x00030c74 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030c78 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030c7c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030c80 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030c84 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030c88 JAL
        S.R1 = 0x30c8c
        S.pc = 0x52828
        return
end
EsoDoom.AotBlockInsnCounts[0x30c74] = 6

EsoDoom.AotBlocks[0x30c8c] = function(S)
        -- 0x00030c8c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030c90 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030c94 BEQ
        if S.R10 == S.R0 then S.pc = 0x30cc4 else S.pc = 0x30c98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30c8c] = 3

EsoDoom.AotBlocks[0x30c98] = function(S)
        -- 0x00030c98 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030c9c LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00030ca0 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00030ca4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030ca8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R25), 0xFFFFFFFF)
        -- 0x00030cac SH
        do local a = S.R19 + (16)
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
        -- 0x00030cb0 SW
        S.mem[(S.R19 + (76))] = S.R0
        -- 0x00030cb4 SW
        S.mem[(S.R19 + (24))] = S.R0
        -- 0x00030cb8 BGE
        do local a = S.R20; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x30d04 else S.pc = 0x30cbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x30c98] = 9

EsoDoom.AotBlocks[0x30cbc] = function(S)
        -- 0x00030cbc ADDI
        S.R19 = BitAnd((S.R19 + (88)), 0xFFFFFFFF)
        -- 0x00030cc0 JAL
        S.pc = 0x30a54
        return
end
EsoDoom.AotBlockInsnCounts[0x30cbc] = 2

