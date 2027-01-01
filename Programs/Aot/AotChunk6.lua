-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x2601c] = function(S)
        -- 0x0002601c SLLI
        S.R13 = BitAnd((S.R15 * 512), 0xFFFFFFFF)
        -- 0x00026020 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26044 else S.pc = 0x26024 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2601c] = 2

EsoDoom.AotBlocks[0x26024] = function(S)
        -- 0x00026024 LUI
        S.R11 = 0x498000
        -- 0x00026028 ADDI
        S.R11 = BitAnd((S.R11 + (-172)), 0xFFFFFFFF)
        -- 0x0002602c LW
        S.R13 = S.mem[(S.R11 + (212))] or 0
        -- 0x00026030 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00026034 SW
        S.mem[(S.R11 + (212))] = S.R13
        -- 0x00026038 BEQ
        if S.R14 == S.R0 then S.pc = 0x25f48 else S.pc = 0x2603c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26024] = 6

EsoDoom.AotBlocks[0x2603c] = function(S)
        -- 0x0002603c BEQ
        if S.R10 == S.R0 then S.pc = 0x26050 else S.pc = 0x26040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2603c] = 1

EsoDoom.AotBlocks[0x26040] = function(S)
        -- 0x00026040 JAL
        S.pc = 0x25f00
        return
end
EsoDoom.AotBlockInsnCounts[0x26040] = 1

EsoDoom.AotBlocks[0x26044] = function(S)
        -- 0x00026044 BEQ
        if S.R14 == S.R0 then S.pc = 0x25f48 else S.pc = 0x26048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26044] = 1

EsoDoom.AotBlocks[0x26048] = function(S)
        -- 0x00026048 LUI
        S.R11 = 0x498000
        -- 0x0002604c ADDI
        S.R11 = BitAnd((S.R11 + (-172)), 0xFFFFFFFF)
        -- 0x00026050 SUB
        S.R13 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00026054 LUI
        S.R12 = 0x38e39000
        -- 0x00026058 ADDI
        S.R12 = BitAnd((S.R12 + (-455)), 0xFFFFFFFF)
        -- 0x0002605c SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 5), 0xFFFFFFFF)
        -- 0x00026060 MUL
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00026064 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00026068 ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002606c LW
        S.R12 = S.mem[(S.R13 + (104))] or 0
        -- 0x00026070 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00026074 SW
        S.mem[(S.R13 + (104))] = S.R12
        -- 0x00026078 JAL
        S.pc = 0x25f00
        return
end
EsoDoom.AotBlockInsnCounts[0x26048] = 13

EsoDoom.AotBlocks[0x26050] = function(S)
        -- 0x00026050 SUB
        S.R13 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00026054 LUI
        S.R12 = 0x38e39000
        -- 0x00026058 ADDI
        S.R12 = BitAnd((S.R12 + (-455)), 0xFFFFFFFF)
        -- 0x0002605c SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 5), 0xFFFFFFFF)
        -- 0x00026060 MUL
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00026064 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00026068 ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002606c LW
        S.R12 = S.mem[(S.R13 + (104))] or 0
        -- 0x00026070 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00026074 SW
        S.mem[(S.R13 + (104))] = S.R12
        -- 0x00026078 JAL
        S.pc = 0x25f00
        return
end
EsoDoom.AotBlockInsnCounts[0x26050] = 11

EsoDoom.AotBlocks[0x2607c] = function(S)
        -- 0x0002607c LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x00026080 BEQ
        if S.R15 == S.R0 then S.pc = 0x25f48 else S.pc = 0x26084 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2607c] = 2

EsoDoom.AotBlocks[0x26084] = function(S)
        -- 0x00026084 JAL
        S.R1 = 0x26088
        S.pc = 0x109b4
        return
end
EsoDoom.AotBlockInsnCounts[0x26084] = 1

EsoDoom.AotBlocks[0x26088] = function(S)
        -- 0x00026088 JAL
        S.pc = 0x25f48
        return
end
EsoDoom.AotBlockInsnCounts[0x26088] = 1

EsoDoom.AotBlocks[0x2608c] = function(S)
        -- 0x0002608c SLLI
        S.R13 = BitAnd((S.R15 * 512), 0xFFFFFFFF)
        -- 0x00026090 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26024 else S.pc = 0x26094 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2608c] = 2

EsoDoom.AotBlocks[0x26094] = function(S)
        -- 0x00026094 JAL
        S.pc = 0x25ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x26094] = 1

EsoDoom.AotBlocks[0x26098] = function(S)
        -- 0x00026098 ADDI
        S.R13 = BitAnd((S.R0 + (73)), 0xFFFFFFFF)
        -- 0x0002609c JAL
        S.pc = 0x25fbc
        return
end
EsoDoom.AotBlockInsnCounts[0x26098] = 2

EsoDoom.AotBlocks[0x260a0] = function(S)
        -- 0x000260a0 ADDI
        S.R14 = BitAnd((S.R0 + (23)), 0xFFFFFFFF)
        -- 0x000260a4 BNE
        if S.R15 ~= S.R14 then S.pc = 0x25fdc else S.pc = 0x260a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x260a0] = 2

EsoDoom.AotBlocks[0x260a8] = function(S)
        -- 0x000260a8 ADDI
        S.R13 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x000260ac JAL
        S.pc = 0x25fbc
        return
end
EsoDoom.AotBlockInsnCounts[0x260a8] = 2

EsoDoom.AotBlocks[0x260b0] = function(S)
        -- 0x000260b0 LW
        S.R6 = S.mem[(S.R10 + (104))] or 0
        -- 0x000260b4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x4)
        -- 0x000260b8 BEQ
        if S.R15 == S.R0 then S.pc = 0x263b8 else S.pc = 0x260bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x260b0] = 3

EsoDoom.AotBlocks[0x260bc] = function(S)
        -- 0x000260bc ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000260c0 LW
        S.R13 = S.mem[(S.R10 + (108))] or 0
        -- 0x000260c4 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x263b8 else S.pc = 0x260c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x260bc] = 3

EsoDoom.AotBlocks[0x260c8] = function(S)
        -- 0x000260c8 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000260cc SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000260d0 SLLI
        S.R15 = BitAnd((S.R6 * 128), 0xFFFFFFFF)
        -- 0x000260d4 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x260e4 else S.pc = 0x260d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x260c8] = 4

EsoDoom.AotBlocks[0x260d8] = function(S)
        -- 0x000260d8 SW
        S.mem[(S.R10 + (80))] = S.R0
        -- 0x000260dc SW
        S.mem[(S.R10 + (76))] = S.R0
        -- 0x000260e0 SW
        S.mem[(S.R10 + (72))] = S.R0
        -- 0x000260e4 LW
        S.R16 = S.mem[(S.R10 + (132))] or 0
        -- 0x000260e8 ADDI
        S.R17 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000260ec ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000260f0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000260f4 BEQ
        if S.R16 == S.R0 then S.pc = 0x26404 else S.pc = 0x260f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x260d8] = 8

EsoDoom.AotBlocks[0x260e4] = function(S)
        -- 0x000260e4 LW
        S.R16 = S.mem[(S.R10 + (132))] or 0
        -- 0x000260e8 ADDI
        S.R17 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000260ec ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000260f0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000260f4 BEQ
        if S.R16 == S.R0 then S.pc = 0x26404 else S.pc = 0x260f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x260e4] = 5

EsoDoom.AotBlocks[0x260f8] = function(S)
        -- 0x000260f8 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x000260fc BEQ
        if S.R13 == S.R0 then S.pc = 0x263bc else S.pc = 0x26100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x260f8] = 2

EsoDoom.AotBlocks[0x26100] = function(S)
        -- 0x00026100 BEQ
        if S.R28 == S.R0 then S.pc = 0x26268 else S.pc = 0x26104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26100] = 1

EsoDoom.AotBlocks[0x26104] = function(S)
        -- 0x00026104 SLLI
        S.R13 = BitAnd((S.R6 * 524288), 0xFFFFFFFF)
        -- 0x00026108 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26268 else S.pc = 0x2610c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26104] = 2

EsoDoom.AotBlocks[0x2610c] = function(S)
        -- 0x0002610c BEQ
        if S.R17 == S.R0 then S.pc = 0x26124 else S.pc = 0x26110 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2610c] = 1

EsoDoom.AotBlocks[0x26110] = function(S)
        -- 0x00026110 LW
        S.R13 = S.mem[(S.R17 + (132))] or 0
        -- 0x00026114 BEQ
        if S.R13 == S.R0 then S.pc = 0x26124 else S.pc = 0x26118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26110] = 2

EsoDoom.AotBlocks[0x26118] = function(S)
        -- 0x00026118 LW
        S.R12 = S.mem[(S.R13 + (120))] or 0
        -- 0x0002611c ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00026120 BEQ
        if S.R12 == S.R13 then S.pc = 0x26264 else S.pc = 0x26124 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26118] = 3

EsoDoom.AotBlocks[0x26124] = function(S)
        -- 0x00026124 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00026128 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002612c LW
        S.R11 = S.mem[(S.R28 + (16))] or 0
        -- 0x00026130 LW
        S.R10 = S.mem[(S.R28 + (12))] or 0
        -- 0x00026134 SW
        S.mem[(S.R2 + (20))] = S.R17
        -- 0x00026138 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0002613c SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00026140 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00026144 SW
        S.mem[(S.R2 + (24))] = S.R28
        -- 0x00026148 JAL
        S.R1 = 0x2614c
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x26124] = 10

EsoDoom.AotBlocks[0x2614c] = function(S)
        -- 0x0002614c LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x00026150 LUI
        S.R12 = 0xc8000
        -- 0x00026154 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00026158 MUL
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002615c ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026160 LW
        S.R6 = S.mem[(S.R15 + (92))] or 0
        -- 0x00026164 ADDI
        S.R11 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00026168 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002616c LW
        S.R10 = S.mem[(S.R6 + (72))] or 0
        -- 0x00026170 LW
        S.R17 = S.mem[(S.R2 + (20))] or 0
        -- 0x00026174 DIV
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
        -- 0x00026178 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x261e4 else S.pc = 0x2617c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2614c] = 12

EsoDoom.AotBlocks[0x2617c] = function(S)
        -- 0x0002617c LW
        S.R11 = S.mem[(S.R15 + (108))] or 0
        -- 0x00026180 BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x261e4 else S.pc = 0x26184 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2617c] = 2

EsoDoom.AotBlocks[0x26184] = function(S)
        -- 0x00026184 LW
        S.R28 = S.mem[(S.R2 + (24))] or 0
        -- 0x00026188 LW
        S.R11 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002618c LUI
        S.R10 = 0x400000
        -- 0x00026190 LW
        S.R6 = S.mem[(S.R28 + (20))] or 0
        -- 0x00026194 SUB
        S.R11 = BitAnd((S.R11 - S.R6), 0xFFFFFFFF)
        -- 0x00026198 BGE
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x261e4 else S.pc = 0x2619c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26184] = 6

EsoDoom.AotBlocks[0x2619c] = function(S)
        -- 0x0002619c SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000261a0 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x000261a4 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x000261a8 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x000261ac SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x000261b0 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000261b4 JAL
        S.R1 = 0x261b8
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2619c] = 7

EsoDoom.AotBlocks[0x261b8] = function(S)
        -- 0x000261b8 ANDI
        S.R11 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x000261bc LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000261c0 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x000261c4 LW
        S.R16 = S.mem[(S.R2 + (16))] or 0
        -- 0x000261c8 LW
        S.R14 = S.mem[(S.R2 + (20))] or 0
        -- 0x000261cc LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x000261d0 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000261d4 BEQ
        if S.R11 == S.R0 then S.pc = 0x261e4 else S.pc = 0x261d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x261b8] = 8

EsoDoom.AotBlocks[0x261d8] = function(S)
        -- 0x000261d8 LUI
        S.R11 = 0x80000000
        -- 0x000261dc SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x000261e0 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x000261e4 LW
        S.R11 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000261e8 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 19), 0xFFFFFFFF)
        -- 0x000261ec SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000261f0 ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x000261f4 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x000261f8 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000261fc SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00026200 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x00026204 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x00026208 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x0002620c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00026210 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00026214 JAL
        S.R1 = 0x26218
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x261d8] = 16

EsoDoom.AotBlocks[0x261e4] = function(S)
        -- 0x000261e4 LW
        S.R11 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000261e8 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 19), 0xFFFFFFFF)
        -- 0x000261ec SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000261f0 ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x000261f4 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x000261f8 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000261fc SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00026200 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x00026204 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x00026208 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x0002620c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00026210 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00026214 JAL
        S.R1 = 0x26218
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x261e4] = 13

EsoDoom.AotBlocks[0x26204] = function(S)
        -- 0x00026204 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x00026208 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x0002620c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00026210 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00026214 JAL
        S.R1 = 0x26218
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x26204] = 5

EsoDoom.AotBlocks[0x26218] = function(S)
        -- 0x00026218 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002621c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026220 LUI
        S.R11 = 0x6e000
        -- 0x00026224 LW
        S.R6 = S.mem[(S.R15 + (72))] or 0
        -- 0x00026228 ADDI
        S.R11 = BitAnd((S.R11 + (-1044)), 0xFFFFFFFF)
        -- 0x0002622c ADD
        S.R13 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00026230 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x00026234 ADD
        S.R13 = BitAnd((S.R6 + S.R10), 0xFFFFFFFF)
        -- 0x00026238 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002623c SW
        S.mem[(S.R15 + (72))] = S.R13
        -- 0x00026240 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00026244 JAL
        S.R1 = 0x26248
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x26218] = 12

EsoDoom.AotBlocks[0x26248] = function(S)
        -- 0x00026248 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002624c LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026250 LW
        S.R14 = S.mem[(S.R2 + (20))] or 0
        -- 0x00026254 LW
        S.R13 = S.mem[(S.R15 + (76))] or 0
        -- 0x00026258 LW
        S.R16 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002625c ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00026260 SW
        S.mem[(S.R15 + (76))] = S.R13
        -- 0x00026264 BEQ
        if S.R16 == S.R0 then S.pc = 0x26310 else S.pc = 0x26268 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26248] = 8

EsoDoom.AotBlocks[0x26264] = function(S)
        -- 0x00026264 BEQ
        if S.R16 == S.R0 then S.pc = 0x26310 else S.pc = 0x26268 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26264] = 1

EsoDoom.AotBlocks[0x26268] = function(S)
        -- 0x00026268 LW
        S.R12 = S.mem[(S.R15 + (52))] or 0
        -- 0x0002626c ADDI
        S.R13 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x00026270 LW
        S.R12 = S.mem[(S.R12 + (0))] or 0
        -- 0x00026274 LH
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
        -- 0x00026278 BEQ
        if S.R12 == S.R13 then S.pc = 0x26414 else S.pc = 0x2627c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26268] = 5

EsoDoom.AotBlocks[0x2627c] = function(S)
        -- 0x0002627c ADDI
        S.R13 = BitAnd((S.R0 + (999)), 0xFFFFFFFF)
        -- 0x00026280 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26298 else S.pc = 0x26284 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2627c] = 2

EsoDoom.AotBlocks[0x26284] = function(S)
        -- 0x00026284 LW
        S.R13 = S.mem[(S.R16 + (204))] or 0
        -- 0x00026288 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x2)
        -- 0x0002628c BNE
        if S.R13 ~= S.R0 then S.pc = 0x263d0 else S.pc = 0x26290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26284] = 3

EsoDoom.AotBlocks[0x26290] = function(S)
        -- 0x00026290 LW
        S.R13 = S.mem[(S.R16 + (52))] or 0
        -- 0x00026294 BNE
        if S.R13 ~= S.R0 then S.pc = 0x263d0 else S.pc = 0x26298 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26290] = 2

EsoDoom.AotBlocks[0x26298] = function(S)
        -- 0x00026298 LW
        S.R13 = S.mem[(S.R16 + (48))] or 0
        -- 0x0002629c BEQ
        if S.R13 == S.R0 then S.pc = 0x262c8 else S.pc = 0x262a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26298] = 2

EsoDoom.AotBlocks[0x262a0] = function(S)
        -- 0x000262a0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000262a4 BEQ
        if S.R13 == S.R12 then S.pc = 0x264ac else S.pc = 0x262a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x262a0] = 2

EsoDoom.AotBlocks[0x262a8] = function(S)
        -- 0x000262a8 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000262ac ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000262b0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x000262b4 LW
        S.R12 = S.mem[(S.R16 + (44))] or 0
        -- 0x000262b8 BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26438 else S.pc = 0x262bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x262a8] = 5

EsoDoom.AotBlocks[0x262b4] = function(S)
        -- 0x000262b4 LW
        S.R12 = S.mem[(S.R16 + (44))] or 0
        -- 0x000262b8 BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26438 else S.pc = 0x262bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x262b4] = 2

EsoDoom.AotBlocks[0x262bc] = function(S)
        -- 0x000262bc SUB
        S.R12 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x000262c0 SW
        S.mem[(S.R16 + (44))] = S.R12
        -- 0x000262c4 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x000262c8 LW
        S.R13 = S.mem[(S.R16 + (40))] or 0
        -- 0x000262cc SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x000262d0 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x263e4 else S.pc = 0x262d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x262bc] = 6

EsoDoom.AotBlocks[0x262c0] = function(S)
        -- 0x000262c0 SW
        S.mem[(S.R16 + (44))] = S.R12
        -- 0x000262c4 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x000262c8 LW
        S.R13 = S.mem[(S.R16 + (40))] or 0
        -- 0x000262cc SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x000262d0 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x263e4 else S.pc = 0x262d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x262c0] = 5

EsoDoom.AotBlocks[0x262c8] = function(S)
        -- 0x000262c8 LW
        S.R13 = S.mem[(S.R16 + (40))] or 0
        -- 0x000262cc SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x000262d0 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x263e4 else S.pc = 0x262d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x262c8] = 3

EsoDoom.AotBlocks[0x262d4] = function(S)
        -- 0x000262d4 SW
        S.mem[(S.R16 + (40))] = S.R13
        -- 0x000262d8 LW
        S.R13 = S.mem[(S.R16 + (228))] or 0
        -- 0x000262dc SW
        S.mem[(S.R16 + (236))] = S.R17
        -- 0x000262e0 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x000262e4 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000262e8 BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x263dc else S.pc = 0x262ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x262d4] = 6

EsoDoom.AotBlocks[0x262ec] = function(S)
        -- 0x000262ec SW
        S.mem[(S.R16 + (228))] = S.R13
        -- 0x000262f0 LW
        S.R11 = S.mem[(S.R3 + (-776))] or 0
        -- 0x000262f4 LUI
        S.R12 = 0x498000
        -- 0x000262f8 ADDI
        S.R12 = BitAnd((S.R12 + (-172)), 0xFFFFFFFF)
        -- 0x000262fc SLLI
        S.R13 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00026300 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00026304 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00026308 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002630c BEQ
        if S.R16 == S.R13 then S.pc = 0x26468 else S.pc = 0x26310 end
        return
end
EsoDoom.AotBlockInsnCounts[0x262ec] = 9

EsoDoom.AotBlocks[0x26310] = function(S)
        -- 0x00026310 LW
        S.R13 = S.mem[(S.R15 + (108))] or 0
        -- 0x00026314 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00026318 SW
        S.mem[(S.R15 + (108))] = S.R13
        -- 0x0002631c BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26424 else S.pc = 0x26320 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26310] = 4

EsoDoom.AotBlocks[0x26314] = function(S)
        -- 0x00026314 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00026318 SW
        S.mem[(S.R15 + (108))] = S.R13
        -- 0x0002631c BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26424 else S.pc = 0x26320 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26314] = 3

EsoDoom.AotBlocks[0x26320] = function(S)
        -- 0x00026320 SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00026324 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00026328 JAL
        S.R1 = 0x2632c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x26320] = 3

EsoDoom.AotBlocks[0x2632c] = function(S)
        -- 0x0002632c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00026330 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026334 LW
        S.R14 = S.mem[(S.R15 + (92))] or 0
        -- 0x00026338 LW
        S.R13 = S.mem[(S.R14 + (32))] or 0
        -- 0x0002633c BGE
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2634c else S.pc = 0x26340 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2632c] = 5

EsoDoom.AotBlocks[0x26340] = function(S)
        -- 0x00026340 LW
        S.R13 = S.mem[(S.R15 + (104))] or 0
        -- 0x00026344 SLLI
        S.R12 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x00026348 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26448 else S.pc = 0x2634c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26340] = 3

EsoDoom.AotBlocks[0x2634c] = function(S)
        -- 0x0002634c LW
        S.R14 = S.mem[(S.R15 + (128))] or 0
        -- 0x00026350 SW
        S.mem[(S.R15 + (124))] = S.R0
        -- 0x00026354 BNE
        if S.R14 ~= S.R0 then S.pc = 0x263c4 else S.pc = 0x26358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2634c] = 3

EsoDoom.AotBlocks[0x26358] = function(S)
        -- 0x00026358 BEQ
        if S.R17 == S.R0 then S.pc = 0x263d0 else S.pc = 0x2635c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26358] = 1

EsoDoom.AotBlocks[0x2635c] = function(S)
        -- 0x0002635c BEQ
        if S.R15 == S.R17 then S.pc = 0x263d0 else S.pc = 0x26360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2635c] = 1

EsoDoom.AotBlocks[0x26360] = function(S)
        -- 0x00026360 LW
        S.R13 = S.mem[(S.R17 + (88))] or 0
        -- 0x00026364 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00026368 BEQ
        if S.R13 == S.R14 then S.pc = 0x263d0 else S.pc = 0x2636c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26360] = 3

EsoDoom.AotBlocks[0x2636c] = function(S)
        -- 0x0002636c LW
        S.R11 = S.mem[(S.R15 + (92))] or 0
        -- 0x00026370 LUI
        S.R13 = 0x488000
        -- 0x00026374 LW
        S.R10 = S.mem[(S.R15 + (100))] or 0
        -- 0x00026378 LW
        S.R12 = S.mem[(S.R11 + (4))] or 0
        -- 0x0002637c ADDI
        S.R13 = BitAnd((S.R13 + (-1456)), 0xFFFFFFFF)
        -- 0x00026380 ADDI
        S.R16 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00026384 SLLI
        S.R14 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00026388 SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x0002638c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00026390 SW
        S.mem[(S.R15 + (120))] = S.R17
        -- 0x00026394 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00026398 SW
        S.mem[(S.R15 + (128))] = S.R16
        -- 0x0002639c BNE
        if S.R10 ~= S.R14 then S.pc = 0x263d0 else S.pc = 0x263a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2636c] = 13

EsoDoom.AotBlocks[0x263a0] = function(S)
        -- 0x000263a0 LW
        S.R11 = S.mem[(S.R11 + (12))] or 0
        -- 0x000263a4 BEQ
        if S.R11 == S.R0 then S.pc = 0x263d0 else S.pc = 0x263a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x263a0] = 2

EsoDoom.AotBlocks[0x263a8] = function(S)
        -- 0x000263a8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000263ac ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000263b0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000263b4 JAL
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x263a8] = 4

EsoDoom.AotBlocks[0x263b8] = function(S)
        -- 0x000263b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x263b8] = 1

EsoDoom.AotBlocks[0x263bc] = function(S)
        -- 0x000263bc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x000263c0 JAL
        S.pc = 0x26100
        return
end
EsoDoom.AotBlockInsnCounts[0x263bc] = 2

EsoDoom.AotBlocks[0x263c4] = function(S)
        -- 0x000263c4 LW
        S.R13 = S.mem[(S.R15 + (88))] or 0
        -- 0x000263c8 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000263cc BEQ
        if S.R13 == S.R14 then S.pc = 0x26358 else S.pc = 0x263d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x263c4] = 3

EsoDoom.AotBlocks[0x263d0] = function(S)
        -- 0x000263d0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000263d4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000263d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x263d0] = 3

EsoDoom.AotBlocks[0x263dc] = function(S)
        -- 0x000263dc ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000263e0 JAL
        S.pc = 0x262ec
        return
end
EsoDoom.AotBlockInsnCounts[0x263dc] = 2

EsoDoom.AotBlocks[0x263e4] = function(S)
        -- 0x000263e4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000263e8 SW
        S.mem[(S.R16 + (40))] = S.R13
        -- 0x000263ec LW
        S.R13 = S.mem[(S.R16 + (228))] or 0
        -- 0x000263f0 SW
        S.mem[(S.R16 + (236))] = S.R17
        -- 0x000263f4 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x000263f8 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000263fc BGE
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x262ec else S.pc = 0x26400 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x263e4] = 7

EsoDoom.AotBlocks[0x26400] = function(S)
        -- 0x00026400 JAL
        S.pc = 0x263dc
        return
end
EsoDoom.AotBlockInsnCounts[0x26400] = 1

EsoDoom.AotBlocks[0x26404] = function(S)
        -- 0x00026404 BEQ
        if S.R11 == S.R0 then S.pc = 0x26314 else S.pc = 0x26408 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26404] = 1

EsoDoom.AotBlocks[0x26408] = function(S)
        -- 0x00026408 SLLI
        S.R12 = BitAnd((S.R6 * 524288), 0xFFFFFFFF)
        -- 0x0002640c BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2610c else S.pc = 0x26410 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26408] = 2

EsoDoom.AotBlocks[0x26410] = function(S)
        -- 0x00026410 JAL
        S.pc = 0x26314
        return
end
EsoDoom.AotBlockInsnCounts[0x26410] = 1

EsoDoom.AotBlocks[0x26414] = function(S)
        -- 0x00026414 LW
        S.R13 = S.mem[(S.R15 + (108))] or 0
        -- 0x00026418 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2627c else S.pc = 0x2641c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26414] = 2

EsoDoom.AotBlocks[0x2641c] = function(S)
        -- 0x0002641c ADDI
        S.R14 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00026420 JAL
        S.pc = 0x2627c
        return
end
EsoDoom.AotBlockInsnCounts[0x2641c] = 2

EsoDoom.AotBlocks[0x26424] = function(S)
        -- 0x00026424 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00026428 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002642c ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00026430 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00026434 JAL
        S.pc = 0x25e60
        return
end
EsoDoom.AotBlockInsnCounts[0x26424] = 5

EsoDoom.AotBlocks[0x26438] = function(S)
        -- 0x00026438 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002643c SW
        S.mem[(S.R16 + (48))] = S.R0
        -- 0x00026440 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026444 JAL
        S.pc = 0x262c0
        return
end
EsoDoom.AotBlockInsnCounts[0x26438] = 4

EsoDoom.AotBlocks[0x26448] = function(S)
        -- 0x00026448 LW
        S.R11 = S.mem[(S.R14 + (28))] or 0
        -- 0x0002644c ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x40), 0xFFFFFFFF)
        -- 0x00026450 SW
        S.mem[(S.R15 + (104))] = S.R13
        -- 0x00026454 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00026458 JAL
        S.R1 = 0x2645c
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x26448] = 5

EsoDoom.AotBlocks[0x2645c] = function(S)
        -- 0x0002645c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00026460 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026464 JAL
        S.pc = 0x2634c
        return
end
EsoDoom.AotBlockInsnCounts[0x2645c] = 3

EsoDoom.AotBlocks[0x26468] = function(S)
        -- 0x00026468 ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x0002646c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00026470 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26478 else S.pc = 0x26474 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26468] = 3

EsoDoom.AotBlocks[0x26474] = function(S)
        -- 0x00026474 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00026478 ADDI
        S.R12 = BitAnd((S.R12 + (20)), 0xFFFFFFFF)
        -- 0x0002647c SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00026480 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00026484 ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x00026488 SW
        S.mem[(S.R2 + (16))] = S.R17
        -- 0x0002648c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00026490 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00026494 JAL
        S.R1 = 0x26498
        S.pc = 0x1b9e8
        return
end
EsoDoom.AotBlockInsnCounts[0x26474] = 9

EsoDoom.AotBlocks[0x26478] = function(S)
        -- 0x00026478 ADDI
        S.R12 = BitAnd((S.R12 + (20)), 0xFFFFFFFF)
        -- 0x0002647c SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00026480 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00026484 ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x00026488 SW
        S.mem[(S.R2 + (16))] = S.R17
        -- 0x0002648c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00026490 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00026494 JAL
        S.R1 = 0x26498
        S.pc = 0x1b9e8
        return
end
EsoDoom.AotBlockInsnCounts[0x26478] = 8

EsoDoom.AotBlocks[0x26498] = function(S)
        -- 0x00026498 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002649c LW
        S.R17 = S.mem[(S.R2 + (16))] or 0
        -- 0x000264a0 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x000264a4 LW
        S.R13 = S.mem[(S.R15 + (108))] or 0
        -- 0x000264a8 JAL
        S.pc = 0x26314
        return
end
EsoDoom.AotBlockInsnCounts[0x26498] = 5

EsoDoom.AotBlocks[0x264ac] = function(S)
        -- 0x000264ac LUI
        S.R13 = 0x55555000
        -- 0x000264b0 ADDI
        S.R13 = BitAnd((S.R13 + (1366)), 0xFFFFFFFF)
        -- 0x000264b4 MULH
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R13 = math.floor(p / 0x100000000) end
        -- 0x000264b8 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000264bc SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x000264c0 JAL
        S.pc = 0x262b4
        return
end
EsoDoom.AotBlockInsnCounts[0x264ac] = 6

EsoDoom.AotBlocks[0x264c4] = function(S)
        -- 0x000264c4 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x000264c8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000264cc SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x000264d0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x264f0 else S.pc = 0x264d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x264c4] = 4

EsoDoom.AotBlocks[0x264d4] = function(S)
        -- 0x000264d4 LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x000264d8 LW
        S.R14 = S.mem[(S.R10 + (20))] or 0
        -- 0x000264dc LH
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
        -- 0x000264e0 BEQ
        if S.R13 == S.R14 then S.pc = 0x264f4 else S.pc = 0x264e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x264d4] = 4

EsoDoom.AotBlocks[0x264e4] = function(S)
        -- 0x000264e4 LW
        S.R13 = S.mem[(S.R10 + (28))] or 0
        -- 0x000264e8 SH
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
        -- 0x000264ec SW
        S.mem[(S.R10 + (16))] = S.R13
        -- 0x000264f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x264e4] = 4

EsoDoom.AotBlocks[0x264f0] = function(S)
        -- 0x000264f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x264f0] = 1

EsoDoom.AotBlocks[0x264f4] = function(S)
        -- 0x000264f4 LW
        S.R13 = S.mem[(S.R10 + (24))] or 0
        -- 0x000264f8 LW
        S.R14 = S.mem[(S.R10 + (32))] or 0
        -- 0x000264fc SH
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
        -- 0x00026500 SW
        S.mem[(S.R10 + (16))] = S.R14
        -- 0x00026504 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x264f4] = 5

EsoDoom.AotBlocks[0x26508] = function(S)
        -- 0x00026508 LW
        S.R15 = S.mem[(S.R10 + (24))] or 0
        -- 0x0002650c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00026510 BEQ
        if S.R15 == S.R14 then S.pc = 0x2654c else S.pc = 0x26514 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26508] = 3

EsoDoom.AotBlocks[0x26514] = function(S)
        -- 0x00026514 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026518 BEQ
        if S.R15 == S.R13 then S.pc = 0x26520 else S.pc = 0x2651c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26514] = 2

EsoDoom.AotBlocks[0x2651c] = function(S)
        -- 0x0002651c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2651c] = 1

EsoDoom.AotBlocks[0x26520] = function(S)
        -- 0x00026520 LW
        S.R13 = S.mem[(S.R10 + (12))] or 0
        -- 0x00026524 LW
        S.R11 = S.mem[(S.R10 + (20))] or 0
        -- 0x00026528 LH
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
        -- 0x0002652c ADDI
        S.R15 = BitAnd((S.R12 + (8)), 0xFFFFFFFF)
        -- 0x00026530 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00026534 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00026538 SH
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
        -- 0x0002653c BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26548 else S.pc = 0x26540 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26520] = 8

EsoDoom.AotBlocks[0x26540] = function(S)
        -- 0x00026540 SH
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
        -- 0x00026544 SW
        S.mem[(S.R10 + (24))] = S.R14
        -- 0x00026548 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26540] = 3

EsoDoom.AotBlocks[0x26548] = function(S)
        -- 0x00026548 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26548] = 1

EsoDoom.AotBlocks[0x2654c] = function(S)
        -- 0x0002654c LW
        S.R14 = S.mem[(S.R10 + (12))] or 0
        -- 0x00026550 LW
        S.R12 = S.mem[(S.R10 + (16))] or 0
        -- 0x00026554 LH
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
        -- 0x00026558 ADDI
        S.R15 = BitAnd((S.R13 + (-8)), 0xFFFFFFFF)
        -- 0x0002655c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00026560 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00026564 SH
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
        -- 0x00026568 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26548 else S.pc = 0x2656c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2654c] = 8

EsoDoom.AotBlocks[0x26560] = function(S)
        -- 0x00026560 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00026564 SH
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
        -- 0x00026568 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26548 else S.pc = 0x2656c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26560] = 3

EsoDoom.AotBlocks[0x2656c] = function(S)
        -- 0x0002656c SH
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
        -- 0x00026570 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026574 SW
        S.mem[(S.R10 + (24))] = S.R15
        -- 0x00026578 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2656c] = 4

EsoDoom.AotBlocks[0x2657c] = function(S)
        -- 0x0002657c LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x00026580 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00026584 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00026588 BEQ
        if S.R15 == S.R0 then S.pc = 0x26590 else S.pc = 0x2658c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2657c] = 4

EsoDoom.AotBlocks[0x2658c] = function(S)
        -- 0x0002658c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2658c] = 1

EsoDoom.AotBlocks[0x26590] = function(S)
        -- 0x00026590 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00026594 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00026598 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0002659c JAL
        S.R1 = 0x265a0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x26590] = 4

EsoDoom.AotBlocks[0x265a0] = function(S)
        -- 0x000265a0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000265a4 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x000265a8 SLLI
        S.R10 = BitAnd((S.R10 * 16), 0xFFFFFFFF)
        -- 0x000265ac LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x000265b0 LW
        S.R14 = S.mem[(S.R15 + (24))] or 0
        -- 0x000265b4 LH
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
        -- 0x000265b8 SUB
        S.R13 = BitAnd((S.R13 - S.R10), 0xFFFFFFFF)
        -- 0x000265bc BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x265c8 else S.pc = 0x265c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x265a0] = 8

EsoDoom.AotBlocks[0x265b4] = function(S)
        -- 0x000265b4 LH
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
        -- 0x000265b8 SUB
        S.R13 = BitAnd((S.R13 - S.R10), 0xFFFFFFFF)
        -- 0x000265bc BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x265c8 else S.pc = 0x265c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x265b4] = 3

EsoDoom.AotBlocks[0x265c0] = function(S)
        -- 0x000265c0 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x000265c4 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x000265c8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000265cc SH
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
        -- 0x000265d0 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000265d4 SW
        S.mem[(S.R15 + (16))] = S.R14
        -- 0x000265d8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000265dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x265c0] = 8

EsoDoom.AotBlocks[0x265c8] = function(S)
        -- 0x000265c8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000265cc SH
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
        -- 0x000265d0 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000265d4 SW
        S.mem[(S.R15 + (16))] = S.R14
        -- 0x000265d8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000265dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x265c8] = 6

EsoDoom.AotBlocks[0x265e0] = function(S)
        -- 0x000265e0 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x000265e4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000265e8 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x000265ec BNE
        if S.R15 ~= S.R0 then S.pc = 0x26664 else S.pc = 0x265f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x265e0] = 4

EsoDoom.AotBlocks[0x265f0] = function(S)
        -- 0x000265f0 LW
        S.R14 = S.mem[(S.R10 + (12))] or 0
        -- 0x000265f4 LW
        S.R13 = S.mem[(S.R10 + (20))] or 0
        -- 0x000265f8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000265fc LH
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
        -- 0x00026600 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00026604 BEQ
        if S.R12 == S.R13 then S.pc = 0x26634 else S.pc = 0x26608 end
        return
end
EsoDoom.AotBlockInsnCounts[0x265f0] = 6

EsoDoom.AotBlocks[0x26608] = function(S)
        -- 0x00026608 SH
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
        -- 0x0002660c SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00026610 JAL
        S.R1 = 0x26614
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x26608] = 3

EsoDoom.AotBlocks[0x26614] = function(S)
        -- 0x00026614 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026618 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002661c LW
        S.R14 = S.mem[(S.R15 + (28))] or 0
        -- 0x00026620 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R14)
        -- 0x00026624 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00026628 SW
        S.mem[(S.R15 + (16))] = S.R10
        -- 0x0002662c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026630 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26614] = 8

EsoDoom.AotBlocks[0x26634] = function(S)
        -- 0x00026634 LW
        S.R13 = S.mem[(S.R10 + (24))] or 0
        -- 0x00026638 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0002663c SH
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
        -- 0x00026640 JAL
        S.R1 = 0x26644
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x26634] = 4

EsoDoom.AotBlocks[0x26644] = function(S)
        -- 0x00026644 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026648 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002664c LW
        S.R14 = S.mem[(S.R15 + (32))] or 0
        -- 0x00026650 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R14)
        -- 0x00026654 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00026658 SW
        S.mem[(S.R15 + (16))] = S.R10
        -- 0x0002665c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026660 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26644] = 8

EsoDoom.AotBlocks[0x26664] = function(S)
        -- 0x00026664 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26664] = 1

EsoDoom.AotBlocks[0x26668] = function(S)
        -- 0x00026668 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002666c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00026670 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00026674 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00026678 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002667c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026680 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00026684 SH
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
        -- 0x00026688 ADDI
        S.R10 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x0002668c JAL
        S.R1 = 0x26690
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x26668] = 10

EsoDoom.AotBlocks[0x26690] = function(S)
        -- 0x00026690 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026694 JAL
        S.R1 = 0x26698
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x26690] = 2

EsoDoom.AotBlocks[0x26698] = function(S)
        -- 0x00026698 LH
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
        -- 0x0002669c LUI
        S.R15 = 0x26000
        -- 0x000266a0 ADDI
        S.R15 = BitAnd((S.R15 + (1404)), 0xFFFFFFFF)
        -- 0x000266a4 SW
        S.mem[(S.R8 + (12))] = S.R9
        -- 0x000266a8 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x000266ac SW
        S.mem[(S.R8 + (20))] = S.R11
        -- 0x000266b0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000266b4 JAL
        S.R1 = 0x266b8
        S.pc = 0x35c50
        return
end
EsoDoom.AotBlockInsnCounts[0x26698] = 8

EsoDoom.AotBlocks[0x266b8] = function(S)
        -- 0x000266b8 ADDI
        S.R10 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x000266bc ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000266c0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000266c4 SW
        S.mem[(S.R8 + (24))] = S.R10
        -- 0x000266c8 SW
        S.mem[(S.R8 + (16))] = S.R15
        -- 0x000266cc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000266d0 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000266d4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000266d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x266b8] = 9

EsoDoom.AotBlocks[0x266dc] = function(S)
        -- 0x000266dc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000266e0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000266e4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000266e8 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000266ec ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000266f0 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000266f4 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000266f8 SH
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
        -- 0x000266fc ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x00026700 JAL
        S.R1 = 0x26704
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x266dc] = 10

EsoDoom.AotBlocks[0x26704] = function(S)
        -- 0x00026704 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026708 JAL
        S.R1 = 0x2670c
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x26704] = 2

EsoDoom.AotBlocks[0x2670c] = function(S)
        -- 0x0002670c LH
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
        -- 0x00026710 LUI
        S.R15 = 0x26000
        -- 0x00026714 ADDI
        S.R15 = BitAnd((S.R15 + (1504)), 0xFFFFFFFF)
        -- 0x00026718 SW
        S.mem[(S.R8 + (12))] = S.R9
        -- 0x0002671c SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00026720 SW
        S.mem[(S.R8 + (20))] = S.R11
        -- 0x00026724 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00026728 JAL
        S.R1 = 0x2672c
        S.pc = 0x35c50
        return
end
EsoDoom.AotBlockInsnCounts[0x2670c] = 8

EsoDoom.AotBlocks[0x2672c] = function(S)
        -- 0x0002672c ADDI
        S.R15 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x00026730 SW
        S.mem[(S.R8 + (28))] = S.R15
        -- 0x00026734 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00026738 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x0002673c SW
        S.mem[(S.R8 + (24))] = S.R10
        -- 0x00026740 JAL
        S.R1 = 0x26744
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2672c] = 6

EsoDoom.AotBlocks[0x26744] = function(S)
        -- 0x00026744 LW
        S.R15 = S.mem[(S.R8 + (28))] or 0
        -- 0x00026748 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002674c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00026750 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00026754 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00026758 SW
        S.mem[(S.R8 + (16))] = S.R10
        -- 0x0002675c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00026760 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00026764 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26744] = 9

EsoDoom.AotBlocks[0x26768] = function(S)
        -- 0x00026768 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002676c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00026770 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00026774 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026778 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0002677c ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00026780 ADDI
        S.R19 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00026784 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00026788 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002678c ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x00026790 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00026794 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00026798 JAL
        S.R1 = 0x2679c
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x26768] = 13

EsoDoom.AotBlocks[0x2679c] = function(S)
        -- 0x0002679c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000267a0 JAL
        S.R1 = 0x267a4
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x2679c] = 2

EsoDoom.AotBlocks[0x267a4] = function(S)
        -- 0x000267a4 LH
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
        -- 0x000267a8 LUI
        S.R15 = 0x26000
        -- 0x000267ac ADDI
        S.R15 = BitAnd((S.R15 + (1220)), 0xFFFFFFFF)
        -- 0x000267b0 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000267b4 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x000267b8 SW
        S.mem[(S.R8 + (28))] = S.R18
        -- 0x000267bc SW
        S.mem[(S.R8 + (12))] = S.R9
        -- 0x000267c0 SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x000267c4 SW
        S.mem[(S.R8 + (24))] = S.R11
        -- 0x000267c8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000267cc JAL
        S.R1 = 0x267d0
        S.pc = 0x35c50
        return
end
EsoDoom.AotBlockInsnCounts[0x267a4] = 11

EsoDoom.AotBlocks[0x267d0] = function(S)
        -- 0x000267d0 LW
        S.R15 = S.mem[(S.R8 + (24))] or 0
        -- 0x000267d4 BNE
        if S.R10 ~= S.R15 then S.pc = 0x267dc else S.pc = 0x267d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x267d0] = 2

EsoDoom.AotBlocks[0x267d8] = function(S)
        -- 0x000267d8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000267dc SW
        S.mem[(S.R8 + (20))] = S.R10
        -- 0x000267e0 SH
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
        -- 0x000267e4 BEQ
        if S.R19 == S.R0 then S.pc = 0x2680c else S.pc = 0x267e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x267d8] = 4

EsoDoom.AotBlocks[0x267dc] = function(S)
        -- 0x000267dc SW
        S.mem[(S.R8 + (20))] = S.R10
        -- 0x000267e0 SH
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
        -- 0x000267e4 BEQ
        if S.R19 == S.R0 then S.pc = 0x2680c else S.pc = 0x267e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x267dc] = 3

EsoDoom.AotBlocks[0x267e8] = function(S)
        -- 0x000267e8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000267ec LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000267f0 SW
        S.mem[(S.R8 + (16))] = S.R10
        -- 0x000267f4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000267f8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000267fc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00026800 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026804 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026808 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x267e8] = 9

EsoDoom.AotBlocks[0x26808] = function(S)
        -- 0x00026808 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26808] = 1

EsoDoom.AotBlocks[0x2680c] = function(S)
        -- 0x0002680c JAL
        S.R1 = 0x26810
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2680c] = 1

EsoDoom.AotBlocks[0x26810] = function(S)
        -- 0x00026810 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7)
        -- 0x00026814 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00026818 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002681c SW
        S.mem[(S.R8 + (16))] = S.R10
        -- 0x00026820 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00026824 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00026828 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002682c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026830 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026834 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26810] = 10

EsoDoom.AotBlocks[0x26838] = function(S)
        -- 0x00026838 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002683c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00026840 LUI
        S.R22 = 0x26000
        -- 0x00026844 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00026848 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002684c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00026850 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00026854 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00026858 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002685c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00026860 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00026864 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026868 ADDI
        S.R22 = BitAnd((S.R22 + (1220)), 0xFFFFFFFF)
        -- 0x0002686c ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00026870 ADDI
        S.R20 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00026874 ADDI
        S.R23 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00026878 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002687c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00026880 JAL
        S.R1 = 0x26884
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x26838] = 19

EsoDoom.AotBlocks[0x26878] = function(S)
        -- 0x00026878 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002687c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00026880 JAL
        S.R1 = 0x26884
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x26878] = 3

EsoDoom.AotBlocks[0x26884] = function(S)
        -- 0x00026884 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026888 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26914 else S.pc = 0x2688c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26884] = 2

EsoDoom.AotBlocks[0x2688c] = function(S)
        -- 0x0002688c MUL
        do local a = S.R8; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00026890 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00026894 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00026898 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x0002689c BNE
        if S.R15 ~= S.R0 then S.pc = 0x26878 else S.pc = 0x268a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2688c] = 5

EsoDoom.AotBlocks[0x268a0] = function(S)
        -- 0x000268a0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000268a4 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000268a8 ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x000268ac JAL
        S.R1 = 0x268b0
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x268a0] = 4

EsoDoom.AotBlocks[0x268b0] = function(S)
        -- 0x000268b0 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000268b4 JAL
        S.R1 = 0x268b8
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x268b0] = 2

EsoDoom.AotBlocks[0x268b8] = function(S)
        -- 0x000268b8 LH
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
        -- 0x000268bc ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000268c0 SW
        S.mem[(S.R18 + (32))] = S.R15
        -- 0x000268c4 SW
        S.mem[(S.R18 + (12))] = S.R9
        -- 0x000268c8 SW
        S.mem[(S.R18 + (28))] = S.R23
        -- 0x000268cc SW
        S.mem[(S.R18 + (8))] = S.R22
        -- 0x000268d0 SW
        S.mem[(S.R18 + (24))] = S.R11
        -- 0x000268d4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000268d8 JAL
        S.R1 = 0x268dc
        S.pc = 0x35c50
        return
end
EsoDoom.AotBlockInsnCounts[0x268b8] = 9

EsoDoom.AotBlocks[0x268dc] = function(S)
        -- 0x000268dc LW
        S.R15 = S.mem[(S.R18 + (24))] or 0
        -- 0x000268e0 BNE
        if S.R10 ~= S.R15 then S.pc = 0x268e8 else S.pc = 0x268e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x268dc] = 2

EsoDoom.AotBlocks[0x268e4] = function(S)
        -- 0x000268e4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000268e8 SW
        S.mem[(S.R18 + (20))] = S.R10
        -- 0x000268ec SH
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
        -- 0x000268f0 JAL
        S.R1 = 0x268f4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x268e4] = 4

EsoDoom.AotBlocks[0x268e8] = function(S)
        -- 0x000268e8 SW
        S.mem[(S.R18 + (20))] = S.R10
        -- 0x000268ec SH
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
        -- 0x000268f0 JAL
        S.R1 = 0x268f4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x268e8] = 3

EsoDoom.AotBlocks[0x268f4] = function(S)
        -- 0x000268f4 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7)
        -- 0x000268f8 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000268fc SW
        S.mem[(S.R18 + (16))] = S.R10
        -- 0x00026900 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00026904 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00026908 JAL
        S.R1 = 0x2690c
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x268f4] = 6

EsoDoom.AotBlocks[0x2690c] = function(S)
        -- 0x0002690c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026910 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2688c else S.pc = 0x26914 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2690c] = 2

EsoDoom.AotBlocks[0x26914] = function(S)
        -- 0x00026914 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00026918 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002691c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00026920 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00026924 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026928 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002692c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00026930 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00026934 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026938 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002693c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26914] = 11

EsoDoom.AotBlocks[0x26940] = function(S)
        -- 0x00026940 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00026944 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00026948 LW
        S.R13 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0002694c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00026950 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26a04 else S.pc = 0x26954 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26940] = 5

EsoDoom.AotBlocks[0x26954] = function(S)
        -- 0x00026954 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00026958 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0002695c SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00026960 LW
        S.R8 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00026964 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00026968 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0002696c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026970 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026974 JAL
        S.pc = 0x26984
        return
end
EsoDoom.AotBlockInsnCounts[0x26954] = 9

EsoDoom.AotBlocks[0x26968] = function(S)
        -- 0x00026968 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0002696c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026970 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026974 JAL
        S.pc = 0x26984
        return
end
EsoDoom.AotBlockInsnCounts[0x26968] = 4

EsoDoom.AotBlocks[0x26978] = function(S)
        -- 0x00026978 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0002697c ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00026980 BGE
        do local a = S.R18; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x269f0 else S.pc = 0x26984 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26978] = 3

EsoDoom.AotBlocks[0x26984] = function(S)
        -- 0x00026984 LH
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
        -- 0x00026988 LH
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
        -- 0x0002698c BNE
        if S.R14 ~= S.R15 then S.pc = 0x26978 else S.pc = 0x26990 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26984] = 3

EsoDoom.AotBlocks[0x26990] = function(S)
        -- 0x00026990 LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x00026994 LH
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
        -- 0x00026998 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x269e0 else S.pc = 0x2699c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26990] = 3

EsoDoom.AotBlocks[0x2699c] = function(S)
        -- 0x0002699c ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000269a0 LW
        S.R15 = S.mem[(S.R8 + (84))] or 0
        -- 0x000269a4 SLLI
        S.R14 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x000269a8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000269ac ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000269b0 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x000269b4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000269b8 JAL
        S.R1 = 0x269bc
        S.pc = 0x35910
        return
end
EsoDoom.AotBlockInsnCounts[0x2699c] = 8

EsoDoom.AotBlocks[0x269a0] = function(S)
        -- 0x000269a0 LW
        S.R15 = S.mem[(S.R8 + (84))] or 0
        -- 0x000269a4 SLLI
        S.R14 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x000269a8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000269ac ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000269b0 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x000269b4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000269b8 JAL
        S.R1 = 0x269bc
        S.pc = 0x35910
        return
end
EsoDoom.AotBlockInsnCounts[0x269a0] = 7

EsoDoom.AotBlocks[0x269bc] = function(S)
        -- 0x000269bc BEQ
        if S.R10 == S.R0 then S.pc = 0x269cc else S.pc = 0x269c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x269bc] = 1

EsoDoom.AotBlocks[0x269c0] = function(S)
        -- 0x000269c0 LH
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
        -- 0x000269c4 BGE
        do local a = S.R15; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x269cc else S.pc = 0x269c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x269c0] = 2

EsoDoom.AotBlocks[0x269c8] = function(S)
        -- 0x000269c8 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000269cc LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x000269d0 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x269a0 else S.pc = 0x269d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x269c8] = 3

EsoDoom.AotBlocks[0x269cc] = function(S)
        -- 0x000269cc LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x000269d0 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x269a0 else S.pc = 0x269d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x269cc] = 2

EsoDoom.AotBlocks[0x269d4] = function(S)
        -- 0x000269d4 LW
        S.R13 = S.mem[(S.R3 + (-188))] or 0
        -- 0x000269d8 SLLI
        S.R19 = BitAnd((S.R19 * 65536), 0xFFFFFFFF)
        -- 0x000269dc SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x000269e0 SH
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
        -- 0x000269e4 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x000269e8 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x000269ec BLT
        do local a = S.R18; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26984 else S.pc = 0x269f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x269d4] = 7

EsoDoom.AotBlocks[0x269e0] = function(S)
        -- 0x000269e0 SH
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
        -- 0x000269e4 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x000269e8 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x000269ec BLT
        do local a = S.R18; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26984 else S.pc = 0x269f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x269e0] = 4

EsoDoom.AotBlocks[0x269f0] = function(S)
        -- 0x000269f0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000269f4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000269f8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000269fc LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026a00 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00026a04 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026a08 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00026a0c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026a10 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x269f0] = 9

EsoDoom.AotBlocks[0x26a04] = function(S)
        -- 0x00026a04 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026a08 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00026a0c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026a10 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26a04] = 4

EsoDoom.AotBlocks[0x26a14] = function(S)
        -- 0x00026a14 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00026a18 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00026a1c LW
        S.R13 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00026a20 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00026a24 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26a8c else S.pc = 0x26a28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26a14] = 5

EsoDoom.AotBlocks[0x26a28] = function(S)
        -- 0x00026a28 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00026a2c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00026a30 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00026a34 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00026a38 LW
        S.R8 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00026a3c ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00026a40 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026a44 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026a48 JAL
        S.pc = 0x26a58
        return
end
EsoDoom.AotBlockInsnCounts[0x26a28] = 9

EsoDoom.AotBlocks[0x26a4c] = function(S)
        -- 0x00026a4c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00026a50 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00026a54 BGE
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26a7c else S.pc = 0x26a58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26a4c] = 3

EsoDoom.AotBlocks[0x26a58] = function(S)
        -- 0x00026a58 LH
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
        -- 0x00026a5c LH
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
        -- 0x00026a60 BNE
        if S.R14 ~= S.R15 then S.pc = 0x26a4c else S.pc = 0x26a64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26a58] = 3

EsoDoom.AotBlocks[0x26a64] = function(S)
        -- 0x00026a64 BEQ
        if S.R19 == S.R0 then S.pc = 0x26a9c else S.pc = 0x26a68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26a64] = 1

EsoDoom.AotBlocks[0x26a68] = function(S)
        -- 0x00026a68 ADDI
        S.R15 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00026a6c SH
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
        -- 0x00026a70 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00026a74 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00026a78 BLT
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26a58 else S.pc = 0x26a7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26a68] = 5

EsoDoom.AotBlocks[0x26a70] = function(S)
        -- 0x00026a70 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00026a74 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00026a78 BLT
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26a58 else S.pc = 0x26a7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26a70] = 3

EsoDoom.AotBlocks[0x26a7c] = function(S)
        -- 0x00026a7c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00026a80 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00026a84 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026a88 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00026a8c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026a90 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00026a94 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026a98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26a7c] = 8

EsoDoom.AotBlocks[0x26a8c] = function(S)
        -- 0x00026a8c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026a90 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00026a94 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026a98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26a8c] = 4

EsoDoom.AotBlocks[0x26a9c] = function(S)
        -- 0x00026a9c LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x00026aa0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26af4 else S.pc = 0x26aa4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26a9c] = 2

EsoDoom.AotBlocks[0x26aa4] = function(S)
        -- 0x00026aa4 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00026aa8 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026aac LW
        S.R15 = S.mem[(S.R8 + (84))] or 0
        -- 0x00026ab0 SLLI
        S.R14 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00026ab4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00026ab8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00026abc LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00026ac0 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00026ac4 JAL
        S.R1 = 0x26ac8
        S.pc = 0x35910
        return
end
EsoDoom.AotBlockInsnCounts[0x26aa4] = 9

EsoDoom.AotBlocks[0x26aac] = function(S)
        -- 0x00026aac LW
        S.R15 = S.mem[(S.R8 + (84))] or 0
        -- 0x00026ab0 SLLI
        S.R14 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00026ab4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00026ab8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00026abc LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00026ac0 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00026ac4 JAL
        S.R1 = 0x26ac8
        S.pc = 0x35910
        return
end
EsoDoom.AotBlockInsnCounts[0x26aac] = 7

EsoDoom.AotBlocks[0x26ac8] = function(S)
        -- 0x00026ac8 BEQ
        if S.R10 == S.R0 then S.pc = 0x26ad8 else S.pc = 0x26acc end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ac8] = 1

EsoDoom.AotBlocks[0x26acc] = function(S)
        -- 0x00026acc LH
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
        -- 0x00026ad0 BGE
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26ad8 else S.pc = 0x26ad4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26acc] = 2

EsoDoom.AotBlocks[0x26ad4] = function(S)
        -- 0x00026ad4 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00026ad8 LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x00026adc BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26aac else S.pc = 0x26ae0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ad4] = 3

EsoDoom.AotBlocks[0x26ad8] = function(S)
        -- 0x00026ad8 LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x00026adc BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26aac else S.pc = 0x26ae0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ad8] = 2

EsoDoom.AotBlocks[0x26ae0] = function(S)
        -- 0x00026ae0 ADDI
        S.R15 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00026ae4 LW
        S.R13 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00026ae8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00026aec SH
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
        -- 0x00026af0 JAL
        S.pc = 0x26a70
        return
end
EsoDoom.AotBlockInsnCounts[0x26ae0] = 5

EsoDoom.AotBlocks[0x26af4] = function(S)
        -- 0x00026af4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026af8 SH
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
        -- 0x00026afc JAL
        S.pc = 0x26a70
        return
end
EsoDoom.AotBlockInsnCounts[0x26af4] = 3

EsoDoom.AotBlocks[0x26b00] = function(S)
        -- 0x00026b00 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00026b04 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00026b08 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026b0c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026b10 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00026b14 ADDI
        S.R10 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x00026b18 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00026b1c SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00026b20 JAL
        S.R1 = 0x26b24
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x26b00] = 9

EsoDoom.AotBlocks[0x26b24] = function(S)
        -- 0x00026b24 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026b28 JAL
        S.R1 = 0x26b2c
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x26b24] = 2

EsoDoom.AotBlocks[0x26b2c] = function(S)
        -- 0x00026b2c LH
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
        -- 0x00026b30 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00026b34 SW
        S.mem[(S.R9 + (12))] = S.R8
        -- 0x00026b38 JAL
        S.R1 = 0x26b3c
        S.pc = 0x35c50
        return
end
EsoDoom.AotBlockInsnCounts[0x26b2c] = 4

EsoDoom.AotBlocks[0x26b3c] = function(S)
        -- 0x00026b3c LH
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
        -- 0x00026b40 LUI
        S.R15 = 0x26000
        -- 0x00026b44 ADDI
        S.R15 = BitAnd((S.R15 + (1288)), 0xFFFFFFFF)
        -- 0x00026b48 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00026b4c SW
        S.mem[(S.R9 + (16))] = S.R10
        -- 0x00026b50 SW
        S.mem[(S.R9 + (20))] = S.R13
        -- 0x00026b54 SW
        S.mem[(S.R9 + (8))] = S.R15
        -- 0x00026b58 SW
        S.mem[(S.R9 + (24))] = S.R14
        -- 0x00026b5c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026b60 SH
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
        -- 0x00026b64 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00026b68 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00026b6c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00026b70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26b3c] = 14

EsoDoom.AotBlocks[0x26b74] = function(S)
        -- 0x00026b74 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00026b78 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00026b7c BEQ
        if S.R15 == S.R0 then S.pc = 0x26bf4 else S.pc = 0x26b80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26b74] = 3

EsoDoom.AotBlocks[0x26b80] = function(S)
        -- 0x00026b80 LW
        S.R12 = S.mem[(S.R3 + (-328))] or 0
        -- 0x00026b84 LW
        S.R11 = S.mem[(S.R3 + (-336))] or 0
        -- 0x00026b88 LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x00026b8c LW
        S.R13 = S.mem[(S.R12 + (64))] or 0
        -- 0x00026b90 LW
        S.R14 = S.mem[(S.R10 + (64))] or 0
        -- 0x00026b94 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00026b98 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00026b9c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26bec else S.pc = 0x26ba0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26b80] = 8

EsoDoom.AotBlocks[0x26ba0] = function(S)
        -- 0x00026ba0 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26bf4 else S.pc = 0x26ba4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ba0] = 1

EsoDoom.AotBlocks[0x26ba4] = function(S)
        -- 0x00026ba4 LW
        S.R13 = S.mem[(S.R3 + (-340))] or 0
        -- 0x00026ba8 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x00026bac SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00026bb0 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26bfc else S.pc = 0x26bb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ba4] = 4

EsoDoom.AotBlocks[0x26bb4] = function(S)
        -- 0x00026bb4 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26bf4 else S.pc = 0x26bb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26bb4] = 1

EsoDoom.AotBlocks[0x26bb8] = function(S)
        -- 0x00026bb8 BEQ
        if S.R12 == S.R10 then S.pc = 0x26bf4 else S.pc = 0x26bbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x26bb8] = 1

EsoDoom.AotBlocks[0x26bbc] = function(S)
        -- 0x00026bbc LW
        S.R15 = S.mem[(S.R12 + (132))] or 0
        -- 0x00026bc0 BEQ
        if S.R15 == S.R0 then S.pc = 0x26c04 else S.pc = 0x26bc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26bbc] = 2

EsoDoom.AotBlocks[0x26bc4] = function(S)
        -- 0x00026bc4 LUI
        S.R13 = 0x2000
        -- 0x00026bc8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00026bcc ADDI
        S.R13 = BitAnd((S.R13 + (1808)), 0xFFFFFFFF)
        -- 0x00026bd0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00026bd4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00026bd8 JAL
        S.R1 = 0x26bdc
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x26bc4] = 6

EsoDoom.AotBlocks[0x26bdc] = function(S)
        -- 0x00026bdc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026be0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026be4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00026be8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26bdc] = 4

EsoDoom.AotBlocks[0x26bec] = function(S)
        -- 0x00026bec SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00026bf0 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26ba4 else S.pc = 0x26bf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26bec] = 2

EsoDoom.AotBlocks[0x26bf4] = function(S)
        -- 0x00026bf4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026bf8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26bf4] = 2

EsoDoom.AotBlocks[0x26bfc] = function(S)
        -- 0x00026bfc SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00026c00 JAL
        S.pc = 0x26bb4
        return
end
EsoDoom.AotBlockInsnCounts[0x26bfc] = 2

EsoDoom.AotBlocks[0x26c04] = function(S)
        -- 0x00026c04 LW
        S.R14 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00026c08 ADDI
        S.R15 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00026c0c BEQ
        if S.R14 == S.R15 then S.pc = 0x26bc4 else S.pc = 0x26c10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c04] = 3

EsoDoom.AotBlocks[0x26c08] = function(S)
        -- 0x00026c08 ADDI
        S.R15 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00026c0c BEQ
        if S.R14 == S.R15 then S.pc = 0x26bc4 else S.pc = 0x26c10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c08] = 2

EsoDoom.AotBlocks[0x26c10] = function(S)
        -- 0x00026c10 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026c14 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c10] = 2

EsoDoom.AotBlocks[0x26c18] = function(S)
        -- 0x00026c18 LUI
        S.R15 = 0x499000
        -- 0x00026c1c ADDI
        S.R15 = BitAnd((S.R15 + (-604)), 0xFFFFFFFF)
        -- 0x00026c20 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00026c24 LW
        S.R14 = S.mem[(S.R10 + (36))] or 0
        -- 0x00026c28 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26c50 else S.pc = 0x26c2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c18] = 5

EsoDoom.AotBlocks[0x26c2c] = function(S)
        -- 0x00026c2c LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x00026c30 LW
        S.R14 = S.mem[(S.R10 + (40))] or 0
        -- 0x00026c34 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26c50 else S.pc = 0x26c38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c2c] = 3

EsoDoom.AotBlocks[0x26c38] = function(S)
        -- 0x00026c38 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00026c3c LW
        S.R14 = S.mem[(S.R10 + (32))] or 0
        -- 0x00026c40 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26c50 else S.pc = 0x26c44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c38] = 3

EsoDoom.AotBlocks[0x26c44] = function(S)
        -- 0x00026c44 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x00026c48 LW
        S.R14 = S.mem[(S.R10 + (28))] or 0
        -- 0x00026c4c BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26c58 else S.pc = 0x26c50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c44] = 3

EsoDoom.AotBlocks[0x26c50] = function(S)
        -- 0x00026c50 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026c54 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c50] = 2

EsoDoom.AotBlocks[0x26c58] = function(S)
        -- 0x00026c58 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00026c5c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026c60 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00026c64 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00026c68 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00026c6c JAL
        S.R1 = 0x26c70
        S.pc = 0x286f0
        return
end
EsoDoom.AotBlockInsnCounts[0x26c58] = 6

EsoDoom.AotBlocks[0x26c6c] = function(S)
        -- 0x00026c6c JAL
        S.R1 = 0x26c70
        S.pc = 0x286f0
        return
end
EsoDoom.AotBlockInsnCounts[0x26c6c] = 1

EsoDoom.AotBlocks[0x26c70] = function(S)
        -- 0x00026c70 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00026c74 BEQ
        if S.R10 == S.R13 then S.pc = 0x26c88 else S.pc = 0x26c78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c70] = 2

EsoDoom.AotBlocks[0x26c78] = function(S)
        -- 0x00026c78 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026c7c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026c80 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026c84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c78] = 4

EsoDoom.AotBlocks[0x26c7c] = function(S)
        -- 0x00026c7c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026c80 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026c84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c7c] = 3

EsoDoom.AotBlocks[0x26c88] = function(S)
        -- 0x00026c88 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026c8c LW
        S.R13 = S.mem[(S.R14 + (52))] or 0
        -- 0x00026c90 BEQ
        if S.R13 == S.R0 then S.pc = 0x26d88 else S.pc = 0x26c94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c88] = 3

EsoDoom.AotBlocks[0x26c94] = function(S)
        -- 0x00026c94 LW
        S.R13 = S.mem[(S.R3 + (-328))] or 0
        -- 0x00026c98 LW
        S.R12 = S.mem[(S.R13 + (104))] or 0
        -- 0x00026c9c SLLI
        S.R11 = BitAnd((S.R12 * 32768), 0xFFFFFFFF)
        -- 0x00026ca0 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26cb8 else S.pc = 0x26ca4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26c94] = 4

EsoDoom.AotBlocks[0x26ca4] = function(S)
        -- 0x00026ca4 LH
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
        -- 0x00026ca8 ANDI
        S.R11 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00026cac BNE
        if S.R11 ~= S.R0 then S.pc = 0x26d88 else S.pc = 0x26cb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ca4] = 3

EsoDoom.AotBlocks[0x26cb0] = function(S)
        -- 0x00026cb0 LW
        S.R13 = S.mem[(S.R13 + (132))] or 0
        -- 0x00026cb4 BEQ
        if S.R13 == S.R0 then S.pc = 0x26d80 else S.pc = 0x26cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26cb0] = 2

EsoDoom.AotBlocks[0x26cb8] = function(S)
        -- 0x00026cb8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00026cbc SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00026cc0 JAL
        S.R1 = 0x26cc4
        S.pc = 0x28a30
        return
end
EsoDoom.AotBlockInsnCounts[0x26cb8] = 3

EsoDoom.AotBlocks[0x26cc4] = function(S)
        -- 0x00026cc4 LW
        S.R12 = S.mem[(S.R3 + (-304))] or 0
        -- 0x00026cc8 LW
        S.R11 = S.mem[(S.R3 + (-352))] or 0
        -- 0x00026ccc LUI
        S.R15 = 0x499000
        -- 0x00026cd0 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026cd4 ADDI
        S.R15 = BitAnd((S.R15 + (-604)), 0xFFFFFFFF)
        -- 0x00026cd8 BGE
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26ce4 else S.pc = 0x26cdc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26cc4] = 6

EsoDoom.AotBlocks[0x26cdc] = function(S)
        -- 0x00026cdc SW
        S.mem[(S.R3 + (-352))] = S.R12
        -- 0x00026ce0 SW
        S.mem[(S.R3 + (-360))] = S.R14
        -- 0x00026ce4 LW
        S.R12 = S.mem[(S.R3 + (-308))] or 0
        -- 0x00026ce8 LW
        S.R11 = S.mem[(S.R3 + (-348))] or 0
        -- 0x00026cec BGE
        do local a = S.R11; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26cf4 else S.pc = 0x26cf0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26cdc] = 5

EsoDoom.AotBlocks[0x26ce4] = function(S)
        -- 0x00026ce4 LW
        S.R12 = S.mem[(S.R3 + (-308))] or 0
        -- 0x00026ce8 LW
        S.R11 = S.mem[(S.R3 + (-348))] or 0
        -- 0x00026cec BGE
        do local a = S.R11; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26cf4 else S.pc = 0x26cf0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ce4] = 3

EsoDoom.AotBlocks[0x26cf0] = function(S)
        -- 0x00026cf0 SW
        S.mem[(S.R3 + (-348))] = S.R12
        -- 0x00026cf4 LW
        S.R12 = S.mem[(S.R3 + (-316))] or 0
        -- 0x00026cf8 LW
        S.R11 = S.mem[(S.R3 + (-356))] or 0
        -- 0x00026cfc BGE
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26d04 else S.pc = 0x26d00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26cf0] = 4

EsoDoom.AotBlocks[0x26cf4] = function(S)
        -- 0x00026cf4 LW
        S.R12 = S.mem[(S.R3 + (-316))] or 0
        -- 0x00026cf8 LW
        S.R11 = S.mem[(S.R3 + (-356))] or 0
        -- 0x00026cfc BGE
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26d04 else S.pc = 0x26d00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26cf4] = 3

EsoDoom.AotBlocks[0x26d00] = function(S)
        -- 0x00026d00 SW
        S.mem[(S.R3 + (-356))] = S.R12
        -- 0x00026d04 LH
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
        -- 0x00026d08 BEQ
        if S.R13 == S.R0 then S.pc = 0x26c78 else S.pc = 0x26d0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d00] = 3

EsoDoom.AotBlocks[0x26d04] = function(S)
        -- 0x00026d04 LH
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
        -- 0x00026d08 BEQ
        if S.R13 == S.R0 then S.pc = 0x26c78 else S.pc = 0x26d0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d04] = 2

EsoDoom.AotBlocks[0x26d0c] = function(S)
        -- 0x00026d0c LW
        S.R12 = S.mem[(S.R3 + (-364))] or 0
        -- 0x00026d10 LUI
        S.R13 = 0x499000
        -- 0x00026d14 ADDI
        S.R13 = BitAnd((S.R13 + (-684)), 0xFFFFFFFF)
        -- 0x00026d18 SLLI
        S.R11 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00026d1c ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00026d20 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00026d24 SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x00026d28 SW
        S.mem[(S.R3 + (-364))] = S.R12
        -- 0x00026d2c ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00026d30 BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26c78 else S.pc = 0x26d34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d0c] = 10

EsoDoom.AotBlocks[0x26d34] = function(S)
        -- 0x00026d34 LW
        S.R11 = S.mem[(S.R3 + (-444))] or 0
        -- 0x00026d38 BEQ
        if S.R11 == S.R0 then S.pc = 0x26da0 else S.pc = 0x26d3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d34] = 2

EsoDoom.AotBlocks[0x26d3c] = function(S)
        -- 0x00026d3c LW
        S.R13 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00026d40 ADDI
        S.R10 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x00026d44 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00026d48 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 6), 0xFFFFFFFF)
        -- 0x00026d4c SLLI
        S.R13 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00026d50 SUB
        S.R14 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00026d54 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00026d58 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00026d5c BEQ
        if S.R12 == S.R10 then S.pc = 0x26df8 else S.pc = 0x26d60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d3c] = 9

EsoDoom.AotBlocks[0x26d60] = function(S)
        -- 0x00026d60 BLT
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26d90 else S.pc = 0x26d64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d60] = 1

EsoDoom.AotBlocks[0x26d64] = function(S)
        -- 0x00026d64 ADDI
        S.R13 = BitAnd((S.R12 + (-9)), 0xFFFFFFFF)
        -- 0x00026d68 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00026d6c BLTU
        if S.R11 < S.R13 then S.pc = 0x26de0 else S.pc = 0x26d70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d64] = 3

EsoDoom.AotBlocks[0x26d6c] = function(S)
        -- 0x00026d6c BLTU
        if S.R11 < S.R13 then S.pc = 0x26de0 else S.pc = 0x26d70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d6c] = 1

EsoDoom.AotBlocks[0x26d70] = function(S)
        -- 0x00026d70 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00026d74 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00026d78 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x00026d7c JAL
        S.pc = 0x26c78
        return
end
EsoDoom.AotBlockInsnCounts[0x26d70] = 4

EsoDoom.AotBlocks[0x26d80] = function(S)
        -- 0x00026d80 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x00026d84 BEQ
        if S.R12 == S.R0 then S.pc = 0x26cb8 else S.pc = 0x26d88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d80] = 2

EsoDoom.AotBlocks[0x26d88] = function(S)
        -- 0x00026d88 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026d8c JAL
        S.pc = 0x26c7c
        return
end
EsoDoom.AotBlockInsnCounts[0x26d88] = 2

EsoDoom.AotBlocks[0x26d90] = function(S)
        -- 0x00026d90 ADDI
        S.R15 = BitAnd((S.R0 + (14)), 0xFFFFFFFF)
        -- 0x00026d94 BNE
        if S.R12 ~= S.R15 then S.pc = 0x26de0 else S.pc = 0x26d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26d90] = 2

EsoDoom.AotBlocks[0x26d98] = function(S)
        -- 0x00026d98 SW
        S.mem[(S.R3 + (-440))] = S.R14
        -- 0x00026d9c JAL
        S.pc = 0x26c78
        return
end
EsoDoom.AotBlockInsnCounts[0x26d98] = 2

EsoDoom.AotBlocks[0x26da0] = function(S)
        -- 0x00026da0 LUI
        S.R10 = 0x69000
        -- 0x00026da4 ADDI
        S.R10 = BitAnd((S.R10 + (1804)), 0xFFFFFFFF)
        -- 0x00026da8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026dac SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00026db0 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00026db4 LUI
        S.R8 = 0x499000
        -- 0x00026db8 JAL
        S.R1 = 0x26dbc
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x26da0] = 7

EsoDoom.AotBlocks[0x26dbc] = function(S)
        -- 0x00026dbc LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026dc0 ADDI
        S.R15 = BitAnd((S.R8 + (-604)), 0xFFFFFFFF)
        -- 0x00026dc4 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26e00 else S.pc = 0x26dc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26dbc] = 3

EsoDoom.AotBlocks[0x26dc8] = function(S)
        -- 0x00026dc8 LUI
        S.R11 = 0x1c0a000
        -- 0x00026dcc ADDI
        S.R11 = BitAnd((S.R11 + (-872)), 0xFFFFFFFF)
        -- 0x00026dd0 LW
        S.R12 = S.mem[(S.R3 + (-364))] or 0
        -- 0x00026dd4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00026dd8 SW
        S.mem[(S.R3 + (-444))] = S.R11
        -- 0x00026ddc JAL
        S.pc = 0x26d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x26dc8] = 6

EsoDoom.AotBlocks[0x26de0] = function(S)
        -- 0x00026de0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00026de4 LUI
        S.R11 = 0x69000
        -- 0x00026de8 ADDI
        S.R11 = BitAnd((S.R11 + (1816)), 0xFFFFFFFF)
        -- 0x00026dec LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00026df0 JAL
        S.R1 = 0x26df4
        S.pc = 0x524ac
        return
end
EsoDoom.AotBlockInsnCounts[0x26de0] = 5

EsoDoom.AotBlocks[0x26df4] = function(S)
        -- 0x00026df4 JAL
        S.pc = 0x26c78
        return
end
EsoDoom.AotBlockInsnCounts[0x26df4] = 1

EsoDoom.AotBlocks[0x26df8] = function(S)
        -- 0x00026df8 SW
        S.mem[(S.R3 + (-436))] = S.R14
        -- 0x00026dfc JAL
        S.pc = 0x26c78
        return
end
EsoDoom.AotBlockInsnCounts[0x26df8] = 2

EsoDoom.AotBlocks[0x26e00] = function(S)
        -- 0x00026e00 LW
        S.R11 = S.mem[(S.R3 + (-616))] or 0
        -- 0x00026e04 ADDI
        S.R12 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00026e08 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00026e0c ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x00026e10 LW
        S.R10 = S.mem[(S.R11 + (0))] or 0
        -- 0x00026e14 ADDI
        S.R11 = BitAnd((S.R3 + (-444)), 0xFFFFFFFF)
        -- 0x00026e18 JAL
        S.R1 = 0x26e1c
        S.pc = 0x1f2d8
        return
end
EsoDoom.AotBlockInsnCounts[0x26e00] = 7

EsoDoom.AotBlocks[0x26e1c] = function(S)
        -- 0x00026e1c ADDI
        S.R15 = BitAnd((S.R8 + (-604)), 0xFFFFFFFF)
        -- 0x00026e20 LW
        S.R11 = S.mem[(S.R3 + (-444))] or 0
        -- 0x00026e24 LW
        S.R12 = S.mem[(S.R3 + (-364))] or 0
        -- 0x00026e28 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026e2c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00026e30 JAL
        S.pc = 0x26d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x26e1c] = 6

EsoDoom.AotBlocks[0x26e34] = function(S)
        -- 0x00026e34 LW
        S.R13 = S.mem[(S.R10 + (104))] or 0
        -- 0x00026e38 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x7)
        -- 0x00026e3c BEQ
        if S.R15 == S.R0 then S.pc = 0x26ef8 else S.pc = 0x26e40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e34] = 3

EsoDoom.AotBlocks[0x26e40] = function(S)
        -- 0x00026e40 LW
        S.R11 = S.mem[(S.R3 + (-328))] or 0
        -- 0x00026e44 LW
        S.R17 = S.mem[(S.R3 + (-336))] or 0
        -- 0x00026e48 LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x00026e4c LW
        S.R12 = S.mem[(S.R11 + (64))] or 0
        -- 0x00026e50 LW
        S.R14 = S.mem[(S.R10 + (64))] or 0
        -- 0x00026e54 SUB
        S.R15 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x00026e58 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00026e5c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26f04 else S.pc = 0x26e60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e40] = 8

EsoDoom.AotBlocks[0x26e60] = function(S)
        -- 0x00026e60 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26ef8 else S.pc = 0x26e64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e60] = 1

EsoDoom.AotBlocks[0x26e64] = function(S)
        -- 0x00026e64 LW
        S.R12 = S.mem[(S.R3 + (-340))] or 0
        -- 0x00026e68 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x00026e6c SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00026e70 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26f10 else S.pc = 0x26e74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e64] = 4

EsoDoom.AotBlocks[0x26e6c] = function(S)
        -- 0x00026e6c SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00026e70 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26f10 else S.pc = 0x26e74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e6c] = 2

EsoDoom.AotBlocks[0x26e74] = function(S)
        -- 0x00026e74 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26ef8 else S.pc = 0x26e78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e74] = 1

EsoDoom.AotBlocks[0x26e78] = function(S)
        -- 0x00026e78 BEQ
        if S.R11 == S.R10 then S.pc = 0x26ef8 else S.pc = 0x26e7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e78] = 1

EsoDoom.AotBlocks[0x26e7c] = function(S)
        -- 0x00026e7c LW
        S.R14 = S.mem[(S.R11 + (104))] or 0
        -- 0x00026e80 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00026e84 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00026e88 SLLI
        S.R12 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00026e8c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00026e90 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26f5c else S.pc = 0x26e94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e7c] = 6

EsoDoom.AotBlocks[0x26e94] = function(S)
        -- 0x00026e94 SLLI
        S.R12 = BitAnd((S.R14 * 32768), 0xFFFFFFFF)
        -- 0x00026e98 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26f2c else S.pc = 0x26e9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e94] = 2

EsoDoom.AotBlocks[0x26e9c] = function(S)
        -- 0x00026e9c LW
        S.R10 = S.mem[(S.R10 + (20))] or 0
        -- 0x00026ea0 LW
        S.R12 = S.mem[(S.R15 + (68))] or 0
        -- 0x00026ea4 LW
        S.R14 = S.mem[(S.R11 + (20))] or 0
        -- 0x00026ea8 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00026eac BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26f18 else S.pc = 0x26eb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26e9c] = 5

EsoDoom.AotBlocks[0x26eb0] = function(S)
        -- 0x00026eb0 LW
        S.R12 = S.mem[(S.R11 + (68))] or 0
        -- 0x00026eb4 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00026eb8 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26f18 else S.pc = 0x26ebc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26eb0] = 3

EsoDoom.AotBlocks[0x26ebc] = function(S)
        -- 0x00026ebc LW
        S.R14 = S.mem[(S.R11 + (120))] or 0
        -- 0x00026ec0 BEQ
        if S.R14 == S.R0 then S.pc = 0x26ee0 else S.pc = 0x26ec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ebc] = 2

EsoDoom.AotBlocks[0x26ec4] = function(S)
        -- 0x00026ec4 LW
        S.R12 = S.mem[(S.R14 + (88))] or 0
        -- 0x00026ec8 LW
        S.R11 = S.mem[(S.R15 + (88))] or 0
        -- 0x00026ecc BEQ
        if S.R12 == S.R11 then S.pc = 0x2702c else S.pc = 0x26ed0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ec4] = 3

EsoDoom.AotBlocks[0x26ed0] = function(S)
        -- 0x00026ed0 ADDI
        S.R10 = BitAnd((S.R0 + (17)), 0xFFFFFFFF)
        -- 0x00026ed4 BEQ
        if S.R12 == S.R10 then S.pc = 0x2703c else S.pc = 0x26ed8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ed0] = 2

EsoDoom.AotBlocks[0x26ed8] = function(S)
        -- 0x00026ed8 ADDI
        S.R10 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00026edc BEQ
        if S.R12 == S.R10 then S.pc = 0x27050 else S.pc = 0x26ee0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ed8] = 2

EsoDoom.AotBlocks[0x26ee0] = function(S)
        -- 0x00026ee0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R13, 0x4)
        -- 0x00026ee4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x26fdc else S.pc = 0x26ee8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ee0] = 2

EsoDoom.AotBlocks[0x26ee8] = function(S)
        -- 0x00026ee8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00026eec ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00026ef0 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00026ef4 JAL
        S.pc = 0x26f1c
        return
end
EsoDoom.AotBlockInsnCounts[0x26ee8] = 4

EsoDoom.AotBlocks[0x26ef8] = function(S)
        -- 0x00026ef8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026efc ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00026f00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26ef8] = 3

EsoDoom.AotBlocks[0x26f04] = function(S)
        -- 0x00026f04 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00026f08 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x26e64 else S.pc = 0x26f0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26f04] = 2

EsoDoom.AotBlocks[0x26f0c] = function(S)
        -- 0x00026f0c JAL
        S.pc = 0x26ef8
        return
end
EsoDoom.AotBlockInsnCounts[0x26f0c] = 1

EsoDoom.AotBlocks[0x26f10] = function(S)
        -- 0x00026f10 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00026f14 JAL
        S.pc = 0x26e74
        return
end
EsoDoom.AotBlockInsnCounts[0x26f10] = 2

EsoDoom.AotBlocks[0x26f18] = function(S)
        -- 0x00026f18 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00026f1c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026f20 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00026f24 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026f28 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26f18] = 5

EsoDoom.AotBlocks[0x26f1c] = function(S)
        -- 0x00026f1c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00026f20 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00026f24 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00026f28 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26f1c] = 4

EsoDoom.AotBlocks[0x26f2c] = function(S)
        -- 0x00026f2c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00026f30 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00026f34 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x00026f38 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00026f3c BEQ
        if S.R13 == S.R0 then S.pc = 0x26f1c else S.pc = 0x26f40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x26f2c] = 5

EsoDoom.AotBlocks[0x26f40] = function(S)
        -- 0x00026f40 LW
        S.R13 = S.mem[(S.R3 + (-332))] or 0
        -- 0x00026f44 SLLI
        S.R12 = BitAnd((S.R13 * 1048576), 0xFFFFFFFF)
        -- 0x00026f48 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26f1c else S.pc = 0x26f4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26f40] = 3

EsoDoom.AotBlocks[0x26f4c] = function(S)
        -- 0x00026f4c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00026f50 JAL
        S.R1 = 0x26f54
        S.pc = 0x25470
        return
end
EsoDoom.AotBlockInsnCounts[0x26f4c] = 2

EsoDoom.AotBlocks[0x26f54] = function(S)
        -- 0x00026f54 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026f58 JAL
        S.pc = 0x26f1c
        return
end
EsoDoom.AotBlockInsnCounts[0x26f54] = 2

EsoDoom.AotBlocks[0x26f5c] = function(S)
        -- 0x00026f5c SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00026f60 JAL
        S.R1 = 0x26f64
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x26f5c] = 2

EsoDoom.AotBlocks[0x26f64] = function(S)
        -- 0x00026f64 LUI
        S.R14 = 0x80000000
        -- 0x00026f68 ADDI
        S.R14 = BitAnd((S.R14 + (7)), 0xFFFFFFFF)
        -- 0x00026f6c AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R14)
        -- 0x00026f70 LW
        S.R12 = S.mem[(S.R3 + (-328))] or 0
        -- 0x00026f74 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026f78 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x26f88 else S.pc = 0x26f7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26f64] = 6

EsoDoom.AotBlocks[0x26f7c] = function(S)
        -- 0x00026f7c ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x00026f80 ORI
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, 0xfffffff8), 0xFFFFFFFF)
        -- 0x00026f84 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00026f88 LW
        S.R14 = S.mem[(S.R12 + (92))] or 0
        -- 0x00026f8c ADDI
        S.R13 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00026f90 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00026f94 LW
        S.R15 = S.mem[(S.R14 + (76))] or 0
        -- 0x00026f98 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00026f9c MUL
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00026fa0 JAL
        S.R1 = 0x26fa4
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x26f7c] = 10

EsoDoom.AotBlocks[0x26f88] = function(S)
        -- 0x00026f88 LW
        S.R14 = S.mem[(S.R12 + (92))] or 0
        -- 0x00026f8c ADDI
        S.R13 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00026f90 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00026f94 LW
        S.R15 = S.mem[(S.R14 + (76))] or 0
        -- 0x00026f98 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00026f9c MUL
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00026fa0 JAL
        S.R1 = 0x26fa4
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x26f88] = 7

EsoDoom.AotBlocks[0x26fa4] = function(S)
        -- 0x00026fa4 LW
        S.R10 = S.mem[(S.R3 + (-328))] or 0
        -- 0x00026fa8 LUI
        S.R14 = 0xff000000
        -- 0x00026fac ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00026fb0 LW
        S.R13 = S.mem[(S.R10 + (92))] or 0
        -- 0x00026fb4 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00026fb8 SW
        S.mem[(S.R10 + (80))] = S.R0
        -- 0x00026fbc LW
        S.R11 = S.mem[(S.R13 + (4))] or 0
        -- 0x00026fc0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00026fc4 SW
        S.mem[(S.R10 + (76))] = S.R0
        -- 0x00026fc8 SW
        S.mem[(S.R10 + (72))] = S.R0
        -- 0x00026fcc SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x00026fd0 JAL
        S.R1 = 0x26fd4
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x26fa4] = 12

EsoDoom.AotBlocks[0x26fa8] = function(S)
        -- 0x00026fa8 LUI
        S.R14 = 0xff000000
        -- 0x00026fac ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00026fb0 LW
        S.R13 = S.mem[(S.R10 + (92))] or 0
        -- 0x00026fb4 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00026fb8 SW
        S.mem[(S.R10 + (80))] = S.R0
        -- 0x00026fbc LW
        S.R11 = S.mem[(S.R13 + (4))] or 0
        -- 0x00026fc0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00026fc4 SW
        S.mem[(S.R10 + (76))] = S.R0
        -- 0x00026fc8 SW
        S.mem[(S.R10 + (72))] = S.R0
        -- 0x00026fcc SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x00026fd0 JAL
        S.R1 = 0x26fd4
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x26fa8] = 11

EsoDoom.AotBlocks[0x26fd4] = function(S)
        -- 0x00026fd4 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00026fd8 JAL
        S.pc = 0x26f1c
        return
end
EsoDoom.AotBlockInsnCounts[0x26fd4] = 2

EsoDoom.AotBlocks[0x26fdc] = function(S)
        -- 0x00026fdc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00026fe0 JAL
        S.R1 = 0x26fe4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x26fdc] = 2

EsoDoom.AotBlocks[0x26fe4] = function(S)
        -- 0x00026fe4 LUI
        S.R14 = 0x80000000
        -- 0x00026fe8 ADDI
        S.R14 = BitAnd((S.R14 + (7)), 0xFFFFFFFF)
        -- 0x00026fec AND
        S.R14 = EsoDoom.BitAnd(S.R10, S.R14)
        -- 0x00026ff0 LW
        S.R11 = S.mem[(S.R3 + (-328))] or 0
        -- 0x00026ff4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00026ff8 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27008 else S.pc = 0x26ffc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x26fe4] = 6

EsoDoom.AotBlocks[0x26ffc] = function(S)
        -- 0x00026ffc ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00027000 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0xfffffff8), 0xFFFFFFFF)
        -- 0x00027004 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00027008 LW
        S.R13 = S.mem[(S.R11 + (92))] or 0
        -- 0x0002700c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00027010 LW
        S.R12 = S.mem[(S.R11 + (120))] or 0
        -- 0x00027014 LW
        S.R13 = S.mem[(S.R13 + (76))] or 0
        -- 0x00027018 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002701c MUL
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00027020 JAL
        S.R1 = 0x27024
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x26ffc] = 10

EsoDoom.AotBlocks[0x27004] = function(S)
        -- 0x00027004 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00027008 LW
        S.R13 = S.mem[(S.R11 + (92))] or 0
        -- 0x0002700c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00027010 LW
        S.R12 = S.mem[(S.R11 + (120))] or 0
        -- 0x00027014 LW
        S.R13 = S.mem[(S.R13 + (76))] or 0
        -- 0x00027018 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002701c MUL
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00027020 JAL
        S.R1 = 0x27024
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x27004] = 8

EsoDoom.AotBlocks[0x27008] = function(S)
        -- 0x00027008 LW
        S.R13 = S.mem[(S.R11 + (92))] or 0
        -- 0x0002700c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00027010 LW
        S.R12 = S.mem[(S.R11 + (120))] or 0
        -- 0x00027014 LW
        S.R13 = S.mem[(S.R13 + (76))] or 0
        -- 0x00027018 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002701c MUL
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00027020 JAL
        S.R1 = 0x27024
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x27008] = 7

EsoDoom.AotBlocks[0x27024] = function(S)
        -- 0x00027024 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027028 JAL
        S.pc = 0x26f1c
        return
end
EsoDoom.AotBlockInsnCounts[0x27024] = 2

EsoDoom.AotBlocks[0x2702c] = function(S)
        -- 0x0002702c BEQ
        if S.R14 == S.R15 then S.pc = 0x26f18 else S.pc = 0x27030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2702c] = 1

EsoDoom.AotBlocks[0x27030] = function(S)
        -- 0x00027030 BEQ
        if S.R12 == S.R0 then S.pc = 0x26ee0 else S.pc = 0x27034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27030] = 1

EsoDoom.AotBlocks[0x27034] = function(S)
        -- 0x00027034 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027038 JAL
        S.pc = 0x26f1c
        return
end
EsoDoom.AotBlockInsnCounts[0x27034] = 2

EsoDoom.AotBlocks[0x2703c] = function(S)
        -- 0x0002703c ADDI
        S.R12 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00027040 BNE
        if S.R11 ~= S.R12 then S.pc = 0x26ee0 else S.pc = 0x27044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2703c] = 2

EsoDoom.AotBlocks[0x27044] = function(S)
        -- 0x00027044 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00027048 SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x0002704c JAL
        S.pc = 0x26f1c
        return
end
EsoDoom.AotBlockInsnCounts[0x27044] = 3

EsoDoom.AotBlocks[0x27050] = function(S)
        -- 0x00027050 ADDI
        S.R12 = BitAnd((S.R0 + (17)), 0xFFFFFFFF)
        -- 0x00027054 BNE
        if S.R11 ~= S.R12 then S.pc = 0x26ee0 else S.pc = 0x27058 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27050] = 2

EsoDoom.AotBlocks[0x27058] = function(S)
        -- 0x00027058 JAL
        S.pc = 0x27044
        return
end
EsoDoom.AotBlockInsnCounts[0x27058] = 1

EsoDoom.AotBlocks[0x2705c] = function(S)
        -- 0x0002705c LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x00027060 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00027064 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00027068 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002706c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027070 BEQ
        if S.R15 == S.R0 then S.pc = 0x27134 else S.pc = 0x27074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2705c] = 6

EsoDoom.AotBlocks[0x27074] = function(S)
        -- 0x00027074 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x00027078 LHU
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
        -- 0x0002707c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00027080 BNE
        if S.R15 ~= S.R0 then S.pc = 0x270b4 else S.pc = 0x27084 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27074] = 4

EsoDoom.AotBlocks[0x27084] = function(S)
        -- 0x00027084 LW
        S.R15 = S.mem[(S.R3 + (-384))] or 0
        -- 0x00027088 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0002708c LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00027090 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00027094 JAL
        S.R1 = 0x27098
        S.pc = 0x28658
        return
end
EsoDoom.AotBlockInsnCounts[0x27084] = 5

EsoDoom.AotBlocks[0x27098] = function(S)
        -- 0x00027098 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002709c BEQ
        if S.R10 == S.R0 then S.pc = 0x270d4 else S.pc = 0x270a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27098] = 2

EsoDoom.AotBlocks[0x270a0] = function(S)
        -- 0x000270a0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000270a4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000270a8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000270ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000270b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x270a0] = 5

EsoDoom.AotBlocks[0x270a4] = function(S)
        -- 0x000270a4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000270a8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000270ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000270b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x270a4] = 4

EsoDoom.AotBlocks[0x270b4] = function(S)
        -- 0x000270b4 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000270b8 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x000270bc JAL
        S.R1 = 0x270c0
        S.pc = 0x28a30
        return
end
EsoDoom.AotBlockInsnCounts[0x270b4] = 3

EsoDoom.AotBlocks[0x270c0] = function(S)
        -- 0x000270c0 LW
        S.R14 = S.mem[(S.R3 + (-384))] or 0
        -- 0x000270c4 LW
        S.R13 = S.mem[(S.R3 + (-312))] or 0
        -- 0x000270c8 LW
        S.R15 = S.mem[(S.R14 + (68))] or 0
        -- 0x000270cc LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x000270d0 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x270f4 else S.pc = 0x270d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x270c0] = 5

EsoDoom.AotBlocks[0x270d4] = function(S)
        -- 0x000270d4 LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x000270d8 LW
        S.R15 = S.mem[(S.R3 + (-368))] or 0
        -- 0x000270dc BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2711c else S.pc = 0x270e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x270d4] = 3

EsoDoom.AotBlocks[0x270e0] = function(S)
        -- 0x000270e0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000270e4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000270e8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000270ec ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000270f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x270e0] = 5

EsoDoom.AotBlocks[0x270f4] = function(S)
        -- 0x000270f4 LW
        S.R13 = S.mem[(S.R14 + (20))] or 0
        -- 0x000270f8 LW
        S.R14 = S.mem[(S.R3 + (-304))] or 0
        -- 0x000270fc SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00027100 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x270d4 else S.pc = 0x27104 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x270f4] = 4

EsoDoom.AotBlocks[0x27104] = function(S)
        -- 0x00027104 LW
        S.R15 = S.mem[(S.R3 + (-308))] or 0
        -- 0x00027108 LUI
        S.R14 = 0x180000
        -- 0x0002710c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00027110 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x270d4 else S.pc = 0x27114 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27104] = 4

EsoDoom.AotBlocks[0x27114] = function(S)
        -- 0x00027114 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027118 JAL
        S.pc = 0x270a4
        return
end
EsoDoom.AotBlockInsnCounts[0x27114] = 2

EsoDoom.AotBlocks[0x2711c] = function(S)
        -- 0x0002711c LW
        S.R17 = S.mem[(S.R3 + (-376))] or 0
        -- 0x00027120 SW
        S.mem[(S.R3 + (-368))] = S.R13
        -- 0x00027124 SW
        S.mem[(S.R3 + (-376))] = S.R12
        -- 0x00027128 SW
        S.mem[(S.R3 + (-380))] = S.R17
        -- 0x0002712c SW
        S.mem[(S.R3 + (-372))] = S.R15
        -- 0x00027130 JAL
        S.pc = 0x270e0
        return
end
EsoDoom.AotBlockInsnCounts[0x2711c] = 6

EsoDoom.AotBlocks[0x27134] = function(S)
        -- 0x00027134 LUI
        S.R10 = 0x69000
        -- 0x00027138 ADDI
        S.R10 = BitAnd((S.R10 + (1892)), 0xFFFFFFFF)
        -- 0x0002713c JAL
        S.R1 = 0x27140
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x27134] = 3

EsoDoom.AotBlocks[0x27140] = function(S)
        -- 0x00027140 JAL
        S.pc = 0x27074
        return
end
EsoDoom.AotBlockInsnCounts[0x27140] = 1

EsoDoom.AotBlocks[0x27144] = function(S)
        -- 0x00027144 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x00027148 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002714c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00027150 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00027154 LW
        S.R8 = S.mem[(S.R10 + (8))] or 0
        -- 0x00027158 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002715c BEQ
        if S.R14 == S.R0 then S.pc = 0x27180 else S.pc = 0x27160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27144] = 7

EsoDoom.AotBlocks[0x27160] = function(S)
        -- 0x00027160 LHU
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
        -- 0x00027164 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00027168 BNE
        if S.R14 ~= S.R0 then S.pc = 0x271e0 else S.pc = 0x2716c end
        return
end
EsoDoom.AotBlockInsnCounts[0x27160] = 3

EsoDoom.AotBlocks[0x2716c] = function(S)
        -- 0x0002716c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027170 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027174 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027178 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002717c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2716c] = 5

EsoDoom.AotBlocks[0x27180] = function(S)
        -- 0x00027180 LW
        S.R14 = S.mem[(S.R3 + (-400))] or 0
        -- 0x00027184 BEQ
        if S.R14 == S.R8 then S.pc = 0x271cc else S.pc = 0x27188 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27180] = 2

EsoDoom.AotBlocks[0x27188] = function(S)
        -- 0x00027188 LW
        S.R14 = S.mem[(S.R8 + (104))] or 0
        -- 0x0002718c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00027190 BEQ
        if S.R14 == S.R0 then S.pc = 0x271cc else S.pc = 0x27194 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27188] = 3

EsoDoom.AotBlocks[0x27194] = function(S)
        -- 0x00027194 LW
        S.R11 = S.mem[(S.R10 + (0))] or 0
        -- 0x00027198 LW
        S.R10 = S.mem[(S.R3 + (-412))] or 0
        -- 0x0002719c JAL
        S.R1 = 0x271a0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x27194] = 3

EsoDoom.AotBlocks[0x271a0] = function(S)
        -- 0x000271a0 LW
        S.R13 = S.mem[(S.R8 + (68))] or 0
        -- 0x000271a4 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x000271a8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000271ac LW
        S.R10 = S.mem[(S.R3 + (-404))] or 0
        -- 0x000271b0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000271b4 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x000271b8 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x000271bc JAL
        S.R1 = 0x271c0
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x271a0] = 8

EsoDoom.AotBlocks[0x271c0] = function(S)
        -- 0x000271c0 LW
        S.R12 = S.mem[(S.R3 + (-152))] or 0
        -- 0x000271c4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000271c8 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x272a4 else S.pc = 0x271cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x271c0] = 3

EsoDoom.AotBlocks[0x271cc] = function(S)
        -- 0x000271cc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000271d0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000271d4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000271d8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000271dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x271cc] = 5

EsoDoom.AotBlocks[0x271e0] = function(S)
        -- 0x000271e0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000271e4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000271e8 JAL
        S.R1 = 0x271ec
        S.pc = 0x28a30
        return
end
EsoDoom.AotBlockInsnCounts[0x271e0] = 3

EsoDoom.AotBlocks[0x271ec] = function(S)
        -- 0x000271ec LW
        S.R11 = S.mem[(S.R3 + (-308))] or 0
        -- 0x000271f0 LW
        S.R12 = S.mem[(S.R3 + (-304))] or 0
        -- 0x000271f4 BGE
        do local a = S.R11; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2716c else S.pc = 0x271f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x271ec] = 3

EsoDoom.AotBlocks[0x271f8] = function(S)
        -- 0x000271f8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000271fc LW
        S.R10 = S.mem[(S.R3 + (-412))] or 0
        -- 0x00027200 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00027204 JAL
        S.R1 = 0x27208
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x271f8] = 4

EsoDoom.AotBlocks[0x27208] = function(S)
        -- 0x00027208 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x0002720c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027210 BEQ
        if S.R15 == S.R0 then S.pc = 0x27224 else S.pc = 0x27214 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27208] = 3

EsoDoom.AotBlocks[0x27214] = function(S)
        -- 0x00027214 LW
        S.R12 = S.mem[(S.R8 + (48))] or 0
        -- 0x00027218 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002721c LW
        S.R16 = S.mem[(S.R12 + (0))] or 0
        -- 0x00027220 BEQ
        if S.R16 == S.R10 then S.pc = 0x27310 else S.pc = 0x27224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27214] = 4

EsoDoom.AotBlocks[0x27224] = function(S)
        -- 0x00027224 LW
        S.R15 = S.mem[(S.R3 + (-404))] or 0
        -- 0x00027228 LW
        S.R10 = S.mem[(S.R3 + (-308))] or 0
        -- 0x0002722c SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00027230 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00027234 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00027238 JAL
        S.R1 = 0x2723c
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x27224] = 6

EsoDoom.AotBlocks[0x2723c] = function(S)
        -- 0x0002723c LW
        S.R15 = S.mem[(S.R3 + (-152))] or 0
        -- 0x00027240 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027244 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027248 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x272f0 else S.pc = 0x2724c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2723c] = 4

EsoDoom.AotBlocks[0x2724c] = function(S)
        -- 0x0002724c LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x00027250 BEQ
        if S.R15 == S.R0 then S.pc = 0x27264 else S.pc = 0x27254 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2724c] = 2

EsoDoom.AotBlocks[0x27254] = function(S)
        -- 0x00027254 LW
        S.R12 = S.mem[(S.R8 + (48))] or 0
        -- 0x00027258 LW
        S.R12 = S.mem[(S.R12 + (4))] or 0
        -- 0x0002725c LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00027260 BEQ
        if S.R12 == S.R15 then S.pc = 0x27308 else S.pc = 0x27264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27254] = 4

EsoDoom.AotBlocks[0x27258] = function(S)
        -- 0x00027258 LW
        S.R12 = S.mem[(S.R12 + (4))] or 0
        -- 0x0002725c LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00027260 BEQ
        if S.R12 == S.R15 then S.pc = 0x27308 else S.pc = 0x27264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27258] = 3

EsoDoom.AotBlocks[0x27264] = function(S)
        -- 0x00027264 LW
        S.R10 = S.mem[(S.R3 + (-304))] or 0
        -- 0x00027268 LW
        S.R15 = S.mem[(S.R3 + (-404))] or 0
        -- 0x0002726c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00027270 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00027274 JAL
        S.R1 = 0x27278
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x27264] = 5

EsoDoom.AotBlocks[0x27278] = function(S)
        -- 0x00027278 LW
        S.R15 = S.mem[(S.R3 + (-148))] or 0
        -- 0x0002727c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027280 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2728c else S.pc = 0x27284 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27278] = 3

EsoDoom.AotBlocks[0x27284] = function(S)
        -- 0x00027284 SW
        S.mem[(S.R3 + (-148))] = S.R10
        -- 0x00027288 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002728c LW
        S.R10 = S.mem[(S.R3 + (-152))] or 0
        -- 0x00027290 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027294 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027298 SLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0002729c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000272a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27284] = 8

EsoDoom.AotBlocks[0x2728c] = function(S)
        -- 0x0002728c LW
        S.R10 = S.mem[(S.R3 + (-152))] or 0
        -- 0x00027290 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027294 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027298 SLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0002729c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000272a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2728c] = 6

EsoDoom.AotBlocks[0x272a4] = function(S)
        -- 0x000272a4 LW
        S.R14 = S.mem[(S.R3 + (-404))] or 0
        -- 0x000272a8 LW
        S.R10 = S.mem[(S.R8 + (20))] or 0
        -- 0x000272ac LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000272b0 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000272b4 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x000272b8 JAL
        S.R1 = 0x272bc
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x272a4] = 6

EsoDoom.AotBlocks[0x272bc] = function(S)
        -- 0x000272bc LW
        S.R14 = S.mem[(S.R3 + (-148))] or 0
        -- 0x000272c0 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x271cc else S.pc = 0x272c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x272bc] = 2

EsoDoom.AotBlocks[0x272c4] = function(S)
        -- 0x000272c4 LW
        S.R13 = S.mem[(S.R3 + (-152))] or 0
        -- 0x000272c8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000272cc BLT
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x272f8 else S.pc = 0x272d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x272c4] = 3

EsoDoom.AotBlocks[0x272d0] = function(S)
        -- 0x000272d0 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27300 else S.pc = 0x272d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x272d0] = 1

EsoDoom.AotBlocks[0x272d4] = function(S)
        -- 0x000272d4 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000272d8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x000272dc ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000272e0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000272e4 SW
        S.mem[(S.R3 + (-416))] = S.R15
        -- 0x000272e8 SW
        S.mem[(S.R3 + (-396))] = S.R8
        -- 0x000272ec JAL
        S.pc = 0x2716c
        return
end
EsoDoom.AotBlockInsnCounts[0x272d4] = 7

EsoDoom.AotBlocks[0x272dc] = function(S)
        -- 0x000272dc ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000272e0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000272e4 SW
        S.mem[(S.R3 + (-416))] = S.R15
        -- 0x000272e8 SW
        S.mem[(S.R3 + (-396))] = S.R8
        -- 0x000272ec JAL
        S.pc = 0x2716c
        return
end
EsoDoom.AotBlockInsnCounts[0x272dc] = 5

EsoDoom.AotBlocks[0x272f0] = function(S)
        -- 0x000272f0 SW
        S.mem[(S.R3 + (-152))] = S.R10
        -- 0x000272f4 JAL
        S.pc = 0x2724c
        return
end
EsoDoom.AotBlockInsnCounts[0x272f0] = 2

EsoDoom.AotBlocks[0x272f8] = function(S)
        -- 0x000272f8 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000272fc BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x272d4 else S.pc = 0x27300 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x272f8] = 2

EsoDoom.AotBlocks[0x27300] = function(S)
        -- 0x00027300 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00027304 JAL
        S.pc = 0x272d4
        return
end
EsoDoom.AotBlockInsnCounts[0x27300] = 2

EsoDoom.AotBlocks[0x27304] = function(S)
        -- 0x00027304 JAL
        S.pc = 0x272d4
        return
end
EsoDoom.AotBlockInsnCounts[0x27304] = 1

EsoDoom.AotBlocks[0x27308] = function(S)
        -- 0x00027308 LW
        S.R15 = S.mem[(S.R3 + (-148))] or 0
        -- 0x0002730c JAL
        S.pc = 0x2728c
        return
end
EsoDoom.AotBlockInsnCounts[0x27308] = 2

EsoDoom.AotBlocks[0x27310] = function(S)
        -- 0x00027310 JAL
        S.pc = 0x27258
        return
end
EsoDoom.AotBlockInsnCounts[0x27310] = 1

EsoDoom.AotBlocks[0x27314] = function(S)
        -- 0x00027314 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x00027318 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002731c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00027320 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00027324 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00027328 LW
        S.R8 = S.mem[(S.R10 + (8))] or 0
        -- 0x0002732c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027330 BEQ
        if S.R15 == S.R0 then S.pc = 0x27438 else S.pc = 0x27334 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27314] = 8

EsoDoom.AotBlocks[0x27334] = function(S)
        -- 0x00027334 LH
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
        -- 0x00027338 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002733c BNE
        if S.R15 ~= S.R0 then S.pc = 0x27514 else S.pc = 0x27340 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27334] = 3

EsoDoom.AotBlocks[0x27340] = function(S)
        -- 0x00027340 LHU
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
        -- 0x00027344 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00027348 BNE
        if S.R15 ~= S.R0 then S.pc = 0x274a0 else S.pc = 0x2734c end
        return
end
EsoDoom.AotBlockInsnCounts[0x27340] = 3

EsoDoom.AotBlocks[0x2734c] = function(S)
        -- 0x0002734c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00027350 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00027354 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00027358 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0002735c LW
        S.R11 = S.mem[(S.R3 + (-412))] or 0
        -- 0x00027360 LW
        S.R9 = S.mem[(S.R9 + (0))] or 0
        -- 0x00027364 LUI
        S.R10 = 0x40000
        -- 0x00027368 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0002736c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00027370 JAL
        S.R1 = 0x27374
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x2734c] = 10

EsoDoom.AotBlocks[0x2735c] = function(S)
        -- 0x0002735c LW
        S.R11 = S.mem[(S.R3 + (-412))] or 0
        -- 0x00027360 LW
        S.R9 = S.mem[(S.R9 + (0))] or 0
        -- 0x00027364 LUI
        S.R10 = 0x40000
        -- 0x00027368 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0002736c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00027370 JAL
        S.R1 = 0x27374
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x2735c] = 6

EsoDoom.AotBlocks[0x27374] = function(S)
        -- 0x00027374 ADDI
        S.R19 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027378 SUB
        S.R18 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x0002737c LUI
        S.R9 = 0x499000
        -- 0x00027380 ADDI
        S.R9 = BitAnd((S.R9 + (-588)), 0xFFFFFFFF)
        -- 0x00027384 LW
        S.R10 = S.mem[(S.R9 + (8))] or 0
        -- 0x00027388 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002738c LW
        S.R20 = S.mem[(S.R9 + (0))] or 0
        -- 0x00027390 JAL
        S.R1 = 0x27394
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x27374] = 8

EsoDoom.AotBlocks[0x27394] = function(S)
        -- 0x00027394 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027398 LW
        S.R10 = S.mem[(S.R9 + (12))] or 0
        -- 0x0002739c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000273a0 LW
        S.R9 = S.mem[(S.R9 + (4))] or 0
        -- 0x000273a4 JAL
        S.R1 = 0x273a8
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x27394] = 5

EsoDoom.AotBlocks[0x273a8] = function(S)
        -- 0x000273a8 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x000273ac LW
        S.R11 = S.mem[(S.R3 + (-412))] or 0
        -- 0x000273b0 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000273b4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000273b8 LW
        S.R18 = S.mem[(S.R3 + (-416))] or 0
        -- 0x000273bc JAL
        S.R1 = 0x273c0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x273a8] = 6

EsoDoom.AotBlocks[0x273c0] = function(S)
        -- 0x000273c0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000273c4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000273c8 JAL
        S.R1 = 0x273cc
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x273c0] = 3

EsoDoom.AotBlocks[0x273cc] = function(S)
        -- 0x000273cc LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x000273d0 LW
        S.R15 = S.mem[(S.R8 + (48))] or 0
        -- 0x000273d4 LW
        S.R12 = S.mem[(S.R3 + (-404))] or 0
        -- 0x000273d8 LW
        S.R13 = S.mem[(S.R3 + (400))] or 0
        -- 0x000273dc LH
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
        -- 0x000273e0 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000273e4 BNE
        if S.R14 ~= S.R13 then S.pc = 0x27400 else S.pc = 0x273e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x273cc] = 7

EsoDoom.AotBlocks[0x273e8] = function(S)
        -- 0x000273e8 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x000273ec BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2764c else S.pc = 0x273f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x273e8] = 2

EsoDoom.AotBlocks[0x273f0] = function(S)
        -- 0x000273f0 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x000273f4 BEQ
        if S.R15 == S.R0 then S.pc = 0x27400 else S.pc = 0x273f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x273f0] = 2

EsoDoom.AotBlocks[0x273f8] = function(S)
        -- 0x000273f8 LH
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
        -- 0x000273fc BEQ
        if S.R14 == S.R15 then S.pc = 0x2764c else S.pc = 0x27400 end
        return
end
EsoDoom.AotBlockInsnCounts[0x273f8] = 2

EsoDoom.AotBlocks[0x27400] = function(S)
        -- 0x00027400 ADD
        S.R11 = BitAnd((S.R9 + S.R22), 0xFFFFFFFF)
        -- 0x00027404 ADD
        S.R10 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x00027408 JAL
        S.R1 = 0x2740c
        S.pc = 0x2b148
        return
end
EsoDoom.AotBlockInsnCounts[0x27400] = 3

EsoDoom.AotBlocks[0x2740c] = function(S)
        -- 0x0002740c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00027410 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027414 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027418 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002741c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00027420 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027424 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027428 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002742c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027430 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027434 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2740c] = 11

EsoDoom.AotBlocks[0x27414] = function(S)
        -- 0x00027414 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027418 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002741c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00027420 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027424 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027428 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002742c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027430 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027434 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27414] = 9

EsoDoom.AotBlocks[0x27438] = function(S)
        -- 0x00027438 LW
        S.R15 = S.mem[(S.R3 + (-400))] or 0
        -- 0x0002743c BEQ
        if S.R15 == S.R8 then S.pc = 0x27488 else S.pc = 0x27440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27438] = 2

EsoDoom.AotBlocks[0x2743c] = function(S)
        -- 0x0002743c BEQ
        if S.R15 == S.R8 then S.pc = 0x27488 else S.pc = 0x27440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2743c] = 1

EsoDoom.AotBlocks[0x27440] = function(S)
        -- 0x00027440 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00027444 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00027448 BEQ
        if S.R15 == S.R0 then S.pc = 0x27488 else S.pc = 0x2744c end
        return
end
EsoDoom.AotBlockInsnCounts[0x27440] = 3

EsoDoom.AotBlocks[0x2744c] = function(S)
        -- 0x0002744c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00027450 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x00027454 LW
        S.R10 = S.mem[(S.R3 + (-412))] or 0
        -- 0x00027458 JAL
        S.R1 = 0x2745c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2744c] = 4

EsoDoom.AotBlocks[0x2745c] = function(S)
        -- 0x0002745c LW
        S.R12 = S.mem[(S.R8 + (68))] or 0
        -- 0x00027460 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x00027464 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027468 LW
        S.R10 = S.mem[(S.R3 + (-404))] or 0
        -- 0x0002746c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00027470 SW
        S.mem[(S.R2 + (4))] = S.R11
        -- 0x00027474 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00027478 JAL
        S.R1 = 0x2747c
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x2745c] = 8

EsoDoom.AotBlocks[0x2747c] = function(S)
        -- 0x0002747c LW
        S.R12 = S.mem[(S.R3 + (-416))] or 0
        -- 0x00027480 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27564 else S.pc = 0x27484 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2747c] = 2

EsoDoom.AotBlocks[0x27484] = function(S)
        -- 0x00027484 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00027488 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002748c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027490 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00027494 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027498 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002749c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27484] = 7

EsoDoom.AotBlocks[0x27488] = function(S)
        -- 0x00027488 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002748c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027490 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00027494 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027498 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002749c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27488] = 6

EsoDoom.AotBlocks[0x274a0] = function(S)
        -- 0x000274a0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000274a4 JAL
        S.R1 = 0x274a8
        S.pc = 0x28a30
        return
end
EsoDoom.AotBlockInsnCounts[0x274a0] = 2

EsoDoom.AotBlocks[0x274a8] = function(S)
        -- 0x000274a8 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x000274ac LW
        S.R10 = S.mem[(S.R3 + (-412))] or 0
        -- 0x000274b0 ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000274b4 JAL
        S.R1 = 0x274b8
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x274a8] = 4

EsoDoom.AotBlocks[0x274b8] = function(S)
        -- 0x000274b8 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x000274bc ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000274c0 BEQ
        if S.R15 == S.R0 then S.pc = 0x27658 else S.pc = 0x274c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x274b8] = 3

EsoDoom.AotBlocks[0x274c4] = function(S)
        -- 0x000274c4 LW
        S.R14 = S.mem[(S.R8 + (48))] or 0
        -- 0x000274c8 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000274cc LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x000274d0 BNE
        if S.R12 ~= S.R13 then S.pc = 0x27530 else S.pc = 0x274d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x274c4] = 4

EsoDoom.AotBlocks[0x274d4] = function(S)
        -- 0x000274d4 LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x000274d8 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x000274dc BEQ
        if S.R14 == S.R15 then S.pc = 0x27484 else S.pc = 0x274e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x274d4] = 3

EsoDoom.AotBlocks[0x274e0] = function(S)
        -- 0x000274e0 LW
        S.R10 = S.mem[(S.R3 + (-304))] or 0
        -- 0x000274e4 LW
        S.R15 = S.mem[(S.R3 + (-404))] or 0
        -- 0x000274e8 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x000274ec SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x000274f0 JAL
        S.R1 = 0x274f4
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x274e0] = 5

EsoDoom.AotBlocks[0x274f4] = function(S)
        -- 0x000274f4 LW
        S.R13 = S.mem[(S.R3 + (-416))] or 0
        -- 0x000274f8 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x000274fc BGE
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27484 else S.pc = 0x27500 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x274f4] = 3

EsoDoom.AotBlocks[0x27500] = function(S)
        -- 0x00027500 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00027504 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00027508 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0002750c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00027510 JAL
        S.pc = 0x2735c
        return
end
EsoDoom.AotBlockInsnCounts[0x27500] = 5

EsoDoom.AotBlocks[0x27514] = function(S)
        -- 0x00027514 LW
        S.R10 = S.mem[(S.R3 + (-400))] or 0
        -- 0x00027518 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002751c JAL
        S.R1 = 0x27520
        S.pc = 0x3620c
        return
end
EsoDoom.AotBlockInsnCounts[0x27514] = 3

EsoDoom.AotBlocks[0x27520] = function(S)
        -- 0x00027520 LHU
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
        -- 0x00027524 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00027528 BEQ
        if S.R15 == S.R0 then S.pc = 0x2734c else S.pc = 0x2752c end
        return
end
EsoDoom.AotBlockInsnCounts[0x27520] = 3

EsoDoom.AotBlocks[0x2752c] = function(S)
        -- 0x0002752c JAL
        S.pc = 0x274a0
        return
end
EsoDoom.AotBlockInsnCounts[0x2752c] = 1

EsoDoom.AotBlocks[0x27530] = function(S)
        -- 0x00027530 LW
        S.R10 = S.mem[(S.R3 + (-308))] or 0
        -- 0x00027534 LW
        S.R15 = S.mem[(S.R3 + (-404))] or 0
        -- 0x00027538 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0002753c SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00027540 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00027544 JAL
        S.R1 = 0x27548
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x27530] = 6

EsoDoom.AotBlocks[0x27548] = function(S)
        -- 0x00027548 LW
        S.R13 = S.mem[(S.R3 + (-416))] or 0
        -- 0x0002754c LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00027550 BLT
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27500 else S.pc = 0x27554 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27548] = 3

EsoDoom.AotBlocks[0x27554] = function(S)
        -- 0x00027554 LW
        S.R14 = S.mem[(S.R8 + (48))] or 0
        -- 0x00027558 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x0002755c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027560 JAL
        S.pc = 0x274d4
        return
end
EsoDoom.AotBlockInsnCounts[0x27554] = 4

EsoDoom.AotBlocks[0x27564] = function(S)
        -- 0x00027564 LW
        S.R12 = S.mem[(S.R3 + (-404))] or 0
        -- 0x00027568 LW
        S.R10 = S.mem[(S.R8 + (20))] or 0
        -- 0x0002756c LW
        S.R11 = S.mem[(S.R2 + (4))] or 0
        -- 0x00027570 SUB
        S.R10 = BitAnd((S.R10 - S.R12), 0xFFFFFFFF)
        -- 0x00027574 JAL
        S.R1 = 0x27578
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x27564] = 5

EsoDoom.AotBlocks[0x27578] = function(S)
        -- 0x00027578 LW
        S.R12 = S.mem[(S.R3 + (-416))] or 0
        -- 0x0002757c BLT
        do local a = S.R12; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27484 else S.pc = 0x27580 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27578] = 2

EsoDoom.AotBlocks[0x27580] = function(S)
        -- 0x00027580 LW
        S.R11 = S.mem[(S.R3 + (-412))] or 0
        -- 0x00027584 LW
        S.R12 = S.mem[(S.R9 + (0))] or 0
        -- 0x00027588 LUI
        S.R10 = 0xa0000
        -- 0x0002758c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00027590 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00027594 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x00027598 JAL
        S.R1 = 0x2759c
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x27580] = 7

EsoDoom.AotBlocks[0x2759c] = function(S)
        -- 0x0002759c LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x000275a0 SUB
        S.R19 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x000275a4 LUI
        S.R12 = 0x499000
        -- 0x000275a8 ADDI
        S.R12 = BitAnd((S.R12 + (-588)), 0xFFFFFFFF)
        -- 0x000275ac LW
        S.R16 = S.mem[(S.R12 + (0))] or 0
        -- 0x000275b0 LW
        S.R10 = S.mem[(S.R12 + (8))] or 0
        -- 0x000275b4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000275b8 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x000275bc JAL
        S.R1 = 0x275c0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2759c] = 9

EsoDoom.AotBlocks[0x275c0] = function(S)
        -- 0x000275c0 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x000275c4 LUI
        S.R15 = 0x499000
        -- 0x000275c8 ADDI
        S.R12 = BitAnd((S.R15 + (-588)), 0xFFFFFFFF)
        -- 0x000275cc ADD
        S.R20 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x000275d0 LW
        S.R16 = S.mem[(S.R12 + (4))] or 0
        -- 0x000275d4 LW
        S.R10 = S.mem[(S.R12 + (12))] or 0
        -- 0x000275d8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000275dc SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x000275e0 JAL
        S.R1 = 0x275e4
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x275c0] = 9

EsoDoom.AotBlocks[0x275e4] = function(S)
        -- 0x000275e4 LW
        S.R11 = S.mem[(S.R3 + (-412))] or 0
        -- 0x000275e8 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x000275ec ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000275f0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000275f4 LW
        S.R19 = S.mem[(S.R3 + (-416))] or 0
        -- 0x000275f8 ADD
        S.R18 = BitAnd((S.R16 + S.R12), 0xFFFFFFFF)
        -- 0x000275fc JAL
        S.R1 = 0x27600
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x275e4] = 7

EsoDoom.AotBlocks[0x275f8] = function(S)
        -- 0x000275f8 ADD
        S.R18 = BitAnd((S.R16 + S.R12), 0xFFFFFFFF)
        -- 0x000275fc JAL
        S.R1 = 0x27600
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x275f8] = 2

EsoDoom.AotBlocks[0x27600] = function(S)
        -- 0x00027600 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027604 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00027608 JAL
        S.R1 = 0x2760c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x27600] = 3

EsoDoom.AotBlocks[0x27604] = function(S)
        -- 0x00027604 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00027608 JAL
        S.R1 = 0x2760c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x27604] = 2

EsoDoom.AotBlocks[0x2760c] = function(S)
        -- 0x0002760c LW
        S.R15 = S.mem[(S.R9 + (8))] or 0
        -- 0x00027610 LW
        S.R13 = S.mem[(S.R3 + (-404))] or 0
        -- 0x00027614 LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x00027618 ADD
        S.R12 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x0002761c SLLI
        S.R13 = BitAnd((S.R15 * 4096), 0xFFFFFFFF)
        -- 0x00027620 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x276ac else S.pc = 0x27624 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2760c] = 6

EsoDoom.AotBlocks[0x27624] = function(S)
        -- 0x00027624 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027628 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002762c JAL
        S.R1 = 0x27630
        S.pc = 0x2b148
        return
end
EsoDoom.AotBlockInsnCounts[0x27624] = 3

EsoDoom.AotBlocks[0x27630] = function(S)
        -- 0x00027630 LW
        S.R13 = S.mem[(S.R3 + (-408))] or 0
        -- 0x00027634 BEQ
        if S.R13 == S.R0 then S.pc = 0x27414 else S.pc = 0x27638 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27630] = 2

EsoDoom.AotBlocks[0x27638] = function(S)
        -- 0x00027638 LW
        S.R12 = S.mem[(S.R3 + (-400))] or 0
        -- 0x0002763c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027640 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00027644 JAL
        S.R1 = 0x27648
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x27638] = 4

EsoDoom.AotBlocks[0x27648] = function(S)
        -- 0x00027648 JAL
        S.pc = 0x27414
        return
end
EsoDoom.AotBlockInsnCounts[0x27648] = 1

EsoDoom.AotBlocks[0x2764c] = function(S)
        -- 0x0002764c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00027650 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027654 JAL
        S.pc = 0x27414
        return
end
EsoDoom.AotBlockInsnCounts[0x2764c] = 3

EsoDoom.AotBlocks[0x27658] = function(S)
        -- 0x00027658 LW
        S.R10 = S.mem[(S.R3 + (-308))] or 0
        -- 0x0002765c LW
        S.R15 = S.mem[(S.R3 + (-404))] or 0
        -- 0x00027660 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x00027664 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00027668 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0002766c JAL
        S.R1 = 0x27670
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x27658] = 6

EsoDoom.AotBlocks[0x27670] = function(S)
        -- 0x00027670 LW
        S.R13 = S.mem[(S.R3 + (-416))] or 0
        -- 0x00027674 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00027678 BLT
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27500 else S.pc = 0x2767c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27670] = 3

EsoDoom.AotBlocks[0x2767c] = function(S)
        -- 0x0002767c LW
        S.R10 = S.mem[(S.R3 + (-304))] or 0
        -- 0x00027680 LW
        S.R13 = S.mem[(S.R3 + (-404))] or 0
        -- 0x00027684 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027688 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002768c SUB
        S.R10 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x00027690 JAL
        S.R1 = 0x27694
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x2767c] = 6

EsoDoom.AotBlocks[0x27694] = function(S)
        -- 0x00027694 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027698 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002769c LW
        S.R13 = S.mem[(S.R3 + (-416))] or 0
        -- 0x000276a0 BLT
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27500 else S.pc = 0x276a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27694] = 4

EsoDoom.AotBlocks[0x276a4] = function(S)
        -- 0x000276a4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000276a8 JAL
        S.pc = 0x27488
        return
end
EsoDoom.AotBlockInsnCounts[0x276a4] = 2

EsoDoom.AotBlocks[0x276ac] = function(S)
        -- 0x000276ac LW
        S.R13 = S.mem[(S.R3 + (-408))] or 0
        -- 0x000276b0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000276b4 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000276b8 JAL
        S.R1 = 0x276bc
        S.pc = 0x2b26c
        return
end
EsoDoom.AotBlockInsnCounts[0x276ac] = 4

EsoDoom.AotBlocks[0x276bc] = function(S)
        -- 0x000276bc JAL
        S.pc = 0x27630
        return
end
EsoDoom.AotBlockInsnCounts[0x276bc] = 1

EsoDoom.AotBlocks[0x276c0] = function(S)
        -- 0x000276c0 LW
        S.R12 = S.mem[(S.R10 + (8))] or 0
        -- 0x000276c4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000276c8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000276cc LH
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
        -- 0x000276d0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x276f0 else S.pc = 0x276d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x276c0] = 5

EsoDoom.AotBlocks[0x276d4] = function(S)
        -- 0x000276d4 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000276d8 JAL
        S.R1 = 0x276dc
        S.pc = 0x28a30
        return
end
EsoDoom.AotBlockInsnCounts[0x276d4] = 2

EsoDoom.AotBlocks[0x276dc] = function(S)
        -- 0x000276dc LW
        S.R10 = S.mem[(S.R3 + (-312))] or 0
        -- 0x000276e0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000276e4 SLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x000276e8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000276ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x276dc] = 5

EsoDoom.AotBlocks[0x276f0] = function(S)
        -- 0x000276f0 LW
        S.R13 = S.mem[(S.R3 + (-420))] or 0
        -- 0x000276f4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000276f8 LW
        S.R11 = S.mem[(S.R13 + (16))] or 0
        -- 0x000276fc LW
        S.R10 = S.mem[(S.R13 + (12))] or 0
        -- 0x00027700 JAL
        S.R1 = 0x27704
        S.pc = 0x28658
        return
end
EsoDoom.AotBlockInsnCounts[0x276f0] = 5

EsoDoom.AotBlocks[0x27704] = function(S)
        -- 0x00027704 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027708 ADDI
        S.R12 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0002770c LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x00027710 LW
        S.R10 = S.mem[(S.R3 + (-420))] or 0
        -- 0x00027714 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x00027718 JAL
        S.R1 = 0x2771c
        S.pc = 0x374ac
        return
end
EsoDoom.AotBlockInsnCounts[0x27704] = 6

EsoDoom.AotBlocks[0x2771c] = function(S)
        -- 0x0002771c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027720 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027724 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00027728 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2771c] = 4

EsoDoom.AotBlocks[0x2772c] = function(S)
        -- 0x0002772c LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00027730 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00027734 BEQ
        if S.R15 == S.R0 then S.pc = 0x277cc else S.pc = 0x27738 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2772c] = 3

EsoDoom.AotBlocks[0x27738] = function(S)
        -- 0x00027738 LW
        S.R15 = S.mem[(S.R10 + (88))] or 0
        -- 0x0002773c ADDI
        S.R14 = BitAnd((S.R0 + (21)), 0xFFFFFFFF)
        -- 0x00027740 BEQ
        if S.R15 == S.R14 then S.pc = 0x277cc else S.pc = 0x27744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27738] = 3

EsoDoom.AotBlocks[0x27744] = function(S)
        -- 0x00027744 ADDI
        S.R14 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x00027748 BEQ
        if S.R15 == S.R14 then S.pc = 0x277cc else S.pc = 0x2774c end
        return
end
EsoDoom.AotBlockInsnCounts[0x27744] = 2

EsoDoom.AotBlocks[0x2774c] = function(S)
        -- 0x0002774c LW
        S.R11 = S.mem[(S.R3 + (-428))] or 0
        -- 0x00027750 LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x00027754 LW
        S.R14 = S.mem[(S.R11 + (12))] or 0
        -- 0x00027758 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002775c BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27764 else S.pc = 0x27760 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2774c] = 5

EsoDoom.AotBlocks[0x27760] = function(S)
        -- 0x00027760 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00027764 LW
        S.R14 = S.mem[(S.R10 + (16))] or 0
        -- 0x00027768 LW
        S.R13 = S.mem[(S.R11 + (16))] or 0
        -- 0x0002776c SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00027770 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x277d4 else S.pc = 0x27774 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27760] = 5

EsoDoom.AotBlocks[0x27764] = function(S)
        -- 0x00027764 LW
        S.R14 = S.mem[(S.R10 + (16))] or 0
        -- 0x00027768 LW
        S.R13 = S.mem[(S.R11 + (16))] or 0
        -- 0x0002776c SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00027770 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x277d4 else S.pc = 0x27774 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27764] = 4

EsoDoom.AotBlocks[0x27774] = function(S)
        -- 0x00027774 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2777c else S.pc = 0x27778 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27774] = 1

EsoDoom.AotBlocks[0x27778] = function(S)
        -- 0x00027778 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0002777c LW
        S.R14 = S.mem[(S.R10 + (64))] or 0
        -- 0x00027780 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00027784 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00027788 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27790 else S.pc = 0x2778c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27778] = 5

EsoDoom.AotBlocks[0x2777c] = function(S)
        -- 0x0002777c LW
        S.R14 = S.mem[(S.R10 + (64))] or 0
        -- 0x00027780 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00027784 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00027788 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27790 else S.pc = 0x2778c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2777c] = 4

EsoDoom.AotBlocks[0x2778c] = function(S)
        -- 0x0002778c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027790 LW
        S.R13 = S.mem[(S.R3 + (-432))] or 0
        -- 0x00027794 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x277cc else S.pc = 0x27798 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2778c] = 3

EsoDoom.AotBlocks[0x27790] = function(S)
        -- 0x00027790 LW
        S.R13 = S.mem[(S.R3 + (-432))] or 0
        -- 0x00027794 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x277cc else S.pc = 0x27798 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27790] = 2

EsoDoom.AotBlocks[0x27798] = function(S)
        -- 0x00027798 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002779c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000277a0 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x000277a4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000277a8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000277ac JAL
        S.R1 = 0x277b0
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x27798] = 6

EsoDoom.AotBlocks[0x277b0] = function(S)
        -- 0x000277b0 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x000277b4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x277dc else S.pc = 0x277b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x277b0] = 2

EsoDoom.AotBlocks[0x277b8] = function(S)
        -- 0x000277b8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000277bc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000277c0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000277c4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000277c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x277b8] = 5

EsoDoom.AotBlocks[0x277cc] = function(S)
        -- 0x000277cc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000277d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x277cc] = 2

EsoDoom.AotBlocks[0x277d4] = function(S)
        -- 0x000277d4 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x000277d8 JAL
        S.pc = 0x27774
        return
end
EsoDoom.AotBlockInsnCounts[0x277d4] = 2

EsoDoom.AotBlocks[0x277dc] = function(S)
        -- 0x000277dc LW
        S.R13 = S.mem[(S.R3 + (-432))] or 0
        -- 0x000277e0 LW
        S.R11 = S.mem[(S.R3 + (-428))] or 0
        -- 0x000277e4 LW
        S.R12 = S.mem[(S.R3 + (-424))] or 0
        -- 0x000277e8 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x000277ec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000277f0 JAL
        S.R1 = 0x277f4
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x277dc] = 6

EsoDoom.AotBlocks[0x277f4] = function(S)
        -- 0x000277f4 JAL
        S.pc = 0x277b8
        return
end
EsoDoom.AotBlockInsnCounts[0x277f4] = 1

EsoDoom.AotBlocks[0x277f8] = function(S)
        -- 0x000277f8 LW
        S.R15 = S.mem[(S.R3 + (-384))] or 0
        -- 0x000277fc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00027800 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027804 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00027808 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002780c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027810 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00027814 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00027818 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002781c SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00027820 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00027824 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00027828 JAL
        S.R1 = 0x2782c
        S.pc = 0x28658
        return
end
EsoDoom.AotBlockInsnCounts[0x277f8] = 13

EsoDoom.AotBlocks[0x2782c] = function(S)
        -- 0x0002782c LW
        S.R13 = S.mem[(S.R8 + (12))] or 0
        -- 0x00027830 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x00027834 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027838 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002783c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027840 JAL
        S.R1 = 0x27844
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x2782c] = 6

EsoDoom.AotBlocks[0x27844] = function(S)
        -- 0x00027844 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027848 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002784c BNE
        if S.R9 ~= S.R15 then S.pc = 0x27858 else S.pc = 0x27850 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27844] = 3

EsoDoom.AotBlocks[0x27850] = function(S)
        -- 0x00027850 LUI
        S.R15 = 0x80000000
        -- 0x00027854 ADD
        S.R8 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00027858 LW
        S.R13 = S.mem[(S.R3 + (-392))] or 0
        -- 0x0002785c LW
        S.R12 = S.mem[(S.R3 + (-388))] or 0
        -- 0x00027860 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027864 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027868 JAL
        S.R1 = 0x2786c
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x27850] = 7

EsoDoom.AotBlocks[0x27858] = function(S)
        -- 0x00027858 LW
        S.R13 = S.mem[(S.R3 + (-392))] or 0
        -- 0x0002785c LW
        S.R12 = S.mem[(S.R3 + (-388))] or 0
        -- 0x00027860 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027864 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027868 JAL
        S.R1 = 0x2786c
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x27858] = 5

EsoDoom.AotBlocks[0x2786c] = function(S)
        -- 0x0002786c SUB
        S.R9 = BitAnd((S.R10 - S.R8), 0xFFFFFFFF)
        -- 0x00027870 LUI
        S.R15 = 0x80000000
        -- 0x00027874 BGEU
        if S.R15 >= S.R9 then S.pc = 0x2787c else S.pc = 0x27878 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2786c] = 3

EsoDoom.AotBlocks[0x27878] = function(S)
        -- 0x00027878 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0002787c LW
        S.R11 = S.mem[(S.R3 + (-392))] or 0
        -- 0x00027880 LW
        S.R10 = S.mem[(S.R3 + (-388))] or 0
        -- 0x00027884 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 19), 0xFFFFFFFF)
        -- 0x00027888 JAL
        S.R1 = 0x2788c
        S.pc = 0x28624
        return
end
EsoDoom.AotBlockInsnCounts[0x27878] = 5

EsoDoom.AotBlocks[0x2787c] = function(S)
        -- 0x0002787c LW
        S.R11 = S.mem[(S.R3 + (-392))] or 0
        -- 0x00027880 LW
        S.R10 = S.mem[(S.R3 + (-388))] or 0
        -- 0x00027884 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 19), 0xFFFFFFFF)
        -- 0x00027888 JAL
        S.R1 = 0x2788c
        S.pc = 0x28624
        return
end
EsoDoom.AotBlockInsnCounts[0x2787c] = 4

EsoDoom.AotBlocks[0x2788c] = function(S)
        -- 0x0002788c LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00027890 SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00027894 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 19), 0xFFFFFFFF)
        -- 0x00027898 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0002789c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000278a0 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x000278a4 JAL
        S.R1 = 0x278a8
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2788c] = 7

EsoDoom.AotBlocks[0x278a4] = function(S)
        -- 0x000278a4 JAL
        S.R1 = 0x278a8
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x278a4] = 1

EsoDoom.AotBlocks[0x278a8] = function(S)
        -- 0x000278a8 LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000278ac ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000278b0 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x000278b4 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000278b8 JAL
        S.R1 = 0x278bc
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x278a8] = 5

EsoDoom.AotBlocks[0x278bc] = function(S)
        -- 0x000278bc LUI
        S.R15 = 0x6e000
        -- 0x000278c0 ADDI
        S.R15 = BitAnd((S.R15 + (-1044)), 0xFFFFFFFF)
        -- 0x000278c4 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x000278c8 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000278cc SW
        S.mem[(S.R3 + (-388))] = S.R10
        -- 0x000278d0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000278d4 JAL
        S.R1 = 0x278d8
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x278bc] = 7

EsoDoom.AotBlocks[0x278d8] = function(S)
        -- 0x000278d8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000278dc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000278e0 SW
        S.mem[(S.R3 + (-392))] = S.R10
        -- 0x000278e4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000278e8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000278ec LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000278f0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x000278f4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000278f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x278d8] = 9

EsoDoom.AotBlocks[0x278fc] = function(S)
        -- 0x000278fc LW
        S.R15 = S.mem[(S.R10 + (64))] or 0
        -- 0x00027900 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00027904 SW
        S.mem[(S.R3 + (-328))] = S.R10
        -- 0x00027908 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002790c SW
        S.mem[(S.R3 + (-336))] = S.R11
        -- 0x00027910 LUI
        S.R9 = 0x499000
        -- 0x00027914 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00027918 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002791c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00027920 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00027924 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00027928 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0002792c SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00027930 ADDI
        S.R9 = BitAnd((S.R9 + (-604)), 0xFFFFFFFF)
        -- 0x00027934 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00027938 SW
        S.mem[(S.R3 + (-340))] = S.R12
        -- 0x0002793c ADD
        S.R13 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00027940 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00027944 SW
        S.mem[(S.R9 + (0))] = S.R13
        -- 0x00027948 SUB
        S.R13 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0002794c ADDI
        S.R22 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00027950 SW
        S.mem[(S.R9 + (4))] = S.R13
        -- 0x00027954 ADD
        S.R13 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00027958 SUB
        S.R15 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0002795c SW
        S.mem[(S.R9 + (8))] = S.R15
        -- 0x00027960 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00027964 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027968 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002796c SW
        S.mem[(S.R3 + (-332))] = S.R14
        -- 0x00027970 ADDI
        S.R21 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00027974 SW
        S.mem[(S.R9 + (12))] = S.R13
        -- 0x00027978 JAL
        S.R1 = 0x2797c
        S.pc = 0x3cc60
        return
end
EsoDoom.AotBlockInsnCounts[0x278fc] = 32

EsoDoom.AotBlocks[0x2797c] = function(S)
        -- 0x0002797c LW
        S.R11 = S.mem[(S.R10 + (0))] or 0
        -- 0x00027980 LW
        S.R14 = S.mem[(S.R3 + (-248))] or 0
        -- 0x00027984 LW
        S.R8 = S.mem[(S.R9 + (8))] or 0
        -- 0x00027988 LW
        S.R20 = S.mem[(S.R9 + (12))] or 0
        -- 0x0002798c LW
        S.R12 = S.mem[(S.R11 + (0))] or 0
        -- 0x00027990 LW
        S.R15 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00027994 LW
        S.R10 = S.mem[(S.R11 + (4))] or 0
        -- 0x00027998 SUB
        S.R8 = BitAnd((S.R8 - S.R14), 0xFFFFFFFF)
        -- 0x0002799c LUI
        S.R11 = 0xffe00000
        -- 0x000279a0 SUB
        S.R20 = BitAnd((S.R20 - S.R14), 0xFFFFFFFF)
        -- 0x000279a4 ADD
        S.R8 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x000279a8 LUI
        S.R14 = 0x200000
        -- 0x000279ac SW
        S.mem[(S.R3 + (-356))] = S.R12
        -- 0x000279b0 ADD
        S.R20 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x000279b4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000279b8 SW
        S.mem[(S.R3 + (-348))] = S.R12
        -- 0x000279bc SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 23), 0xFFFFFFFF)
        -- 0x000279c0 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 23), 0xFFFFFFFF)
        -- 0x000279c4 SW
        S.mem[(S.R3 + (-352))] = S.R10
        -- 0x000279c8 SW
        S.mem[(S.R3 + (-1384))] = S.R15
        -- 0x000279cc SW
        S.mem[(S.R3 + (-360))] = S.R0
        -- 0x000279d0 SW
        S.mem[(S.R3 + (-364))] = S.R0
        -- 0x000279d4 BLT
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27a84 else S.pc = 0x279d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2797c] = 23

EsoDoom.AotBlocks[0x279d8] = function(S)
        -- 0x000279d8 LW
        S.R15 = S.mem[(S.R3 + (-252))] or 0
        -- 0x000279dc SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000279e0 LW
        S.R19 = S.mem[(S.R9 + (4))] or 0
        -- 0x000279e4 LW
        S.R9 = S.mem[(S.R9 + (0))] or 0
        -- 0x000279e8 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000279ec SUB
        S.R19 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x000279f0 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x000279f4 LUI
        S.R18 = 0x27000
        -- 0x000279f8 SUB
        S.R19 = BitAnd((S.R19 - S.R14), 0xFFFFFFFF)
        -- 0x000279fc ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x00027a00 SW
        S.mem[(S.R2 + (0))] = S.R26
        -- 0x00027a04 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 23), 0xFFFFFFFF)
        -- 0x00027a08 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 23), 0xFFFFFFFF)
        -- 0x00027a0c ADDI
        S.R18 = BitAnd((S.R18 + (-1164)), 0xFFFFFFFF)
        -- 0x00027a10 ADDI
        S.R26 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00027a14 BGE
        do local a = S.R9; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27a20 else S.pc = 0x27a18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x279d8] = 16

EsoDoom.AotBlocks[0x27a10] = function(S)
        -- 0x00027a10 ADDI
        S.R26 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00027a14 BGE
        do local a = S.R9; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27a20 else S.pc = 0x27a18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27a10] = 2

EsoDoom.AotBlocks[0x27a18] = function(S)
        -- 0x00027a18 JAL
        S.pc = 0x27a70
        return
end
EsoDoom.AotBlockInsnCounts[0x27a18] = 1

EsoDoom.AotBlocks[0x27a1c] = function(S)
        -- 0x00027a1c BLT
        do local a = S.R9; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27a70 else S.pc = 0x27a20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27a1c] = 1

EsoDoom.AotBlocks[0x27a20] = function(S)
        -- 0x00027a20 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00027a24 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027a28 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027a2c JAL
        S.R1 = 0x27a30
        S.pc = 0x28d24
        return
end
EsoDoom.AotBlockInsnCounts[0x27a20] = 4

EsoDoom.AotBlocks[0x27a30] = function(S)
        -- 0x00027a30 ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x00027a34 BNE
        if S.R10 ~= S.R0 then S.pc = 0x27a1c else S.pc = 0x27a38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27a30] = 2

EsoDoom.AotBlocks[0x27a38] = function(S)
        -- 0x00027a38 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00027a3c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027a40 LW
        S.R26 = S.mem[(S.R2 + (0))] or 0
        -- 0x00027a44 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027a48 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027a4c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00027a50 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027a54 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00027a58 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027a5c LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027a60 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027a64 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00027a68 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027a6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27a38] = 14

EsoDoom.AotBlocks[0x27a44] = function(S)
        -- 0x00027a44 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027a48 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027a4c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00027a50 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027a54 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00027a58 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027a5c LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027a60 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027a64 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00027a68 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027a6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27a44] = 11

EsoDoom.AotBlocks[0x27a70] = function(S)
        -- 0x00027a70 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00027a74 BGE
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27a10 else S.pc = 0x27a78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27a70] = 2

EsoDoom.AotBlocks[0x27a78] = function(S)
        -- 0x00027a78 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00027a7c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027a80 LW
        S.R26 = S.mem[(S.R2 + (0))] or 0
        -- 0x00027a84 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00027a88 JAL
        S.R1 = 0x27a8c
        S.pc = 0x28aa8
        return
end
EsoDoom.AotBlockInsnCounts[0x27a78] = 5

EsoDoom.AotBlocks[0x27a84] = function(S)
        -- 0x00027a84 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00027a88 JAL
        S.R1 = 0x27a8c
        S.pc = 0x28aa8
        return
end
EsoDoom.AotBlockInsnCounts[0x27a84] = 2

EsoDoom.AotBlocks[0x27a8c] = function(S)
        -- 0x00027a8c LW
        S.R14 = S.mem[(S.R3 + (-348))] or 0
        -- 0x00027a90 LW
        S.R15 = S.mem[(S.R3 + (-352))] or 0
        -- 0x00027a94 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00027a98 SW
        S.mem[(S.R23 + (12))] = S.R22
        -- 0x00027a9c SW
        S.mem[(S.R23 + (56))] = S.R14
        -- 0x00027aa0 SW
        S.mem[(S.R23 + (60))] = S.R15
        -- 0x00027aa4 SW
        S.mem[(S.R23 + (16))] = S.R21
        -- 0x00027aa8 JAL
        S.R1 = 0x27aac
        S.pc = 0x28b60
        return
end
EsoDoom.AotBlockInsnCounts[0x27a8c] = 8

EsoDoom.AotBlocks[0x27aac] = function(S)
        -- 0x00027aac ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027ab0 JAL
        S.pc = 0x27a44
        return
end
EsoDoom.AotBlockInsnCounts[0x27aac] = 2

EsoDoom.AotBlocks[0x27ab4] = function(S)
        -- 0x00027ab4 LW
        S.R15 = S.mem[(S.R10 + (64))] or 0
        -- 0x00027ab8 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00027abc LW
        S.R6 = S.mem[(S.R10 + (104))] or 0
        -- 0x00027ac0 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00027ac4 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00027ac8 LUI
        S.R20 = 0x499000
        -- 0x00027acc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00027ad0 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00027ad4 ADD
        S.R17 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00027ad8 SUB
        S.R16 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00027adc ADD
        S.R13 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00027ae0 ADDI
        S.R20 = BitAnd((S.R20 + (-604)), 0xFFFFFFFF)
        -- 0x00027ae4 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00027ae8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00027aec SW
        S.mem[(S.R3 + (-328))] = S.R10
        -- 0x00027af0 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00027af4 SW
        S.mem[(S.R3 + (-340))] = S.R12
        -- 0x00027af8 SW
        S.mem[(S.R3 + (-336))] = S.R14
        -- 0x00027afc SW
        S.mem[(S.R3 + (-332))] = S.R6
        -- 0x00027b00 SW
        S.mem[(S.R20 + (0))] = S.R17
        -- 0x00027b04 SW
        S.mem[(S.R20 + (4))] = S.R16
        -- 0x00027b08 SW
        S.mem[(S.R20 + (12))] = S.R13
        -- 0x00027b0c SW
        S.mem[(S.R20 + (8))] = S.R15
        -- 0x00027b10 JAL
        S.R1 = 0x27b14
        S.pc = 0x3cc60
        return
end
EsoDoom.AotBlockInsnCounts[0x27ab4] = 24

EsoDoom.AotBlocks[0x27b14] = function(S)
        -- 0x00027b14 LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x00027b18 LW
        S.R15 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00027b1c LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00027b20 LW
        S.R17 = S.mem[(S.R12 + (4))] or 0
        -- 0x00027b24 LW
        S.R12 = S.mem[(S.R3 + (-332))] or 0
        -- 0x00027b28 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00027b2c SW
        S.mem[(S.R3 + (-1384))] = S.R15
        -- 0x00027b30 SW
        S.mem[(S.R3 + (-356))] = S.R13
        -- 0x00027b34 SW
        S.mem[(S.R3 + (-348))] = S.R13
        -- 0x00027b38 SW
        S.mem[(S.R3 + (-352))] = S.R17
        -- 0x00027b3c SW
        S.mem[(S.R3 + (-360))] = S.R0
        -- 0x00027b40 SW
        S.mem[(S.R3 + (-364))] = S.R0
        -- 0x00027b44 SLLI
        S.R15 = BitAnd((S.R12 * 524288), 0xFFFFFFFF)
        -- 0x00027b48 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27cb8 else S.pc = 0x27b4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27b14] = 14

EsoDoom.AotBlocks[0x27b4c] = function(S)
        -- 0x00027b4c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00027b50 LW
        S.R13 = S.mem[(S.R3 + (-248))] or 0
        -- 0x00027b54 LW
        S.R14 = S.mem[(S.R20 + (12))] or 0
        -- 0x00027b58 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00027b5c LW
        S.R18 = S.mem[(S.R20 + (8))] or 0
        -- 0x00027b60 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00027b64 SUB
        S.R15 = BitAnd((S.R18 - S.R13), 0xFFFFFFFF)
        -- 0x00027b68 LW
        S.R12 = S.mem[(S.R3 + (-252))] or 0
        -- 0x00027b6c SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00027b70 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00027b74 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00027b78 LW
        S.R9 = S.mem[(S.R20 + (0))] or 0
        -- 0x00027b7c LW
        S.R24 = S.mem[(S.R20 + (4))] or 0
        -- 0x00027b80 LUI
        S.R18 = 0xffe00000
        -- 0x00027b84 LUI
        S.R13 = 0x200000
        -- 0x00027b88 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00027b8c ADD
        S.R18 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00027b90 ADD
        S.R21 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00027b94 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00027b98 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 23), 0xFFFFFFFF)
        -- 0x00027b9c SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R21, 23), 0xFFFFFFFF)
        -- 0x00027ba0 SUB
        S.R24 = BitAnd((S.R24 - S.R12), 0xFFFFFFFF)
        -- 0x00027ba4 SUB
        S.R9 = BitAnd((S.R9 - S.R12), 0xFFFFFFFF)
        -- 0x00027ba8 BLT
        do local a = S.R21; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27c4c else S.pc = 0x27bac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27b4c] = 24

EsoDoom.AotBlocks[0x27bac] = function(S)
        -- 0x00027bac SUB
        S.R24 = BitAnd((S.R24 - S.R13), 0xFFFFFFFF)
        -- 0x00027bb0 ADD
        S.R9 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00027bb4 LUI
        S.R19 = 0x27000
        -- 0x00027bb8 SRAI
        S.R24 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R24, 23), 0xFFFFFFFF)
        -- 0x00027bbc SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 23), 0xFFFFFFFF)
        -- 0x00027bc0 ADDI
        S.R19 = BitAnd((S.R19 + (-460)), 0xFFFFFFFF)
        -- 0x00027bc4 ADDI
        S.R8 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00027bc8 BGE
        do local a = S.R9; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27bd4 else S.pc = 0x27bcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27bac] = 8

EsoDoom.AotBlocks[0x27bc4] = function(S)
        -- 0x00027bc4 ADDI
        S.R8 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00027bc8 BGE
        do local a = S.R9; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27bd4 else S.pc = 0x27bcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27bc4] = 2

EsoDoom.AotBlocks[0x27bcc] = function(S)
        -- 0x00027bcc JAL
        S.pc = 0x27c1c
        return
end
EsoDoom.AotBlockInsnCounts[0x27bcc] = 1

EsoDoom.AotBlocks[0x27bd0] = function(S)
        -- 0x00027bd0 BLT
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27c1c else S.pc = 0x27bd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27bd0] = 1

EsoDoom.AotBlocks[0x27bd4] = function(S)
        -- 0x00027bd4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027bd8 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00027bdc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027be0 JAL
        S.R1 = 0x27be4
        S.pc = 0x28d24
        return
end
EsoDoom.AotBlockInsnCounts[0x27bd4] = 4

EsoDoom.AotBlocks[0x27be4] = function(S)
        -- 0x00027be4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00027be8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x27bd0 else S.pc = 0x27bec end
        return
end
EsoDoom.AotBlockInsnCounts[0x27be4] = 2

EsoDoom.AotBlocks[0x27bec] = function(S)
        -- 0x00027bec LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027bf0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027bf4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00027bf8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00027bfc LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027c00 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00027c04 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027c08 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027c0c LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027c10 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027c14 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027c18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27bec] = 12

EsoDoom.AotBlocks[0x27c1c] = function(S)
        -- 0x00027c1c ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00027c20 BGE
        do local a = S.R21; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27bc4 else S.pc = 0x27c24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c1c] = 2

EsoDoom.AotBlocks[0x27c24] = function(S)
        -- 0x00027c24 LW
        S.R12 = S.mem[(S.R3 + (-248))] or 0
        -- 0x00027c28 LW
        S.R13 = S.mem[(S.R3 + (-252))] or 0
        -- 0x00027c2c LW
        S.R15 = S.mem[(S.R20 + (8))] or 0
        -- 0x00027c30 LW
        S.R14 = S.mem[(S.R20 + (12))] or 0
        -- 0x00027c34 LW
        S.R24 = S.mem[(S.R20 + (4))] or 0
        -- 0x00027c38 LW
        S.R9 = S.mem[(S.R20 + (0))] or 0
        -- 0x00027c3c SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00027c40 SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00027c44 SUB
        S.R24 = BitAnd((S.R24 - S.R13), 0xFFFFFFFF)
        -- 0x00027c48 SUB
        S.R9 = BitAnd((S.R9 - S.R13), 0xFFFFFFFF)
        -- 0x00027c4c SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 23), 0xFFFFFFFF)
        -- 0x00027c50 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 23), 0xFFFFFFFF)
        -- 0x00027c54 BLT
        do local a = S.R19; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27c9c else S.pc = 0x27c58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c24] = 13

EsoDoom.AotBlocks[0x27c4c] = function(S)
        -- 0x00027c4c SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 23), 0xFFFFFFFF)
        -- 0x00027c50 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 23), 0xFFFFFFFF)
        -- 0x00027c54 BLT
        do local a = S.R19; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27c9c else S.pc = 0x27c58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c4c] = 3

EsoDoom.AotBlocks[0x27c58] = function(S)
        -- 0x00027c58 LUI
        S.R20 = 0x27000
        -- 0x00027c5c SRAI
        S.R24 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R24, 23), 0xFFFFFFFF)
        -- 0x00027c60 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 23), 0xFFFFFFFF)
        -- 0x00027c64 ADDI
        S.R20 = BitAnd((S.R20 + (-1000)), 0xFFFFFFFF)
        -- 0x00027c68 ADDI
        S.R8 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00027c6c BGE
        do local a = S.R9; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27c78 else S.pc = 0x27c70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c58] = 6

EsoDoom.AotBlocks[0x27c68] = function(S)
        -- 0x00027c68 ADDI
        S.R8 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00027c6c BGE
        do local a = S.R9; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27c78 else S.pc = 0x27c70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c68] = 2

EsoDoom.AotBlocks[0x27c70] = function(S)
        -- 0x00027c70 JAL
        S.pc = 0x27c94
        return
end
EsoDoom.AotBlockInsnCounts[0x27c70] = 1

EsoDoom.AotBlocks[0x27c74] = function(S)
        -- 0x00027c74 BLT
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27c94 else S.pc = 0x27c78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c74] = 1

EsoDoom.AotBlocks[0x27c78] = function(S)
        -- 0x00027c78 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027c7c ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00027c80 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027c84 JAL
        S.R1 = 0x27c88
        S.pc = 0x28c3c
        return
end
EsoDoom.AotBlockInsnCounts[0x27c78] = 4

EsoDoom.AotBlocks[0x27c88] = function(S)
        -- 0x00027c88 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00027c8c BNE
        if S.R10 ~= S.R0 then S.pc = 0x27c74 else S.pc = 0x27c90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c88] = 2

EsoDoom.AotBlocks[0x27c90] = function(S)
        -- 0x00027c90 JAL
        S.pc = 0x27bec
        return
end
EsoDoom.AotBlockInsnCounts[0x27c90] = 1

EsoDoom.AotBlocks[0x27c94] = function(S)
        -- 0x00027c94 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00027c98 BGE
        do local a = S.R19; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27c68 else S.pc = 0x27c9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c94] = 2

EsoDoom.AotBlocks[0x27c9c] = function(S)
        -- 0x00027c9c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00027ca0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00027ca4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027ca8 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00027cac LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027cb0 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027cb4 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027cb8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027cbc LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027cc0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027cc4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027cc8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027ccc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27c9c] = 13

EsoDoom.AotBlocks[0x27cb8] = function(S)
        -- 0x00027cb8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027cbc LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027cc0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027cc4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027cc8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027ccc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27cb8] = 6

EsoDoom.AotBlocks[0x27cd0] = function(S)
        -- 0x00027cd0 LW
        S.R12 = S.mem[(S.R10 + (16))] or 0
        -- 0x00027cd4 LW
        S.R11 = S.mem[(S.R10 + (12))] or 0
        -- 0x00027cd8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00027cdc SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00027ce0 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00027ce4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027ce8 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00027cec LW
        S.R9 = S.mem[(S.R10 + (56))] or 0
        -- 0x00027cf0 LW
        S.R18 = S.mem[(S.R10 + (20))] or 0
        -- 0x00027cf4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00027cf8 JAL
        S.R1 = 0x27cfc
        S.pc = 0x27ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x27cd0] = 11

EsoDoom.AotBlocks[0x27cfc] = function(S)
        -- 0x00027cfc LW
        S.R14 = S.mem[(S.R3 + (-348))] or 0
        -- 0x00027d00 LW
        S.R15 = S.mem[(S.R3 + (-352))] or 0
        -- 0x00027d04 LW
        S.R13 = S.mem[(S.R8 + (68))] or 0
        -- 0x00027d08 SW
        S.mem[(S.R8 + (56))] = S.R14
        -- 0x00027d0c SW
        S.mem[(S.R8 + (60))] = S.R15
        -- 0x00027d10 BEQ
        if S.R18 == S.R9 then S.pc = 0x27dfc else S.pc = 0x27d14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27cfc] = 6

EsoDoom.AotBlocks[0x27d14] = function(S)
        -- 0x00027d14 LW
        S.R12 = S.mem[(S.R8 + (20))] or 0
        -- 0x00027d18 ADD
        S.R12 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00027d1c BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27df0 else S.pc = 0x27d20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27d14] = 3

EsoDoom.AotBlocks[0x27d20] = function(S)
        -- 0x00027d20 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00027d24 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27d44 else S.pc = 0x27d28 end end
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
        -- 0x00027d44 LW
        S.R15 = S.mem[(S.R8 + (108))] or 0
        -- 0x00027d48 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x27e28 else S.pc = 0x27d4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27d44] = 2

EsoDoom.AotBlocks[0x27d4c] = function(S)
        -- 0x00027d4c LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00027d50 SLLI
        S.R14 = BitAnd((S.R15 * 16384), 0xFFFFFFFF)
        -- 0x00027d54 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27e04 else S.pc = 0x27d58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27d4c] = 3

EsoDoom.AotBlocks[0x27d58] = function(S)
        -- 0x00027d58 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00027d5c BEQ
        if S.R15 == S.R0 then S.pc = 0x27d28 else S.pc = 0x27d60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27d58] = 2

EsoDoom.AotBlocks[0x27d60] = function(S)
        -- 0x00027d60 LW
        S.R15 = S.mem[(S.R3 + (-436))] or 0
        -- 0x00027d64 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027d68 SW
        S.mem[(S.R3 + (-440))] = S.R13
        -- 0x00027d6c BEQ
        if S.R15 == S.R0 then S.pc = 0x27d28 else S.pc = 0x27d70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27d60] = 4

EsoDoom.AotBlocks[0x27d70] = function(S)
        -- 0x00027d70 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00027d74 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00027d78 BNE
        if S.R15 ~= S.R0 then S.pc = 0x27d28 else S.pc = 0x27d7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x27d70] = 3

EsoDoom.AotBlocks[0x27d7c] = function(S)
        -- 0x00027d7c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027d80 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00027d84 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027d88 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027d8c JAL
        S.R1 = 0x27d90
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x27d7c] = 5

EsoDoom.AotBlocks[0x27d90] = function(S)
        -- 0x00027d90 LW
        S.R14 = S.mem[(S.R8 + (68))] or 0
        -- 0x00027d94 LW
        S.R12 = S.mem[(S.R8 + (20))] or 0
        -- 0x00027d98 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00027d9c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00027da0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00027da4 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00027da8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00027dac ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00027db0 ADDI
        S.R13 = BitAnd((S.R0 + (38)), 0xFFFFFFFF)
        -- 0x00027db4 JAL
        S.R1 = 0x27db8
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x27d90] = 10

EsoDoom.AotBlocks[0x27db8] = function(S)
        -- 0x00027db8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027dbc JAL
        S.R1 = 0x27dc0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x27db8] = 2

EsoDoom.AotBlocks[0x27dc0] = function(S)
        -- 0x00027dc0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027dc4 JAL
        S.R1 = 0x27dc8
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x27dc0] = 2

EsoDoom.AotBlocks[0x27dc8] = function(S)
        -- 0x00027dc8 SUB
        S.R8 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00027dcc SLLI
        S.R8 = BitAnd((S.R8 * 4096), 0xFFFFFFFF)
        -- 0x00027dd0 SW
        S.mem[(S.R9 + (72))] = S.R8
        -- 0x00027dd4 JAL
        S.R1 = 0x27dd8
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x27dc8] = 4

EsoDoom.AotBlocks[0x27dd8] = function(S)
        -- 0x00027dd8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027ddc JAL
        S.R1 = 0x27de0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x27dd8] = 2

EsoDoom.AotBlocks[0x27de0] = function(S)
        -- 0x00027de0 SUB
        S.R8 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00027de4 SLLI
        S.R8 = BitAnd((S.R8 * 4096), 0xFFFFFFFF)
        -- 0x00027de8 SW
        S.mem[(S.R9 + (76))] = S.R8
        -- 0x00027dec JAL
        S.pc = 0x27d28
        return
end
EsoDoom.AotBlockInsnCounts[0x27de0] = 4

EsoDoom.AotBlocks[0x27df0] = function(S)
        -- 0x00027df0 SUB
        S.R12 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00027df4 SW
        S.mem[(S.R8 + (20))] = S.R12
        -- 0x00027df8 JAL
        S.pc = 0x27d20
        return
end
EsoDoom.AotBlockInsnCounts[0x27df0] = 3

EsoDoom.AotBlocks[0x27dfc] = function(S)
        -- 0x00027dfc SW
        S.mem[(S.R8 + (20))] = S.R14
        -- 0x00027e00 JAL
        S.pc = 0x27d20
        return
end
EsoDoom.AotBlockInsnCounts[0x27dfc] = 2

EsoDoom.AotBlocks[0x27e04] = function(S)
        -- 0x00027e04 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027e08 JAL
        S.R1 = 0x27e0c
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x27e04] = 2

EsoDoom.AotBlocks[0x27e0c] = function(S)
        -- 0x00027e0c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027e10 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00027e14 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00027e18 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00027e1c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027e20 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00027e24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27e0c] = 7

EsoDoom.AotBlocks[0x27e28] = function(S)
        -- 0x00027e28 ADDI
        S.R11 = BitAnd((S.R0 + (895)), 0xFFFFFFFF)
        -- 0x00027e2c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027e30 JAL
        S.R1 = 0x27e34
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x27e28] = 3

EsoDoom.AotBlocks[0x27e34] = function(S)
        -- 0x00027e34 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00027e38 SW
        S.mem[(S.R8 + (68))] = S.R0
        -- 0x00027e3c SW
        S.mem[(S.R8 + (64))] = S.R0
        -- 0x00027e40 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x00027e44 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00027e48 JAL
        S.pc = 0x27d28
        return
end
EsoDoom.AotBlockInsnCounts[0x27e34] = 6

EsoDoom.AotBlocks[0x27e4c] = function(S)
        -- 0x00027e4c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00027e50 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00027e54 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00027e58 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00027e5c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00027e60 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00027e64 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00027e68 SW
        S.mem[(S.R3 + (-344))] = S.R0
        -- 0x00027e6c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027e70 ADDI
        S.R22 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00027e74 ADDI
        S.R23 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00027e78 JAL
        S.R1 = 0x27e7c
        S.pc = 0x27ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x27e4c] = 12

EsoDoom.AotBlocks[0x27e7c] = function(S)
        -- 0x00027e7c BEQ
        if S.R10 == S.R0 then S.pc = 0x27f00 else S.pc = 0x27e80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27e7c] = 1

EsoDoom.AotBlocks[0x27e80] = function(S)
        -- 0x00027e80 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00027e84 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00027e88 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00027e8c SLLI
        S.R14 = BitAnd((S.R15 * 524288), 0xFFFFFFFF)
        -- 0x00027e90 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027e94 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27f28 else S.pc = 0x27e98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27e80] = 6

EsoDoom.AotBlocks[0x27e98] = function(S)
        -- 0x00027e98 LW
        S.R14 = S.mem[(S.R3 + (-352))] or 0
        -- 0x00027e9c LW
        S.R13 = S.mem[(S.R3 + (-348))] or 0
        -- 0x00027ea0 LW
        S.R12 = S.mem[(S.R8 + (68))] or 0
        -- 0x00027ea4 SUB
        S.R11 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00027ea8 BLT
        do local a = S.R11; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27ef8 else S.pc = 0x27eac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27e98] = 5

EsoDoom.AotBlocks[0x27eac] = function(S)
        -- 0x00027eac ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00027eb0 SW
        S.mem[(S.R3 + (-344))] = S.R11
        -- 0x00027eb4 SLLI
        S.R11 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00027eb8 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27ed4 else S.pc = 0x27ebc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27eac] = 4

EsoDoom.AotBlocks[0x27ebc] = function(S)
        -- 0x00027ebc LW
        S.R11 = S.mem[(S.R8 + (20))] or 0
        -- 0x00027ec0 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00027ec4 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27ef8 else S.pc = 0x27ec8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27ebc] = 3

EsoDoom.AotBlocks[0x27ec8] = function(S)
        -- 0x00027ec8 SUB
        S.R11 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x00027ecc LUI
        S.R14 = 0x180000
        -- 0x00027ed0 BLT
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27ef8 else S.pc = 0x27ed4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27ec8] = 3

EsoDoom.AotBlocks[0x27ed4] = function(S)
        -- 0x00027ed4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 10), 0xFFFFFFFF)
        -- 0x00027ed8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x00027edc BNE
        if S.R14 ~= S.R0 then S.pc = 0x27ef0 else S.pc = 0x27ee0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27ed4] = 3

EsoDoom.AotBlocks[0x27ee0] = function(S)
        -- 0x00027ee0 LW
        S.R14 = S.mem[(S.R3 + (-356))] or 0
        -- 0x00027ee4 LUI
        S.R15 = 0x180000
        -- 0x00027ee8 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00027eec BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x27ef8 else S.pc = 0x27ef0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x27ee0] = 4

EsoDoom.AotBlocks[0x27ef0] = function(S)
        -- 0x00027ef0 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00027ef4 JAL
        S.pc = 0x27f2c
        return
end
EsoDoom.AotBlockInsnCounts[0x27ef0] = 2

EsoDoom.AotBlocks[0x27ef8] = function(S)
        -- 0x00027ef8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00027efc LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00027f00 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027f04 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027f08 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027f0c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00027f10 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027f14 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027f18 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027f1c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00027f20 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027f24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27ef8] = 12

EsoDoom.AotBlocks[0x27f00] = function(S)
        -- 0x00027f00 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00027f04 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027f08 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027f0c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00027f10 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027f14 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027f18 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027f1c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00027f20 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027f24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27f00] = 10

EsoDoom.AotBlocks[0x27f04] = function(S)
        -- 0x00027f04 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00027f08 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00027f0c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00027f10 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00027f14 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00027f18 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00027f1c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00027f20 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00027f24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27f04] = 9

EsoDoom.AotBlocks[0x27f28] = function(S)
        -- 0x00027f28 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00027f2c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027f30 JAL
        S.R1 = 0x27f34
        S.pc = 0x28aa8
        return
end
EsoDoom.AotBlockInsnCounts[0x27f28] = 3

EsoDoom.AotBlocks[0x27f2c] = function(S)
        -- 0x00027f2c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027f30 JAL
        S.R1 = 0x27f34
        S.pc = 0x28aa8
        return
end
EsoDoom.AotBlockInsnCounts[0x27f2c] = 2

EsoDoom.AotBlocks[0x27f34] = function(S)
        -- 0x00027f34 LW
        S.R15 = S.mem[(S.R3 + (-352))] or 0
        -- 0x00027f38 LW
        S.R14 = S.mem[(S.R3 + (-348))] or 0
        -- 0x00027f3c LW
        S.R13 = S.mem[(S.R8 + (12))] or 0
        -- 0x00027f40 SW
        S.mem[(S.R8 + (60))] = S.R15
        -- 0x00027f44 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x00027f48 SW
        S.mem[(S.R8 + (56))] = S.R14
        -- 0x00027f4c SW
        S.mem[(S.R8 + (12))] = S.R22
        -- 0x00027f50 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027f54 SW
        S.mem[(S.R8 + (16))] = S.R23
        -- 0x00027f58 ADDI
        S.R22 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00027f5c ADDI
        S.R21 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00027f60 JAL
        S.R1 = 0x27f64
        S.pc = 0x28b60
        return
end
EsoDoom.AotBlockInsnCounts[0x27f34] = 12

EsoDoom.AotBlocks[0x27f64] = function(S)
        -- 0x00027f64 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00027f68 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x00027f6c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x9)
        -- 0x00027f70 BNE
        if S.R14 ~= S.R0 then S.pc = 0x28004 else S.pc = 0x27f74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27f64] = 4

EsoDoom.AotBlocks[0x27f74] = function(S)
        -- 0x00027f74 LW
        S.R14 = S.mem[(S.R3 + (-364))] or 0
        -- 0x00027f78 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00027f7c SW
        S.mem[(S.R3 + (-364))] = S.R15
        -- 0x00027f80 BEQ
        if S.R14 == S.R0 then S.pc = 0x28004 else S.pc = 0x27f84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27f74] = 4

EsoDoom.AotBlocks[0x27f84] = function(S)
        -- 0x00027f84 LUI
        S.R14 = 0x499000
        -- 0x00027f88 ADDI
        S.R23 = BitAnd((S.R14 + (-684)), 0xFFFFFFFF)
        -- 0x00027f8c JAL
        S.pc = 0x27fa0
        return
end
EsoDoom.AotBlockInsnCounts[0x27f84] = 3

EsoDoom.AotBlocks[0x27f90] = function(S)
        -- 0x00027f90 LW
        S.R14 = S.mem[(S.R3 + (-364))] or 0
        -- 0x00027f94 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00027f98 SW
        S.mem[(S.R3 + (-364))] = S.R15
        -- 0x00027f9c BEQ
        if S.R14 == S.R0 then S.pc = 0x28004 else S.pc = 0x27fa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27f90] = 4

EsoDoom.AotBlocks[0x27fa0] = function(S)
        -- 0x00027fa0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00027fa4 ADD
        S.R15 = BitAnd((S.R23 + S.R15), 0xFFFFFFFF)
        -- 0x00027fa8 LW
        S.R9 = S.mem[(S.R15 + (0))] or 0
        -- 0x00027fac LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00027fb0 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00027fb4 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00027fb8 JAL
        S.R1 = 0x27fbc
        S.pc = 0x28658
        return
end
EsoDoom.AotBlockInsnCounts[0x27fa0] = 7

EsoDoom.AotBlocks[0x27fbc] = function(S)
        -- 0x00027fbc ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027fc0 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00027fc4 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00027fc8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00027fcc JAL
        S.R1 = 0x27fd0
        S.pc = 0x28658
        return
end
EsoDoom.AotBlockInsnCounts[0x27fbc] = 5

EsoDoom.AotBlocks[0x27fd0] = function(S)
        -- 0x00027fd0 BEQ
        if S.R20 == S.R10 then S.pc = 0x27f90 else S.pc = 0x27fd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27fd0] = 1

EsoDoom.AotBlocks[0x27fd4] = function(S)
        -- 0x00027fd4 LH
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
        -- 0x00027fd8 BEQ
        if S.R15 == S.R0 then S.pc = 0x27f90 else S.pc = 0x27fdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x27fd4] = 2

EsoDoom.AotBlocks[0x27fdc] = function(S)
        -- 0x00027fdc LW
        S.R15 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00027fe0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00027fe4 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00027fe8 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x00027fec SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 6), 0xFFFFFFFF)
        -- 0x00027ff0 JAL
        S.R1 = 0x27ff4
        S.pc = 0x35ca4
        return
end
EsoDoom.AotBlockInsnCounts[0x27fdc] = 6

EsoDoom.AotBlocks[0x27ff4] = function(S)
        -- 0x00027ff4 LW
        S.R14 = S.mem[(S.R3 + (-364))] or 0
        -- 0x00027ff8 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00027ffc SW
        S.mem[(S.R3 + (-364))] = S.R15
        -- 0x00028000 BNE
        if S.R14 ~= S.R0 then S.pc = 0x27fa0 else S.pc = 0x28004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x27ff4] = 4

EsoDoom.AotBlocks[0x28000] = function(S)
        -- 0x00028000 BNE
        if S.R14 ~= S.R0 then S.pc = 0x27fa0 else S.pc = 0x28004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28000] = 1

EsoDoom.AotBlocks[0x28004] = function(S)
        -- 0x00028004 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00028008 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002800c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00028010 JAL
        S.pc = 0x27f04
        return
end
EsoDoom.AotBlockInsnCounts[0x28004] = 4

EsoDoom.AotBlocks[0x28014] = function(S)
        -- 0x00028014 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00028018 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0002801c SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00028020 LUI
        S.R20 = 0x27000
        -- 0x00028024 LUI
        S.R21 = 0x10000
        -- 0x00028028 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0002802c SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00028030 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00028034 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00028038 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0002803c SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x00028040 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00028044 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00028048 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0002804c SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x00028050 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x00028054 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028058 SW
        S.mem[(S.R3 + (-384))] = S.R10
        -- 0x0002805c ADDI
        S.R20 = BitAnd((S.R20 + (92)), 0xFFFFFFFF)
        -- 0x00028060 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00028064 ADDI
        S.R25 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00028068 ADDI
        S.R24 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002806c LW
        S.R9 = S.mem[(S.R8 + (12))] or 0
        -- 0x00028070 LW
        S.R15 = S.mem[(S.R8 + (64))] or 0
        -- 0x00028074 LW
        S.R12 = S.mem[(S.R8 + (72))] or 0
        -- 0x00028078 SUB
        S.R27 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x0002807c ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00028080 BLT
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28090 else S.pc = 0x28084 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28014] = 28

EsoDoom.AotBlocks[0x2806c] = function(S)
        -- 0x0002806c LW
        S.R9 = S.mem[(S.R8 + (12))] or 0
        -- 0x00028070 LW
        S.R15 = S.mem[(S.R8 + (64))] or 0
        -- 0x00028074 LW
        S.R12 = S.mem[(S.R8 + (72))] or 0
        -- 0x00028078 SUB
        S.R27 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x0002807c ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00028080 BLT
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28090 else S.pc = 0x28084 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2806c] = 6

EsoDoom.AotBlocks[0x28084] = function(S)
        -- 0x00028084 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00028088 ADDI
        S.R9 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0002808c ADDI
        S.R27 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00028090 LW
        S.R18 = S.mem[(S.R8 + (16))] or 0
        -- 0x00028094 LW
        S.R13 = S.mem[(S.R8 + (76))] or 0
        -- 0x00028098 SUB
        S.R26 = BitAnd((S.R18 - S.R15), 0xFFFFFFFF)
        -- 0x0002809c ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x000280a0 BLT
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x280b0 else S.pc = 0x280a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28084] = 8

EsoDoom.AotBlocks[0x28090] = function(S)
        -- 0x00028090 LW
        S.R18 = S.mem[(S.R8 + (16))] or 0
        -- 0x00028094 LW
        S.R13 = S.mem[(S.R8 + (76))] or 0
        -- 0x00028098 SUB
        S.R26 = BitAnd((S.R18 - S.R15), 0xFFFFFFFF)
        -- 0x0002809c ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x000280a0 BLT
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x280b0 else S.pc = 0x280a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28090] = 5

EsoDoom.AotBlocks[0x280a4] = function(S)
        -- 0x000280a4 ADDI
        S.R15 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000280a8 ADDI
        S.R18 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000280ac ADDI
        S.R26 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000280b0 ADD
        S.R13 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x000280b4 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000280b8 ADDI
        S.R15 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000280bc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000280c0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000280c4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000280c8 SW
        S.mem[(S.R3 + (-368))] = S.R21
        -- 0x000280cc JAL
        S.R1 = 0x280d0
        S.pc = 0x29568
        return
end
EsoDoom.AotBlockInsnCounts[0x280a4] = 11

EsoDoom.AotBlocks[0x280b0] = function(S)
        -- 0x000280b0 ADD
        S.R13 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x000280b4 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000280b8 ADDI
        S.R15 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000280bc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000280c0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000280c4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000280c8 SW
        S.mem[(S.R3 + (-368))] = S.R21
        -- 0x000280cc JAL
        S.R1 = 0x280d0
        S.pc = 0x29568
        return
end
EsoDoom.AotBlockInsnCounts[0x280b0] = 8

EsoDoom.AotBlocks[0x280d0] = function(S)
        -- 0x000280d0 LW
        S.R13 = S.mem[(S.R8 + (76))] or 0
        -- 0x000280d4 LW
        S.R12 = S.mem[(S.R8 + (72))] or 0
        -- 0x000280d8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000280dc ADD
        S.R13 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x000280e0 ADD
        S.R12 = BitAnd((S.R27 + S.R12), 0xFFFFFFFF)
        -- 0x000280e4 ADDI
        S.R15 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000280e8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000280ec ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000280f0 JAL
        S.R1 = 0x280f4
        S.pc = 0x29568
        return
end
EsoDoom.AotBlockInsnCounts[0x280d0] = 9

EsoDoom.AotBlocks[0x280dc] = function(S)
        -- 0x000280dc ADD
        S.R13 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x000280e0 ADD
        S.R12 = BitAnd((S.R27 + S.R12), 0xFFFFFFFF)
        -- 0x000280e4 ADDI
        S.R15 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000280e8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000280ec ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000280f0 JAL
        S.R1 = 0x280f4
        S.pc = 0x29568
        return
end
EsoDoom.AotBlockInsnCounts[0x280dc] = 6

EsoDoom.AotBlocks[0x280f4] = function(S)
        -- 0x000280f4 LW
        S.R13 = S.mem[(S.R8 + (76))] or 0
        -- 0x000280f8 LW
        S.R12 = S.mem[(S.R8 + (72))] or 0
        -- 0x000280fc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028100 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00028104 ADD
        S.R13 = BitAnd((S.R26 + S.R13), 0xFFFFFFFF)
        -- 0x00028108 ADD
        S.R12 = BitAnd((S.R9 + S.R12), 0xFFFFFFFF)
        -- 0x0002810c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00028110 ADDI
        S.R15 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00028114 JAL
        S.R1 = 0x28118
        S.pc = 0x29568
        return
end
EsoDoom.AotBlockInsnCounts[0x280f4] = 9

EsoDoom.AotBlocks[0x28104] = function(S)
        -- 0x00028104 ADD
        S.R13 = BitAnd((S.R26 + S.R13), 0xFFFFFFFF)
        -- 0x00028108 ADD
        S.R12 = BitAnd((S.R9 + S.R12), 0xFFFFFFFF)
        -- 0x0002810c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00028110 ADDI
        S.R15 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00028114 JAL
        S.R1 = 0x28118
        S.pc = 0x29568
        return
end
EsoDoom.AotBlockInsnCounts[0x28104] = 5

EsoDoom.AotBlocks[0x28118] = function(S)
        -- 0x00028118 LW
        S.R14 = S.mem[(S.R3 + (-368))] or 0
        -- 0x0002811c BEQ
        if S.R14 == S.R21 then S.pc = 0x281a8 else S.pc = 0x28120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28118] = 2

EsoDoom.AotBlocks[0x28120] = function(S)
        -- 0x00028120 ADDI
        S.R14 = BitAnd((S.R14 + (-2048)), 0xFFFFFFFF)
        -- 0x00028124 SW
        S.mem[(S.R3 + (-368))] = S.R14
        -- 0x00028128 BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28200 else S.pc = 0x2812c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28120] = 3

EsoDoom.AotBlocks[0x2812c] = function(S)
        -- 0x0002812c LUI
        S.R15 = 0x10000
        -- 0x00028130 ADDI
        S.R15 = BitAnd((S.R15 + (-2048)), 0xFFFFFFFF)
        -- 0x00028134 SUB
        S.R11 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00028138 SW
        S.mem[(S.R3 + (-368))] = S.R11
        -- 0x0002813c ADDI
        S.R15 = BitAnd((S.R0 + (-2048)), 0xFFFFFFFF)
        -- 0x00028140 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28254 else S.pc = 0x28144 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2812c] = 6

EsoDoom.AotBlocks[0x28144] = function(S)
        -- 0x00028144 LW
        S.R10 = S.mem[(S.R8 + (72))] or 0
        -- 0x00028148 JAL
        S.R1 = 0x2814c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x28144] = 2

EsoDoom.AotBlocks[0x2814c] = function(S)
        -- 0x0002814c SW
        S.mem[(S.R3 + (-388))] = S.R10
        -- 0x00028150 LW
        S.R11 = S.mem[(S.R3 + (-368))] or 0
        -- 0x00028154 LW
        S.R10 = S.mem[(S.R8 + (76))] or 0
        -- 0x00028158 JAL
        S.R1 = 0x2815c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2814c] = 4

EsoDoom.AotBlocks[0x2815c] = function(S)
        -- 0x0002815c LW
        S.R14 = S.mem[(S.R3 + (-376))] or 0
        -- 0x00028160 SW
        S.mem[(S.R3 + (-392))] = S.R10
        -- 0x00028164 LW
        S.R15 = S.mem[(S.R14 + (44))] or 0
        -- 0x00028168 BEQ
        if S.R15 == S.R0 then S.pc = 0x28268 else S.pc = 0x2816c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2815c] = 4

EsoDoom.AotBlocks[0x2816c] = function(S)
        -- 0x0002816c BEQ
        if S.R15 == S.R24 then S.pc = 0x28288 else S.pc = 0x28170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2816c] = 1

EsoDoom.AotBlocks[0x28170] = function(S)
        -- 0x00028170 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00028174 JAL
        S.R1 = 0x28178
        S.pc = 0x277f8
        return
end
EsoDoom.AotBlockInsnCounts[0x28170] = 2

EsoDoom.AotBlocks[0x28178] = function(S)
        -- 0x00028178 LW
        S.R15 = S.mem[(S.R3 + (-388))] or 0
        -- 0x0002817c LW
        S.R10 = S.mem[(S.R3 + (-392))] or 0
        -- 0x00028180 LW
        S.R14 = S.mem[(S.R8 + (16))] or 0
        -- 0x00028184 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x00028188 SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x0002818c ADD
        S.R12 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00028190 SW
        S.mem[(S.R8 + (72))] = S.R15
        -- 0x00028194 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00028198 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002819c JAL
        S.R1 = 0x281a0
        S.pc = 0x27e4c
        return
end
EsoDoom.AotBlockInsnCounts[0x28178] = 10

EsoDoom.AotBlocks[0x28180] = function(S)
        -- 0x00028180 LW
        S.R14 = S.mem[(S.R8 + (16))] or 0
        -- 0x00028184 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x00028188 SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x0002818c ADD
        S.R12 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00028190 SW
        S.mem[(S.R8 + (72))] = S.R15
        -- 0x00028194 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00028198 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002819c JAL
        S.R1 = 0x281a0
        S.pc = 0x27e4c
        return
end
EsoDoom.AotBlockInsnCounts[0x28180] = 8

EsoDoom.AotBlocks[0x281a0] = function(S)
        -- 0x000281a0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x281c4 else S.pc = 0x281a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x281a0] = 1

EsoDoom.AotBlocks[0x281a4] = function(S)
        -- 0x000281a4 BNE
        if S.R25 ~= S.R24 then S.pc = 0x28260 else S.pc = 0x281a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x281a4] = 1

EsoDoom.AotBlocks[0x281a8] = function(S)
        -- 0x000281a8 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x000281ac LW
        S.R15 = S.mem[(S.R8 + (76))] or 0
        -- 0x000281b0 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x000281b4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000281b8 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000281bc JAL
        S.R1 = 0x281c0
        S.pc = 0x27e4c
        return
end
EsoDoom.AotBlockInsnCounts[0x281a8] = 6

EsoDoom.AotBlocks[0x281c0] = function(S)
        -- 0x000281c0 BEQ
        if S.R10 == S.R0 then S.pc = 0x28294 else S.pc = 0x281c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x281c0] = 1

EsoDoom.AotBlocks[0x281c4] = function(S)
        -- 0x000281c4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000281c8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000281cc LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000281d0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000281d4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000281d8 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000281dc LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000281e0 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000281e4 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000281e8 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000281ec LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x000281f0 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x000281f4 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x000281f8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000281fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x281c4] = 15

EsoDoom.AotBlocks[0x28200] = function(S)
        -- 0x00028200 LW
        S.R10 = S.mem[(S.R8 + (72))] or 0
        -- 0x00028204 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00028208 JAL
        S.R1 = 0x2820c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x28200] = 3

EsoDoom.AotBlocks[0x2820c] = function(S)
        -- 0x0002820c LW
        S.R11 = S.mem[(S.R3 + (-368))] or 0
        -- 0x00028210 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028214 LW
        S.R10 = S.mem[(S.R8 + (76))] or 0
        -- 0x00028218 JAL
        S.R1 = 0x2821c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2820c] = 4

EsoDoom.AotBlocks[0x2821c] = function(S)
        -- 0x0002821c LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x00028220 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x00028224 ADD
        S.R11 = BitAnd((S.R9 + S.R11), 0xFFFFFFFF)
        -- 0x00028228 ADD
        S.R12 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0002822c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00028230 JAL
        S.R1 = 0x28234
        S.pc = 0x27e4c
        return
end
EsoDoom.AotBlockInsnCounts[0x2821c] = 6

EsoDoom.AotBlocks[0x28234] = function(S)
        -- 0x00028234 BEQ
        if S.R10 == S.R0 then S.pc = 0x281a8 else S.pc = 0x28238 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28234] = 1

EsoDoom.AotBlocks[0x28238] = function(S)
        -- 0x00028238 LW
        S.R15 = S.mem[(S.R3 + (-368))] or 0
        -- 0x0002823c LUI
        S.R11 = 0x10000
        -- 0x00028240 ADDI
        S.R11 = BitAnd((S.R11 + (-2048)), 0xFFFFFFFF)
        -- 0x00028244 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x00028248 SW
        S.mem[(S.R3 + (-368))] = S.R11
        -- 0x0002824c ADDI
        S.R14 = BitAnd((S.R0 + (-2048)), 0xFFFFFFFF)
        -- 0x00028250 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28278 else S.pc = 0x28254 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28238] = 7

EsoDoom.AotBlocks[0x28254] = function(S)
        -- 0x00028254 LUI
        S.R11 = 0x10000
        -- 0x00028258 SW
        S.mem[(S.R3 + (-368))] = S.R11
        -- 0x0002825c JAL
        S.pc = 0x28144
        return
end
EsoDoom.AotBlockInsnCounts[0x28254] = 3

EsoDoom.AotBlocks[0x28260] = function(S)
        -- 0x00028260 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028264 JAL
        S.pc = 0x2806c
        return
end
EsoDoom.AotBlockInsnCounts[0x28260] = 2

EsoDoom.AotBlocks[0x28268] = function(S)
        -- 0x00028268 LW
        S.R15 = S.mem[(S.R3 + (-388))] or 0
        -- 0x0002826c SW
        S.mem[(S.R3 + (-392))] = S.R0
        -- 0x00028270 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028274 JAL
        S.pc = 0x28180
        return
end
EsoDoom.AotBlockInsnCounts[0x28268] = 4

EsoDoom.AotBlocks[0x28278] = function(S)
        -- 0x00028278 LUI
        S.R14 = 0xf000
        -- 0x0002827c ADDI
        S.R14 = BitAnd((S.R14 + (2047)), 0xFFFFFFFF)
        -- 0x00028280 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28144 else S.pc = 0x28284 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28278] = 3

EsoDoom.AotBlocks[0x28284] = function(S)
        -- 0x00028284 JAL
        S.pc = 0x281c4
        return
end
EsoDoom.AotBlockInsnCounts[0x28284] = 1

EsoDoom.AotBlocks[0x28288] = function(S)
        -- 0x00028288 SW
        S.mem[(S.R3 + (-388))] = S.R0
        -- 0x0002828c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028290 JAL
        S.pc = 0x28180
        return
end
EsoDoom.AotBlockInsnCounts[0x28288] = 3

EsoDoom.AotBlocks[0x28294] = function(S)
        -- 0x00028294 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x00028298 LW
        S.R15 = S.mem[(S.R8 + (72))] or 0
        -- 0x0002829c LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x000282a0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000282a4 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000282a8 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000282ac LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000282b0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000282b4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000282b8 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000282bc LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000282c0 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000282c4 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000282c8 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000282cc LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x000282d0 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x000282d4 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x000282d8 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000282dc ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000282e0 JAL
        S.pc = 0x27e4c
        return
end
EsoDoom.AotBlockInsnCounts[0x28294] = 20

EsoDoom.AotBlocks[0x282e4] = function(S)
        -- 0x000282e4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000282e8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000282ec SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000282f0 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000282f4 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000282f8 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000282fc JAL
        S.R1 = 0x28300
        S.pc = 0x2b408
        return
end
EsoDoom.AotBlockInsnCounts[0x282e4] = 7

EsoDoom.AotBlocks[0x28300] = function(S)
        -- 0x00028300 LW
        S.R13 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00028304 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R8, 19), 0xFFFFFFFF)
        -- 0x00028308 LUI
        S.R15 = 0x6e000
        -- 0x0002830c SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00028310 ADDI
        S.R15 = BitAnd((S.R15 + (-1044)), 0xFFFFFFFF)
        -- 0x00028314 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00028318 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0002831c LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x00028320 LW
        S.R28 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028324 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00028328 MUL
        do local a = S.R17; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002832c LW
        S.R16 = S.mem[(S.R10 + (68))] or 0
        -- 0x00028330 LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x00028334 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00028338 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002833c LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00028340 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 1), 0xFFFFFFFF)
        -- 0x00028344 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00028348 LUI
        S.R13 = 0x80000
        -- 0x0002834c MUL
        do local a = S.R17; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00028350 LUI
        S.R15 = 0x27000
        -- 0x00028354 ADD
        S.R16 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x00028358 SW
        S.mem[(S.R3 + (-400))] = S.R14
        -- 0x0002835c ADDI
        S.R15 = BitAnd((S.R15 + (324)), 0xFFFFFFFF)
        -- 0x00028360 LUI
        S.R29 = 0xa000
        -- 0x00028364 LUI
        S.R6 = 0xffff6000
        -- 0x00028368 ADD
        S.R13 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x0002836c ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x00028370 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00028374 SW
        S.mem[(S.R3 + (-412))] = S.R9
        -- 0x00028378 SW
        S.mem[(S.R3 + (-404))] = S.R16
        -- 0x0002837c SW
        S.mem[(S.R3 + (-148))] = S.R29
        -- 0x00028380 SW
        S.mem[(S.R3 + (-152))] = S.R6
        -- 0x00028384 SW
        S.mem[(S.R3 + (-396))] = S.R0
        -- 0x00028388 JAL
        S.R1 = 0x2838c
        S.pc = 0x29568
        return
end
EsoDoom.AotBlockInsnCounts[0x28300] = 35

EsoDoom.AotBlocks[0x2838c] = function(S)
        -- 0x0002838c LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x00028390 BEQ
        if S.R15 == S.R0 then S.pc = 0x283ac else S.pc = 0x28394 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2838c] = 2

EsoDoom.AotBlocks[0x28394] = function(S)
        -- 0x00028394 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028398 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002839c LW
        S.R10 = S.mem[(S.R3 + (-416))] or 0
        -- 0x000283a0 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000283a4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000283a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28394] = 6

EsoDoom.AotBlocks[0x283ac] = function(S)
        -- 0x000283ac LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000283b0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000283b4 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000283b8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000283bc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000283c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x283ac] = 6

EsoDoom.AotBlocks[0x283c4] = function(S)
        -- 0x000283c4 LW
        S.R16 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000283c8 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 19), 0xFFFFFFFF)
        -- 0x000283cc LUI
        S.R15 = 0x6e000
        -- 0x000283d0 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x000283d4 ADDI
        S.R15 = BitAnd((S.R15 + (-1044)), 0xFFFFFFFF)
        -- 0x000283d8 SW
        S.mem[(S.R3 + (-408))] = S.R14
        -- 0x000283dc ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000283e0 ADD
        S.R16 = BitAnd((S.R16 + S.R11), 0xFFFFFFFF)
        -- 0x000283e4 LW
        S.R11 = S.mem[(S.R16 + (0))] or 0
        -- 0x000283e8 LW
        S.R29 = S.mem[(S.R15 + (0))] or 0
        -- 0x000283ec SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x000283f0 ADDI
        S.R6 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000283f4 MUL
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000283f8 LW
        S.R16 = S.mem[(S.R10 + (68))] or 0
        -- 0x000283fc LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x00028400 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00028404 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028408 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002840c SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 1), 0xFFFFFFFF)
        -- 0x00028410 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00028414 LUI
        S.R28 = 0x80000
        -- 0x00028418 LUI
        S.R15 = 0x27000
        -- 0x0002841c MUL
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00028420 ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00028424 ADD
        S.R16 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x00028428 ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x0002842c ADDI
        S.R15 = BitAnd((S.R15 + (788)), 0xFFFFFFFF)
        -- 0x00028430 SW
        S.mem[(S.R3 + (-400))] = S.R17
        -- 0x00028434 ADD
        S.R13 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00028438 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002843c SW
        S.mem[(S.R3 + (-412))] = S.R6
        -- 0x00028440 SW
        S.mem[(S.R3 + (-416))] = S.R30
        -- 0x00028444 SW
        S.mem[(S.R3 + (-404))] = S.R16
        -- 0x00028448 JAL
        S.pc = 0x29568
        return
end
EsoDoom.AotBlockInsnCounts[0x283c4] = 34

EsoDoom.AotBlocks[0x28404] = function(S)
        -- 0x00028404 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028408 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002840c SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 1), 0xFFFFFFFF)
        -- 0x00028410 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00028414 LUI
        S.R28 = 0x80000
        -- 0x00028418 LUI
        S.R15 = 0x27000
        -- 0x0002841c MUL
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00028420 ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00028424 ADD
        S.R16 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x00028428 ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x0002842c ADDI
        S.R15 = BitAnd((S.R15 + (788)), 0xFFFFFFFF)
        -- 0x00028430 SW
        S.mem[(S.R3 + (-400))] = S.R17
        -- 0x00028434 ADD
        S.R13 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00028438 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002843c SW
        S.mem[(S.R3 + (-412))] = S.R6
        -- 0x00028440 SW
        S.mem[(S.R3 + (-416))] = S.R30
        -- 0x00028444 SW
        S.mem[(S.R3 + (-404))] = S.R16
        -- 0x00028448 JAL
        S.pc = 0x29568
        return
end
EsoDoom.AotBlockInsnCounts[0x28404] = 18

EsoDoom.AotBlocks[0x2844c] = function(S)
        -- 0x0002844c LW
        S.R16 = S.mem[(S.R10 + (0))] or 0
        -- 0x00028450 LW
        S.R13 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00028454 LW
        S.R15 = S.mem[(S.R16 + (32))] or 0
        -- 0x00028458 LUI
        S.R14 = 0x6e000
        -- 0x0002845c ADDI
        S.R14 = BitAnd((S.R14 + (-1044)), 0xFFFFFFFF)
        -- 0x00028460 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00028464 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00028468 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002846c ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00028470 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028474 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00028478 LW
        S.R11 = S.mem[(S.R16 + (16))] or 0
        -- 0x0002847c LW
        S.R10 = S.mem[(S.R16 + (12))] or 0
        -- 0x00028480 SLLI
        S.R13 = BitAnd((S.R13 * 64), 0xFFFFFFFF)
        -- 0x00028484 SLLI
        S.R12 = BitAnd((S.R12 * 64), 0xFFFFFFFF)
        -- 0x00028488 LUI
        S.R15 = 0x27000
        -- 0x0002848c ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00028490 ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x00028494 ADDI
        S.R15 = BitAnd((S.R15 + (1728)), 0xFFFFFFFF)
        -- 0x00028498 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002849c SW
        S.mem[(S.R3 + (-420))] = S.R16
        -- 0x000284a0 JAL
        S.pc = 0x29568
        return
end
EsoDoom.AotBlockInsnCounts[0x2844c] = 22

EsoDoom.AotBlocks[0x284a4] = function(S)
        -- 0x000284a4 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x000284a8 LW
        S.R16 = S.mem[(S.R3 + (-252))] or 0
        -- 0x000284ac SLLI
        S.R14 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x000284b0 ADD
        S.R13 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000284b4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000284b8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000284bc SUB
        S.R13 = BitAnd((S.R13 - S.R16), 0xFFFFFFFF)
        -- 0x000284c0 SUB
        S.R15 = BitAnd((S.R15 - S.R16), 0xFFFFFFFF)
        -- 0x000284c4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000284c8 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x000284cc SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 23), 0xFFFFFFFF)
        -- 0x000284d0 SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 23), 0xFFFFFFFF)
        -- 0x000284d4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000284d8 SW
        S.mem[(S.R3 + (-428))] = S.R10
        -- 0x000284dc SW
        S.mem[(S.R3 + (-424))] = S.R11
        -- 0x000284e0 SW
        S.mem[(S.R3 + (-432))] = S.R12
        -- 0x000284e4 LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x000284e8 LW
        S.R13 = S.mem[(S.R3 + (-248))] or 0
        -- 0x000284ec BLT
        do local a = S.R21; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28558 else S.pc = 0x284f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x284a4] = 19

EsoDoom.AotBlocks[0x284f0] = function(S)
        -- 0x000284f0 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x000284f4 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x000284f8 ADD
        S.R18 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000284fc SUB
        S.R20 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00028500 SUB
        S.R18 = BitAnd((S.R18 - S.R13), 0xFFFFFFFF)
        -- 0x00028504 SUB
        S.R20 = BitAnd((S.R20 - S.R13), 0xFFFFFFFF)
        -- 0x00028508 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 23), 0xFFFFFFFF)
        -- 0x0002850c SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 23), 0xFFFFFFFF)
        -- 0x00028510 BLT
        do local a = S.R18; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2856c else S.pc = 0x28514 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x284f0] = 9

EsoDoom.AotBlocks[0x28514] = function(S)
        -- 0x00028514 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00028518 LUI
        S.R19 = 0x27000
        -- 0x0002851c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00028520 ADDI
        S.R19 = BitAnd((S.R19 + (1836)), 0xFFFFFFFF)
        -- 0x00028524 ADDI
        S.R8 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00028528 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002852c ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00028530 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00028534 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00028538 JAL
        S.R1 = 0x2853c
        S.pc = 0x28d24
        return
end
EsoDoom.AotBlockInsnCounts[0x28514] = 10

EsoDoom.AotBlocks[0x28524] = function(S)
        -- 0x00028524 ADDI
        S.R8 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00028528 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002852c ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00028530 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00028534 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00028538 JAL
        S.R1 = 0x2853c
        S.pc = 0x28d24
        return
end
EsoDoom.AotBlockInsnCounts[0x28524] = 6

EsoDoom.AotBlocks[0x28528] = function(S)
        -- 0x00028528 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002852c ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00028530 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00028534 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00028538 JAL
        S.R1 = 0x2853c
        S.pc = 0x28d24
        return
end
EsoDoom.AotBlockInsnCounts[0x28528] = 5

EsoDoom.AotBlocks[0x2853c] = function(S)
        -- 0x0002853c BGE
        do local a = S.R18; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28528 else S.pc = 0x28540 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2853c] = 1

EsoDoom.AotBlocks[0x28540] = function(S)
        -- 0x00028540 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00028544 BGE
        do local a = S.R21; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28524 else S.pc = 0x28548 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28540] = 2

EsoDoom.AotBlocks[0x28548] = function(S)
        -- 0x00028548 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002854c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00028550 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028554 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028558 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002855c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00028560 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00028564 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00028568 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28548] = 9

EsoDoom.AotBlocks[0x28558] = function(S)
        -- 0x00028558 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002855c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00028560 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00028564 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00028568 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28558] = 5

EsoDoom.AotBlocks[0x2856c] = function(S)
        -- 0x0002856c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00028570 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028574 JAL
        S.pc = 0x28558
        return
end
EsoDoom.AotBlockInsnCounts[0x2856c] = 3

EsoDoom.AotBlocks[0x28578] = function(S)
        -- 0x00028578 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002857c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00028580 LW
        S.R15 = S.mem[(S.R10 + (40))] or 0
        -- 0x00028584 LW
        S.R9 = S.mem[(S.R10 + (36))] or 0
        -- 0x00028588 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0002858c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00028590 SW
        S.mem[(S.R3 + (-436))] = S.R11
        -- 0x00028594 SW
        S.mem[(S.R3 + (-440))] = S.R0
        -- 0x00028598 BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2860c else S.pc = 0x2859c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28578] = 9

EsoDoom.AotBlocks[0x2859c] = function(S)
        -- 0x0002859c LW
        S.R15 = S.mem[(S.R10 + (28))] or 0
        -- 0x000285a0 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x000285a4 LUI
        S.R19 = 0x28000
        -- 0x000285a8 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x000285ac SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000285b0 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000285b4 ADDI
        S.R19 = BitAnd((S.R19 + (-816)), 0xFFFFFFFF)
        -- 0x000285b8 LW
        S.R8 = S.mem[(S.R18 + (32))] or 0
        -- 0x000285bc BLT
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x285e8 else S.pc = 0x285c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2859c] = 9

EsoDoom.AotBlocks[0x285b8] = function(S)
        -- 0x000285b8 LW
        S.R8 = S.mem[(S.R18 + (32))] or 0
        -- 0x000285bc BLT
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x285e8 else S.pc = 0x285c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x285b8] = 2

EsoDoom.AotBlocks[0x285c0] = function(S)
        -- 0x000285c0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000285c4 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000285c8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000285cc JAL
        S.R1 = 0x285d0
        S.pc = 0x28d24
        return
end
EsoDoom.AotBlockInsnCounts[0x285c0] = 4

EsoDoom.AotBlocks[0x285d0] = function(S)
        -- 0x000285d0 LW
        S.R15 = S.mem[(S.R18 + (28))] or 0
        -- 0x000285d4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000285d8 BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x285c0 else S.pc = 0x285dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x285d0] = 3

EsoDoom.AotBlocks[0x285dc] = function(S)
        -- 0x000285dc LW
        S.R14 = S.mem[(S.R18 + (40))] or 0
        -- 0x000285e0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000285e4 BGE
        do local a = S.R14; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x285b8 else S.pc = 0x285e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x285dc] = 3

EsoDoom.AotBlocks[0x285e8] = function(S)
        -- 0x000285e8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000285ec LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000285f0 LW
        S.R10 = S.mem[(S.R3 + (-440))] or 0
        -- 0x000285f4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000285f8 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000285fc LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00028600 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028604 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00028608 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x285e8] = 9

EsoDoom.AotBlocks[0x2860c] = function(S)
        -- 0x0002860c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00028610 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00028614 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028618 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002861c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00028620 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2860c] = 6

EsoDoom.AotBlocks[0x28624] = function(S)
        -- 0x00028624 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28644 else S.pc = 0x28628 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28624] = 1

EsoDoom.AotBlocks[0x28628] = function(S)
        -- 0x00028628 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28630 else S.pc = 0x2862c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28628] = 1

EsoDoom.AotBlocks[0x2862c] = function(S)
        -- 0x0002862c SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x00028630 ADD
        S.R15 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00028634 BLT
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2864c else S.pc = 0x28638 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2862c] = 3

EsoDoom.AotBlocks[0x28630] = function(S)
        -- 0x00028630 ADD
        S.R15 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00028634 BLT
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2864c else S.pc = 0x28638 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28630] = 2

EsoDoom.AotBlocks[0x28638] = function(S)
        -- 0x00028638 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x0002863c SUB
        S.R10 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00028640 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28638] = 3

EsoDoom.AotBlocks[0x28644] = function(S)
        -- 0x00028644 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00028648 JAL
        S.pc = 0x28628
        return
end
EsoDoom.AotBlockInsnCounts[0x28644] = 2

EsoDoom.AotBlocks[0x2864c] = function(S)
        -- 0x0002864c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00028650 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00028654 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2864c] = 3

EsoDoom.AotBlocks[0x28658] = function(S)
        -- 0x00028658 LW
        S.R15 = S.mem[(S.R12 + (8))] or 0
        -- 0x0002865c BNE
        if S.R15 ~= S.R0 then S.pc = 0x28678 else S.pc = 0x28660 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28658] = 2

EsoDoom.AotBlocks[0x28660] = function(S)
        -- 0x00028660 LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x00028664 LW
        S.R15 = S.mem[(S.R12 + (12))] or 0
        -- 0x00028668 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0002866c BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2868c else S.pc = 0x28670 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28660] = 4

EsoDoom.AotBlocks[0x28670] = function(S)
        -- 0x00028670 SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x00028674 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28670] = 2

EsoDoom.AotBlocks[0x28678] = function(S)
        -- 0x00028678 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0002867c LW
        S.R14 = S.mem[(S.R12 + (12))] or 0
        -- 0x00028680 LW
        S.R16 = S.mem[(S.R13 + (4))] or 0
        -- 0x00028684 BNE
        if S.R14 ~= S.R0 then S.pc = 0x28694 else S.pc = 0x28688 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28678] = 4

EsoDoom.AotBlocks[0x28688] = function(S)
        -- 0x00028688 BLT
        do local a = S.R16; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28670 else S.pc = 0x2868c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28688] = 1

EsoDoom.AotBlocks[0x2868c] = function(S)
        -- 0x0002868c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00028690 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2868c] = 2

EsoDoom.AotBlocks[0x28694] = function(S)
        -- 0x00028694 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00028698 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002869c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000286a0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000286a4 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000286a8 SUB
        S.R8 = BitAnd((S.R11 - S.R16), 0xFFFFFFFF)
        -- 0x000286ac SUB
        S.R11 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000286b0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000286b4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000286b8 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x000286bc JAL
        S.R1 = 0x286c0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x28694] = 11

EsoDoom.AotBlocks[0x2869c] = function(S)
        -- 0x0002869c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000286a0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000286a4 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000286a8 SUB
        S.R8 = BitAnd((S.R11 - S.R16), 0xFFFFFFFF)
        -- 0x000286ac SUB
        S.R11 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000286b0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000286b4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000286b8 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x000286bc JAL
        S.R1 = 0x286c0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2869c] = 9

EsoDoom.AotBlocks[0x286c0] = function(S)
        -- 0x000286c0 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x000286c4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000286c8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000286cc LH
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
        -- 0x000286d0 JAL
        S.R1 = 0x286d4
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x286c0] = 5

EsoDoom.AotBlocks[0x286d4] = function(S)
        -- 0x000286d4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000286d8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000286dc SLT
        do local a = S.R10; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x000286e0 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x000286e4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000286e8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000286ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x286d4] = 7

EsoDoom.AotBlocks[0x286f0] = function(S)
        -- 0x000286f0 LW
        S.R14 = S.mem[(S.R11 + (44))] or 0
        -- 0x000286f4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000286f8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000286fc ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00028700 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00028704 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028708 BEQ
        if S.R14 == S.R13 then S.pc = 0x2877c else S.pc = 0x2870c end
        return
end
EsoDoom.AotBlockInsnCounts[0x286f0] = 7

EsoDoom.AotBlocks[0x2870c] = function(S)
        -- 0x0002870c BLTU
        if S.R13 < S.R14 then S.pc = 0x28744 else S.pc = 0x28710 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2870c] = 1

EsoDoom.AotBlocks[0x28710] = function(S)
        -- 0x00028710 BEQ
        if S.R14 == S.R0 then S.pc = 0x287b4 else S.pc = 0x28714 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28710] = 1

EsoDoom.AotBlocks[0x28714] = function(S)
        -- 0x00028714 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00028718 LW
        S.R14 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002871c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00028720 LW
        S.R10 = S.mem[(S.R11 + (0))] or 0
        -- 0x00028724 LW
        S.R15 = S.mem[(S.R12 + (8))] or 0
        -- 0x00028728 SLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x0002872c SLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x00028730 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x287d4 else S.pc = 0x28734 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28714] = 8

EsoDoom.AotBlocks[0x28734] = function(S)
        -- 0x00028734 BNE
        if S.R14 ~= S.R10 then S.pc = 0x288d8 else S.pc = 0x28738 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28734] = 1

EsoDoom.AotBlocks[0x28738] = function(S)
        -- 0x00028738 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002873c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00028740 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28738] = 3

EsoDoom.AotBlocks[0x28744] = function(S)
        -- 0x00028744 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00028748 BNE
        if S.R14 ~= S.R13 then S.pc = 0x288b8 else S.pc = 0x2874c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28744] = 2

EsoDoom.AotBlocks[0x2874c] = function(S)
        -- 0x0002874c LW
        S.R13 = S.mem[(S.R11 + (8))] or 0
        -- 0x00028750 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028754 LW
        S.R11 = S.mem[(S.R10 + (12))] or 0
        -- 0x00028758 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002875c BNE
        if S.R13 ~= S.R0 then S.pc = 0x287fc else S.pc = 0x28760 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2874c] = 5

EsoDoom.AotBlocks[0x28760] = function(S)
        -- 0x00028760 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00028764 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x288ec else S.pc = 0x28768 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28760] = 2

EsoDoom.AotBlocks[0x28768] = function(S)
        -- 0x00028768 LW
        S.R11 = S.mem[(S.R12 + (8))] or 0
        -- 0x0002876c SLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x00028770 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x287f4 else S.pc = 0x28774 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28768] = 3

EsoDoom.AotBlocks[0x28770] = function(S)
        -- 0x00028770 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x287f4 else S.pc = 0x28774 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28770] = 1

EsoDoom.AotBlocks[0x28774] = function(S)
        -- 0x00028774 SLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x00028778 JAL
        S.pc = 0x28734
        return
end
EsoDoom.AotBlockInsnCounts[0x28774] = 2

EsoDoom.AotBlocks[0x2877c] = function(S)
        -- 0x0002877c LW
        S.R13 = S.mem[(S.R11 + (8))] or 0
        -- 0x00028780 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028784 LW
        S.R11 = S.mem[(S.R10 + (8))] or 0
        -- 0x00028788 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002878c BEQ
        if S.R13 == S.R0 then S.pc = 0x287e0 else S.pc = 0x28790 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2877c] = 5

EsoDoom.AotBlocks[0x28790] = function(S)
        -- 0x00028790 LW
        S.R17 = S.mem[(S.R12 + (0))] or 0
        -- 0x00028794 LW
        S.R16 = S.mem[(S.R14 + (4))] or 0
        -- 0x00028798 BNE
        if S.R10 ~= S.R0 then S.pc = 0x288f8 else S.pc = 0x2879c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28790] = 3

EsoDoom.AotBlocks[0x2879c] = function(S)
        -- 0x0002879c LW
        S.R12 = S.mem[(S.R12 + (4))] or 0
        -- 0x000287a0 BLT
        do local a = S.R16; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x288c8 else S.pc = 0x287a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2879c] = 2

EsoDoom.AotBlocks[0x287a4] = function(S)
        -- 0x000287a4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x000287a8 BLT
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x288d0 else S.pc = 0x287ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x287a4] = 2

EsoDoom.AotBlocks[0x287a8] = function(S)
        -- 0x000287a8 BLT
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x288d0 else S.pc = 0x287ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x287a8] = 1

EsoDoom.AotBlocks[0x287ac] = function(S)
        -- 0x000287ac SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x000287b0 JAL
        S.pc = 0x28734
        return
end
EsoDoom.AotBlockInsnCounts[0x287ac] = 2

EsoDoom.AotBlocks[0x287b4] = function(S)
        -- 0x000287b4 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x000287b8 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x000287bc LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x000287c0 LW
        S.R10 = S.mem[(S.R11 + (4))] or 0
        -- 0x000287c4 LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x000287c8 SLT
        do local a = S.R10; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x000287cc SLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x000287d0 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28734 else S.pc = 0x287d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x287b4] = 8

EsoDoom.AotBlocks[0x287d4] = function(S)
        -- 0x000287d4 SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x000287d8 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x000287dc JAL
        S.pc = 0x28734
        return
end
EsoDoom.AotBlockInsnCounts[0x287d4] = 3

EsoDoom.AotBlocks[0x287e0] = function(S)
        -- 0x000287e0 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x000287e4 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x288e0 else S.pc = 0x287e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x287e0] = 2

EsoDoom.AotBlocks[0x287e8] = function(S)
        -- 0x000287e8 LW
        S.R11 = S.mem[(S.R12 + (12))] or 0
        -- 0x000287ec SLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x000287f0 BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28774 else S.pc = 0x287f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x287e8] = 3

EsoDoom.AotBlocks[0x287f0] = function(S)
        -- 0x000287f0 BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28774 else S.pc = 0x287f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x287f0] = 1

EsoDoom.AotBlocks[0x287f4] = function(S)
        -- 0x000287f4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x000287f8 JAL
        S.pc = 0x28734
        return
end
EsoDoom.AotBlockInsnCounts[0x287f4] = 2

EsoDoom.AotBlocks[0x287fc] = function(S)
        -- 0x000287fc LW
        S.R17 = S.mem[(S.R12 + (0))] or 0
        -- 0x00028800 LW
        S.R16 = S.mem[(S.R14 + (4))] or 0
        -- 0x00028804 BEQ
        if S.R10 == S.R0 then S.pc = 0x2879c else S.pc = 0x28808 end
        return
end
EsoDoom.AotBlockInsnCounts[0x287fc] = 3

EsoDoom.AotBlocks[0x28808] = function(S)
        -- 0x00028808 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0002880c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00028810 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00028814 SUB
        S.R11 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00028818 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002881c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00028820 SUB
        S.R8 = BitAnd((S.R17 - S.R16), 0xFFFFFFFF)
        -- 0x00028824 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00028828 JAL
        S.R1 = 0x2882c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x28808] = 9

EsoDoom.AotBlocks[0x28810] = function(S)
        -- 0x00028810 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00028814 SUB
        S.R11 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00028818 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002881c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00028820 SUB
        S.R8 = BitAnd((S.R17 - S.R16), 0xFFFFFFFF)
        -- 0x00028824 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00028828 JAL
        S.R1 = 0x2882c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x28810] = 7

EsoDoom.AotBlocks[0x2882c] = function(S)
        -- 0x0002882c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028830 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028834 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00028838 LH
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
        -- 0x0002883c JAL
        S.R1 = 0x28840
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2882c] = 5

EsoDoom.AotBlocks[0x28840] = function(S)
        -- 0x00028840 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028844 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028848 SLT
        do local a = S.R10; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x0002884c LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x00028850 LW
        S.R11 = S.mem[(S.R12 + (8))] or 0
        -- 0x00028854 LW
        S.R17 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028858 LW
        S.R12 = S.mem[(S.R12 + (4))] or 0
        -- 0x0002885c LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00028860 SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x00028864 BEQ
        if S.R13 == S.R0 then S.pc = 0x28958 else S.pc = 0x28868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28840] = 10

EsoDoom.AotBlocks[0x28868] = function(S)
        -- 0x00028868 LW
        S.R16 = S.mem[(S.R17 + (4))] or 0
        -- 0x0002886c BEQ
        if S.R10 == S.R0 then S.pc = 0x28968 else S.pc = 0x28870 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28868] = 2

EsoDoom.AotBlocks[0x28870] = function(S)
        -- 0x00028870 LW
        S.R13 = S.mem[(S.R17 + (0))] or 0
        -- 0x00028874 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00028878 SUB
        S.R8 = BitAnd((S.R12 - S.R16), 0xFFFFFFFF)
        -- 0x0002887c SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x00028880 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00028884 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00028888 JAL
        S.R1 = 0x2888c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x28870] = 7

EsoDoom.AotBlocks[0x2888c] = function(S)
        -- 0x0002888c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028890 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028894 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00028898 LH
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
        -- 0x0002889c JAL
        S.R1 = 0x288a0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2888c] = 5

EsoDoom.AotBlocks[0x288a0] = function(S)
        -- 0x000288a0 SLT
        do local a = S.R10; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x000288a4 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x000288a8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000288ac LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000288b0 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x000288b4 JAL
        S.pc = 0x28734
        return
end
EsoDoom.AotBlockInsnCounts[0x288a0] = 6

EsoDoom.AotBlocks[0x288b8] = function(S)
        -- 0x000288b8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000288bc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000288c0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000288c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x288b8] = 4

EsoDoom.AotBlocks[0x288c8] = function(S)
        -- 0x000288c8 SLT
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x000288cc JAL
        S.pc = 0x287a8
        return
end
EsoDoom.AotBlockInsnCounts[0x288c8] = 2

EsoDoom.AotBlocks[0x288d0] = function(S)
        -- 0x000288d0 SLT
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x000288d4 JAL
        S.pc = 0x28734
        return
end
EsoDoom.AotBlockInsnCounts[0x288d0] = 2

EsoDoom.AotBlocks[0x288d8] = function(S)
        -- 0x000288d8 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000288dc JAL
        S.pc = 0x28738
        return
end
EsoDoom.AotBlockInsnCounts[0x288d8] = 2

EsoDoom.AotBlocks[0x288e0] = function(S)
        -- 0x000288e0 LW
        S.R11 = S.mem[(S.R12 + (12))] or 0
        -- 0x000288e4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x000288e8 JAL
        S.pc = 0x287f0
        return
end
EsoDoom.AotBlockInsnCounts[0x288e0] = 3

EsoDoom.AotBlocks[0x288ec] = function(S)
        -- 0x000288ec LW
        S.R11 = S.mem[(S.R12 + (8))] or 0
        -- 0x000288f0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x000288f4 JAL
        S.pc = 0x28770
        return
end
EsoDoom.AotBlockInsnCounts[0x288ec] = 3

EsoDoom.AotBlocks[0x288f8] = function(S)
        -- 0x000288f8 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x000288fc SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00028900 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00028904 SUB
        S.R11 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00028908 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002890c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00028910 SUB
        S.R8 = BitAnd((S.R17 - S.R16), 0xFFFFFFFF)
        -- 0x00028914 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00028918 JAL
        S.R1 = 0x2891c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x288f8] = 9

EsoDoom.AotBlocks[0x2891c] = function(S)
        -- 0x0002891c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028920 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028924 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00028928 LH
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
        -- 0x0002892c JAL
        S.R1 = 0x28930
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2891c] = 5

EsoDoom.AotBlocks[0x28930] = function(S)
        -- 0x00028930 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028934 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028938 SLT
        do local a = S.R10; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x0002893c LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x00028940 LW
        S.R11 = S.mem[(S.R12 + (12))] or 0
        -- 0x00028944 LW
        S.R17 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028948 LW
        S.R12 = S.mem[(S.R12 + (4))] or 0
        -- 0x0002894c LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00028950 SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x00028954 BNE
        if S.R13 ~= S.R0 then S.pc = 0x28868 else S.pc = 0x28958 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28930] = 10

EsoDoom.AotBlocks[0x28958] = function(S)
        -- 0x00028958 LW
        S.R15 = S.mem[(S.R17 + (0))] or 0
        -- 0x0002895c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00028960 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00028964 JAL
        S.pc = 0x28770
        return
end
EsoDoom.AotBlockInsnCounts[0x28958] = 4

EsoDoom.AotBlocks[0x28968] = function(S)
        -- 0x00028968 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002896c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00028970 JAL
        S.pc = 0x287a8
        return
end
EsoDoom.AotBlockInsnCounts[0x28968] = 3

EsoDoom.AotBlocks[0x28974] = function(S)
        -- 0x00028974 LW
        S.R14 = S.mem[(S.R12 + (8))] or 0
        -- 0x00028978 LW
        S.R15 = S.mem[(S.R12 + (12))] or 0
        -- 0x0002897c BNE
        if S.R14 ~= S.R0 then S.pc = 0x28990 else S.pc = 0x28980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28974] = 3

EsoDoom.AotBlocks[0x28980] = function(S)
        -- 0x00028980 LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x00028984 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x289cc else S.pc = 0x28988 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28980] = 2

EsoDoom.AotBlocks[0x28988] = function(S)
        -- 0x00028988 SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0002898c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28988] = 2

EsoDoom.AotBlocks[0x28990] = function(S)
        -- 0x00028990 LW
        S.R13 = S.mem[(S.R12 + (4))] or 0
        -- 0x00028994 BNE
        if S.R15 ~= S.R0 then S.pc = 0x289a4 else S.pc = 0x28998 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28990] = 2

EsoDoom.AotBlocks[0x28998] = function(S)
        -- 0x00028998 BLT
        do local a = S.R13; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x289d4 else S.pc = 0x2899c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28998] = 1

EsoDoom.AotBlocks[0x2899c] = function(S)
        -- 0x0002899c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000289a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2899c] = 2

EsoDoom.AotBlocks[0x289a4] = function(S)
        -- 0x000289a4 LW
        S.R16 = S.mem[(S.R12 + (0))] or 0
        -- 0x000289a8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x000289ac SUB
        S.R13 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x000289b0 SUB
        S.R10 = BitAnd((S.R10 - S.R16), 0xFFFFFFFF)
        -- 0x000289b4 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x000289b8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000289bc BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x289dc else S.pc = 0x289c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x289a4] = 7

EsoDoom.AotBlocks[0x289c0] = function(S)
        -- 0x000289c0 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000289c4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x000289c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x289c0] = 3

EsoDoom.AotBlocks[0x289cc] = function(S)
        -- 0x000289cc SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x000289d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x289cc] = 2

EsoDoom.AotBlocks[0x289d4] = function(S)
        -- 0x000289d4 SLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x000289d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x289d4] = 2

EsoDoom.AotBlocks[0x289dc] = function(S)
        -- 0x000289dc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000289e0 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 8), 0xFFFFFFFF)
        -- 0x000289e4 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x000289e8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000289ec SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000289f0 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000289f4 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x000289f8 JAL
        S.R1 = 0x289fc
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x289dc] = 8

EsoDoom.AotBlocks[0x289fc] = function(S)
        -- 0x000289fc LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028a00 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028a04 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028a08 LW
        S.R11 = S.mem[(S.R12 + (8))] or 0
        -- 0x00028a0c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 8), 0xFFFFFFFF)
        -- 0x00028a10 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 8), 0xFFFFFFFF)
        -- 0x00028a14 JAL
        S.R1 = 0x28a18
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x289fc] = 7

EsoDoom.AotBlocks[0x28a10] = function(S)
        -- 0x00028a10 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 8), 0xFFFFFFFF)
        -- 0x00028a14 JAL
        S.R1 = 0x28a18
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x28a10] = 2

EsoDoom.AotBlocks[0x28a18] = function(S)
        -- 0x00028a18 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00028a1c SLT
        do local a = S.R10; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x00028a20 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00028a24 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x00028a28 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00028a2c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28a18] = 6

EsoDoom.AotBlocks[0x28a30] = function(S)
        -- 0x00028a30 LH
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
        -- 0x00028a34 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00028a38 BEQ
        if S.R14 == S.R15 then S.pc = 0x28a9c else S.pc = 0x28a3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28a30] = 3

EsoDoom.AotBlocks[0x28a3c] = function(S)
        -- 0x00028a3c LW
        S.R13 = S.mem[(S.R10 + (48))] or 0
        -- 0x00028a40 LW
        S.R14 = S.mem[(S.R10 + (52))] or 0
        -- 0x00028a44 LW
        S.R15 = S.mem[(S.R13 + (4))] or 0
        -- 0x00028a48 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x00028a4c BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28a84 else S.pc = 0x28a50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28a3c] = 5

EsoDoom.AotBlocks[0x28a50] = function(S)
        -- 0x00028a50 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00028a54 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00028a58 SW
        S.mem[(S.R3 + (-304))] = S.R15
        -- 0x00028a5c BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28a74 else S.pc = 0x28a60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28a50] = 4

EsoDoom.AotBlocks[0x28a60] = function(S)
        -- 0x00028a60 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00028a64 SW
        S.mem[(S.R3 + (-308))] = S.R14
        -- 0x00028a68 SW
        S.mem[(S.R3 + (-316))] = S.R13
        -- 0x00028a6c SW
        S.mem[(S.R3 + (-312))] = S.R15
        -- 0x00028a70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28a60] = 5

EsoDoom.AotBlocks[0x28a74] = function(S)
        -- 0x00028a74 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00028a78 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00028a7c ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00028a80 JAL
        S.pc = 0x28a60
        return
end
EsoDoom.AotBlockInsnCounts[0x28a74] = 4

EsoDoom.AotBlocks[0x28a84] = function(S)
        -- 0x00028a84 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00028a88 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00028a8c ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00028a90 SW
        S.mem[(S.R3 + (-304))] = S.R15
        -- 0x00028a94 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28a60 else S.pc = 0x28a98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28a84] = 5

EsoDoom.AotBlocks[0x28a98] = function(S)
        -- 0x00028a98 JAL
        S.pc = 0x28a74
        return
end
EsoDoom.AotBlockInsnCounts[0x28a98] = 1

EsoDoom.AotBlocks[0x28a9c] = function(S)
        -- 0x00028a9c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028aa0 SW
        S.mem[(S.R3 + (-312))] = S.R15
        -- 0x00028aa4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28a9c] = 3

EsoDoom.AotBlocks[0x28aa8] = function(S)
        -- 0x00028aa8 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00028aac ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x00028ab0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x28ad0 else S.pc = 0x28ab4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28aa8] = 3

EsoDoom.AotBlocks[0x28ab4] = function(S)
        -- 0x00028ab4 LW
        S.R14 = S.mem[(S.R10 + (24))] or 0
        -- 0x00028ab8 BEQ
        if S.R14 == S.R0 then S.pc = 0x28ac4 else S.pc = 0x28abc end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ab4] = 2

EsoDoom.AotBlocks[0x28abc] = function(S)
        -- 0x00028abc LW
        S.R13 = S.mem[(S.R10 + (28))] or 0
        -- 0x00028ac0 SW
        S.mem[(S.R14 + (28))] = S.R13
        -- 0x00028ac4 LW
        S.R13 = S.mem[(S.R10 + (28))] or 0
        -- 0x00028ac8 BEQ
        if S.R13 == S.R0 then S.pc = 0x28b18 else S.pc = 0x28acc end
        return
end
EsoDoom.AotBlockInsnCounts[0x28abc] = 4

EsoDoom.AotBlocks[0x28ac4] = function(S)
        -- 0x00028ac4 LW
        S.R13 = S.mem[(S.R10 + (28))] or 0
        -- 0x00028ac8 BEQ
        if S.R13 == S.R0 then S.pc = 0x28b18 else S.pc = 0x28acc end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ac4] = 2

EsoDoom.AotBlocks[0x28acc] = function(S)
        -- 0x00028acc SW
        S.mem[(S.R13 + (24))] = S.R14
        -- 0x00028ad0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x00028ad4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x28b14 else S.pc = 0x28ad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28acc] = 3

EsoDoom.AotBlocks[0x28ad0] = function(S)
        -- 0x00028ad0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x00028ad4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x28b14 else S.pc = 0x28ad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ad0] = 2

EsoDoom.AotBlocks[0x28ad8] = function(S)
        -- 0x00028ad8 LW
        S.R15 = S.mem[(S.R10 + (44))] or 0
        -- 0x00028adc BEQ
        if S.R15 == S.R0 then S.pc = 0x28ae8 else S.pc = 0x28ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ad8] = 2

EsoDoom.AotBlocks[0x28ae0] = function(S)
        -- 0x00028ae0 LW
        S.R14 = S.mem[(S.R10 + (48))] or 0
        -- 0x00028ae4 SW
        S.mem[(S.R15 + (48))] = S.R14
        -- 0x00028ae8 LW
        S.R14 = S.mem[(S.R10 + (48))] or 0
        -- 0x00028aec BEQ
        if S.R14 == S.R0 then S.pc = 0x28af8 else S.pc = 0x28af0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ae0] = 4

EsoDoom.AotBlocks[0x28ae8] = function(S)
        -- 0x00028ae8 LW
        S.R14 = S.mem[(S.R10 + (48))] or 0
        -- 0x00028aec BEQ
        if S.R14 == S.R0 then S.pc = 0x28af8 else S.pc = 0x28af0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ae8] = 2

EsoDoom.AotBlocks[0x28af0] = function(S)
        -- 0x00028af0 SW
        S.mem[(S.R14 + (44))] = S.R15
        -- 0x00028af4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28af0] = 2

EsoDoom.AotBlocks[0x28af8] = function(S)
        -- 0x00028af8 LW
        S.R13 = S.mem[(S.R3 + (-248))] or 0
        -- 0x00028afc LW
        S.R14 = S.mem[(S.R10 + (12))] or 0
        -- 0x00028b00 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00028b04 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 23), 0xFFFFFFFF)
        -- 0x00028b08 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28b14 else S.pc = 0x28b0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28af8] = 5

EsoDoom.AotBlocks[0x28b0c] = function(S)
        -- 0x00028b0c LW
        S.R14 = S.mem[(S.R3 + (-232))] or 0
        -- 0x00028b10 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28b28 else S.pc = 0x28b14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28b0c] = 2

EsoDoom.AotBlocks[0x28b14] = function(S)
        -- 0x00028b14 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28b14] = 1

EsoDoom.AotBlocks[0x28b18] = function(S)
        -- 0x00028b18 LW
        S.R13 = S.mem[(S.R10 + (52))] or 0
        -- 0x00028b1c LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00028b20 SW
        S.mem[(S.R13 + (72))] = S.R14
        -- 0x00028b24 JAL
        S.pc = 0x28ad0
        return
end
EsoDoom.AotBlockInsnCounts[0x28b18] = 4

EsoDoom.AotBlocks[0x28b28] = function(S)
        -- 0x00028b28 LW
        S.R11 = S.mem[(S.R3 + (-252))] or 0
        -- 0x00028b2c LW
        S.R12 = S.mem[(S.R10 + (16))] or 0
        -- 0x00028b30 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00028b34 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 23), 0xFFFFFFFF)
        -- 0x00028b38 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28b14 else S.pc = 0x28b3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28b28] = 5

EsoDoom.AotBlocks[0x28b3c] = function(S)
        -- 0x00028b3c LW
        S.R12 = S.mem[(S.R3 + (-236))] or 0
        -- 0x00028b40 BGE
        do local a = S.R11; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28b14 else S.pc = 0x28b44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28b3c] = 2

EsoDoom.AotBlocks[0x28b44] = function(S)
        -- 0x00028b44 MUL
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00028b48 LW
        S.R12 = S.mem[(S.R3 + (-256))] or 0
        -- 0x00028b4c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00028b50 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00028b54 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00028b58 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00028b5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28b44] = 7

EsoDoom.AotBlocks[0x28b60] = function(S)
        -- 0x00028b60 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00028b64 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00028b68 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00028b6c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028b70 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00028b74 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00028b78 JAL
        S.R1 = 0x28b7c
        S.pc = 0x3cc60
        return
end
EsoDoom.AotBlockInsnCounts[0x28b60] = 7

EsoDoom.AotBlocks[0x28b7c] = function(S)
        -- 0x00028b7c LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00028b80 SW
        S.mem[(S.R8 + (52))] = S.R10
        -- 0x00028b84 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x00028b88 BNE
        if S.R14 ~= S.R0 then S.pc = 0x28ba8 else S.pc = 0x28b8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28b7c] = 4

EsoDoom.AotBlocks[0x28b8c] = function(S)
        -- 0x00028b8c LW
        S.R13 = S.mem[(S.R10 + (0))] or 0
        -- 0x00028b90 SW
        S.mem[(S.R8 + (28))] = S.R0
        -- 0x00028b94 LW
        S.R14 = S.mem[(S.R13 + (72))] or 0
        -- 0x00028b98 SW
        S.mem[(S.R8 + (24))] = S.R14
        -- 0x00028b9c BEQ
        if S.R14 == S.R0 then S.pc = 0x28ba4 else S.pc = 0x28ba0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28b8c] = 5

EsoDoom.AotBlocks[0x28ba0] = function(S)
        -- 0x00028ba0 SW
        S.mem[(S.R14 + (28))] = S.R8
        -- 0x00028ba4 SW
        S.mem[(S.R13 + (72))] = S.R8
        -- 0x00028ba8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x00028bac BNE
        if S.R15 ~= S.R0 then S.pc = 0x28c14 else S.pc = 0x28bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ba0] = 4

EsoDoom.AotBlocks[0x28ba4] = function(S)
        -- 0x00028ba4 SW
        S.mem[(S.R13 + (72))] = S.R8
        -- 0x00028ba8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x00028bac BNE
        if S.R15 ~= S.R0 then S.pc = 0x28c14 else S.pc = 0x28bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ba4] = 3

EsoDoom.AotBlocks[0x28ba8] = function(S)
        -- 0x00028ba8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x00028bac BNE
        if S.R15 ~= S.R0 then S.pc = 0x28c14 else S.pc = 0x28bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ba8] = 2

EsoDoom.AotBlocks[0x28bb0] = function(S)
        -- 0x00028bb0 LW
        S.R14 = S.mem[(S.R3 + (-248))] or 0
        -- 0x00028bb4 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00028bb8 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00028bbc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 23), 0xFFFFFFFF)
        -- 0x00028bc0 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28c24 else S.pc = 0x28bc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28bb0] = 5

EsoDoom.AotBlocks[0x28bc4] = function(S)
        -- 0x00028bc4 LW
        S.R15 = S.mem[(S.R3 + (-232))] or 0
        -- 0x00028bc8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28c24 else S.pc = 0x28bcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28bc4] = 2

EsoDoom.AotBlocks[0x28bcc] = function(S)
        -- 0x00028bcc LW
        S.R12 = S.mem[(S.R3 + (-252))] or 0
        -- 0x00028bd0 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x00028bd4 SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x00028bd8 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 23), 0xFFFFFFFF)
        -- 0x00028bdc BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28c24 else S.pc = 0x28be0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28bcc] = 5

EsoDoom.AotBlocks[0x28be0] = function(S)
        -- 0x00028be0 LW
        S.R13 = S.mem[(S.R3 + (-236))] or 0
        -- 0x00028be4 BGE
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28c24 else S.pc = 0x28be8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28be0] = 2

EsoDoom.AotBlocks[0x28be8] = function(S)
        -- 0x00028be8 MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00028bec LW
        S.R13 = S.mem[(S.R3 + (-256))] or 0
        -- 0x00028bf0 SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x00028bf4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00028bf8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00028bfc ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00028c00 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028c04 SW
        S.mem[(S.R8 + (44))] = S.R14
        -- 0x00028c08 BEQ
        if S.R14 == S.R0 then S.pc = 0x28c10 else S.pc = 0x28c0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28be8] = 9

EsoDoom.AotBlocks[0x28c0c] = function(S)
        -- 0x00028c0c SW
        S.mem[(S.R14 + (48))] = S.R8
        -- 0x00028c10 SW
        S.mem[(S.R15 + (0))] = S.R8
        -- 0x00028c14 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028c18 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028c1c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00028c20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28c0c] = 6

EsoDoom.AotBlocks[0x28c10] = function(S)
        -- 0x00028c10 SW
        S.mem[(S.R15 + (0))] = S.R8
        -- 0x00028c14 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028c18 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028c1c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00028c20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28c10] = 5

EsoDoom.AotBlocks[0x28c14] = function(S)
        -- 0x00028c14 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028c18 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028c1c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00028c20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28c14] = 4

EsoDoom.AotBlocks[0x28c24] = function(S)
        -- 0x00028c24 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028c28 SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x00028c2c SW
        S.mem[(S.R8 + (44))] = S.R0
        -- 0x00028c30 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028c34 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00028c38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28c24] = 6

EsoDoom.AotBlocks[0x28c3c] = function(S)
        -- 0x00028c3c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x00028c40 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28cfc else S.pc = 0x28c44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28c3c] = 2

EsoDoom.AotBlocks[0x28c44] = function(S)
        -- 0x00028c44 LW
        S.R15 = S.mem[(S.R3 + (-232))] or 0
        -- 0x00028c48 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28cfc else S.pc = 0x28c4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28c44] = 2

EsoDoom.AotBlocks[0x28c4c] = function(S)
        -- 0x00028c4c LW
        S.R14 = S.mem[(S.R3 + (-236))] or 0
        -- 0x00028c50 BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28cfc else S.pc = 0x28c54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28c4c] = 2

EsoDoom.AotBlocks[0x28c54] = function(S)
        -- 0x00028c54 MUL
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00028c58 LW
        S.R14 = S.mem[(S.R3 + (-240))] or 0
        -- 0x00028c5c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00028c60 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00028c64 LW
        S.R8 = S.mem[(S.R3 + (-244))] or 0
        -- 0x00028c68 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00028c6c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00028c70 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00028c74 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00028c78 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00028c7c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00028c80 LH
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
        -- 0x00028c84 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00028c88 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00028c8c LH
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
        -- 0x00028c90 BEQ
        if S.R14 == S.R18 then S.pc = 0x28ce4 else S.pc = 0x28c94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28c54] = 16

EsoDoom.AotBlocks[0x28c94] = function(S)
        -- 0x00028c94 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00028c98 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00028c9c SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00028ca0 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00028ca4 LW
        S.R15 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00028ca8 SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x00028cac LW
        S.R13 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00028cb0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00028cb4 LW
        S.R14 = S.mem[(S.R15 + (56))] or 0
        -- 0x00028cb8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00028cbc BEQ
        if S.R14 == S.R13 then S.pc = 0x28ccc else S.pc = 0x28cc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28c94] = 11

EsoDoom.AotBlocks[0x28ca4] = function(S)
        -- 0x00028ca4 LW
        S.R15 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00028ca8 SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x00028cac LW
        S.R13 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00028cb0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00028cb4 LW
        S.R14 = S.mem[(S.R15 + (56))] or 0
        -- 0x00028cb8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00028cbc BEQ
        if S.R14 == S.R13 then S.pc = 0x28ccc else S.pc = 0x28cc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ca4] = 7

EsoDoom.AotBlocks[0x28cc0] = function(S)
        -- 0x00028cc0 SW
        S.mem[(S.R15 + (56))] = S.R13
        -- 0x00028cc4 JALR
        do local t = S.R9 + (0); S.R1 = 0x28cc8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28cc0] = 2

EsoDoom.AotBlocks[0x28ccc] = function(S)
        -- 0x00028ccc LH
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
        -- 0x00028cd0 ADDI
        S.R8 = BitAnd((S.R8 + (2)), 0xFFFFFFFF)
        -- 0x00028cd4 BNE
        if S.R14 ~= S.R18 then S.pc = 0x28ca4 else S.pc = 0x28cd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ccc] = 3

EsoDoom.AotBlocks[0x28cd8] = function(S)
        -- 0x00028cd8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00028cdc LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028ce0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028ce4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00028ce8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00028cec LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00028cf0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028cf4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00028cf8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28cd8] = 9

EsoDoom.AotBlocks[0x28ce4] = function(S)
        -- 0x00028ce4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00028ce8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00028cec LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00028cf0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028cf4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00028cf8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ce4] = 6

EsoDoom.AotBlocks[0x28cfc] = function(S)
        -- 0x00028cfc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028d00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28cfc] = 2

EsoDoom.AotBlocks[0x28d04] = function(S)
        -- 0x00028d04 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00028d08 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00028d0c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00028d10 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028d14 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028d18 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00028d1c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00028d20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28d04] = 8

EsoDoom.AotBlocks[0x28d24] = function(S)
        -- 0x00028d24 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x00028d28 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28d98 else S.pc = 0x28d2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28d24] = 2

EsoDoom.AotBlocks[0x28d2c] = function(S)
        -- 0x00028d2c LW
        S.R15 = S.mem[(S.R3 + (-232))] or 0
        -- 0x00028d30 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28d98 else S.pc = 0x28d34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28d2c] = 2

EsoDoom.AotBlocks[0x28d34] = function(S)
        -- 0x00028d34 LW
        S.R14 = S.mem[(S.R3 + (-236))] or 0
        -- 0x00028d38 BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28d98 else S.pc = 0x28d3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28d34] = 2

EsoDoom.AotBlocks[0x28d3c] = function(S)
        -- 0x00028d3c MUL
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00028d40 LW
        S.R14 = S.mem[(S.R3 + (-256))] or 0
        -- 0x00028d44 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00028d48 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00028d4c SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00028d50 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00028d54 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00028d58 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00028d5c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00028d60 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00028d64 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028d68 BNE
        if S.R8 ~= S.R0 then S.pc = 0x28d78 else S.pc = 0x28d6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28d3c] = 12

EsoDoom.AotBlocks[0x28d6c] = function(S)
        -- 0x00028d6c JAL
        S.pc = 0x28da0
        return
end
EsoDoom.AotBlockInsnCounts[0x28d6c] = 1

EsoDoom.AotBlocks[0x28d78] = function(S)
        -- 0x00028d78 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00028d7c JALR
        do local t = S.R9 + (0); S.R1 = 0x28d80; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28d78] = 2

EsoDoom.AotBlocks[0x28d98] = function(S)
        -- 0x00028d98 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028d9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28d98] = 2

EsoDoom.AotBlocks[0x28da0] = function(S)
        -- 0x00028da0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00028da4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00028da8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00028dac ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028db0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00028db4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28da0] = 6

EsoDoom.AotBlocks[0x28db8] = function(S)
        -- 0x00028db8 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00028dbc SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00028dc0 LUI
        S.R18 = 0x499000
        -- 0x00028dc4 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00028dc8 ADDI
        S.R9 = BitAnd((S.R18 + (-588)), 0xFFFFFFFF)
        -- 0x00028dcc LW
        S.R13 = S.mem[(S.R9 + (8))] or 0
        -- 0x00028dd0 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00028dd4 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00028dd8 LUI
        S.R15 = 0x100000
        -- 0x00028ddc LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00028de0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028de4 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28df8 else S.pc = 0x28de8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28db8] = 12

EsoDoom.AotBlocks[0x28de8] = function(S)
        -- 0x00028de8 LW
        S.R12 = S.mem[(S.R9 + (12))] or 0
        -- 0x00028dec LUI
        S.R11 = 0x200000
        -- 0x00028df0 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00028df4 BGEU
        if S.R11 >= S.R15 then S.pc = 0x29054 else S.pc = 0x28df8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28de8] = 4

EsoDoom.AotBlocks[0x28df8] = function(S)
        -- 0x00028df8 LW
        S.R11 = S.mem[(S.R14 + (4))] or 0
        -- 0x00028dfc LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x00028e00 ADDI
        S.R12 = BitAnd((S.R18 + (-588)), 0xFFFFFFFF)
        -- 0x00028e04 JAL
        S.R1 = 0x28e08
        S.pc = 0x28974
        return
end
EsoDoom.AotBlockInsnCounts[0x28df8] = 4

EsoDoom.AotBlocks[0x28e08] = function(S)
        -- 0x00028e08 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x00028e0c ADDI
        S.R12 = BitAnd((S.R18 + (-588)), 0xFFFFFFFF)
        -- 0x00028e10 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028e14 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x00028e18 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028e1c JAL
        S.R1 = 0x28e20
        S.pc = 0x28974
        return
end
EsoDoom.AotBlockInsnCounts[0x28e08] = 6

EsoDoom.AotBlocks[0x28e20] = function(S)
        -- 0x00028e20 BEQ
        if S.R18 == S.R10 then S.pc = 0x29038 else S.pc = 0x28e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28e20] = 1

EsoDoom.AotBlocks[0x28e24] = function(S)
        -- 0x00028e24 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x00028e28 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00028e2c LW
        S.R11 = S.mem[(S.R9 + (8))] or 0
        -- 0x00028e30 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 8), 0xFFFFFFFF)
        -- 0x00028e34 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00028e38 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00028e3c LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00028e40 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00028e44 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00028e48 ADDI
        S.R21 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00028e4c LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00028e50 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00028e54 ADDI
        S.R20 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00028e58 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00028e5c JAL
        S.R1 = 0x28e60
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x28e24] = 15

EsoDoom.AotBlocks[0x28e60] = function(S)
        -- 0x00028e60 LW
        S.R11 = S.mem[(S.R9 + (12))] or 0
        -- 0x00028e64 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00028e68 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x00028e6c JAL
        S.R1 = 0x28e70
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x28e60] = 4

EsoDoom.AotBlocks[0x28e70] = function(S)
        -- 0x00028e70 SUB
        S.R5 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00028e74 BNE
        if S.R18 ~= S.R10 then S.pc = 0x29090 else S.pc = 0x28e78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28e70] = 2

EsoDoom.AotBlocks[0x28e78] = function(S)
        -- 0x00028e78 LW
        S.R15 = S.mem[(S.R3 + (-324))] or 0
        -- 0x00028e7c BNE
        if S.R15 ~= S.R0 then S.pc = 0x290f4 else S.pc = 0x28e80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28e78] = 2

EsoDoom.AotBlocks[0x28e80] = function(S)
        -- 0x00028e80 LW
        S.R6 = S.mem[(S.R3 + (-320))] or 0
        -- 0x00028e84 LUI
        S.R12 = 0x499000
        -- 0x00028e88 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028e8c ADDI
        S.R12 = BitAnd((S.R12 + (-572)), 0xFFFFFFFF)
        -- 0x00028e90 SW
        S.mem[(S.R6 + (4))] = S.R15
        -- 0x00028e94 SW
        S.mem[(S.R6 + (0))] = S.R5
        -- 0x00028e98 SW
        S.mem[(S.R6 + (8))] = S.R8
        -- 0x00028e9c SUB
        S.R16 = BitAnd((S.R6 - S.R12), 0xFFFFFFFF)
        -- 0x00028ea0 ADDI
        S.R15 = BitAnd((S.R0 + (1536)), 0xFFFFFFFF)
        -- 0x00028ea4 BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29024 else S.pc = 0x28ea8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28e80] = 10

EsoDoom.AotBlocks[0x28ea8] = function(S)
        -- 0x00028ea8 LUI
        S.R30 = 0x6b000
        -- 0x00028eac ADDI
        S.R30 = BitAnd((S.R30 + (220)), 0xFFFFFFFF)
        -- 0x00028eb0 ADDI
        S.R14 = BitAnd((S.R30 + (12)), 0xFFFFFFFF)
        -- 0x00028eb4 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00028eb8 ADDI
        S.R28 = BitAnd((S.R16 + (-1548)), 0xFFFFFFFF)
        -- 0x00028ebc ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028ec0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028ec4 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00028ec8 JAL
        S.pc = 0x28ed8
        return
end
EsoDoom.AotBlockInsnCounts[0x28ea8] = 9

EsoDoom.AotBlocks[0x28ecc] = function(S)
        -- 0x00028ecc LW
        S.R12 = S.mem[(S.R13 + (-12))] or 0
        -- 0x00028ed0 ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x00028ed4 BEQ
        if S.R12 == S.R0 then S.pc = 0x28f48 else S.pc = 0x28ed8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ecc] = 3

EsoDoom.AotBlocks[0x28ed8] = function(S)
        -- 0x00028ed8 ADDI
        S.R31 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00028edc ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00028ee0 ADDI
        S.R13 = BitAnd((S.R13 + (12)), 0xFFFFFFFF)
        -- 0x00028ee4 BGE
        do local a = S.R28; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28ecc else S.pc = 0x28ee8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ed8] = 4

EsoDoom.AotBlocks[0x28ee8] = function(S)
        -- 0x00028ee8 SLLI
        S.R15 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00028eec ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00028ef0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00028ef4 ADD
        S.R15 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x00028ef8 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x00028efc BEQ
        if S.R13 == S.R0 then S.pc = 0x28f48 else S.pc = 0x28f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28ee8] = 6

EsoDoom.AotBlocks[0x28f00] = function(S)
        -- 0x00028f00 LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x00028f04 SUB
        S.R28 = BitAnd((S.R28 - S.R31), 0xFFFFFFFF)
        -- 0x00028f08 BNE
        if S.R15 ~= S.R0 then S.pc = 0x28f2c else S.pc = 0x28f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f00] = 3

EsoDoom.AotBlocks[0x28f0c] = function(S)
        -- 0x00028f0c BGE
        do local a = S.R28; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28f14 else S.pc = 0x28f10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f0c] = 1

EsoDoom.AotBlocks[0x28f10] = function(S)
        -- 0x00028f10 ADDI
        S.R28 = BitAnd((S.R28 + (3)), 0xFFFFFFFF)
        -- 0x00028f14 ANDI
        S.R28 = EsoDoom.BitAnd(S.R28, 0xfffffffc)
        -- 0x00028f18 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x00028f1c SW
        S.mem[(S.R13 + (0))] = S.R5
        -- 0x00028f20 LW
        S.R28 = S.mem[(S.R6 + (4))] or 0
        -- 0x00028f24 ADDI
        S.R31 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00028f28 JAL
        S.pc = 0x28f50
        return
end
EsoDoom.AotBlockInsnCounts[0x28f10] = 7

EsoDoom.AotBlocks[0x28f14] = function(S)
        -- 0x00028f14 ANDI
        S.R28 = EsoDoom.BitAnd(S.R28, 0xfffffffc)
        -- 0x00028f18 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x00028f1c SW
        S.mem[(S.R13 + (0))] = S.R5
        -- 0x00028f20 LW
        S.R28 = S.mem[(S.R6 + (4))] or 0
        -- 0x00028f24 ADDI
        S.R31 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00028f28 JAL
        S.pc = 0x28f50
        return
end
EsoDoom.AotBlockInsnCounts[0x28f14] = 6

EsoDoom.AotBlocks[0x28f2c] = function(S)
        -- 0x00028f2c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00028f30 ADD
        S.R15 = BitAnd((S.R15 + S.R28), 0xFFFFFFFF)
        -- 0x00028f34 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffe)
        -- 0x00028f38 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00028f3c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R5, 16), 0xFFFFFFFF)
        -- 0x00028f40 SH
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
        -- 0x00028f44 SH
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
        -- 0x00028f48 ADDI
        S.R31 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028f4c ADDI
        S.R28 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x00028f50 ADDI
        S.R10 = BitAnd((S.R16 + (-1544)), 0xFFFFFFFF)
        -- 0x00028f54 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00028f58 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028f5c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028f60 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00028f64 JAL
        S.pc = 0x28f74
        return
end
EsoDoom.AotBlockInsnCounts[0x28f2c] = 15

EsoDoom.AotBlocks[0x28f48] = function(S)
        -- 0x00028f48 ADDI
        S.R31 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00028f4c ADDI
        S.R28 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x00028f50 ADDI
        S.R10 = BitAnd((S.R16 + (-1544)), 0xFFFFFFFF)
        -- 0x00028f54 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00028f58 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028f5c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028f60 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00028f64 JAL
        S.pc = 0x28f74
        return
end
EsoDoom.AotBlockInsnCounts[0x28f48] = 8

EsoDoom.AotBlocks[0x28f50] = function(S)
        -- 0x00028f50 ADDI
        S.R10 = BitAnd((S.R16 + (-1544)), 0xFFFFFFFF)
        -- 0x00028f54 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00028f58 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028f5c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028f60 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00028f64 JAL
        S.pc = 0x28f74
        return
end
EsoDoom.AotBlockInsnCounts[0x28f50] = 6

EsoDoom.AotBlocks[0x28f68] = function(S)
        -- 0x00028f68 LW
        S.R12 = S.mem[(S.R13 + (-12))] or 0
        -- 0x00028f6c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00028f70 BEQ
        if S.R12 == S.R0 then S.pc = 0x28fbc else S.pc = 0x28f74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f68] = 3

EsoDoom.AotBlocks[0x28f74] = function(S)
        -- 0x00028f74 ADDI
        S.R17 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00028f78 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00028f7c ADDI
        S.R13 = BitAnd((S.R13 + (12)), 0xFFFFFFFF)
        -- 0x00028f80 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28f68 else S.pc = 0x28f84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f74] = 4

EsoDoom.AotBlocks[0x28f84] = function(S)
        -- 0x00028f84 SLLI
        S.R15 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00028f88 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00028f8c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00028f90 ADD
        S.R15 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x00028f94 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x00028f98 BEQ
        if S.R13 == S.R0 then S.pc = 0x28fbc else S.pc = 0x28f9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f84] = 6

EsoDoom.AotBlocks[0x28f9c] = function(S)
        -- 0x00028f9c LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x00028fa0 SUB
        S.R10 = BitAnd((S.R10 - S.R17), 0xFFFFFFFF)
        -- 0x00028fa4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x29130 else S.pc = 0x28fa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28f9c] = 3

EsoDoom.AotBlocks[0x28fa8] = function(S)
        -- 0x00028fa8 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28fb0 else S.pc = 0x28fac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28fa8] = 1

EsoDoom.AotBlocks[0x28fac] = function(S)
        -- 0x00028fac ADDI
        S.R10 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x00028fb0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffc)
        -- 0x00028fb4 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00028fb8 SW
        S.mem[(S.R13 + (0))] = S.R31
        -- 0x00028fbc ADDI
        S.R12 = BitAnd((S.R16 + (-1540)), 0xFFFFFFFF)
        -- 0x00028fc0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028fc4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028fc8 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00028fcc JAL
        S.pc = 0x28fdc
        return
end
EsoDoom.AotBlockInsnCounts[0x28fac] = 9

EsoDoom.AotBlocks[0x28fb0] = function(S)
        -- 0x00028fb0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffc)
        -- 0x00028fb4 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00028fb8 SW
        S.mem[(S.R13 + (0))] = S.R31
        -- 0x00028fbc ADDI
        S.R12 = BitAnd((S.R16 + (-1540)), 0xFFFFFFFF)
        -- 0x00028fc0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028fc4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028fc8 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00028fcc JAL
        S.pc = 0x28fdc
        return
end
EsoDoom.AotBlockInsnCounts[0x28fb0] = 8

EsoDoom.AotBlocks[0x28fbc] = function(S)
        -- 0x00028fbc ADDI
        S.R12 = BitAnd((S.R16 + (-1540)), 0xFFFFFFFF)
        -- 0x00028fc0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028fc4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00028fc8 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00028fcc JAL
        S.pc = 0x28fdc
        return
end
EsoDoom.AotBlockInsnCounts[0x28fbc] = 5

EsoDoom.AotBlocks[0x28fd0] = function(S)
        -- 0x00028fd0 LW
        S.R13 = S.mem[(S.R14 + (-12))] or 0
        -- 0x00028fd4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00028fd8 BEQ
        if S.R13 == S.R0 then S.pc = 0x29024 else S.pc = 0x28fdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x28fd0] = 3

EsoDoom.AotBlocks[0x28fdc] = function(S)
        -- 0x00028fdc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00028fe0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00028fe4 ADDI
        S.R14 = BitAnd((S.R14 + (12)), 0xFFFFFFFF)
        -- 0x00028fe8 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28fd0 else S.pc = 0x28fec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x28fdc] = 4

EsoDoom.AotBlocks[0x28fec] = function(S)
        -- 0x00028fec SLLI
        S.R15 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00028ff0 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00028ff4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00028ff8 ADD
        S.R30 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x00028ffc LW
        S.R15 = S.mem[(S.R30 + (4))] or 0
        -- 0x00029000 BEQ
        if S.R15 == S.R0 then S.pc = 0x29024 else S.pc = 0x29004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x28fec] = 6

EsoDoom.AotBlocks[0x29004] = function(S)
        -- 0x00029004 LW
        S.R14 = S.mem[(S.R30 + (8))] or 0
        -- 0x00029008 SUB
        S.R12 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x0002900c BNE
        if S.R14 ~= S.R0 then S.pc = 0x29110 else S.pc = 0x29010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29004] = 3

EsoDoom.AotBlocks[0x29010] = function(S)
        -- 0x00029010 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29018 else S.pc = 0x29014 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29010] = 1

EsoDoom.AotBlocks[0x29014] = function(S)
        -- 0x00029014 ADDI
        S.R12 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x00029018 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0002901c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00029020 SW
        S.mem[(S.R15 + (0))] = S.R8
        -- 0x00029024 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00029028 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002902c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00029030 ADDI
        S.R6 = BitAnd((S.R6 + (12)), 0xFFFFFFFF)
        -- 0x00029034 SW
        S.mem[(S.R3 + (-320))] = S.R6
        -- 0x00029038 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002903c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00029040 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00029044 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00029048 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002904c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00029050 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29014] = 16

EsoDoom.AotBlocks[0x29018] = function(S)
        -- 0x00029018 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0002901c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00029020 SW
        S.mem[(S.R15 + (0))] = S.R8
        -- 0x00029024 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00029028 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002902c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00029030 ADDI
        S.R6 = BitAnd((S.R6 + (12)), 0xFFFFFFFF)
        -- 0x00029034 SW
        S.mem[(S.R3 + (-320))] = S.R6
        -- 0x00029038 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002903c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00029040 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00029044 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00029048 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002904c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00029050 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29018] = 15

EsoDoom.AotBlocks[0x29024] = function(S)
        -- 0x00029024 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00029028 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002902c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00029030 ADDI
        S.R6 = BitAnd((S.R6 + (12)), 0xFFFFFFFF)
        -- 0x00029034 SW
        S.mem[(S.R3 + (-320))] = S.R6
        -- 0x00029038 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002903c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00029040 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00029044 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00029048 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002904c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00029050 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29024] = 12

EsoDoom.AotBlocks[0x29038] = function(S)
        -- 0x00029038 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002903c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00029040 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00029044 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00029048 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002904c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00029050 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29038] = 7

EsoDoom.AotBlocks[0x2903c] = function(S)
        -- 0x0002903c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00029040 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00029044 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00029048 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002904c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00029050 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2903c] = 6

EsoDoom.AotBlocks[0x29054] = function(S)
        -- 0x00029054 LUI
        S.R15 = 0xfff00000
        -- 0x00029058 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x28df8 else S.pc = 0x2905c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29054] = 2

EsoDoom.AotBlocks[0x2905c] = function(S)
        -- 0x0002905c LW
        S.R15 = S.mem[(S.R10 + (8))] or 0
        -- 0x00029060 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x00029064 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00029068 BEQ
        if S.R15 == S.R0 then S.pc = 0x29150 else S.pc = 0x2906c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2905c] = 4

EsoDoom.AotBlocks[0x2906c] = function(S)
        -- 0x0002906c LW
        S.R13 = S.mem[(S.R9 + (4))] or 0
        -- 0x00029070 LW
        S.R16 = S.mem[(S.R14 + (4))] or 0
        -- 0x00029074 BNE
        if S.R10 ~= S.R0 then S.pc = 0x29190 else S.pc = 0x29078 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2906c] = 3

EsoDoom.AotBlocks[0x29078] = function(S)
        -- 0x00029078 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0002907c BLT
        do local a = S.R16; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29188 else S.pc = 0x29080 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29078] = 2

EsoDoom.AotBlocks[0x29080] = function(S)
        -- 0x00029080 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00029084 BLT
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29180 else S.pc = 0x29088 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29080] = 2

EsoDoom.AotBlocks[0x29084] = function(S)
        -- 0x00029084 BLT
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29180 else S.pc = 0x29088 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29084] = 1

EsoDoom.AotBlocks[0x29088] = function(S)
        -- 0x00029088 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0002908c JAL
        S.pc = 0x28e20
        return
end
EsoDoom.AotBlockInsnCounts[0x29088] = 2

EsoDoom.AotBlocks[0x29090] = function(S)
        -- 0x00029090 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00029094 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029098 SW
        S.mem[(S.R2 + (12))] = S.R5
        -- 0x0002909c SUB
        S.R10 = BitAnd((S.R20 - S.R15), 0xFFFFFFFF)
        -- 0x000290a0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 8), 0xFFFFFFFF)
        -- 0x000290a4 JAL
        S.R1 = 0x290a8
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x29090] = 6

EsoDoom.AotBlocks[0x290a8] = function(S)
        -- 0x000290a8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000290ac LW
        S.R10 = S.mem[(S.R9 + (4))] or 0
        -- 0x000290b0 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000290b4 SUB
        S.R10 = BitAnd((S.R10 - S.R21), 0xFFFFFFFF)
        -- 0x000290b8 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 8), 0xFFFFFFFF)
        -- 0x000290bc JAL
        S.R1 = 0x290c0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x290a8] = 6

EsoDoom.AotBlocks[0x290c0] = function(S)
        -- 0x000290c0 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000290c4 ADD
        S.R10 = BitAnd((S.R18 + S.R10), 0xFFFFFFFF)
        -- 0x000290c8 JAL
        S.R1 = 0x290cc
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x290c0] = 3

EsoDoom.AotBlocks[0x290cc] = function(S)
        -- 0x000290cc ADDI
        S.R5 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000290d0 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x290e4 else S.pc = 0x290d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x290cc] = 2

EsoDoom.AotBlocks[0x290d4] = function(S)
        -- 0x000290d4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000290d8 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000290dc LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000290e0 JAL
        S.pc = 0x29038
        return
end
EsoDoom.AotBlockInsnCounts[0x290d4] = 4

EsoDoom.AotBlocks[0x290e4] = function(S)
        -- 0x000290e4 LW
        S.R15 = S.mem[(S.R3 + (-324))] or 0
        -- 0x000290e8 BEQ
        if S.R15 == S.R0 then S.pc = 0x28e80 else S.pc = 0x290ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x290e4] = 2

EsoDoom.AotBlocks[0x290ec] = function(S)
        -- 0x000290ec LUI
        S.R15 = 0x10000
        -- 0x000290f0 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x28e80 else S.pc = 0x290f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x290ec] = 2

EsoDoom.AotBlocks[0x290f4] = function(S)
        -- 0x000290f4 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x000290f8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x28e80 else S.pc = 0x290fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x290f4] = 2

EsoDoom.AotBlocks[0x290fc] = function(S)
        -- 0x000290fc LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00029100 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00029104 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00029108 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002910c JAL
        S.pc = 0x2903c
        return
end
EsoDoom.AotBlockInsnCounts[0x290fc] = 5

EsoDoom.AotBlocks[0x29110] = function(S)
        -- 0x00029110 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00029114 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00029118 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffe)
        -- 0x0002911c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00029120 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00029124 SH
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
        -- 0x00029128 SH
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
        -- 0x0002912c JAL
        S.pc = 0x29024
        return
end
EsoDoom.AotBlockInsnCounts[0x29110] = 8

EsoDoom.AotBlocks[0x29130] = function(S)
        -- 0x00029130 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00029134 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00029138 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffe)
        -- 0x0002913c ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00029140 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00029144 SH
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
        -- 0x00029148 SH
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
        -- 0x0002914c JAL
        S.pc = 0x28fbc
        return
end
EsoDoom.AotBlockInsnCounts[0x29130] = 8

EsoDoom.AotBlocks[0x29144] = function(S)
        -- 0x00029144 SH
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
        -- 0x00029148 SH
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
        -- 0x0002914c JAL
        S.pc = 0x28fbc
        return
end
EsoDoom.AotBlockInsnCounts[0x29144] = 3

EsoDoom.AotBlocks[0x29150] = function(S)
        -- 0x00029150 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00029154 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2916c else S.pc = 0x29158 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29150] = 2

EsoDoom.AotBlocks[0x29158] = function(S)
        -- 0x00029158 SLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R18 = (a < b) and 1 or 0 end
        -- 0x0002915c ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00029160 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29178 else S.pc = 0x29164 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29158] = 3

EsoDoom.AotBlocks[0x29160] = function(S)
        -- 0x00029160 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29178 else S.pc = 0x29164 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29160] = 1

EsoDoom.AotBlocks[0x29164] = function(S)
        -- 0x00029164 SLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x00029168 JAL
        S.pc = 0x28e20
        return
end
EsoDoom.AotBlockInsnCounts[0x29164] = 2

EsoDoom.AotBlocks[0x2916c] = function(S)
        -- 0x0002916c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00029170 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00029174 JAL
        S.pc = 0x29160
        return
end
EsoDoom.AotBlockInsnCounts[0x2916c] = 3

EsoDoom.AotBlocks[0x29178] = function(S)
        -- 0x00029178 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0002917c JAL
        S.pc = 0x28e20
        return
end
EsoDoom.AotBlockInsnCounts[0x29178] = 2

EsoDoom.AotBlocks[0x29180] = function(S)
        -- 0x00029180 SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x00029184 JAL
        S.pc = 0x28e20
        return
end
EsoDoom.AotBlockInsnCounts[0x29180] = 2

EsoDoom.AotBlocks[0x29188] = function(S)
        -- 0x00029188 SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R18 = (a < b) and 1 or 0 end
        -- 0x0002918c JAL
        S.pc = 0x29084
        return
end
EsoDoom.AotBlockInsnCounts[0x29188] = 2

EsoDoom.AotBlocks[0x29190] = function(S)
        -- 0x00029190 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00029194 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00029198 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002919c SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x000291a0 SUB
        S.R19 = BitAnd((S.R13 - S.R16), 0xFFFFFFFF)
        -- 0x000291a4 JAL
        S.R1 = 0x291a8
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x29190] = 6

EsoDoom.AotBlocks[0x291a8] = function(S)
        -- 0x000291a8 LH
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
        -- 0x000291ac ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000291b0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000291b4 JAL
        S.R1 = 0x291b8
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x291a8] = 4

EsoDoom.AotBlocks[0x291b8] = function(S)
        -- 0x000291b8 LW
        S.R15 = S.mem[(S.R9 + (8))] or 0
        -- 0x000291bc LW
        S.R13 = S.mem[(S.R9 + (0))] or 0
        -- 0x000291c0 LW
        S.R14 = S.mem[(S.R9 + (12))] or 0
        -- 0x000291c4 LW
        S.R12 = S.mem[(S.R9 + (4))] or 0
        -- 0x000291c8 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000291cc LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x000291d0 SLT
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R18 = (a < b) and 1 or 0 end
        -- 0x000291d4 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x000291d8 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x000291dc LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x000291e0 SLTIU
        S.R18 = (S.R18 < 0x1) and 1 or 0
        -- 0x000291e4 BEQ
        if S.R15 == S.R0 then S.pc = 0x29234 else S.pc = 0x291e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x291b8] = 12

EsoDoom.AotBlocks[0x291e8] = function(S)
        -- 0x000291e8 LW
        S.R16 = S.mem[(S.R14 + (4))] or 0
        -- 0x000291ec BEQ
        if S.R10 == S.R0 then S.pc = 0x2922c else S.pc = 0x291f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x291e8] = 2

EsoDoom.AotBlocks[0x291f0] = function(S)
        -- 0x000291f0 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x000291f4 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x000291f8 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x000291fc SUB
        S.R11 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x00029200 SUB
        S.R19 = BitAnd((S.R12 - S.R16), 0xFFFFFFFF)
        -- 0x00029204 JAL
        S.R1 = 0x29208
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x291f0] = 6

EsoDoom.AotBlocks[0x29208] = function(S)
        -- 0x00029208 LH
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
        -- 0x0002920c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029210 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00029214 JAL
        S.R1 = 0x29218
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x29208] = 4

EsoDoom.AotBlocks[0x29218] = function(S)
        -- 0x00029218 SLT
        do local a = S.R10; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x0002921c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00029220 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00029224 SLTIU
        S.R10 = (S.R15 < 0x1) and 1 or 0
        -- 0x00029228 JAL
        S.pc = 0x28e20
        return
end
EsoDoom.AotBlockInsnCounts[0x29218] = 5

EsoDoom.AotBlocks[0x2922c] = function(S)
        -- 0x0002922c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00029230 JAL
        S.pc = 0x29084
        return
end
EsoDoom.AotBlockInsnCounts[0x2922c] = 2

EsoDoom.AotBlocks[0x29234] = function(S)
        -- 0x00029234 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00029238 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002923c JAL
        S.pc = 0x29160
        return
end
EsoDoom.AotBlockInsnCounts[0x29234] = 3

EsoDoom.AotBlocks[0x29240] = function(S)
        -- 0x00029240 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00029244 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00029248 LUI
        S.R21 = 0x499000
        -- 0x0002924c SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00029250 ADDI
        S.R19 = BitAnd((S.R21 + (-588)), 0xFFFFFFFF)
        -- 0x00029254 LW
        S.R15 = S.mem[(S.R19 + (8))] or 0
        -- 0x00029258 LW
        S.R14 = S.mem[(S.R19 + (12))] or 0
        -- 0x0002925c SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00029260 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029264 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00029268 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002926c LW
        S.R8 = S.mem[(S.R20 + (64))] or 0
        -- 0x00029270 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00029274 LW
        S.R9 = S.mem[(S.R20 + (16))] or 0
        -- 0x00029278 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0002927c SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00029280 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x00029284 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00029288 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0002928c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00029290 SUB
        S.R18 = BitAnd((S.R9 - S.R8), 0xFFFFFFFF)
        -- 0x00029294 SUB
        S.R22 = BitAnd((S.R10 - S.R8), 0xFFFFFFFF)
        -- 0x00029298 ADD
        S.R24 = BitAnd((S.R10 + S.R8), 0xFFFFFFFF)
        -- 0x0002929c ADD
        S.R9 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x000292a0 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x292b0 else S.pc = 0x292a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29240] = 25

EsoDoom.AotBlocks[0x292a4] = function(S)
        -- 0x000292a4 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000292a8 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000292ac ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000292b0 ADDI
        S.R12 = BitAnd((S.R21 + (-588)), 0xFFFFFFFF)
        -- 0x000292b4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000292b8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000292bc JAL
        S.R1 = 0x292c0
        S.pc = 0x28974
        return
end
EsoDoom.AotBlockInsnCounts[0x292a4] = 7

EsoDoom.AotBlocks[0x292b0] = function(S)
        -- 0x000292b0 ADDI
        S.R12 = BitAnd((S.R21 + (-588)), 0xFFFFFFFF)
        -- 0x000292b4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000292b8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000292bc JAL
        S.R1 = 0x292c0
        S.pc = 0x28974
        return
end
EsoDoom.AotBlockInsnCounts[0x292b0] = 4

EsoDoom.AotBlocks[0x292c0] = function(S)
        -- 0x000292c0 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000292c4 ADDI
        S.R12 = BitAnd((S.R21 + (-588)), 0xFFFFFFFF)
        -- 0x000292c8 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x000292cc ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000292d0 JAL
        S.R1 = 0x292d4
        S.pc = 0x28974
        return
end
EsoDoom.AotBlockInsnCounts[0x292c0] = 5

EsoDoom.AotBlocks[0x292d4] = function(S)
        -- 0x000292d4 BEQ
        if S.R23 == S.R10 then S.pc = 0x294ac else S.pc = 0x292d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x292d4] = 1

EsoDoom.AotBlocks[0x292d8] = function(S)
        -- 0x000292d8 LW
        S.R11 = S.mem[(S.R19 + (8))] or 0
        -- 0x000292dc SUB
        S.R18 = BitAnd((S.R18 - S.R9), 0xFFFFFFFF)
        -- 0x000292e0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 8), 0xFFFFFFFF)
        -- 0x000292e4 JAL
        S.R1 = 0x292e8
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x292d8] = 4

EsoDoom.AotBlocks[0x292e8] = function(S)
        -- 0x000292e8 LW
        S.R11 = S.mem[(S.R19 + (12))] or 0
        -- 0x000292ec SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x000292f0 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000292f4 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 8), 0xFFFFFFFF)
        -- 0x000292f8 JAL
        S.R1 = 0x292fc
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x292e8] = 5

EsoDoom.AotBlocks[0x292fc] = function(S)
        -- 0x000292fc SUB
        S.R5 = BitAnd((S.R21 - S.R10), 0xFFFFFFFF)
        -- 0x00029300 BNE
        if S.R21 ~= S.R10 then S.pc = 0x294e0 else S.pc = 0x29304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x292fc] = 2

EsoDoom.AotBlocks[0x29304] = function(S)
        -- 0x00029304 LW
        S.R6 = S.mem[(S.R3 + (-320))] or 0
        -- 0x00029308 LUI
        S.R13 = 0x499000
        -- 0x0002930c ADDI
        S.R13 = BitAnd((S.R13 + (-572)), 0xFFFFFFFF)
        -- 0x00029310 SW
        S.mem[(S.R6 + (0))] = S.R5
        -- 0x00029314 SW
        S.mem[(S.R6 + (4))] = S.R0
        -- 0x00029318 SW
        S.mem[(S.R6 + (8))] = S.R20
        -- 0x0002931c SUB
        S.R16 = BitAnd((S.R6 - S.R13), 0xFFFFFFFF)
        -- 0x00029320 ADDI
        S.R15 = BitAnd((S.R0 + (1536)), 0xFFFFFFFF)
        -- 0x00029324 BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x294a4 else S.pc = 0x29328 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29304] = 9

EsoDoom.AotBlocks[0x29328] = function(S)
        -- 0x00029328 LUI
        S.R30 = 0x6b000
        -- 0x0002932c ADDI
        S.R30 = BitAnd((S.R30 + (220)), 0xFFFFFFFF)
        -- 0x00029330 ADDI
        S.R12 = BitAnd((S.R30 + (12)), 0xFFFFFFFF)
        -- 0x00029334 ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00029338 ADDI
        S.R28 = BitAnd((S.R16 + (-1548)), 0xFFFFFFFF)
        -- 0x0002933c ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029340 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029344 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00029348 JAL
        S.pc = 0x29358
        return
end
EsoDoom.AotBlockInsnCounts[0x29328] = 9

EsoDoom.AotBlocks[0x2934c] = function(S)
        -- 0x0002934c LW
        S.R13 = S.mem[(S.R14 + (-12))] or 0
        -- 0x00029350 ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x00029354 BEQ
        if S.R13 == S.R0 then S.pc = 0x293c8 else S.pc = 0x29358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2934c] = 3

EsoDoom.AotBlocks[0x29358] = function(S)
        -- 0x00029358 ADDI
        S.R31 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002935c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00029360 ADDI
        S.R14 = BitAnd((S.R14 + (12)), 0xFFFFFFFF)
        -- 0x00029364 BGE
        do local a = S.R28; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2934c else S.pc = 0x29368 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29358] = 4

EsoDoom.AotBlocks[0x29368] = function(S)
        -- 0x00029368 SLLI
        S.R15 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x0002936c ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00029370 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00029374 ADD
        S.R15 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x00029378 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002937c BEQ
        if S.R14 == S.R0 then S.pc = 0x293c8 else S.pc = 0x29380 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29368] = 6

EsoDoom.AotBlocks[0x29380] = function(S)
        -- 0x00029380 LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x00029384 SUB
        S.R28 = BitAnd((S.R28 - S.R31), 0xFFFFFFFF)
        -- 0x00029388 BNE
        if S.R15 ~= S.R0 then S.pc = 0x293ac else S.pc = 0x2938c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29380] = 3

EsoDoom.AotBlocks[0x2938c] = function(S)
        -- 0x0002938c BGE
        do local a = S.R28; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29394 else S.pc = 0x29390 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2938c] = 1

EsoDoom.AotBlocks[0x29390] = function(S)
        -- 0x00029390 ADDI
        S.R28 = BitAnd((S.R28 + (3)), 0xFFFFFFFF)
        -- 0x00029394 ANDI
        S.R28 = EsoDoom.BitAnd(S.R28, 0xfffffffc)
        -- 0x00029398 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x0002939c SW
        S.mem[(S.R14 + (0))] = S.R5
        -- 0x000293a0 LW
        S.R28 = S.mem[(S.R6 + (4))] or 0
        -- 0x000293a4 ADDI
        S.R31 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000293a8 JAL
        S.pc = 0x293d0
        return
end
EsoDoom.AotBlockInsnCounts[0x29390] = 7

EsoDoom.AotBlocks[0x29394] = function(S)
        -- 0x00029394 ANDI
        S.R28 = EsoDoom.BitAnd(S.R28, 0xfffffffc)
        -- 0x00029398 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x0002939c SW
        S.mem[(S.R14 + (0))] = S.R5
        -- 0x000293a0 LW
        S.R28 = S.mem[(S.R6 + (4))] or 0
        -- 0x000293a4 ADDI
        S.R31 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000293a8 JAL
        S.pc = 0x293d0
        return
end
EsoDoom.AotBlockInsnCounts[0x29394] = 6

EsoDoom.AotBlocks[0x29398] = function(S)
        -- 0x00029398 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x0002939c SW
        S.mem[(S.R14 + (0))] = S.R5
        -- 0x000293a0 LW
        S.R28 = S.mem[(S.R6 + (4))] or 0
        -- 0x000293a4 ADDI
        S.R31 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000293a8 JAL
        S.pc = 0x293d0
        return
end
EsoDoom.AotBlockInsnCounts[0x29398] = 5

EsoDoom.AotBlocks[0x293ac] = function(S)
        -- 0x000293ac SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x000293b0 ADD
        S.R15 = BitAnd((S.R15 + S.R28), 0xFFFFFFFF)
        -- 0x000293b4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffe)
        -- 0x000293b8 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000293bc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R5, 16), 0xFFFFFFFF)
        -- 0x000293c0 SH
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
        -- 0x000293c4 SH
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
        -- 0x000293c8 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000293cc ADDI
        S.R28 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000293d0 ADDI
        S.R10 = BitAnd((S.R16 + (-1544)), 0xFFFFFFFF)
        -- 0x000293d4 ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000293d8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000293dc ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000293e0 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000293e4 JAL
        S.pc = 0x293f4
        return
end
EsoDoom.AotBlockInsnCounts[0x293ac] = 15

EsoDoom.AotBlocks[0x293c8] = function(S)
        -- 0x000293c8 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000293cc ADDI
        S.R28 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000293d0 ADDI
        S.R10 = BitAnd((S.R16 + (-1544)), 0xFFFFFFFF)
        -- 0x000293d4 ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000293d8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000293dc ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000293e0 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000293e4 JAL
        S.pc = 0x293f4
        return
end
EsoDoom.AotBlockInsnCounts[0x293c8] = 8

EsoDoom.AotBlocks[0x293d0] = function(S)
        -- 0x000293d0 ADDI
        S.R10 = BitAnd((S.R16 + (-1544)), 0xFFFFFFFF)
        -- 0x000293d4 ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000293d8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000293dc ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000293e0 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000293e4 JAL
        S.pc = 0x293f4
        return
end
EsoDoom.AotBlockInsnCounts[0x293d0] = 6

EsoDoom.AotBlocks[0x293e8] = function(S)
        -- 0x000293e8 LW
        S.R13 = S.mem[(S.R14 + (-12))] or 0
        -- 0x000293ec ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000293f0 BEQ
        if S.R13 == S.R0 then S.pc = 0x2943c else S.pc = 0x293f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x293e8] = 3

EsoDoom.AotBlocks[0x293f4] = function(S)
        -- 0x000293f4 ADDI
        S.R17 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000293f8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000293fc ADDI
        S.R14 = BitAnd((S.R14 + (12)), 0xFFFFFFFF)
        -- 0x00029400 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x293e8 else S.pc = 0x29404 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x293f4] = 4

EsoDoom.AotBlocks[0x29404] = function(S)
        -- 0x00029404 SLLI
        S.R15 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00029408 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0002940c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00029410 ADD
        S.R15 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x00029414 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00029418 BEQ
        if S.R14 == S.R0 then S.pc = 0x2943c else S.pc = 0x2941c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29404] = 6

EsoDoom.AotBlocks[0x2941c] = function(S)
        -- 0x0002941c LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x00029420 SUB
        S.R10 = BitAnd((S.R10 - S.R17), 0xFFFFFFFF)
        -- 0x00029424 BNE
        if S.R15 ~= S.R0 then S.pc = 0x29548 else S.pc = 0x29428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2941c] = 3

EsoDoom.AotBlocks[0x29428] = function(S)
        -- 0x00029428 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29430 else S.pc = 0x2942c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29428] = 1

EsoDoom.AotBlocks[0x2942c] = function(S)
        -- 0x0002942c ADDI
        S.R10 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x00029430 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffc)
        -- 0x00029434 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00029438 SW
        S.mem[(S.R14 + (0))] = S.R31
        -- 0x0002943c ADDI
        S.R13 = BitAnd((S.R16 + (-1540)), 0xFFFFFFFF)
        -- 0x00029440 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029444 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029448 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002944c JAL
        S.pc = 0x2945c
        return
end
EsoDoom.AotBlockInsnCounts[0x2942c] = 9

EsoDoom.AotBlocks[0x29430] = function(S)
        -- 0x00029430 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffc)
        -- 0x00029434 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00029438 SW
        S.mem[(S.R14 + (0))] = S.R31
        -- 0x0002943c ADDI
        S.R13 = BitAnd((S.R16 + (-1540)), 0xFFFFFFFF)
        -- 0x00029440 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029444 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029448 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002944c JAL
        S.pc = 0x2945c
        return
end
EsoDoom.AotBlockInsnCounts[0x29430] = 8

EsoDoom.AotBlocks[0x2943c] = function(S)
        -- 0x0002943c ADDI
        S.R13 = BitAnd((S.R16 + (-1540)), 0xFFFFFFFF)
        -- 0x00029440 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029444 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029448 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002944c JAL
        S.pc = 0x2945c
        return
end
EsoDoom.AotBlockInsnCounts[0x2943c] = 5

EsoDoom.AotBlocks[0x29450] = function(S)
        -- 0x00029450 LW
        S.R14 = S.mem[(S.R12 + (-12))] or 0
        -- 0x00029454 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00029458 BEQ
        if S.R14 == S.R0 then S.pc = 0x294a4 else S.pc = 0x2945c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29450] = 3

EsoDoom.AotBlocks[0x2945c] = function(S)
        -- 0x0002945c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00029460 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00029464 ADDI
        S.R12 = BitAnd((S.R12 + (12)), 0xFFFFFFFF)
        -- 0x00029468 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29450 else S.pc = 0x2946c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2945c] = 4

EsoDoom.AotBlocks[0x2946c] = function(S)
        -- 0x0002946c SLLI
        S.R15 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00029470 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00029474 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00029478 ADD
        S.R30 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x0002947c LW
        S.R15 = S.mem[(S.R30 + (4))] or 0
        -- 0x00029480 BEQ
        if S.R15 == S.R0 then S.pc = 0x294a4 else S.pc = 0x29484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2946c] = 6

EsoDoom.AotBlocks[0x29484] = function(S)
        -- 0x00029484 LW
        S.R14 = S.mem[(S.R30 + (8))] or 0
        -- 0x00029488 SUB
        S.R13 = BitAnd((S.R13 - S.R10), 0xFFFFFFFF)
        -- 0x0002948c BNE
        if S.R14 ~= S.R0 then S.pc = 0x29528 else S.pc = 0x29490 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29484] = 3

EsoDoom.AotBlocks[0x29490] = function(S)
        -- 0x00029490 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29498 else S.pc = 0x29494 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29490] = 1

EsoDoom.AotBlocks[0x29494] = function(S)
        -- 0x00029494 ADDI
        S.R13 = BitAnd((S.R13 + (3)), 0xFFFFFFFF)
        -- 0x00029498 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffc)
        -- 0x0002949c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000294a0 SW
        S.mem[(S.R15 + (0))] = S.R20
        -- 0x000294a4 ADDI
        S.R15 = BitAnd((S.R6 + (12)), 0xFFFFFFFF)
        -- 0x000294a8 SW
        S.mem[(S.R3 + (-320))] = S.R15
        -- 0x000294ac LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000294b0 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000294b4 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000294b8 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000294bc LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000294c0 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000294c4 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000294c8 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000294cc LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000294d0 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000294d4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000294d8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000294dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29494] = 19

EsoDoom.AotBlocks[0x29498] = function(S)
        -- 0x00029498 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffc)
        -- 0x0002949c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000294a0 SW
        S.mem[(S.R15 + (0))] = S.R20
        -- 0x000294a4 ADDI
        S.R15 = BitAnd((S.R6 + (12)), 0xFFFFFFFF)
        -- 0x000294a8 SW
        S.mem[(S.R3 + (-320))] = S.R15
        -- 0x000294ac LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000294b0 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000294b4 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000294b8 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000294bc LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000294c0 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000294c4 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000294c8 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000294cc LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000294d0 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000294d4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000294d8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000294dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29498] = 18

EsoDoom.AotBlocks[0x294a4] = function(S)
        -- 0x000294a4 ADDI
        S.R15 = BitAnd((S.R6 + (12)), 0xFFFFFFFF)
        -- 0x000294a8 SW
        S.mem[(S.R3 + (-320))] = S.R15
        -- 0x000294ac LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000294b0 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000294b4 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000294b8 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000294bc LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000294c0 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000294c4 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000294c8 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000294cc LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000294d0 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000294d4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000294d8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000294dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x294a4] = 15

EsoDoom.AotBlocks[0x294ac] = function(S)
        -- 0x000294ac LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000294b0 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000294b4 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000294b8 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000294bc LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000294c0 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000294c4 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000294c8 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000294cc LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000294d0 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000294d4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000294d8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000294dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x294ac] = 13

EsoDoom.AotBlocks[0x294e0] = function(S)
        -- 0x000294e0 LW
        S.R15 = S.mem[(S.R19 + (0))] or 0
        -- 0x000294e4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000294e8 SW
        S.mem[(S.R2 + (12))] = S.R5
        -- 0x000294ec SUB
        S.R22 = BitAnd((S.R22 - S.R15), 0xFFFFFFFF)
        -- 0x000294f0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 8), 0xFFFFFFFF)
        -- 0x000294f4 JAL
        S.R1 = 0x294f8
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x294e0] = 6

EsoDoom.AotBlocks[0x294f8] = function(S)
        -- 0x000294f8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000294fc LW
        S.R10 = S.mem[(S.R19 + (4))] or 0
        -- 0x00029500 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00029504 SUB
        S.R10 = BitAnd((S.R10 - S.R9), 0xFFFFFFFF)
        -- 0x00029508 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 8), 0xFFFFFFFF)
        -- 0x0002950c JAL
        S.R1 = 0x29510
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x294f8] = 6

EsoDoom.AotBlocks[0x29504] = function(S)
        -- 0x00029504 SUB
        S.R10 = BitAnd((S.R10 - S.R9), 0xFFFFFFFF)
        -- 0x00029508 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 8), 0xFFFFFFFF)
        -- 0x0002950c JAL
        S.R1 = 0x29510
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x29504] = 3

EsoDoom.AotBlocks[0x29510] = function(S)
        -- 0x00029510 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029514 ADD
        S.R10 = BitAnd((S.R18 + S.R10), 0xFFFFFFFF)
        -- 0x00029518 JAL
        S.R1 = 0x2951c
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x29510] = 3

EsoDoom.AotBlocks[0x2951c] = function(S)
        -- 0x0002951c ADDI
        S.R5 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029520 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x294ac else S.pc = 0x29524 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2951c] = 2

EsoDoom.AotBlocks[0x29524] = function(S)
        -- 0x00029524 JAL
        S.pc = 0x29304
        return
end
EsoDoom.AotBlockInsnCounts[0x29524] = 1

EsoDoom.AotBlocks[0x29528] = function(S)
        -- 0x00029528 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0002952c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00029530 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffe)
        -- 0x00029534 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00029538 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x0002953c SH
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
        -- 0x00029540 SH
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
        -- 0x00029544 JAL
        S.pc = 0x294a4
        return
end
EsoDoom.AotBlockInsnCounts[0x29528] = 8

EsoDoom.AotBlocks[0x29548] = function(S)
        -- 0x00029548 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0002954c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00029550 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffe)
        -- 0x00029554 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00029558 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x0002955c SH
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
        -- 0x00029560 SH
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
        -- 0x00029564 JAL
        S.pc = 0x2943c
        return
end
EsoDoom.AotBlockInsnCounts[0x29548] = 8

EsoDoom.AotBlocks[0x29568] = function(S)
        -- 0x00029568 ADDI
        S.R2 = BitAnd((S.R2 + (-112)), 0xFFFFFFFF)
        -- 0x0002956c SW
        S.mem[(S.R2 + (104))] = S.R8
        -- 0x00029570 LW
        S.R6 = S.mem[(S.R3 + (-248))] or 0
        -- 0x00029574 LW
        S.R16 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00029578 ANDI
        S.R17 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x0002957c SW
        S.mem[(S.R2 + (92))] = S.R19
        -- 0x00029580 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00029584 LUI
        S.R19 = 0x499000
        -- 0x00029588 SW
        S.mem[(S.R3 + (-1384))] = S.R16
        -- 0x0002958c SW
        S.mem[(S.R2 + (80))] = S.R22
        -- 0x00029590 ADDI
        S.R19 = BitAnd((S.R19 + (-572)), 0xFFFFFFFF)
        -- 0x00029594 SUB
        S.R22 = BitAnd((S.R10 - S.R6), 0xFFFFFFFF)
        -- 0x00029598 SW
        S.mem[(S.R3 + (-324))] = S.R17
        -- 0x0002959c SW
        S.mem[(S.R2 + (100))] = S.R9
        -- 0x000295a0 SW
        S.mem[(S.R2 + (64))] = S.R26
        -- 0x000295a4 ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000295a8 SW
        S.mem[(S.R2 + (108))] = S.R1
        -- 0x000295ac SW
        S.mem[(S.R2 + (96))] = S.R18
        -- 0x000295b0 SW
        S.mem[(S.R2 + (88))] = S.R20
        -- 0x000295b4 SW
        S.mem[(S.R2 + (84))] = S.R21
        -- 0x000295b8 SW
        S.mem[(S.R2 + (76))] = S.R23
        -- 0x000295bc SW
        S.mem[(S.R2 + (72))] = S.R24
        -- 0x000295c0 SW
        S.mem[(S.R2 + (68))] = S.R25
        -- 0x000295c4 SW
        S.mem[(S.R2 + (60))] = S.R27
        -- 0x000295c8 SLLI
        S.R14 = BitAnd((S.R22 * 512), 0xFFFFFFFF)
        -- 0x000295cc SW
        S.mem[(S.R3 + (-320))] = S.R19
        -- 0x000295d0 ADDI
        S.R26 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000295d4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x295e4 else S.pc = 0x295d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29568] = 28

EsoDoom.AotBlocks[0x295d8] = function(S)
        -- 0x000295d8 LUI
        S.R15 = 0x10000
        -- 0x000295dc ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x000295e0 SUB
        S.R22 = BitAnd((S.R10 - S.R6), 0xFFFFFFFF)
        -- 0x000295e4 LW
        S.R18 = S.mem[(S.R3 + (-252))] or 0
        -- 0x000295e8 SUB
        S.R25 = BitAnd((S.R11 - S.R18), 0xFFFFFFFF)
        -- 0x000295ec SLLI
        S.R15 = BitAnd((S.R25 * 512), 0xFFFFFFFF)
        -- 0x000295f0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x29600 else S.pc = 0x295f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x295d8] = 7

EsoDoom.AotBlocks[0x295e4] = function(S)
        -- 0x000295e4 LW
        S.R18 = S.mem[(S.R3 + (-252))] or 0
        -- 0x000295e8 SUB
        S.R25 = BitAnd((S.R11 - S.R18), 0xFFFFFFFF)
        -- 0x000295ec SLLI
        S.R15 = BitAnd((S.R25 * 512), 0xFFFFFFFF)
        -- 0x000295f0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x29600 else S.pc = 0x295f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x295e4] = 4

EsoDoom.AotBlocks[0x295f4] = function(S)
        -- 0x000295f4 LUI
        S.R15 = 0x10000
        -- 0x000295f8 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000295fc SUB
        S.R25 = BitAnd((S.R11 - S.R18), 0xFFFFFFFF)
        -- 0x00029600 LUI
        S.R15 = 0x499000
        -- 0x00029604 ADDI
        S.R15 = BitAnd((S.R15 + (-588)), 0xFFFFFFFF)
        -- 0x00029608 SUB
        S.R14 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0002960c SUB
        S.R6 = BitAnd((S.R12 - S.R6), 0xFFFFFFFF)
        -- 0x00029610 SUB
        S.R27 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x00029614 SUB
        S.R18 = BitAnd((S.R13 - S.R18), 0xFFFFFFFF)
        -- 0x00029618 SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 23), 0xFFFFFFFF)
        -- 0x0002961c SRAI
        S.R23 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 23), 0xFFFFFFFF)
        -- 0x00029620 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00029624 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x00029628 SW
        S.mem[(S.R15 + (4))] = S.R11
        -- 0x0002962c SW
        S.mem[(S.R15 + (8))] = S.R27
        -- 0x00029630 SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x00029634 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 23), 0xFFFFFFFF)
        -- 0x00029638 SRAI
        S.R22 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 7), 0xFFFFFFFF)
        -- 0x0002963c SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 23), 0xFFFFFFFF)
        -- 0x00029640 BLT
        do local a = S.R21; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29988 else S.pc = 0x29644 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x295f4] = 20

EsoDoom.AotBlocks[0x29600] = function(S)
        -- 0x00029600 LUI
        S.R15 = 0x499000
        -- 0x00029604 ADDI
        S.R15 = BitAnd((S.R15 + (-588)), 0xFFFFFFFF)
        -- 0x00029608 SUB
        S.R14 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0002960c SUB
        S.R6 = BitAnd((S.R12 - S.R6), 0xFFFFFFFF)
        -- 0x00029610 SUB
        S.R27 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x00029614 SUB
        S.R18 = BitAnd((S.R13 - S.R18), 0xFFFFFFFF)
        -- 0x00029618 SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 23), 0xFFFFFFFF)
        -- 0x0002961c SRAI
        S.R23 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 23), 0xFFFFFFFF)
        -- 0x00029620 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00029624 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x00029628 SW
        S.mem[(S.R15 + (4))] = S.R11
        -- 0x0002962c SW
        S.mem[(S.R15 + (8))] = S.R27
        -- 0x00029630 SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x00029634 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 23), 0xFFFFFFFF)
        -- 0x00029638 SRAI
        S.R22 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 7), 0xFFFFFFFF)
        -- 0x0002963c SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 23), 0xFFFFFFFF)
        -- 0x00029640 BLT
        do local a = S.R21; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29988 else S.pc = 0x29644 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29600] = 17

EsoDoom.AotBlocks[0x29644] = function(S)
        -- 0x00029644 BLT
        do local a = S.R23; local b = S.R21
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29854 else S.pc = 0x29648 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29644] = 1

EsoDoom.AotBlocks[0x29648] = function(S)
        -- 0x00029648 LUI
        S.R15 = 0x1000000
        -- 0x0002964c SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x00029650 LUI
        S.R24 = 0x10000
        -- 0x00029654 SW
        S.mem[(S.R2 + (20))] = S.R15
        -- 0x00029658 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002965c ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00029660 SRAI
        S.R25 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 7), 0xFFFFFFFF)
        -- 0x00029664 JAL
        S.R1 = 0x29668
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x29648] = 8

EsoDoom.AotBlocks[0x2965c] = function(S)
        -- 0x0002965c ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00029660 SRAI
        S.R25 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 7), 0xFFFFFFFF)
        -- 0x00029664 JAL
        S.R1 = 0x29668
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2965c] = 3

EsoDoom.AotBlocks[0x29668] = function(S)
        -- 0x00029668 ADD
        S.R24 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x0002966c BLT
        do local a = S.R20; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29890 else S.pc = 0x29670 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29668] = 2

EsoDoom.AotBlocks[0x29670] = function(S)
        -- 0x00029670 BLT
        do local a = S.R18; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x299bc else S.pc = 0x29674 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29670] = 1

EsoDoom.AotBlocks[0x29674] = function(S)
        -- 0x00029674 LUI
        S.R15 = 0x1000000
        -- 0x00029678 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0002967c LUI
        S.R25 = 0x10000
        -- 0x00029680 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00029684 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00029688 ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0002968c JAL
        S.R1 = 0x29690
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x29674] = 7

EsoDoom.AotBlocks[0x29688] = function(S)
        -- 0x00029688 ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0002968c JAL
        S.R1 = 0x29690
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x29688] = 2

EsoDoom.AotBlocks[0x29690] = function(S)
        -- 0x00029690 ADD
        S.R11 = BitAnd((S.R10 + S.R22), 0xFFFFFFFF)
        -- 0x00029694 LW
        S.R6 = S.mem[(S.R2 + (24))] or 0
        -- 0x00029698 LW
        S.R10 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002969c ANDI
        S.R28 = EsoDoom.BitAnd(S.R9, 0x1)
        -- 0x000296a0 ANDI
        S.R30 = EsoDoom.BitAnd(S.R9, 0x2)
        -- 0x000296a4 ADDI
        S.R13 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x000296a8 ADDI
        S.R16 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000296ac ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000296b0 SW
        S.mem[(S.R2 + (44))] = S.R26
        -- 0x000296b4 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000296b8 ADDI
        S.R18 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x000296bc ADDI
        S.R20 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x000296c0 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000296c4 ADDI
        S.R26 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000296c8 BNE
        if S.R26 ~= S.R0 then S.pc = 0x298c4 else S.pc = 0x296cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x29690] = 15

EsoDoom.AotBlocks[0x296c8] = function(S)
        -- 0x000296c8 BNE
        if S.R26 ~= S.R0 then S.pc = 0x298c4 else S.pc = 0x296cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x296c8] = 1

EsoDoom.AotBlocks[0x296cc] = function(S)
        -- 0x000296cc BNE
        if S.R18 ~= S.R0 then S.pc = 0x297b8 else S.pc = 0x296d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x296cc] = 1

EsoDoom.AotBlocks[0x296d0] = function(S)
        -- 0x000296d0 BEQ
        if S.R12 == S.R21 then S.pc = 0x2983c else S.pc = 0x296d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x296d0] = 1

EsoDoom.AotBlocks[0x296d4] = function(S)
        -- 0x000296d4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000296d8 BEQ
        if S.R15 == S.R24 then S.pc = 0x29848 else S.pc = 0x296dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x296d4] = 2

EsoDoom.AotBlocks[0x296dc] = function(S)
        -- 0x000296dc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000296e0 BNE
        if S.R15 ~= S.R21 then S.pc = 0x296f4 else S.pc = 0x296e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x296dc] = 2

EsoDoom.AotBlocks[0x296e4] = function(S)
        -- 0x000296e4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000296e8 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000296ec LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x000296f0 ADD
        S.R24 = BitAnd((S.R24 + S.R15), 0xFFFFFFFF)
        -- 0x000296f4 ADDI
        S.R20 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x000296f8 BNE
        if S.R20 ~= S.R0 then S.pc = 0x296c8 else S.pc = 0x296fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x296e4] = 6

EsoDoom.AotBlocks[0x296f4] = function(S)
        -- 0x000296f4 ADDI
        S.R20 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x000296f8 BNE
        if S.R20 ~= S.R0 then S.pc = 0x296c8 else S.pc = 0x296fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x296f4] = 2

EsoDoom.AotBlocks[0x296fc] = function(S)
        -- 0x000296fc LW
        S.R12 = S.mem[(S.R3 + (-320))] or 0
        -- 0x00029700 LW
        S.R26 = S.mem[(S.R2 + (44))] or 0
        -- 0x00029704 BEQ
        if S.R12 == S.R19 then S.pc = 0x29778 else S.pc = 0x29708 end
        return
end
EsoDoom.AotBlockInsnCounts[0x296fc] = 3

EsoDoom.AotBlocks[0x29708] = function(S)
        -- 0x00029708 SUB
        S.R9 = BitAnd((S.R12 - S.R19), 0xFFFFFFFF)
        -- 0x0002970c LUI
        S.R15 = 0xaaaab000
        -- 0x00029710 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 2), 0xFFFFFFFF)
        -- 0x00029714 ADDI
        S.R15 = BitAnd((S.R15 + (-1365)), 0xFFFFFFFF)
        -- 0x00029718 MUL
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R9 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002971c LUI
        S.R18 = 0x80000000
        -- 0x00029720 ADDI
        S.R18 = BitAnd((S.R18 + (-1)), 0xFFFFFFFF)
        -- 0x00029724 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029728 LUI
        S.R20 = 0x10000
        -- 0x0002972c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00029730 BGEU
        if S.R19 >= S.R12 then S.pc = 0x29778 else S.pc = 0x29734 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29708] = 11

EsoDoom.AotBlocks[0x29734] = function(S)
        -- 0x00029734 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00029738 ADDI
        S.R15 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002973c LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00029740 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2974c else S.pc = 0x29744 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29734] = 4

EsoDoom.AotBlocks[0x2973c] = function(S)
        -- 0x0002973c LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00029740 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2974c else S.pc = 0x29744 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2973c] = 2

EsoDoom.AotBlocks[0x29744] = function(S)
        -- 0x00029744 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00029748 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002974c ADDI
        S.R15 = BitAnd((S.R15 + (12)), 0xFFFFFFFF)
        -- 0x00029750 BLTU
        if S.R15 < S.R12 then S.pc = 0x2973c else S.pc = 0x29754 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29744] = 4

EsoDoom.AotBlocks[0x2974c] = function(S)
        -- 0x0002974c ADDI
        S.R15 = BitAnd((S.R15 + (12)), 0xFFFFFFFF)
        -- 0x00029750 BLTU
        if S.R15 < S.R12 then S.pc = 0x2973c else S.pc = 0x29754 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2974c] = 2

EsoDoom.AotBlocks[0x29754] = function(S)
        -- 0x00029754 BLT
        do local a = S.R20; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29778 else S.pc = 0x29758 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29754] = 1

EsoDoom.AotBlocks[0x29758] = function(S)
        -- 0x00029758 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002975c JALR
        do local t = S.R26 + (0); S.R1 = 0x29760; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29758] = 2

EsoDoom.AotBlocks[0x29778] = function(S)
        -- 0x00029778 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002977c LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x00029780 LW
        S.R8 = S.mem[(S.R2 + (104))] or 0
        -- 0x00029784 LW
        S.R9 = S.mem[(S.R2 + (100))] or 0
        -- 0x00029788 LW
        S.R18 = S.mem[(S.R2 + (96))] or 0
        -- 0x0002978c LW
        S.R19 = S.mem[(S.R2 + (92))] or 0
        -- 0x00029790 LW
        S.R20 = S.mem[(S.R2 + (88))] or 0
        -- 0x00029794 LW
        S.R21 = S.mem[(S.R2 + (84))] or 0
        -- 0x00029798 LW
        S.R22 = S.mem[(S.R2 + (80))] or 0
        -- 0x0002979c LW
        S.R23 = S.mem[(S.R2 + (76))] or 0
        -- 0x000297a0 LW
        S.R24 = S.mem[(S.R2 + (72))] or 0
        -- 0x000297a4 LW
        S.R25 = S.mem[(S.R2 + (68))] or 0
        -- 0x000297a8 LW
        S.R26 = S.mem[(S.R2 + (64))] or 0
        -- 0x000297ac LW
        S.R27 = S.mem[(S.R2 + (60))] or 0
        -- 0x000297b0 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x000297b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29778] = 16

EsoDoom.AotBlocks[0x2977c] = function(S)
        -- 0x0002977c LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x00029780 LW
        S.R8 = S.mem[(S.R2 + (104))] or 0
        -- 0x00029784 LW
        S.R9 = S.mem[(S.R2 + (100))] or 0
        -- 0x00029788 LW
        S.R18 = S.mem[(S.R2 + (96))] or 0
        -- 0x0002978c LW
        S.R19 = S.mem[(S.R2 + (92))] or 0
        -- 0x00029790 LW
        S.R20 = S.mem[(S.R2 + (88))] or 0
        -- 0x00029794 LW
        S.R21 = S.mem[(S.R2 + (84))] or 0
        -- 0x00029798 LW
        S.R22 = S.mem[(S.R2 + (80))] or 0
        -- 0x0002979c LW
        S.R23 = S.mem[(S.R2 + (76))] or 0
        -- 0x000297a0 LW
        S.R24 = S.mem[(S.R2 + (72))] or 0
        -- 0x000297a4 LW
        S.R25 = S.mem[(S.R2 + (68))] or 0
        -- 0x000297a8 LW
        S.R26 = S.mem[(S.R2 + (64))] or 0
        -- 0x000297ac LW
        S.R27 = S.mem[(S.R2 + (60))] or 0
        -- 0x000297b0 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x000297b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2977c] = 15

EsoDoom.AotBlocks[0x297b8] = function(S)
        -- 0x000297b8 BLT
        do local a = S.R21; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x296d0 else S.pc = 0x297bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x297b8] = 1

EsoDoom.AotBlocks[0x297bc] = function(S)
        -- 0x000297bc BLT
        do local a = S.R24; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x296d0 else S.pc = 0x297c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x297bc] = 1

EsoDoom.AotBlocks[0x297c0] = function(S)
        -- 0x000297c0 LW
        S.R15 = S.mem[(S.R3 + (-232))] or 0
        -- 0x000297c4 BGE
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x296d0 else S.pc = 0x297c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x297c0] = 2

EsoDoom.AotBlocks[0x297c8] = function(S)
        -- 0x000297c8 LW
        S.R14 = S.mem[(S.R3 + (-236))] or 0
        -- 0x000297cc BGE
        do local a = S.R24; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x296d0 else S.pc = 0x297d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x297c8] = 2

EsoDoom.AotBlocks[0x297d0] = function(S)
        -- 0x000297d0 MUL
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000297d4 LW
        S.R14 = S.mem[(S.R3 + (-256))] or 0
        -- 0x000297d8 ADD
        S.R15 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x000297dc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000297e0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000297e4 LW
        S.R23 = S.mem[(S.R15 + (0))] or 0
        -- 0x000297e8 BEQ
        if S.R23 == S.R0 then S.pc = 0x296d0 else S.pc = 0x297ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x297d0] = 7

EsoDoom.AotBlocks[0x297ec] = function(S)
        -- 0x000297ec SW
        S.mem[(S.R2 + (20))] = S.R18
        -- 0x000297f0 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000297f4 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000297f8 SW
        S.mem[(S.R2 + (24))] = S.R11
        -- 0x000297fc SW
        S.mem[(S.R2 + (28))] = S.R13
        -- 0x00029800 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x00029804 SW
        S.mem[(S.R2 + (36))] = S.R12
        -- 0x00029808 ADDI
        S.R23 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0002980c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00029810 JAL
        S.R1 = 0x29814
        S.pc = 0x29240
        return
end
EsoDoom.AotBlockInsnCounts[0x297ec] = 10

EsoDoom.AotBlocks[0x2980c] = function(S)
        -- 0x0002980c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00029810 JAL
        S.R1 = 0x29814
        S.pc = 0x29240
        return
end
EsoDoom.AotBlockInsnCounts[0x2980c] = 2

EsoDoom.AotBlocks[0x29814] = function(S)
        -- 0x00029814 LW
        S.R18 = S.mem[(S.R18 + (44))] or 0
        -- 0x00029818 BNE
        if S.R18 ~= S.R0 then S.pc = 0x2980c else S.pc = 0x2981c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29814] = 2

EsoDoom.AotBlocks[0x2981c] = function(S)
        -- 0x0002981c LW
        S.R12 = S.mem[(S.R2 + (36))] or 0
        -- 0x00029820 LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x00029824 LW
        S.R11 = S.mem[(S.R2 + (24))] or 0
        -- 0x00029828 LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002982c LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x00029830 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00029834 ADDI
        S.R16 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00029838 BNE
        if S.R12 ~= S.R21 then S.pc = 0x296d4 else S.pc = 0x2983c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2981c] = 8

EsoDoom.AotBlocks[0x2983c] = function(S)
        -- 0x0002983c BEQ
        if S.R16 == S.R24 then S.pc = 0x296fc else S.pc = 0x29840 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2983c] = 1

EsoDoom.AotBlocks[0x29840] = function(S)
        -- 0x00029840 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00029844 BNE
        if S.R15 ~= S.R24 then S.pc = 0x296dc else S.pc = 0x29848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29840] = 2

EsoDoom.AotBlocks[0x29848] = function(S)
        -- 0x00029848 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0002984c ADD
        S.R21 = BitAnd((S.R21 + S.R6), 0xFFFFFFFF)
        -- 0x00029850 JAL
        S.pc = 0x296f4
        return
end
EsoDoom.AotBlockInsnCounts[0x29848] = 3

EsoDoom.AotBlocks[0x29854] = function(S)
        -- 0x00029854 SLLI
        S.R24 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00029858 SRLI
        S.R24 = BitAnd(EsoDoom.BitRShift(S.R24, 16), 0xFFFFFFFF)
        -- 0x0002985c ADDI
        S.R11 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00029860 BLT
        do local a = S.R27; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29a28 else S.pc = 0x29864 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29854] = 4

EsoDoom.AotBlocks[0x29864] = function(S)
        -- 0x00029864 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029868 SRAI
        S.R25 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 7), 0xFFFFFFFF)
        -- 0x0002986c JAL
        S.R1 = 0x29870
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x29864] = 3

EsoDoom.AotBlocks[0x29870] = function(S)
        -- 0x00029870 SW
        S.mem[(S.R2 + (20))] = S.R10
        -- 0x00029874 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00029878 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002987c ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00029880 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00029884 JAL
        S.R1 = 0x29888
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x29870] = 6

EsoDoom.AotBlocks[0x29888] = function(S)
        -- 0x00029888 ADD
        S.R24 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x0002988c BGE
        do local a = S.R20; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29670 else S.pc = 0x29890 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29888] = 2

EsoDoom.AotBlocks[0x29890] = function(S)
        -- 0x00029890 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029894 SLLI
        S.R25 = BitAnd((S.R25 * 65536), 0xFFFFFFFF)
        -- 0x00029898 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R25, 16), 0xFFFFFFFF)
        -- 0x0002989c LUI
        S.R15 = 0x10000
        -- 0x000298a0 SUB
        S.R25 = BitAnd((S.R15 - S.R25), 0xFFFFFFFF)
        -- 0x000298a4 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x299e8 else S.pc = 0x298a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29890] = 6

EsoDoom.AotBlocks[0x298a8] = function(S)
        -- 0x000298a8 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000298ac JAL
        S.R1 = 0x298b0
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x298a8] = 2

EsoDoom.AotBlocks[0x298b0] = function(S)
        -- 0x000298b0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000298b4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000298b8 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x000298bc ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000298c0 JAL
        S.pc = 0x29688
        return
end
EsoDoom.AotBlockInsnCounts[0x298b0] = 5

EsoDoom.AotBlocks[0x298c4] = function(S)
        -- 0x000298c4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R24, S.R21), 0xFFFFFFFF)
        -- 0x000298c8 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x296d0 else S.pc = 0x298cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x298c4] = 2

EsoDoom.AotBlocks[0x298cc] = function(S)
        -- 0x000298cc LW
        S.R15 = S.mem[(S.R3 + (-232))] or 0
        -- 0x000298d0 BGE
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x296d0 else S.pc = 0x298d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x298cc] = 2

EsoDoom.AotBlocks[0x298d4] = function(S)
        -- 0x000298d4 LW
        S.R14 = S.mem[(S.R3 + (-236))] or 0
        -- 0x000298d8 BGE
        do local a = S.R24; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29980 else S.pc = 0x298dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x298d4] = 2

EsoDoom.AotBlocks[0x298dc] = function(S)
        -- 0x000298dc MUL
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000298e0 LW
        S.R14 = S.mem[(S.R3 + (-240))] or 0
        -- 0x000298e4 LW
        S.R23 = S.mem[(S.R3 + (-244))] or 0
        -- 0x000298e8 ADD
        S.R15 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x000298ec SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000298f0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000298f4 LH
        do local a = S.R15 + (0); local m = a % 4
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
        -- 0x000298f8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000298fc ADD
        S.R23 = BitAnd((S.R23 + S.R15), 0xFFFFFFFF)
        -- 0x00029900 LH
        do local a = S.R23 + (0); local m = a % 4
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
        -- 0x00029904 BEQ
        if S.R14 == S.R9 then S.pc = 0x29978 else S.pc = 0x29908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x298dc] = 11

EsoDoom.AotBlocks[0x29908] = function(S)
        -- 0x00029908 SW
        S.mem[(S.R2 + (20))] = S.R18
        -- 0x0002990c ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00029910 SW
        S.mem[(S.R2 + (24))] = S.R11
        -- 0x00029914 SW
        S.mem[(S.R2 + (28))] = S.R13
        -- 0x00029918 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x0002991c SW
        S.mem[(S.R2 + (36))] = S.R12
        -- 0x00029920 SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00029924 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029928 LW
        S.R15 = S.mem[(S.R3 + (-216))] or 0
        -- 0x0002992c SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x00029930 LW
        S.R12 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00029934 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00029938 LW
        S.R14 = S.mem[(S.R15 + (56))] or 0
        -- 0x0002993c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00029940 BEQ
        if S.R14 == S.R12 then S.pc = 0x29950 else S.pc = 0x29944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29908] = 15

EsoDoom.AotBlocks[0x29928] = function(S)
        -- 0x00029928 LW
        S.R15 = S.mem[(S.R3 + (-216))] or 0
        -- 0x0002992c SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x00029930 LW
        S.R12 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00029934 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00029938 LW
        S.R14 = S.mem[(S.R15 + (56))] or 0
        -- 0x0002993c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00029940 BEQ
        if S.R14 == S.R12 then S.pc = 0x29950 else S.pc = 0x29944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29928] = 7

EsoDoom.AotBlocks[0x29944] = function(S)
        -- 0x00029944 SW
        S.mem[(S.R15 + (56))] = S.R12
        -- 0x00029948 JAL
        S.R1 = 0x2994c
        S.pc = 0x28db8
        return
end
EsoDoom.AotBlockInsnCounts[0x29944] = 2

EsoDoom.AotBlocks[0x2994c] = function(S)
        -- 0x0002994c BEQ
        if S.R10 == S.R0 then S.pc = 0x2977c else S.pc = 0x29950 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2994c] = 1

EsoDoom.AotBlocks[0x29950] = function(S)
        -- 0x00029950 LH
        do local a = S.R18 + (2); local m = a % 4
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
        -- 0x00029954 ADDI
        S.R18 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x00029958 BNE
        if S.R14 ~= S.R9 then S.pc = 0x29928 else S.pc = 0x2995c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29950] = 3

EsoDoom.AotBlocks[0x2995c] = function(S)
        -- 0x0002995c LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x00029960 LW
        S.R11 = S.mem[(S.R2 + (24))] or 0
        -- 0x00029964 LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x00029968 LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002996c LW
        S.R12 = S.mem[(S.R2 + (36))] or 0
        -- 0x00029970 LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x00029974 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00029978 BEQ
        if S.R18 == S.R0 then S.pc = 0x296d0 else S.pc = 0x2997c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2995c] = 8

EsoDoom.AotBlocks[0x29978] = function(S)
        -- 0x00029978 BEQ
        if S.R18 == S.R0 then S.pc = 0x296d0 else S.pc = 0x2997c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29978] = 1

EsoDoom.AotBlocks[0x2997c] = function(S)
        -- 0x0002997c JAL
        S.pc = 0x297c0
        return
end
EsoDoom.AotBlockInsnCounts[0x2997c] = 1

EsoDoom.AotBlocks[0x29980] = function(S)
        -- 0x00029980 BEQ
        if S.R18 == S.R0 then S.pc = 0x296d0 else S.pc = 0x29984 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29980] = 1

EsoDoom.AotBlocks[0x29984] = function(S)
        -- 0x00029984 JAL
        S.pc = 0x297c8
        return
end
EsoDoom.AotBlockInsnCounts[0x29984] = 1

EsoDoom.AotBlocks[0x29988] = function(S)
        -- 0x00029988 SLLI
        S.R14 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x0002998c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00029990 LUI
        S.R15 = 0x10000
        -- 0x00029994 ADDI
        S.R11 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00029998 SUB
        S.R24 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002999c BLT
        do local a = S.R27; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29a08 else S.pc = 0x299a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29988] = 6

EsoDoom.AotBlocks[0x299a0] = function(S)
        -- 0x000299a0 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000299a4 JAL
        S.R1 = 0x299a8
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x299a0] = 2

EsoDoom.AotBlocks[0x299a8] = function(S)
        -- 0x000299a8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000299ac SW
        S.mem[(S.R2 + (20))] = S.R10
        -- 0x000299b0 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x000299b4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000299b8 JAL
        S.pc = 0x2965c
        return
end
EsoDoom.AotBlockInsnCounts[0x299a8] = 5

