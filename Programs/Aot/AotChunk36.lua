-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x43ebc] = function(S)
        -- 0x00043ebc LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ec0 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ec4 SLLI
        S.R17 = BitAnd((S.R17 * 256), 0xFFFFFFFF)
        -- 0x00043ec8 OR
        S.R17 = BitAnd(EsoDoom.BitOr(S.R17, S.R15), 0xFFFFFFFF)
        -- 0x00043ecc SLLI
        S.R17 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x00043ed0 LW
        S.R14 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043ed4 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 16), 0xFFFFFFFF)
        -- 0x00043ed8 JAL
        S.pc = 0x43d7c
        return
end
EsoDoom.AotBlockInsnCounts[0x43ebc] = 8

EsoDoom.AotBlocks[0x43edc] = function(S)
        -- 0x00043edc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00043ee0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00043ee4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00043ee8 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00043eec SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00043ef0 LBU
        do local a = S.R12 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ef4 ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00043ef8 LBU
        do local a = S.R12 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043efc LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f00 LBU
        do local a = S.R12 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f04 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043f08 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043f0c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00043f10 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00043f14 LW
        S.R13 = S.mem[(S.R3 + (548))] or 0
        -- 0x00043f18 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043f1c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043f20 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00043f24 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043f28 SUB
        S.R18 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00043f2c SUB
        S.R9 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00043f30 BEQ
        if S.R13 == S.R0 then S.pc = 0x43f48 else S.pc = 0x43f34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43edc] = 22

EsoDoom.AotBlocks[0x43f34] = function(S)
        -- 0x00043f34 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043f38 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043f3c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043f40 JALR
        do local t = S.R13 + (0); S.R1 = 0x43f44; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f34] = 4

EsoDoom.AotBlocks[0x43f3c] = function(S)
        -- 0x00043f3c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043f40 JALR
        do local t = S.R13 + (0); S.R1 = 0x43f44; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f3c] = 2

EsoDoom.AotBlocks[0x43f48] = function(S)
        -- 0x00043f48 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f4c LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f50 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f54 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f58 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00043f5c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00043f60 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00043f64 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00043f68 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00043f6c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043f70 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R18, S.R9), 0xFFFFFFFF)
        -- 0x00043f74 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00043f78 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00043f7c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43f8c else S.pc = 0x43f80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f48] = 14

EsoDoom.AotBlocks[0x43f80] = function(S)
        -- 0x00043f80 ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00043f84 ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00043f88 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4406c else S.pc = 0x43f8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f80] = 3

EsoDoom.AotBlocks[0x43f8c] = function(S)
        -- 0x00043f8c LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f90 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f94 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f98 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f9c SLLI
        S.R16 = BitAnd((S.R16 * 256), 0xFFFFFFFF)
        -- 0x00043fa0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043fa4 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R11), 0xFFFFFFFF)
        -- 0x00043fa8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00043fac SLLI
        S.R16 = BitAnd((S.R16 * 65536), 0xFFFFFFFF)
        -- 0x00043fb0 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043fb4 LUI
        S.R10 = 0x6a000
        -- 0x00043fb8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043fbc ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043fc0 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 16), 0xFFFFFFFF)
        -- 0x00043fc4 ADDI
        S.R10 = BitAnd((S.R10 + (136)), 0xFFFFFFFF)
        -- 0x00043fc8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043fcc JAL
        S.R1 = 0x43fd0
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x43f8c] = 17

EsoDoom.AotBlocks[0x43fd0] = function(S)
        -- 0x00043fd0 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043fd4 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043fd8 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043fdc LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043fe0 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00043fe4 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00043fe8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00043fec OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00043ff0 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00043ff4 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043ff8 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00043ffc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00044000 LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x00044004 LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x00044008 BEQ
        if S.R12 == S.R11 then S.pc = 0x4407c else S.pc = 0x4400c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43fd0] = 15

EsoDoom.AotBlocks[0x44000] = function(S)
        -- 0x00044000 LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x00044004 LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x00044008 BEQ
        if S.R12 == S.R11 then S.pc = 0x4407c else S.pc = 0x4400c end
        return
end
EsoDoom.AotBlockInsnCounts[0x44000] = 3

EsoDoom.AotBlocks[0x4400c] = function(S)
        -- 0x0004400c SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00044010 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00044014 SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x00044018 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0004401c ADDI
        S.R16 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044020 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00044024 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00044028 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004402c SUB
        S.R11 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00044030 ADD
        S.R13 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00044034 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044038 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004403c SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00044040 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044044 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044048 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004404c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00044050 JAL
        S.pc = 0x4b8fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4400c] = 18

EsoDoom.AotBlocks[0x4406c] = function(S)
        -- 0x0004406c ADD
        S.R15 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x00044070 ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00044074 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44000 else S.pc = 0x44078 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4406c] = 3

EsoDoom.AotBlocks[0x44078] = function(S)
        -- 0x00044078 JAL
        S.pc = 0x43f8c
        return
end
EsoDoom.AotBlockInsnCounts[0x44078] = 1

EsoDoom.AotBlocks[0x4407c] = function(S)
        -- 0x0004407c LUI
        S.R17 = 0x4cc000
        -- 0x00044080 ADDI
        S.R10 = BitAnd((S.R17 + (-1780)), 0xFFFFFFFF)
        -- 0x00044084 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00044088 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004408c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00044090 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00044094 JAL
        S.R1 = 0x44098
        S.pc = 0x1c21c
        return
end
EsoDoom.AotBlockInsnCounts[0x4407c] = 7

EsoDoom.AotBlocks[0x44098] = function(S)
        -- 0x00044098 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004409c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000440a0 LUI
        S.R17 = 0x4cc000
        -- 0x000440a4 ADD
        S.R12 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x000440a8 ADD
        S.R11 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x000440ac ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000440b0 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x000440b4 ADDI
        S.R10 = BitAnd((S.R17 + (-1780)), 0xFFFFFFFF)
        -- 0x000440b8 JAL
        S.R1 = 0x440bc
        S.pc = 0x1c21c
        return
end
EsoDoom.AotBlockInsnCounts[0x44098] = 9

EsoDoom.AotBlocks[0x440bc] = function(S)
        -- 0x000440bc LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x000440c0 LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x000440c4 JAL
        S.pc = 0x4400c
        return
end
EsoDoom.AotBlockInsnCounts[0x440bc] = 3

EsoDoom.AotBlocks[0x440c8] = function(S)
        -- 0x000440c8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000440cc SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000440d0 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x000440d4 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x000440d8 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x000440dc SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x000440e0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000440e4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000440e8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x000440ec ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000440f0 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000440f4 ADDI
        S.R18 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000440f8 ADDI
        S.R19 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000440fc ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00044100 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44110 else S.pc = 0x44104 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x440c8] = 15

EsoDoom.AotBlocks[0x44104] = function(S)
        -- 0x00044104 ADD
        S.R15 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00044108 ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0004410c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44184 else S.pc = 0x44110 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44104] = 3

EsoDoom.AotBlocks[0x44110] = function(S)
        -- 0x00044110 LUI
        S.R10 = 0x6a000
        -- 0x00044114 ADDI
        S.R10 = BitAnd((S.R10 + (244)), 0xFFFFFFFF)
        -- 0x00044118 JAL
        S.R1 = 0x4411c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x44110] = 3

EsoDoom.AotBlocks[0x4411c] = function(S)
        -- 0x0004411c LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x00044120 LW
        S.R14 = S.mem[(S.R3 + (752))] or 0
        -- 0x00044124 BEQ
        if S.R9 == S.R14 then S.pc = 0x4419c else S.pc = 0x44128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4411c] = 3

EsoDoom.AotBlocks[0x44128] = function(S)
        -- 0x00044128 BEQ
        if S.R8 == S.R0 then S.pc = 0x44160 else S.pc = 0x4412c end
        return
end
EsoDoom.AotBlockInsnCounts[0x44128] = 1

EsoDoom.AotBlocks[0x4412c] = function(S)
        -- 0x0004412c SLLI
        S.R10 = BitAnd((S.R20 * 4), 0xFFFFFFFF)
        -- 0x00044130 ADD
        S.R10 = BitAnd((S.R10 + S.R20), 0xFFFFFFFF)
        -- 0x00044134 SLLI
        S.R10 = BitAnd((S.R10 * 64), 0xFFFFFFFF)
        -- 0x00044138 ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x0004413c ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00044140 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00044144 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044148 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004414c ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00044150 JAL
        S.R1 = 0x44154
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x4412c] = 10

EsoDoom.AotBlocks[0x44140] = function(S)
        -- 0x00044140 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00044144 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044148 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004414c ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00044150 JAL
        S.R1 = 0x44154
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x44140] = 5

EsoDoom.AotBlocks[0x44154] = function(S)
        -- 0x00044154 ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00044158 ADDI
        S.R9 = BitAnd((S.R9 + (320)), 0xFFFFFFFF)
        -- 0x0004415c BNE
        if S.R8 ~= S.R0 then S.pc = 0x44140 else S.pc = 0x44160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44154] = 3

EsoDoom.AotBlocks[0x44160] = function(S)
        -- 0x00044160 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00044164 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00044168 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004416c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00044170 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00044174 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00044178 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004417c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00044180 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44160] = 9

EsoDoom.AotBlocks[0x44184] = function(S)
        -- 0x00044184 ADD
        S.R15 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00044188 ADDI
        S.R14 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x0004418c BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44110 else S.pc = 0x44190 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44184] = 3

EsoDoom.AotBlocks[0x44190] = function(S)
        -- 0x00044190 LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x00044194 LW
        S.R14 = S.mem[(S.R3 + (752))] or 0
        -- 0x00044198 BNE
        if S.R9 ~= S.R14 then S.pc = 0x44128 else S.pc = 0x4419c end
        return
end
EsoDoom.AotBlockInsnCounts[0x44190] = 3

EsoDoom.AotBlocks[0x4419c] = function(S)
        -- 0x0004419c LUI
        S.R9 = 0x4cc000
        -- 0x000441a0 ADDI
        S.R10 = BitAnd((S.R9 + (-1780)), 0xFFFFFFFF)
        -- 0x000441a4 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000441a8 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000441ac JAL
        S.R1 = 0x441b0
        S.pc = 0x1c21c
        return
end
EsoDoom.AotBlockInsnCounts[0x4419c] = 5

EsoDoom.AotBlocks[0x441b0] = function(S)
        -- 0x000441b0 ADD
        S.R12 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x000441b4 ADD
        S.R11 = BitAnd((S.R21 + S.R19), 0xFFFFFFFF)
        -- 0x000441b8 ADDI
        S.R10 = BitAnd((S.R9 + (-1780)), 0xFFFFFFFF)
        -- 0x000441bc ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000441c0 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x000441c4 JAL
        S.R1 = 0x441c8
        S.pc = 0x1c21c
        return
end
EsoDoom.AotBlockInsnCounts[0x441b0] = 6

EsoDoom.AotBlocks[0x441c8] = function(S)
        -- 0x000441c8 LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x000441cc JAL
        S.pc = 0x44128
        return
end
EsoDoom.AotBlockInsnCounts[0x441c8] = 2

EsoDoom.AotBlocks[0x441d0] = function(S)
        -- 0x000441d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x441d0] = 1

EsoDoom.AotBlocks[0x441d4] = function(S)
        -- 0x000441d4 SW
        S.mem[(S.R3 + (552))] = S.R10
        -- 0x000441d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x441d4] = 2

EsoDoom.AotBlocks[0x441dc] = function(S)
        -- 0x000441dc LW
        S.R14 = S.mem[(S.R3 + (752))] or 0
        -- 0x000441e0 SW
        S.mem[(S.R3 + (552))] = S.R14
        -- 0x000441e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x441dc] = 3

EsoDoom.AotBlocks[0x441e8] = function(S)
        -- 0x000441e8 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000441ec ADDI
        S.R12 = BitAnd((S.R0 + (119)), 0xFFFFFFFF)
        -- 0x000441f0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000441f4 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000441f8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000441fc ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00044200 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00044204 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00044208 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0004420c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00044210 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00044214 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00044218 JAL
        S.R1 = 0x4421c
        S.pc = 0x4b6a0
        return
end
EsoDoom.AotBlockInsnCounts[0x441e8] = 13

EsoDoom.AotBlocks[0x4421c] = function(S)
        -- 0x0004421c ADDI
        S.R12 = BitAnd((S.R0 + (85)), 0xFFFFFFFF)
        -- 0x00044220 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00044224 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00044228 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004422c JAL
        S.R1 = 0x44230
        S.pc = 0x4b6a0
        return
end
EsoDoom.AotBlockInsnCounts[0x4421c] = 5

EsoDoom.AotBlocks[0x44230] = function(S)
        -- 0x00044230 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044234 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044238 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004423c ADDI
        S.R10 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00044240 JAL
        S.R1 = 0x44244
        S.pc = 0x4b6a0
        return
end
EsoDoom.AotBlockInsnCounts[0x44230] = 5

EsoDoom.AotBlocks[0x44244] = function(S)
        -- 0x00044244 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044248 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004424c ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00044250 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044254 JAL
        S.R1 = 0x44258
        S.pc = 0x4b6a0
        return
end
EsoDoom.AotBlockInsnCounts[0x44244] = 5

EsoDoom.AotBlocks[0x44258] = function(S)
        -- 0x00044258 ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0004425c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044260 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00044264 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00044268 JAL
        S.R1 = 0x4426c
        S.pc = 0x4b6a0
        return
end
EsoDoom.AotBlockInsnCounts[0x44258] = 5

EsoDoom.AotBlocks[0x4426c] = function(S)
        -- 0x0004426c ADDI
        S.R12 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00044270 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00044274 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00044278 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004427c JAL
        S.R1 = 0x44280
        S.pc = 0x4b6a0
        return
end
EsoDoom.AotBlockInsnCounts[0x4426c] = 5

EsoDoom.AotBlocks[0x44280] = function(S)
        -- 0x00044280 LW
        S.R15 = S.mem[(S.R3 + (760))] or 0
        -- 0x00044284 BEQ
        if S.R15 == S.R0 then S.pc = 0x44418 else S.pc = 0x44288 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44280] = 2

EsoDoom.AotBlocks[0x44288] = function(S)
        -- 0x00044288 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0004428c FLW
        S.fpu.flw(13, S.R3 + (-1828))
        -- 0x00044290 FLW
        S.fpu.flw(15, S.R3 + (-1348))
        -- 0x00044294 LUI
        S.R15 = 0x491000
        -- 0x00044298 FLD
        S.fpu.fld(14, S.R15 + (1168))
        -- 0x0004429c OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 4)
        -- 0x000442a0 OP_FP
        S.fpu.op_fp(15, 2, 15, 15, 16)
        -- 0x000442a4 OP_FP
        S.fpu.op_fp(15, 0, 15, 0, 33)
        -- 0x000442a8 OP_FP
        S.fpu.op_fp(15, 1, 15, 14, 81)
        -- 0x000442ac BNE
        if S.R15 ~= S.R0 then S.pc = 0x4443c else S.pc = 0x442b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44288] = 10

EsoDoom.AotBlocks[0x442b0] = function(S)
        -- 0x000442b0 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x000442b4 LW
        S.R21 = S.mem[(S.R3 + (752))] or 0
        -- 0x000442b8 LUI
        S.R14 = 0x2000
        -- 0x000442bc LUI
        S.R15 = 0x1000
        -- 0x000442c0 ADDI
        S.R15 = BitAnd((S.R15 + (894)), 0xFFFFFFFF)
        -- 0x000442c4 ADDI
        S.R14 = BitAnd((S.R14 + (-322)), 0xFFFFFFFF)
        -- 0x000442c8 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x000442cc ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000442d0 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000442d4 ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0xff)
        -- 0x000442d8 ADD
        S.R21 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x000442dc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000442e0 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x000442e4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000442e8 JAL
        S.R1 = 0x442ec
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x442b0] = 15

EsoDoom.AotBlocks[0x442dc] = function(S)
        -- 0x000442dc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000442e0 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x000442e4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000442e8 JAL
        S.R1 = 0x442ec
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x442dc] = 4

EsoDoom.AotBlocks[0x442ec] = function(S)
        -- 0x000442ec ADDI
        S.R15 = BitAnd((S.R10 + (320)), 0xFFFFFFFF)
        -- 0x000442f0 BNE
        if S.R15 ~= S.R21 then S.pc = 0x442dc else S.pc = 0x442f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x442ec] = 2

EsoDoom.AotBlocks[0x442f4] = function(S)
        -- 0x000442f4 LW
        S.R9 = S.mem[(S.R3 + (752))] or 0
        -- 0x000442f8 LUI
        S.R10 = 0x1000
        -- 0x000442fc ADDI
        S.R10 = BitAnd((S.R10 + (894)), 0xFFFFFFFF)
        -- 0x00044300 ANDI
        S.R11 = EsoDoom.BitAnd(S.R8, 0xff)
        -- 0x00044304 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x00044308 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0004430c JAL
        S.R1 = 0x44310
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x442f4] = 7

EsoDoom.AotBlocks[0x442fc] = function(S)
        -- 0x000442fc ADDI
        S.R10 = BitAnd((S.R10 + (894)), 0xFFFFFFFF)
        -- 0x00044300 ANDI
        S.R11 = EsoDoom.BitAnd(S.R8, 0xff)
        -- 0x00044304 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x00044308 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0004430c JAL
        S.R1 = 0x44310
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x442fc] = 5

EsoDoom.AotBlocks[0x44310] = function(S)
        -- 0x00044310 LUI
        S.R10 = 0x2000
        -- 0x00044314 ADDI
        S.R10 = BitAnd((S.R10 + (-642)), 0xFFFFFFFF)
        -- 0x00044318 ANDI
        S.R11 = EsoDoom.BitAnd(S.R8, 0xff)
        -- 0x0004431c ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00044320 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x00044324 JAL
        S.R1 = 0x44328
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44310] = 6

EsoDoom.AotBlocks[0x44328] = function(S)
        -- 0x00044328 LUI
        S.R14 = 0x1000
        -- 0x0004432c ADD
        S.R14 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x00044330 LUI
        S.R21 = 0x2000
        -- 0x00044334 SB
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
        -- 0x00044338 SB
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
        -- 0x0004433c SB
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
        -- 0x00044340 ADD
        S.R15 = BitAnd((S.R9 + S.R21), 0xFFFFFFFF)
        -- 0x00044344 SB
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
        -- 0x00044348 SB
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
        -- 0x0004434c SB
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
        -- 0x00044350 SB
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
        -- 0x00044354 LW
        S.R13 = S.mem[(S.R3 + (-1352))] or 0
        -- 0x00044358 SB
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
        -- 0x0004435c SB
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
        -- 0x00044360 SB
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
        -- 0x00044364 SB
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
        -- 0x00044368 SB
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
        -- 0x0004436c SB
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
        -- 0x00044370 SB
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
        -- 0x00044374 BLT
        do local a = S.R18; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44390 else S.pc = 0x44378 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44328] = 20

EsoDoom.AotBlocks[0x44378] = function(S)
        -- 0x00044378 SUB
        S.R18 = BitAnd((S.R18 - S.R13), 0xFFFFFFFF)
        -- 0x0004437c OP_FP
        S.fpu.op_fp(15, 7, 18, 0, 104)
        -- 0x00044380 FLW
        S.fpu.flw(14, S.R3 + (-1348))
        -- 0x00044384 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 12)
        -- 0x00044388 OP_FP
        S.fpu.op_fp(18, 1, 15, 0, 96)
        -- 0x0004438c ADD
        S.R18 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x00044390 SLLI
        S.R8 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00044394 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00044398 SLLI
        S.R8 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x0004439c DIV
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
        -- 0x000443a0 ADDI
        S.R15 = BitAnd((S.R0 + (119)), 0xFFFFFFFF)
        -- 0x000443a4 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000443a8 BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x443b0 else S.pc = 0x443ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44378] = 13

EsoDoom.AotBlocks[0x44390] = function(S)
        -- 0x00044390 SLLI
        S.R8 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00044394 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00044398 SLLI
        S.R8 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x0004439c DIV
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
        -- 0x000443a0 ADDI
        S.R15 = BitAnd((S.R0 + (119)), 0xFFFFFFFF)
        -- 0x000443a4 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000443a8 BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x443b0 else S.pc = 0x443ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44390] = 7

EsoDoom.AotBlocks[0x443ac] = function(S)
        -- 0x000443ac ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000443b0 LUI
        S.R15 = 0x2000
        -- 0x000443b4 ADDI
        S.R15 = BitAnd((S.R15 + (-1921)), 0xFFFFFFFF)
        -- 0x000443b8 ANDI
        S.R11 = EsoDoom.BitAnd(S.R22, 0xff)
        -- 0x000443bc ADD
        S.R10 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000443c0 ADDI
        S.R12 = BitAnd((S.R0 + (118)), 0xFFFFFFFF)
        -- 0x000443c4 JAL
        S.R1 = 0x443c8
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x443ac] = 7

EsoDoom.AotBlocks[0x443b0] = function(S)
        -- 0x000443b0 LUI
        S.R15 = 0x2000
        -- 0x000443b4 ADDI
        S.R15 = BitAnd((S.R15 + (-1921)), 0xFFFFFFFF)
        -- 0x000443b8 ANDI
        S.R11 = EsoDoom.BitAnd(S.R22, 0xff)
        -- 0x000443bc ADD
        S.R10 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000443c0 ADDI
        S.R12 = BitAnd((S.R0 + (118)), 0xFFFFFFFF)
        -- 0x000443c4 JAL
        S.R1 = 0x443c8
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x443b0] = 6

EsoDoom.AotBlocks[0x443c8] = function(S)
        -- 0x000443c8 ADDI
        S.R14 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x000443cc BLT
        do local a = S.R14; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44444 else S.pc = 0x443d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x443c8] = 2

EsoDoom.AotBlocks[0x443d0] = function(S)
        -- 0x000443d0 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x443e0 else S.pc = 0x443d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x443d0] = 1

EsoDoom.AotBlocks[0x443d4] = function(S)
        -- 0x000443d4 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000443d8 ANDI
        S.R11 = EsoDoom.BitAnd(S.R23, 0xff)
        -- 0x000443dc JAL
        S.R1 = 0x443e0
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x443d4] = 3

EsoDoom.AotBlocks[0x443e0] = function(S)
        -- 0x000443e0 LUI
        S.R15 = 0x1000
        -- 0x000443e4 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000443e8 LUI
        S.R14 = 0x2000
        -- 0x000443ec SB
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
        -- 0x000443f0 SB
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
        -- 0x000443f4 SB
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
        -- 0x000443f8 ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x000443fc SB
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
        -- 0x00044400 SB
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
        -- 0x00044404 SB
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
        -- 0x00044408 SB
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
        -- 0x0004440c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00044410 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00044414 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00044418 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004441c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00044420 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00044424 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00044428 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004442c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00044430 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00044434 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00044438 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x443e0] = 23

EsoDoom.AotBlocks[0x44418] = function(S)
        -- 0x00044418 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004441c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00044420 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00044424 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00044428 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004442c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00044430 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00044434 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00044438 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44418] = 9

EsoDoom.AotBlocks[0x4443c] = function(S)
        -- 0x0004443c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00044440 JAL
        S.pc = 0x44418
        return
end
EsoDoom.AotBlockInsnCounts[0x4443c] = 2

EsoDoom.AotBlocks[0x44444] = function(S)
        -- 0x00044444 ANDI
        S.R11 = EsoDoom.BitAnd(S.R23, 0xff)
        -- 0x00044448 ADDI
        S.R12 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0004444c JAL
        S.R1 = 0x44450
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44444] = 3

EsoDoom.AotBlocks[0x44450] = function(S)
        -- 0x00044450 ADDI
        S.R15 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x00044454 BEQ
        if S.R8 == S.R15 then S.pc = 0x443e0 else S.pc = 0x44458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44450] = 2

EsoDoom.AotBlocks[0x44458] = function(S)
        -- 0x00044458 LUI
        S.R10 = 0x2000
        -- 0x0004445c ADDI
        S.R10 = BitAnd((S.R10 + (-1882)), 0xFFFFFFFF)
        -- 0x00044460 ADDI
        S.R12 = BitAnd((S.R18 + (-40)), 0xFFFFFFFF)
        -- 0x00044464 ANDI
        S.R11 = EsoDoom.BitAnd(S.R24, 0xff)
        -- 0x00044468 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0004446c JAL
        S.R1 = 0x44470
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44458] = 6

EsoDoom.AotBlocks[0x44470] = function(S)
        -- 0x00044470 JAL
        S.pc = 0x443e0
        return
end
EsoDoom.AotBlockInsnCounts[0x44470] = 1

EsoDoom.AotBlocks[0x44474] = function(S)
        -- 0x00044474 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00044478 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x0004447c LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044480 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00044484 LUI
        S.R9 = 0x7c000
        -- 0x00044488 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004448c ADDI
        S.R9 = BitAnd((S.R9 + (-1188)), 0xFFFFFFFF)
        -- 0x00044490 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00044494 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00044498 ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x0004449c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x000444a0 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44578 else S.pc = 0x444a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44474] = 12

EsoDoom.AotBlocks[0x444a4] = function(S)
        -- 0x000444a4 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x000444a8 LUI
        S.R22 = 0x7c000
        -- 0x000444ac SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000444b0 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000444b4 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x000444b8 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x000444bc SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x000444c0 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000444c4 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x000444c8 ADDI
        S.R22 = BitAnd((S.R22 + (-1204)), 0xFFFFFFFF)
        -- 0x000444cc ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000444d0 ADDI
        S.R23 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000444d4 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000444d8 ADDI
        S.R19 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000444dc JAL
        S.pc = 0x444fc
        return
end
EsoDoom.AotBlockInsnCounts[0x444a4] = 15

EsoDoom.AotBlocks[0x444e0] = function(S)
        -- 0x000444e0 BEQ
        if S.R15 == S.R18 then S.pc = 0x4458c else S.pc = 0x444e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x444e0] = 1

EsoDoom.AotBlocks[0x444e4] = function(S)
        -- 0x000444e4 BNE
        if S.R15 ~= S.R19 then S.pc = 0x444f4 else S.pc = 0x444e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x444e4] = 1

EsoDoom.AotBlocks[0x444e8] = function(S)
        -- 0x000444e8 LW
        S.R15 = S.mem[(S.R3 + (680))] or 0
        -- 0x000444ec ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000444f0 SW
        S.mem[(S.R8 + (40))] = S.R15
        -- 0x000444f4 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x000444f8 BGE
        do local a = S.R20; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44558 else S.pc = 0x444fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x444e8] = 5

EsoDoom.AotBlocks[0x444f4] = function(S)
        -- 0x000444f4 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x000444f8 BGE
        do local a = S.R20; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44558 else S.pc = 0x444fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x444f4] = 2

EsoDoom.AotBlocks[0x444fc] = function(S)
        -- 0x000444fc ADD
        S.R14 = BitAnd((S.R22 + S.R13), 0xFFFFFFFF)
        -- 0x00044500 LW
        S.R8 = S.mem[(S.R14 + (0))] or 0
        -- 0x00044504 SLLI
        S.R15 = BitAnd((S.R20 * 8), 0xFFFFFFFF)
        -- 0x00044508 SUB
        S.R15 = BitAnd((S.R15 - S.R20), 0xFFFFFFFF)
        -- 0x0004450c SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00044510 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00044514 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00044518 SW
        S.mem[(S.R8 + (48))] = S.R23
        -- 0x0004451c BNE
        if S.R15 ~= S.R0 then S.pc = 0x444e0 else S.pc = 0x44520 end
        return
end
EsoDoom.AotBlockInsnCounts[0x444fc] = 9

EsoDoom.AotBlocks[0x44520] = function(S)
        -- 0x00044520 LW
        S.R21 = S.mem[(S.R3 + (680))] or 0
        -- 0x00044524 JAL
        S.R1 = 0x44528
        S.pc = 0x1f548
        return
end
EsoDoom.AotBlockInsnCounts[0x44520] = 2

EsoDoom.AotBlocks[0x44528] = function(S)
        -- 0x00044528 LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004452c ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00044530 REM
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
        -- 0x00044534 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044538 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0004453c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044540 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00044544 ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00044548 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004454c ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00044550 SW
        S.mem[(S.R8 + (40))] = S.R10
        -- 0x00044554 BLT
        do local a = S.R20; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x444fc else S.pc = 0x44558 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44528] = 12

EsoDoom.AotBlocks[0x44530] = function(S)
        -- 0x00044530 REM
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
        -- 0x00044534 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044538 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0004453c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044540 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00044544 ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00044548 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004454c ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00044550 SW
        S.mem[(S.R8 + (40))] = S.R10
        -- 0x00044554 BLT
        do local a = S.R20; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x444fc else S.pc = 0x44558 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44530] = 10

EsoDoom.AotBlocks[0x44558] = function(S)
        -- 0x00044558 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004455c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00044560 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00044564 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00044568 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004456c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00044570 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00044574 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00044578 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004457c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00044580 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00044584 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00044588 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44558] = 13

EsoDoom.AotBlocks[0x44578] = function(S)
        -- 0x00044578 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004457c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00044580 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00044584 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00044588 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44578] = 5

EsoDoom.AotBlocks[0x4458c] = function(S)
        -- 0x0004458c LW
        S.R21 = S.mem[(S.R3 + (680))] or 0
        -- 0x00044590 LW
        S.R15 = S.mem[(S.R8 + (24))] or 0
        -- 0x00044594 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00044598 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x0004459c JAL
        S.R1 = 0x445a0
        S.pc = 0x1f548
        return
end
EsoDoom.AotBlockInsnCounts[0x4458c] = 5

EsoDoom.AotBlocks[0x445a0] = function(S)
        -- 0x000445a0 LW
        S.R14 = S.mem[(S.R8 + (20))] or 0
        -- 0x000445a4 JAL
        S.pc = 0x44530
        return
end
EsoDoom.AotBlockInsnCounts[0x445a0] = 2

EsoDoom.AotBlocks[0x445a8] = function(S)
        -- 0x000445a8 LW
        S.R30 = S.mem[(S.R3 + (692))] or 0
        -- 0x000445ac LUI
        S.R29 = 0x7c000
        -- 0x000445b0 ADDI
        S.R29 = BitAnd((S.R29 + (-1188)), 0xFFFFFFFF)
        -- 0x000445b4 LW
        S.R10 = S.mem[(S.R30 + (0))] or 0
        -- 0x000445b8 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000445bc ADD
        S.R15 = BitAnd((S.R29 + S.R10), 0xFFFFFFFF)
        -- 0x000445c0 LW
        S.R16 = S.mem[(S.R15 + (0))] or 0
        -- 0x000445c4 BGE
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44700 else S.pc = 0x445c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x445a8] = 8

EsoDoom.AotBlocks[0x445c8] = function(S)
        -- 0x000445c8 LUI
        S.R6 = 0x7c000
        -- 0x000445cc ADDI
        S.R6 = BitAnd((S.R6 + (-1204)), 0xFFFFFFFF)
        -- 0x000445d0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000445d4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000445d8 ADDI
        S.R31 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000445dc ADDI
        S.R5 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000445e0 JAL
        S.pc = 0x445f0
        return
end
EsoDoom.AotBlockInsnCounts[0x445c8] = 7

EsoDoom.AotBlocks[0x445e4] = function(S)
        -- 0x000445e4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000445e8 ADDI
        S.R11 = BitAnd((S.R11 + (56)), 0xFFFFFFFF)
        -- 0x000445ec BGE
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44704 else S.pc = 0x445f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x445e4] = 3

EsoDoom.AotBlocks[0x445f0] = function(S)
        -- 0x000445f0 ADD
        S.R15 = BitAnd((S.R6 + S.R10), 0xFFFFFFFF)
        -- 0x000445f4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000445f8 LW
        S.R13 = S.mem[(S.R3 + (680))] or 0
        -- 0x000445fc ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00044600 LW
        S.R14 = S.mem[(S.R15 + (40))] or 0
        -- 0x00044604 BNE
        if S.R14 ~= S.R13 then S.pc = 0x445e4 else S.pc = 0x44608 end
        return
end
EsoDoom.AotBlockInsnCounts[0x445f0] = 6

EsoDoom.AotBlocks[0x44608] = function(S)
        -- 0x00044608 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004460c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00044610 LW
        S.R17 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044614 BEQ
        if S.R17 == S.R31 then S.pc = 0x446dc else S.pc = 0x44618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44608] = 4

EsoDoom.AotBlocks[0x44610] = function(S)
        -- 0x00044610 LW
        S.R17 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044614 BEQ
        if S.R17 == S.R31 then S.pc = 0x446dc else S.pc = 0x44618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44610] = 2

EsoDoom.AotBlocks[0x44618] = function(S)
        -- 0x00044618 BEQ
        if S.R17 == S.R5 then S.pc = 0x44690 else S.pc = 0x4461c end
        return
end
EsoDoom.AotBlockInsnCounts[0x44618] = 1

EsoDoom.AotBlocks[0x4461c] = function(S)
        -- 0x0004461c BNE
        if S.R17 ~= S.R0 then S.pc = 0x44654 else S.pc = 0x44620 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4461c] = 1

EsoDoom.AotBlocks[0x44620] = function(S)
        -- 0x00044620 LW
        S.R14 = S.mem[(S.R15 + (48))] or 0
        -- 0x00044624 LW
        S.R10 = S.mem[(S.R15 + (8))] or 0
        -- 0x00044628 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004462c BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44634 else S.pc = 0x44630 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44620] = 4

EsoDoom.AotBlocks[0x44630] = function(S)
        -- 0x00044630 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044634 SW
        S.mem[(S.R15 + (48))] = S.R14
        -- 0x00044638 LW
        S.R10 = S.mem[(S.R30 + (0))] or 0
        -- 0x0004463c LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00044640 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00044644 ADD
        S.R16 = BitAnd((S.R29 + S.R10), 0xFFFFFFFF)
        -- 0x00044648 LW
        S.R16 = S.mem[(S.R16 + (0))] or 0
        -- 0x0004464c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00044650 SW
        S.mem[(S.R15 + (40))] = S.R14
        -- 0x00044654 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00044658 ADDI
        S.R11 = BitAnd((S.R11 + (56)), 0xFFFFFFFF)
        -- 0x0004465c BGE
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44684 else S.pc = 0x44660 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44630] = 12

EsoDoom.AotBlocks[0x44634] = function(S)
        -- 0x00044634 SW
        S.mem[(S.R15 + (48))] = S.R14
        -- 0x00044638 LW
        S.R10 = S.mem[(S.R30 + (0))] or 0
        -- 0x0004463c LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00044640 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00044644 ADD
        S.R16 = BitAnd((S.R29 + S.R10), 0xFFFFFFFF)
        -- 0x00044648 LW
        S.R16 = S.mem[(S.R16 + (0))] or 0
        -- 0x0004464c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00044650 SW
        S.mem[(S.R15 + (40))] = S.R14
        -- 0x00044654 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00044658 ADDI
        S.R11 = BitAnd((S.R11 + (56)), 0xFFFFFFFF)
        -- 0x0004465c BGE
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44684 else S.pc = 0x44660 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44634] = 11

EsoDoom.AotBlocks[0x44654] = function(S)
        -- 0x00044654 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00044658 ADDI
        S.R11 = BitAnd((S.R11 + (56)), 0xFFFFFFFF)
        -- 0x0004465c BGE
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44684 else S.pc = 0x44660 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44654] = 3

EsoDoom.AotBlocks[0x44660] = function(S)
        -- 0x00044660 ADD
        S.R15 = BitAnd((S.R6 + S.R10), 0xFFFFFFFF)
        -- 0x00044664 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044668 LW
        S.R13 = S.mem[(S.R3 + (680))] or 0
        -- 0x0004466c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00044670 LW
        S.R14 = S.mem[(S.R15 + (40))] or 0
        -- 0x00044674 BEQ
        if S.R14 == S.R13 then S.pc = 0x44610 else S.pc = 0x44678 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44660] = 6

EsoDoom.AotBlocks[0x44678] = function(S)
        -- 0x00044678 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004467c ADDI
        S.R11 = BitAnd((S.R11 + (56)), 0xFFFFFFFF)
        -- 0x00044680 BLT
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44660 else S.pc = 0x44684 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44678] = 3

EsoDoom.AotBlocks[0x44684] = function(S)
        -- 0x00044684 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00044688 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004468c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44684] = 3

EsoDoom.AotBlocks[0x44690] = function(S)
        -- 0x00044690 LW
        S.R14 = S.mem[(S.R3 + (696))] or 0
        -- 0x00044694 BEQ
        if S.R14 == S.R0 then S.pc = 0x44708 else S.pc = 0x44698 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44690] = 2

EsoDoom.AotBlocks[0x44698] = function(S)
        -- 0x00044698 LW
        S.R17 = S.mem[(S.R30 + (12))] or 0
        -- 0x0004469c LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x000446a0 BNE
        if S.R17 ~= S.R14 then S.pc = 0x44654 else S.pc = 0x446a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44698] = 3

EsoDoom.AotBlocks[0x446a4] = function(S)
        -- 0x000446a4 LW
        S.R10 = S.mem[(S.R15 + (48))] or 0
        -- 0x000446a8 LW
        S.R16 = S.mem[(S.R15 + (8))] or 0
        -- 0x000446ac ADDI
        S.R14 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000446b0 BNE
        if S.R14 ~= S.R16 then S.pc = 0x446b8 else S.pc = 0x446b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x446a4] = 4

EsoDoom.AotBlocks[0x446b4] = function(S)
        -- 0x000446b4 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000446b8 SW
        S.mem[(S.R15 + (48))] = S.R14
        -- 0x000446bc LW
        S.R10 = S.mem[(S.R30 + (0))] or 0
        -- 0x000446c0 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x000446c4 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000446c8 ADD
        S.R16 = BitAnd((S.R29 + S.R10), 0xFFFFFFFF)
        -- 0x000446cc ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000446d0 LW
        S.R16 = S.mem[(S.R16 + (0))] or 0
        -- 0x000446d4 SW
        S.mem[(S.R15 + (40))] = S.R14
        -- 0x000446d8 JAL
        S.pc = 0x44654
        return
end
EsoDoom.AotBlockInsnCounts[0x446b4] = 10

EsoDoom.AotBlocks[0x446b8] = function(S)
        -- 0x000446b8 SW
        S.mem[(S.R15 + (48))] = S.R14
        -- 0x000446bc LW
        S.R10 = S.mem[(S.R30 + (0))] or 0
        -- 0x000446c0 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x000446c4 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000446c8 ADD
        S.R16 = BitAnd((S.R29 + S.R10), 0xFFFFFFFF)
        -- 0x000446cc ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000446d0 LW
        S.R16 = S.mem[(S.R16 + (0))] or 0
        -- 0x000446d4 SW
        S.mem[(S.R15 + (40))] = S.R14
        -- 0x000446d8 JAL
        S.pc = 0x44654
        return
end
EsoDoom.AotBlockInsnCounts[0x446b8] = 9

EsoDoom.AotBlocks[0x446dc] = function(S)
        -- 0x000446dc LW
        S.R13 = S.mem[(S.R15 + (48))] or 0
        -- 0x000446e0 LW
        S.R17 = S.mem[(S.R15 + (8))] or 0
        -- 0x000446e4 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000446e8 SW
        S.mem[(S.R15 + (48))] = S.R13
        -- 0x000446ec BEQ
        if S.R13 == S.R17 then S.pc = 0x44720 else S.pc = 0x446f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x446dc] = 5

EsoDoom.AotBlocks[0x446f0] = function(S)
        -- 0x000446f0 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x000446f4 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000446f8 SW
        S.mem[(S.R15 + (40))] = S.R14
        -- 0x000446fc JAL
        S.pc = 0x44654
        return
end
EsoDoom.AotBlockInsnCounts[0x446f0] = 4

EsoDoom.AotBlocks[0x44700] = function(S)
        -- 0x00044700 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44700] = 1

EsoDoom.AotBlocks[0x44704] = function(S)
        -- 0x00044704 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44704] = 1

EsoDoom.AotBlocks[0x44708] = function(S)
        -- 0x00044708 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004470c BEQ
        if S.R12 == S.R14 then S.pc = 0x44654 else S.pc = 0x44710 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44708] = 2

EsoDoom.AotBlocks[0x44710] = function(S)
        -- 0x00044710 LW
        S.R17 = S.mem[(S.R30 + (12))] or 0
        -- 0x00044714 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x00044718 BNE
        if S.R17 ~= S.R14 then S.pc = 0x44654 else S.pc = 0x4471c end
        return
end
EsoDoom.AotBlockInsnCounts[0x44710] = 3

EsoDoom.AotBlocks[0x4471c] = function(S)
        -- 0x0004471c JAL
        S.pc = 0x446a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4471c] = 1

EsoDoom.AotBlocks[0x44720] = function(S)
        -- 0x00044720 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x00044724 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00044728 SW
        S.mem[(S.R15 + (48))] = S.R10
        -- 0x0004472c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00044730 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00044734 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00044738 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0004473c SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00044740 JAL
        S.R1 = 0x44744
        S.pc = 0x1f548
        return
end
EsoDoom.AotBlockInsnCounts[0x44720] = 9

EsoDoom.AotBlocks[0x44744] = function(S)
        -- 0x00044744 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00044748 LW
        S.R30 = S.mem[(S.R3 + (692))] or 0
        -- 0x0004474c LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x00044750 LUI
        S.R14 = 0x7c000
        -- 0x00044754 ADDI
        S.R29 = BitAnd((S.R14 + (-1188)), 0xFFFFFFFF)
        -- 0x00044758 REM
        do local a = S.R10; local b = S.R13; local r
          if b == 0 then r = a
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local rem = a % b
            if rem < 0 then rem = rem + 0x100000000 end
            r = rem
          end
          S.R13 = r end
        -- 0x0004475c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00044760 LW
        S.R10 = S.mem[(S.R30 + (0))] or 0
        -- 0x00044764 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00044768 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004476c SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00044770 ADD
        S.R16 = BitAnd((S.R29 + S.R10), 0xFFFFFFFF)
        -- 0x00044774 LW
        S.R16 = S.mem[(S.R16 + (0))] or 0
        -- 0x00044778 ADDI
        S.R31 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004477c ADDI
        S.R5 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00044780 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00044784 SW
        S.mem[(S.R15 + (40))] = S.R14
        -- 0x00044788 LUI
        S.R15 = 0x7c000
        -- 0x0004478c ADDI
        S.R6 = BitAnd((S.R15 + (-1204)), 0xFFFFFFFF)
        -- 0x00044790 JAL
        S.pc = 0x44654
        return
end
EsoDoom.AotBlockInsnCounts[0x44744] = 20

EsoDoom.AotBlocks[0x44794] = function(S)
        -- 0x00044794 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00044798 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0004479c LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000447a0 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x000447a4 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x000447a8 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x000447ac SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x000447b0 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x000447b4 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x000447b8 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x000447bc SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x000447c0 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000447c4 BEQ
        if S.R14 == S.R15 then S.pc = 0x44cf4 else S.pc = 0x447c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44794] = 13

EsoDoom.AotBlocks[0x447c8] = function(S)
        -- 0x000447c8 LUI
        S.R22 = 0x6a000
        -- 0x000447cc SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x000447d0 ADDI
        S.R22 = BitAnd((S.R22 + (280)), 0xFFFFFFFF)
        -- 0x000447d4 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000447d8 ADDI
        S.R8 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000447dc ADDI
        S.R23 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000447e0 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x000447e4 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000447e8 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000447ec LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000447f0 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000447f4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000447f8 JAL
        S.R1 = 0x447fc
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x447c8] = 13

EsoDoom.AotBlocks[0x447e0] = function(S)
        -- 0x000447e0 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x000447e4 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000447e8 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000447ec LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000447f0 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000447f4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000447f8 JAL
        S.R1 = 0x447fc
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x447e0] = 7

EsoDoom.AotBlocks[0x447fc] = function(S)
        -- 0x000447fc LW
        S.R18 = S.mem[(S.R3 + (580))] or 0
        -- 0x00044800 SLLI
        S.R15 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00044804 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044808 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0004480c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00044810 JAL
        S.R1 = 0x44814
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x447fc] = 6

EsoDoom.AotBlocks[0x44814] = function(S)
        -- 0x00044814 SW
        S.mem[(S.R18 + (0))] = S.R0
        -- 0x00044818 BNE
        if S.R9 ~= S.R23 then S.pc = 0x447e0 else S.pc = 0x4481c end
        return
end
EsoDoom.AotBlockInsnCounts[0x44814] = 2

EsoDoom.AotBlocks[0x4481c] = function(S)
        -- 0x0004481c LUI
        S.R10 = 0x6a000
        -- 0x00044820 ADDI
        S.R10 = BitAnd((S.R10 + (292)), 0xFFFFFFFF)
        -- 0x00044824 JAL
        S.R1 = 0x44828
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x4481c] = 3

EsoDoom.AotBlocks[0x44828] = function(S)
        -- 0x00044828 LUI
        S.R10 = 0x6a000
        -- 0x0004482c ADDI
        S.R10 = BitAnd((S.R10 + (300)), 0xFFFFFFFF)
        -- 0x00044830 LUI
        S.R9 = 0x4cc000
        -- 0x00044834 SW
        S.mem[(S.R9 + (-1596))] = S.R0
        -- 0x00044838 JAL
        S.R1 = 0x4483c
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44828] = 5

EsoDoom.AotBlocks[0x4483c] = function(S)
        -- 0x0004483c LUI
        S.R10 = 0x6a000
        -- 0x00044840 ADDI
        S.R9 = BitAnd((S.R9 + (-1596)), 0xFFFFFFFF)
        -- 0x00044844 ADDI
        S.R10 = BitAnd((S.R10 + (308)), 0xFFFFFFFF)
        -- 0x00044848 SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x0004484c JAL
        S.R1 = 0x44850
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x4483c] = 5

EsoDoom.AotBlocks[0x44850] = function(S)
        -- 0x00044850 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044854 SW
        S.mem[(S.R3 + (656))] = S.R0
        -- 0x00044858 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004485c ADDI
        S.R25 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00044860 BLT
        do local a = S.R25; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x449e4 else S.pc = 0x44864 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44850] = 5

EsoDoom.AotBlocks[0x44864] = function(S)
        -- 0x00044864 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00044868 LUI
        S.R24 = 0x7c000
        -- 0x0004486c ADDI
        S.R24 = BitAnd((S.R24 + (-1188)), 0xFFFFFFFF)
        -- 0x00044870 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00044874 ADD
        S.R14 = BitAnd((S.R24 + S.R12), 0xFFFFFFFF)
        -- 0x00044878 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x0004487c BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x449e0 else S.pc = 0x44880 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44864] = 7

EsoDoom.AotBlocks[0x44880] = function(S)
        -- 0x00044880 LUI
        S.R23 = 0x7c000
        -- 0x00044884 LUI
        S.R21 = 0x6a000
        -- 0x00044888 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0004488c SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00044890 ADDI
        S.R23 = BitAnd((S.R23 + (-1204)), 0xFFFFFFFF)
        -- 0x00044894 ADDI
        S.R21 = BitAnd((S.R21 + (316)), 0xFFFFFFFF)
        -- 0x00044898 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004489c ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000448a0 ADDI
        S.R26 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000448a4 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000448a8 JAL
        S.pc = 0x44990
        return
end
EsoDoom.AotBlockInsnCounts[0x44880] = 11

EsoDoom.AotBlocks[0x448ac] = function(S)
        -- 0x000448ac ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000448b0 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000448b4 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000448b8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000448bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000448c0 JAL
        S.R1 = 0x448c4
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x448ac] = 6

EsoDoom.AotBlocks[0x448c4] = function(S)
        -- 0x000448c4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000448c8 JAL
        S.R1 = 0x448cc
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x448c4] = 2

EsoDoom.AotBlocks[0x448cc] = function(S)
        -- 0x000448cc LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x000448d0 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x000448d4 SW
        S.mem[(S.R9 + (28))] = S.R0
        -- 0x000448d8 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000448dc BGE
        do local a = S.R22; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44978 else S.pc = 0x448e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x448cc] = 5

EsoDoom.AotBlocks[0x448e0] = function(S)
        -- 0x000448e0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000448e4 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000448e8 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000448ec ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000448f0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000448f4 JAL
        S.R1 = 0x448f8
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x448e0] = 6

EsoDoom.AotBlocks[0x448f8] = function(S)
        -- 0x000448f8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000448fc JAL
        S.R1 = 0x44900
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x448f8] = 2

EsoDoom.AotBlocks[0x44900] = function(S)
        -- 0x00044900 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044904 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00044908 SW
        S.mem[(S.R9 + (32))] = S.R0
        -- 0x0004490c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044910 BGE
        do local a = S.R25; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44978 else S.pc = 0x44914 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44900] = 5

EsoDoom.AotBlocks[0x44914] = function(S)
        -- 0x00044914 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00044918 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0004491c ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044920 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044924 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044928 JAL
        S.R1 = 0x4492c
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44914] = 6

EsoDoom.AotBlocks[0x4492c] = function(S)
        -- 0x0004492c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044930 JAL
        S.R1 = 0x44934
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x4492c] = 2

EsoDoom.AotBlocks[0x44934] = function(S)
        -- 0x00044934 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044938 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x0004493c SW
        S.mem[(S.R9 + (36))] = S.R0
        -- 0x00044940 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00044944 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044948 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44978 else S.pc = 0x4494c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44934] = 6

EsoDoom.AotBlocks[0x4494c] = function(S)
        -- 0x0004494c ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00044950 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00044954 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044958 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004495c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044960 JAL
        S.R1 = 0x44964
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4494c] = 6

EsoDoom.AotBlocks[0x44964] = function(S)
        -- 0x00044964 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044968 JAL
        S.R1 = 0x4496c
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44964] = 2

EsoDoom.AotBlocks[0x4496c] = function(S)
        -- 0x0004496c LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044970 SW
        S.mem[(S.R9 + (40))] = S.R0
        -- 0x00044974 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044978 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0004497c ADD
        S.R14 = BitAnd((S.R24 + S.R12), 0xFFFFFFFF)
        -- 0x00044980 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00044984 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x00044988 ADDI
        S.R18 = BitAnd((S.R18 + (56)), 0xFFFFFFFF)
        -- 0x0004498c BGE
        do local a = S.R27; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44d4c else S.pc = 0x44990 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4496c] = 9

EsoDoom.AotBlocks[0x44978] = function(S)
        -- 0x00044978 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0004497c ADD
        S.R14 = BitAnd((S.R24 + S.R12), 0xFFFFFFFF)
        -- 0x00044980 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00044984 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x00044988 ADDI
        S.R18 = BitAnd((S.R18 + (56)), 0xFFFFFFFF)
        -- 0x0004498c BGE
        do local a = S.R27; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44d4c else S.pc = 0x44990 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44978] = 6

EsoDoom.AotBlocks[0x44984] = function(S)
        -- 0x00044984 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x00044988 ADDI
        S.R18 = BitAnd((S.R18 + (56)), 0xFFFFFFFF)
        -- 0x0004498c BGE
        do local a = S.R27; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44d4c else S.pc = 0x44990 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44984] = 3

EsoDoom.AotBlocks[0x44990] = function(S)
        -- 0x00044990 ADD
        S.R14 = BitAnd((S.R23 + S.R12), 0xFFFFFFFF)
        -- 0x00044994 LW
        S.R9 = S.mem[(S.R14 + (0))] or 0
        -- 0x00044998 ADD
        S.R9 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x0004499c LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x000449a0 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44984 else S.pc = 0x449a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44990] = 5

EsoDoom.AotBlocks[0x449a4] = function(S)
        -- 0x000449a4 BNE
        if S.R27 ~= S.R26 then S.pc = 0x448ac else S.pc = 0x449a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x449a4] = 1

EsoDoom.AotBlocks[0x449a8] = function(S)
        -- 0x000449a8 BNE
        if S.R13 ~= S.R22 then S.pc = 0x44c30 else S.pc = 0x449ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x449a8] = 1

EsoDoom.AotBlocks[0x449ac] = function(S)
        -- 0x000449ac LUI
        S.R12 = 0x491000
        -- 0x000449b0 LW
        S.R13 = S.mem[(S.R12 + (-1376))] or 0
        -- 0x000449b4 SW
        S.mem[(S.R9 + (28))] = S.R13
        -- 0x000449b8 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000449bc BGE
        do local a = S.R22; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44978 else S.pc = 0x449c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x449ac] = 5

EsoDoom.AotBlocks[0x449b8] = function(S)
        -- 0x000449b8 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000449bc BGE
        do local a = S.R22; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44978 else S.pc = 0x449c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x449b8] = 2

EsoDoom.AotBlocks[0x449c0] = function(S)
        -- 0x000449c0 BNE
        if S.R13 ~= S.R22 then S.pc = 0x44c60 else S.pc = 0x449c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x449c0] = 1

EsoDoom.AotBlocks[0x449c4] = function(S)
        -- 0x000449c4 LUI
        S.R12 = 0x491000
        -- 0x000449c8 ADDI
        S.R12 = BitAnd((S.R12 + (-1628)), 0xFFFFFFFF)
        -- 0x000449cc LW
        S.R10 = S.mem[(S.R12 + (256))] or 0
        -- 0x000449d0 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000449d4 SW
        S.mem[(S.R9 + (32))] = S.R10
        -- 0x000449d8 BNE
        if S.R14 ~= S.R11 then S.pc = 0x44d8c else S.pc = 0x449dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x449c4] = 6

EsoDoom.AotBlocks[0x449dc] = function(S)
        -- 0x000449dc JAL
        S.pc = 0x44978
        return
end
EsoDoom.AotBlockInsnCounts[0x449dc] = 1

EsoDoom.AotBlocks[0x449e0] = function(S)
        -- 0x000449e0 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x000449e4 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x000449e8 LUI
        S.R10 = 0x6a000
        -- 0x000449ec ADDI
        S.R10 = BitAnd((S.R10 + (260)), 0xFFFFFFFF)
        -- 0x000449f0 JAL
        S.R1 = 0x449f4
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x449e0] = 5

EsoDoom.AotBlocks[0x449e4] = function(S)
        -- 0x000449e4 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x000449e8 LUI
        S.R10 = 0x6a000
        -- 0x000449ec ADDI
        S.R10 = BitAnd((S.R10 + (260)), 0xFFFFFFFF)
        -- 0x000449f0 JAL
        S.R1 = 0x449f4
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x449e4] = 4

EsoDoom.AotBlocks[0x449e8] = function(S)
        -- 0x000449e8 LUI
        S.R10 = 0x6a000
        -- 0x000449ec ADDI
        S.R10 = BitAnd((S.R10 + (260)), 0xFFFFFFFF)
        -- 0x000449f0 JAL
        S.R1 = 0x449f4
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x449e8] = 3

EsoDoom.AotBlocks[0x449f4] = function(S)
        -- 0x000449f4 LUI
        S.R18 = 0x4cc000
        -- 0x000449f8 LUI
        S.R19 = 0x6a000
        -- 0x000449fc SW
        S.mem[(S.R3 + (644))] = S.R0
        -- 0x00044a00 ADDI
        S.R18 = BitAnd((S.R18 + (-1636)), 0xFFFFFFFF)
        -- 0x00044a04 ADDI
        S.R19 = BitAnd((S.R19 + (332)), 0xFFFFFFFF)
        -- 0x00044a08 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044a0c ADDI
        S.R21 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00044a10 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044a14 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00044a18 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044a1c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044a20 JAL
        S.R1 = 0x44a24
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x449f4] = 12

EsoDoom.AotBlocks[0x44a10] = function(S)
        -- 0x00044a10 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044a14 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00044a18 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044a1c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044a20 JAL
        S.R1 = 0x44a24
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44a10] = 5

EsoDoom.AotBlocks[0x44a24] = function(S)
        -- 0x00044a24 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044a28 JAL
        S.R1 = 0x44a2c
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44a24] = 2

EsoDoom.AotBlocks[0x44a2c] = function(S)
        -- 0x00044a2c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00044a30 SW
        S.mem[(S.R18 + (0))] = S.R0
        -- 0x00044a34 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x00044a38 BNE
        if S.R9 ~= S.R21 then S.pc = 0x44a10 else S.pc = 0x44a3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x44a2c] = 4

EsoDoom.AotBlocks[0x44a3c] = function(S)
        -- 0x00044a3c LUI
        S.R10 = 0x6a000
        -- 0x00044a40 ADDI
        S.R10 = BitAnd((S.R10 + (340)), 0xFFFFFFFF)
        -- 0x00044a44 JAL
        S.R1 = 0x44a48
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44a3c] = 3

EsoDoom.AotBlocks[0x44a48] = function(S)
        -- 0x00044a48 LUI
        S.R10 = 0x6a000
        -- 0x00044a4c ADDI
        S.R10 = BitAnd((S.R10 + (348)), 0xFFFFFFFF)
        -- 0x00044a50 SW
        S.mem[(S.R3 + (652))] = S.R0
        -- 0x00044a54 JAL
        S.R1 = 0x44a58
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44a48] = 4

EsoDoom.AotBlocks[0x44a58] = function(S)
        -- 0x00044a58 LUI
        S.R10 = 0x6a000
        -- 0x00044a5c ADDI
        S.R10 = BitAnd((S.R10 + (352)), 0xFFFFFFFF)
        -- 0x00044a60 SW
        S.mem[(S.R3 + (640))] = S.R0
        -- 0x00044a64 JAL
        S.R1 = 0x44a68
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44a58] = 4

EsoDoom.AotBlocks[0x44a68] = function(S)
        -- 0x00044a68 LUI
        S.R10 = 0x6a000
        -- 0x00044a6c ADDI
        S.R10 = BitAnd((S.R10 + (360)), 0xFFFFFFFF)
        -- 0x00044a70 SW
        S.mem[(S.R3 + (636))] = S.R0
        -- 0x00044a74 JAL
        S.R1 = 0x44a78
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44a68] = 4

EsoDoom.AotBlocks[0x44a78] = function(S)
        -- 0x00044a78 LUI
        S.R10 = 0x6a000
        -- 0x00044a7c ADDI
        S.R10 = BitAnd((S.R10 + (368)), 0xFFFFFFFF)
        -- 0x00044a80 SW
        S.mem[(S.R3 + (628))] = S.R0
        -- 0x00044a84 JAL
        S.R1 = 0x44a88
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44a78] = 4

EsoDoom.AotBlocks[0x44a88] = function(S)
        -- 0x00044a88 LUI
        S.R10 = 0x6a000
        -- 0x00044a8c ADDI
        S.R10 = BitAnd((S.R10 + (376)), 0xFFFFFFFF)
        -- 0x00044a90 SW
        S.mem[(S.R3 + (624))] = S.R0
        -- 0x00044a94 LUI
        S.R9 = 0x6a000
        -- 0x00044a98 JAL
        S.R1 = 0x44a9c
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44a88] = 5

EsoDoom.AotBlocks[0x44a9c] = function(S)
        -- 0x00044a9c ADDI
        S.R10 = BitAnd((S.R9 + (384)), 0xFFFFFFFF)
        -- 0x00044aa0 SW
        S.mem[(S.R3 + (632))] = S.R0
        -- 0x00044aa4 JAL
        S.R1 = 0x44aa8
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x44a9c] = 3

EsoDoom.AotBlocks[0x44aa8] = function(S)
        -- 0x00044aa8 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44abc else S.pc = 0x44aac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44aa8] = 1

EsoDoom.AotBlocks[0x44aac] = function(S)
        -- 0x00044aac LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00044ab0 BEQ
        if S.R15 == S.R0 then S.pc = 0x44abc else S.pc = 0x44ab4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44aac] = 2

EsoDoom.AotBlocks[0x44ab4] = function(S)
        -- 0x00044ab4 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00044ab8 BEQ
        if S.R15 == S.R0 then S.pc = 0x44d78 else S.pc = 0x44abc end
        return
end
EsoDoom.AotBlockInsnCounts[0x44ab4] = 2

EsoDoom.AotBlocks[0x44abc] = function(S)
        -- 0x00044abc LUI
        S.R10 = 0x6a000
        -- 0x00044ac0 ADDI
        S.R10 = BitAnd((S.R10 + (392)), 0xFFFFFFFF)
        -- 0x00044ac4 JAL
        S.R1 = 0x44ac8
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44abc] = 3

EsoDoom.AotBlocks[0x44ac8] = function(S)
        -- 0x00044ac8 LUI
        S.R10 = 0x6a000
        -- 0x00044acc ADDI
        S.R10 = BitAnd((S.R10 + (400)), 0xFFFFFFFF)
        -- 0x00044ad0 SW
        S.mem[(S.R3 + (620))] = S.R0
        -- 0x00044ad4 JAL
        S.R1 = 0x44ad8
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44ac8] = 4

EsoDoom.AotBlocks[0x44ad8] = function(S)
        -- 0x00044ad8 LUI
        S.R10 = 0x6a000
        -- 0x00044adc ADDI
        S.R10 = BitAnd((S.R10 + (408)), 0xFFFFFFFF)
        -- 0x00044ae0 SW
        S.mem[(S.R3 + (616))] = S.R0
        -- 0x00044ae4 JAL
        S.R1 = 0x44ae8
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44ad8] = 4

EsoDoom.AotBlocks[0x44ae8] = function(S)
        -- 0x00044ae8 LUI
        S.R10 = 0x6a000
        -- 0x00044aec ADDI
        S.R10 = BitAnd((S.R10 + (416)), 0xFFFFFFFF)
        -- 0x00044af0 SW
        S.mem[(S.R3 + (648))] = S.R0
        -- 0x00044af4 JAL
        S.R1 = 0x44af8
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44ae8] = 4

EsoDoom.AotBlocks[0x44af8] = function(S)
        -- 0x00044af8 LUI
        S.R10 = 0x6a000
        -- 0x00044afc ADDI
        S.R10 = BitAnd((S.R10 + (424)), 0xFFFFFFFF)
        -- 0x00044b00 SW
        S.mem[(S.R3 + (612))] = S.R0
        -- 0x00044b04 JAL
        S.R1 = 0x44b08
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44af8] = 4

EsoDoom.AotBlocks[0x44b08] = function(S)
        -- 0x00044b08 LUI
        S.R10 = 0x6a000
        -- 0x00044b0c ADDI
        S.R10 = BitAnd((S.R10 + (432)), 0xFFFFFFFF)
        -- 0x00044b10 SW
        S.mem[(S.R3 + (604))] = S.R0
        -- 0x00044b14 JAL
        S.R1 = 0x44b18
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44b08] = 4

EsoDoom.AotBlocks[0x44b18] = function(S)
        -- 0x00044b18 LUI
        S.R10 = 0x6a000
        -- 0x00044b1c ADDI
        S.R10 = BitAnd((S.R10 + (440)), 0xFFFFFFFF)
        -- 0x00044b20 SW
        S.mem[(S.R3 + (608))] = S.R0
        -- 0x00044b24 JAL
        S.R1 = 0x44b28
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44b18] = 4

EsoDoom.AotBlocks[0x44b28] = function(S)
        -- 0x00044b28 LUI
        S.R10 = 0x6a000
        -- 0x00044b2c ADDI
        S.R10 = BitAnd((S.R10 + (448)), 0xFFFFFFFF)
        -- 0x00044b30 SW
        S.mem[(S.R3 + (600))] = S.R0
        -- 0x00044b34 JAL
        S.R1 = 0x44b38
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44b28] = 4

EsoDoom.AotBlocks[0x44b38] = function(S)
        -- 0x00044b38 LUI
        S.R10 = 0x6a000
        -- 0x00044b3c ADDI
        S.R10 = BitAnd((S.R10 + (456)), 0xFFFFFFFF)
        -- 0x00044b40 SW
        S.mem[(S.R3 + (596))] = S.R0
        -- 0x00044b44 JAL
        S.R1 = 0x44b48
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44b38] = 4

EsoDoom.AotBlocks[0x44b48] = function(S)
        -- 0x00044b48 LUI
        S.R19 = 0x4cc000
        -- 0x00044b4c LUI
        S.R18 = 0x4cc000
        -- 0x00044b50 LUI
        S.R22 = 0x6a000
        -- 0x00044b54 LUI
        S.R21 = 0x6a000
        -- 0x00044b58 SW
        S.mem[(S.R3 + (592))] = S.R0
        -- 0x00044b5c ADDI
        S.R19 = BitAnd((S.R19 + (-1652)), 0xFFFFFFFF)
        -- 0x00044b60 ADDI
        S.R18 = BitAnd((S.R18 + (-1668)), 0xFFFFFFFF)
        -- 0x00044b64 ADDI
        S.R22 = BitAnd((S.R22 + (464)), 0xFFFFFFFF)
        -- 0x00044b68 ADDI
        S.R21 = BitAnd((S.R21 + (472)), 0xFFFFFFFF)
        -- 0x00044b6c ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044b70 ADDI
        S.R23 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00044b74 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044b78 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00044b7c ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044b80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044b84 JAL
        S.R1 = 0x44b88
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44b48] = 16

EsoDoom.AotBlocks[0x44b74] = function(S)
        -- 0x00044b74 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044b78 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00044b7c ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044b80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044b84 JAL
        S.R1 = 0x44b88
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44b74] = 5

EsoDoom.AotBlocks[0x44b88] = function(S)
        -- 0x00044b88 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044b8c JAL
        S.R1 = 0x44b90
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44b88] = 2

EsoDoom.AotBlocks[0x44b90] = function(S)
        -- 0x00044b90 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00044b94 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044b98 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044b9c ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044ba0 SW
        S.mem[(S.R19 + (0))] = S.R0
        -- 0x00044ba4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044ba8 JAL
        S.R1 = 0x44bac
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44b90] = 7

EsoDoom.AotBlocks[0x44bac] = function(S)
        -- 0x00044bac ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044bb0 JAL
        S.R1 = 0x44bb4
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44bac] = 2

EsoDoom.AotBlocks[0x44bb4] = function(S)
        -- 0x00044bb4 SW
        S.mem[(S.R18 + (0))] = S.R0
        -- 0x00044bb8 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x00044bbc ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x00044bc0 BNE
        if S.R9 ~= S.R23 then S.pc = 0x44b74 else S.pc = 0x44bc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44bb4] = 4

EsoDoom.AotBlocks[0x44bc4] = function(S)
        -- 0x00044bc4 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00044bc8 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00044bcc BEQ
        if S.R15 == S.R14 then S.pc = 0x44d60 else S.pc = 0x44bd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44bc4] = 3

EsoDoom.AotBlocks[0x44bd0] = function(S)
        -- 0x00044bd0 LW
        S.R13 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044bd4 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00044bd8 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00044bdc BNE
        if S.R15 ~= S.R14 then S.pc = 0x44be4 else S.pc = 0x44be0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44bd0] = 4

EsoDoom.AotBlocks[0x44be0] = function(S)
        -- 0x00044be0 BEQ
        if S.R13 == S.R15 then S.pc = 0x44d60 else S.pc = 0x44be4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44be0] = 1

EsoDoom.AotBlocks[0x44be4] = function(S)
        -- 0x00044be4 LUI
        S.R12 = 0x6a000
        -- 0x00044be8 ADDI
        S.R12 = BitAnd((S.R12 + (480)), 0xFFFFFFFF)
        -- 0x00044bec ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044bf0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044bf4 JAL
        S.R1 = 0x44bf8
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44be4] = 5

EsoDoom.AotBlocks[0x44bf8] = function(S)
        -- 0x00044bf8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044bfc JAL
        S.R1 = 0x44c00
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44bf8] = 2

EsoDoom.AotBlocks[0x44c00] = function(S)
        -- 0x00044c00 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00044c04 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00044c08 SW
        S.mem[(S.R3 + (576))] = S.R0
        -- 0x00044c0c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00044c10 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00044c14 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00044c18 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00044c1c LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00044c20 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00044c24 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00044c28 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00044c2c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44c00] = 12

EsoDoom.AotBlocks[0x44c30] = function(S)
        -- 0x00044c30 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044c34 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00044c38 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044c3c ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044c40 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044c44 JAL
        S.R1 = 0x44c48
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44c30] = 6

EsoDoom.AotBlocks[0x44c48] = function(S)
        -- 0x00044c48 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044c4c JAL
        S.R1 = 0x44c50
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44c48] = 2

EsoDoom.AotBlocks[0x44c50] = function(S)
        -- 0x00044c50 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00044c54 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044c58 SW
        S.mem[(S.R9 + (28))] = S.R0
        -- 0x00044c5c JAL
        S.pc = 0x449b8
        return
end
EsoDoom.AotBlockInsnCounts[0x44c50] = 4

EsoDoom.AotBlocks[0x44c60] = function(S)
        -- 0x00044c60 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044c64 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00044c68 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044c6c ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044c70 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044c74 JAL
        S.R1 = 0x44c78
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44c60] = 6

EsoDoom.AotBlocks[0x44c78] = function(S)
        -- 0x00044c78 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044c7c JAL
        S.R1 = 0x44c80
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44c78] = 2

EsoDoom.AotBlocks[0x44c80] = function(S)
        -- 0x00044c80 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044c84 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00044c88 SW
        S.mem[(S.R9 + (32))] = S.R0
        -- 0x00044c8c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044c90 BGE
        do local a = S.R25; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44978 else S.pc = 0x44c94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44c80] = 5

EsoDoom.AotBlocks[0x44c94] = function(S)
        -- 0x00044c94 BEQ
        if S.R13 == S.R22 then S.pc = 0x44d84 else S.pc = 0x44c98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44c94] = 1

EsoDoom.AotBlocks[0x44c98] = function(S)
        -- 0x00044c98 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00044c9c ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00044ca0 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044ca4 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044ca8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044cac JAL
        S.R1 = 0x44cb0
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44c98] = 6

EsoDoom.AotBlocks[0x44cb0] = function(S)
        -- 0x00044cb0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044cb4 JAL
        S.R1 = 0x44cb8
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44cb0] = 2

EsoDoom.AotBlocks[0x44cb8] = function(S)
        -- 0x00044cb8 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00044cbc LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044cc0 SW
        S.mem[(S.R9 + (36))] = S.R0
        -- 0x00044cc4 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00044cc8 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044ccc BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44978 else S.pc = 0x44cd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44cb8] = 6

EsoDoom.AotBlocks[0x44cc4] = function(S)
        -- 0x00044cc4 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00044cc8 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044ccc BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44978 else S.pc = 0x44cd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44cc4] = 3

EsoDoom.AotBlocks[0x44cd0] = function(S)
        -- 0x00044cd0 LUI
        S.R12 = 0x6a000
        -- 0x00044cd4 ADDI
        S.R12 = BitAnd((S.R12 + (316)), 0xFFFFFFFF)
        -- 0x00044cd8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00044cdc ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00044ce0 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044ce4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044ce8 JAL
        S.R1 = 0x44cec
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44cd0] = 7

EsoDoom.AotBlocks[0x44cec] = function(S)
        -- 0x00044cec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044cf0 JAL
        S.R1 = 0x44cf4
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44cec] = 2

EsoDoom.AotBlocks[0x44cf4] = function(S)
        -- 0x00044cf4 LW
        S.R15 = S.mem[(S.R3 + (664))] or 0
        -- 0x00044cf8 ADDI
        S.R8 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00044cfc BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x449e8 else S.pc = 0x44d00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44cf4] = 3

EsoDoom.AotBlocks[0x44d00] = function(S)
        -- 0x00044d00 LUI
        S.R19 = 0x6a000
        -- 0x00044d04 ADDI
        S.R19 = BitAnd((S.R19 + (268)), 0xFFFFFFFF)
        -- 0x00044d08 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044d0c ADDI
        S.R8 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00044d10 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044d14 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00044d18 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044d1c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044d20 JAL
        S.R1 = 0x44d24
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44d00] = 9

EsoDoom.AotBlocks[0x44d10] = function(S)
        -- 0x00044d10 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044d14 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00044d18 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044d1c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044d20 JAL
        S.R1 = 0x44d24
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44d10] = 5

EsoDoom.AotBlocks[0x44d24] = function(S)
        -- 0x00044d24 LW
        S.R18 = S.mem[(S.R3 + (580))] or 0
        -- 0x00044d28 SLLI
        S.R15 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00044d2c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044d30 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00044d34 JAL
        S.R1 = 0x44d38
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44d24] = 5

EsoDoom.AotBlocks[0x44d38] = function(S)
        -- 0x00044d38 LW
        S.R15 = S.mem[(S.R3 + (664))] or 0
        -- 0x00044d3c SW
        S.mem[(S.R18 + (0))] = S.R0
        -- 0x00044d40 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00044d44 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44d10 else S.pc = 0x44d48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44d38] = 4

EsoDoom.AotBlocks[0x44d48] = function(S)
        -- 0x00044d48 JAL
        S.pc = 0x449e8
        return
end
EsoDoom.AotBlockInsnCounts[0x44d48] = 1

EsoDoom.AotBlocks[0x44d4c] = function(S)
        -- 0x00044d4c LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00044d50 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00044d54 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00044d58 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00044d5c JAL
        S.pc = 0x449e8
        return
end
EsoDoom.AotBlockInsnCounts[0x44d4c] = 5

EsoDoom.AotBlocks[0x44d60] = function(S)
        -- 0x00044d60 LUI
        S.R11 = 0x64000
        -- 0x00044d64 ADDI
        S.R11 = BitAnd((S.R11 + (52)), 0xFFFFFFFF)
        -- 0x00044d68 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044d6c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044d70 JAL
        S.R1 = 0x44d74
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x44d60] = 5

EsoDoom.AotBlocks[0x44d74] = function(S)
        -- 0x00044d74 JAL
        S.pc = 0x44bf8
        return
end
EsoDoom.AotBlockInsnCounts[0x44d74] = 1

EsoDoom.AotBlocks[0x44d78] = function(S)
        -- 0x00044d78 ADDI
        S.R10 = BitAnd((S.R9 + (384)), 0xFFFFFFFF)
        -- 0x00044d7c JAL
        S.R1 = 0x44d80
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x44d78] = 2

EsoDoom.AotBlocks[0x44d80] = function(S)
        -- 0x00044d80 JAL
        S.pc = 0x44ac8
        return
end
EsoDoom.AotBlockInsnCounts[0x44d80] = 1

EsoDoom.AotBlocks[0x44d84] = function(S)
        -- 0x00044d84 LUI
        S.R12 = 0x491000
        -- 0x00044d88 ADDI
        S.R12 = BitAnd((S.R12 + (-1628)), 0xFFFFFFFF)
        -- 0x00044d8c LW
        S.R13 = S.mem[(S.R12 + (260))] or 0
        -- 0x00044d90 SW
        S.mem[(S.R9 + (36))] = S.R13
        -- 0x00044d94 JAL
        S.pc = 0x44cc4
        return
end
EsoDoom.AotBlockInsnCounts[0x44d84] = 5

EsoDoom.AotBlocks[0x44d8c] = function(S)
        -- 0x00044d8c LW
        S.R13 = S.mem[(S.R12 + (260))] or 0
        -- 0x00044d90 SW
        S.mem[(S.R9 + (36))] = S.R13
        -- 0x00044d94 JAL
        S.pc = 0x44cc4
        return
end
EsoDoom.AotBlockInsnCounts[0x44d8c] = 3

EsoDoom.AotBlocks[0x44d98] = function(S)
        -- 0x00044d98 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00044d9c SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00044da0 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00044da4 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00044da8 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00044dac SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00044db0 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00044db4 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00044db8 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00044dbc SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00044dc0 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00044dc4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00044dc8 BEQ
        if S.R14 == S.R15 then S.pc = 0x45398 else S.pc = 0x44dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x44d98] = 13

EsoDoom.AotBlocks[0x44dcc] = function(S)
        -- 0x00044dcc LUI
        S.R22 = 0x6a000
        -- 0x00044dd0 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00044dd4 ADDI
        S.R22 = BitAnd((S.R22 + (280)), 0xFFFFFFFF)
        -- 0x00044dd8 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044ddc ADDI
        S.R8 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00044de0 ADDI
        S.R23 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044de4 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044de8 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044dec ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00044df0 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044df4 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044df8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044dfc JAL
        S.R1 = 0x44e00
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44dcc] = 13

EsoDoom.AotBlocks[0x44de4] = function(S)
        -- 0x00044de4 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044de8 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044dec ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00044df0 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044df4 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044df8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044dfc JAL
        S.R1 = 0x44e00
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44de4] = 7

EsoDoom.AotBlocks[0x44e00] = function(S)
        -- 0x00044e00 LW
        S.R18 = S.mem[(S.R3 + (580))] or 0
        -- 0x00044e04 SLLI
        S.R15 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00044e08 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044e0c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044e10 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00044e14 JAL
        S.R1 = 0x44e18
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x44e00] = 6

EsoDoom.AotBlocks[0x44e18] = function(S)
        -- 0x00044e18 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00044e1c SW
        S.mem[(S.R18 + (0))] = S.R10
        -- 0x00044e20 BNE
        if S.R9 ~= S.R23 then S.pc = 0x44de4 else S.pc = 0x44e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44e18] = 3

EsoDoom.AotBlocks[0x44e24] = function(S)
        -- 0x00044e24 LUI
        S.R10 = 0x6a000
        -- 0x00044e28 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044e2c ADDI
        S.R10 = BitAnd((S.R10 + (292)), 0xFFFFFFFF)
        -- 0x00044e30 JAL
        S.R1 = 0x44e34
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x44e24] = 4

EsoDoom.AotBlocks[0x44e34] = function(S)
        -- 0x00044e34 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00044e38 LUI
        S.R10 = 0x6a000
        -- 0x00044e3c LUI
        S.R9 = 0x4cc000
        -- 0x00044e40 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044e44 ADDI
        S.R10 = BitAnd((S.R10 + (300)), 0xFFFFFFFF)
        -- 0x00044e48 SW
        S.mem[(S.R9 + (-1596))] = S.R15
        -- 0x00044e4c JAL
        S.R1 = 0x44e50
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x44e34] = 7

EsoDoom.AotBlocks[0x44e50] = function(S)
        -- 0x00044e50 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00044e54 LUI
        S.R10 = 0x6a000
        -- 0x00044e58 ADDI
        S.R9 = BitAnd((S.R9 + (-1596)), 0xFFFFFFFF)
        -- 0x00044e5c ADDI
        S.R10 = BitAnd((S.R10 + (308)), 0xFFFFFFFF)
        -- 0x00044e60 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044e64 SW
        S.mem[(S.R9 + (4))] = S.R15
        -- 0x00044e68 JAL
        S.R1 = 0x44e6c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x44e50] = 7

EsoDoom.AotBlocks[0x44e6c] = function(S)
        -- 0x00044e6c LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044e70 SW
        S.mem[(S.R3 + (656))] = S.R10
        -- 0x00044e74 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044e78 ADDI
        S.R25 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00044e7c BLT
        do local a = S.R25; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45010 else S.pc = 0x44e80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44e6c] = 5

EsoDoom.AotBlocks[0x44e80] = function(S)
        -- 0x00044e80 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00044e84 LUI
        S.R24 = 0x7c000
        -- 0x00044e88 ADDI
        S.R24 = BitAnd((S.R24 + (-1188)), 0xFFFFFFFF)
        -- 0x00044e8c SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00044e90 ADD
        S.R14 = BitAnd((S.R24 + S.R12), 0xFFFFFFFF)
        -- 0x00044e94 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00044e98 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4500c else S.pc = 0x44e9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44e80] = 7

EsoDoom.AotBlocks[0x44e9c] = function(S)
        -- 0x00044e9c LUI
        S.R23 = 0x7c000
        -- 0x00044ea0 LUI
        S.R21 = 0x6a000
        -- 0x00044ea4 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00044ea8 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00044eac ADDI
        S.R23 = BitAnd((S.R23 + (-1204)), 0xFFFFFFFF)
        -- 0x00044eb0 ADDI
        S.R21 = BitAnd((S.R21 + (316)), 0xFFFFFFFF)
        -- 0x00044eb4 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044eb8 ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044ebc ADDI
        S.R26 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00044ec0 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044ec4 JAL
        S.pc = 0x44fbc
        return
end
EsoDoom.AotBlockInsnCounts[0x44e9c] = 11

EsoDoom.AotBlocks[0x44ec8] = function(S)
        -- 0x00044ec8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044ecc ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00044ed0 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044ed4 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044ed8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044edc JAL
        S.R1 = 0x44ee0
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44ec8] = 6

EsoDoom.AotBlocks[0x44ee0] = function(S)
        -- 0x00044ee0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044ee4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044ee8 JAL
        S.R1 = 0x44eec
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x44ee0] = 3

EsoDoom.AotBlocks[0x44eec] = function(S)
        -- 0x00044eec LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044ef0 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00044ef4 SW
        S.mem[(S.R9 + (28))] = S.R10
        -- 0x00044ef8 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044efc BGE
        do local a = S.R22; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44fa4 else S.pc = 0x44f00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44eec] = 5

EsoDoom.AotBlocks[0x44f00] = function(S)
        -- 0x00044f00 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044f04 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00044f08 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044f0c ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044f10 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044f14 JAL
        S.R1 = 0x44f18
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44f00] = 6

EsoDoom.AotBlocks[0x44f18] = function(S)
        -- 0x00044f18 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044f1c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044f20 JAL
        S.R1 = 0x44f24
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x44f18] = 3

EsoDoom.AotBlocks[0x44f24] = function(S)
        -- 0x00044f24 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044f28 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00044f2c SW
        S.mem[(S.R9 + (32))] = S.R10
        -- 0x00044f30 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044f34 BGE
        do local a = S.R25; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44fa4 else S.pc = 0x44f38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44f24] = 5

EsoDoom.AotBlocks[0x44f38] = function(S)
        -- 0x00044f38 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00044f3c ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00044f40 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044f44 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044f48 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044f4c JAL
        S.R1 = 0x44f50
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44f38] = 6

EsoDoom.AotBlocks[0x44f50] = function(S)
        -- 0x00044f50 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044f54 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044f58 JAL
        S.R1 = 0x44f5c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x44f50] = 3

EsoDoom.AotBlocks[0x44f5c] = function(S)
        -- 0x00044f5c LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044f60 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00044f64 SW
        S.mem[(S.R9 + (36))] = S.R10
        -- 0x00044f68 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00044f6c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044f70 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44fa4 else S.pc = 0x44f74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44f5c] = 6

EsoDoom.AotBlocks[0x44f74] = function(S)
        -- 0x00044f74 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00044f78 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00044f7c ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044f80 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044f84 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044f88 JAL
        S.R1 = 0x44f8c
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x44f74] = 6

EsoDoom.AotBlocks[0x44f8c] = function(S)
        -- 0x00044f8c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044f90 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044f94 JAL
        S.R1 = 0x44f98
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x44f8c] = 3

EsoDoom.AotBlocks[0x44f98] = function(S)
        -- 0x00044f98 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044f9c SW
        S.mem[(S.R9 + (40))] = S.R10
        -- 0x00044fa0 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044fa4 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00044fa8 ADD
        S.R14 = BitAnd((S.R24 + S.R12), 0xFFFFFFFF)
        -- 0x00044fac LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00044fb0 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x00044fb4 ADDI
        S.R18 = BitAnd((S.R18 + (56)), 0xFFFFFFFF)
        -- 0x00044fb8 BGE
        do local a = S.R27; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x453f4 else S.pc = 0x44fbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44f98] = 9

EsoDoom.AotBlocks[0x44fa4] = function(S)
        -- 0x00044fa4 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00044fa8 ADD
        S.R14 = BitAnd((S.R24 + S.R12), 0xFFFFFFFF)
        -- 0x00044fac LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00044fb0 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x00044fb4 ADDI
        S.R18 = BitAnd((S.R18 + (56)), 0xFFFFFFFF)
        -- 0x00044fb8 BGE
        do local a = S.R27; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x453f4 else S.pc = 0x44fbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44fa4] = 6

EsoDoom.AotBlocks[0x44fb0] = function(S)
        -- 0x00044fb0 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x00044fb4 ADDI
        S.R18 = BitAnd((S.R18 + (56)), 0xFFFFFFFF)
        -- 0x00044fb8 BGE
        do local a = S.R27; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x453f4 else S.pc = 0x44fbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44fb0] = 3

EsoDoom.AotBlocks[0x44fbc] = function(S)
        -- 0x00044fbc ADD
        S.R14 = BitAnd((S.R23 + S.R12), 0xFFFFFFFF)
        -- 0x00044fc0 LW
        S.R9 = S.mem[(S.R14 + (0))] or 0
        -- 0x00044fc4 ADD
        S.R9 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x00044fc8 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00044fcc BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44fb0 else S.pc = 0x44fd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44fbc] = 5

EsoDoom.AotBlocks[0x44fd0] = function(S)
        -- 0x00044fd0 BNE
        if S.R27 ~= S.R26 then S.pc = 0x44ec8 else S.pc = 0x44fd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44fd0] = 1

EsoDoom.AotBlocks[0x44fd4] = function(S)
        -- 0x00044fd4 BNE
        if S.R13 ~= S.R22 then S.pc = 0x452c4 else S.pc = 0x44fd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44fd4] = 1

EsoDoom.AotBlocks[0x44fd8] = function(S)
        -- 0x00044fd8 LUI
        S.R12 = 0x491000
        -- 0x00044fdc LW
        S.R13 = S.mem[(S.R12 + (-1376))] or 0
        -- 0x00044fe0 SW
        S.mem[(S.R9 + (28))] = S.R13
        -- 0x00044fe4 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044fe8 BGE
        do local a = S.R22; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44fa4 else S.pc = 0x44fec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44fd8] = 5

EsoDoom.AotBlocks[0x44fe4] = function(S)
        -- 0x00044fe4 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044fe8 BGE
        do local a = S.R22; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44fa4 else S.pc = 0x44fec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44fe4] = 2

EsoDoom.AotBlocks[0x44fec] = function(S)
        -- 0x00044fec BNE
        if S.R13 ~= S.R22 then S.pc = 0x452f8 else S.pc = 0x44ff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44fec] = 1

EsoDoom.AotBlocks[0x44ff0] = function(S)
        -- 0x00044ff0 LUI
        S.R12 = 0x491000
        -- 0x00044ff4 ADDI
        S.R12 = BitAnd((S.R12 + (-1628)), 0xFFFFFFFF)
        -- 0x00044ff8 LW
        S.R10 = S.mem[(S.R12 + (256))] or 0
        -- 0x00044ffc ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045000 SW
        S.mem[(S.R9 + (32))] = S.R10
        -- 0x00045004 BNE
        if S.R14 ~= S.R11 then S.pc = 0x4543c else S.pc = 0x45008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44ff0] = 6

EsoDoom.AotBlocks[0x45008] = function(S)
        -- 0x00045008 JAL
        S.pc = 0x44fa4
        return
end
EsoDoom.AotBlockInsnCounts[0x45008] = 1

EsoDoom.AotBlocks[0x4500c] = function(S)
        -- 0x0004500c LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00045010 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00045014 LUI
        S.R10 = 0x6a000
        -- 0x00045018 ADDI
        S.R10 = BitAnd((S.R10 + (260)), 0xFFFFFFFF)
        -- 0x0004501c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045020 JAL
        S.R1 = 0x45024
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x4500c] = 6

EsoDoom.AotBlocks[0x45010] = function(S)
        -- 0x00045010 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00045014 LUI
        S.R10 = 0x6a000
        -- 0x00045018 ADDI
        S.R10 = BitAnd((S.R10 + (260)), 0xFFFFFFFF)
        -- 0x0004501c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045020 JAL
        S.R1 = 0x45024
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x45010] = 5

EsoDoom.AotBlocks[0x45014] = function(S)
        -- 0x00045014 LUI
        S.R10 = 0x6a000
        -- 0x00045018 ADDI
        S.R10 = BitAnd((S.R10 + (260)), 0xFFFFFFFF)
        -- 0x0004501c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045020 JAL
        S.R1 = 0x45024
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x45014] = 4

EsoDoom.AotBlocks[0x45024] = function(S)
        -- 0x00045024 LUI
        S.R18 = 0x4cc000
        -- 0x00045028 LUI
        S.R19 = 0x6a000
        -- 0x0004502c SW
        S.mem[(S.R3 + (644))] = S.R10
        -- 0x00045030 ADDI
        S.R18 = BitAnd((S.R18 + (-1636)), 0xFFFFFFFF)
        -- 0x00045034 ADDI
        S.R19 = BitAnd((S.R19 + (332)), 0xFFFFFFFF)
        -- 0x00045038 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004503c ADDI
        S.R21 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00045040 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00045044 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00045048 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004504c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045050 JAL
        S.R1 = 0x45054
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x45024] = 12

EsoDoom.AotBlocks[0x45040] = function(S)
        -- 0x00045040 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00045044 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00045048 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004504c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045050 JAL
        S.R1 = 0x45054
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x45040] = 5

EsoDoom.AotBlocks[0x45054] = function(S)
        -- 0x00045054 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045058 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004505c JAL
        S.R1 = 0x45060
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x45054] = 3

EsoDoom.AotBlocks[0x45060] = function(S)
        -- 0x00045060 SW
        S.mem[(S.R18 + (0))] = S.R10
        -- 0x00045064 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00045068 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x0004506c BNE
        if S.R9 ~= S.R21 then S.pc = 0x45040 else S.pc = 0x45070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45060] = 4

EsoDoom.AotBlocks[0x45070] = function(S)
        -- 0x00045070 LUI
        S.R10 = 0x6a000
        -- 0x00045074 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045078 ADDI
        S.R10 = BitAnd((S.R10 + (340)), 0xFFFFFFFF)
        -- 0x0004507c JAL
        S.R1 = 0x45080
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x45070] = 4

EsoDoom.AotBlocks[0x45080] = function(S)
        -- 0x00045080 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00045084 LUI
        S.R10 = 0x6a000
        -- 0x00045088 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004508c ADDI
        S.R10 = BitAnd((S.R10 + (348)), 0xFFFFFFFF)
        -- 0x00045090 SW
        S.mem[(S.R3 + (652))] = S.R14
        -- 0x00045094 JAL
        S.R1 = 0x45098
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x45080] = 6

EsoDoom.AotBlocks[0x45098] = function(S)
        -- 0x00045098 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004509c LUI
        S.R10 = 0x6a000
        -- 0x000450a0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000450a4 ADDI
        S.R10 = BitAnd((S.R10 + (352)), 0xFFFFFFFF)
        -- 0x000450a8 SW
        S.mem[(S.R3 + (640))] = S.R14
        -- 0x000450ac JAL
        S.R1 = 0x450b0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x45098] = 6

EsoDoom.AotBlocks[0x450b0] = function(S)
        -- 0x000450b0 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000450b4 LUI
        S.R10 = 0x6a000
        -- 0x000450b8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000450bc ADDI
        S.R10 = BitAnd((S.R10 + (360)), 0xFFFFFFFF)
        -- 0x000450c0 SW
        S.mem[(S.R3 + (636))] = S.R14
        -- 0x000450c4 JAL
        S.R1 = 0x450c8
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x450b0] = 6

EsoDoom.AotBlocks[0x450c8] = function(S)
        -- 0x000450c8 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000450cc LUI
        S.R10 = 0x6a000
        -- 0x000450d0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000450d4 ADDI
        S.R10 = BitAnd((S.R10 + (368)), 0xFFFFFFFF)
        -- 0x000450d8 SW
        S.mem[(S.R3 + (628))] = S.R14
        -- 0x000450dc JAL
        S.R1 = 0x450e0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x450c8] = 6

EsoDoom.AotBlocks[0x450e0] = function(S)
        -- 0x000450e0 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000450e4 LUI
        S.R10 = 0x6a000
        -- 0x000450e8 ADDI
        S.R10 = BitAnd((S.R10 + (376)), 0xFFFFFFFF)
        -- 0x000450ec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000450f0 SW
        S.mem[(S.R3 + (624))] = S.R14
        -- 0x000450f4 JAL
        S.R1 = 0x450f8
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x450e0] = 6

EsoDoom.AotBlocks[0x450f8] = function(S)
        -- 0x000450f8 LUI
        S.R9 = 0x6a000
        -- 0x000450fc SW
        S.mem[(S.R3 + (632))] = S.R10
        -- 0x00045100 ADDI
        S.R10 = BitAnd((S.R9 + (384)), 0xFFFFFFFF)
        -- 0x00045104 JAL
        S.R1 = 0x45108
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x450f8] = 4

EsoDoom.AotBlocks[0x45108] = function(S)
        -- 0x00045108 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4511c else S.pc = 0x4510c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45108] = 1

EsoDoom.AotBlocks[0x4510c] = function(S)
        -- 0x0004510c LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00045110 BEQ
        if S.R15 == S.R0 then S.pc = 0x4511c else S.pc = 0x45114 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4510c] = 2

EsoDoom.AotBlocks[0x45114] = function(S)
        -- 0x00045114 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00045118 BEQ
        if S.R15 == S.R0 then S.pc = 0x45420 else S.pc = 0x4511c end
        return
end
EsoDoom.AotBlockInsnCounts[0x45114] = 2

EsoDoom.AotBlocks[0x4511c] = function(S)
        -- 0x0004511c LUI
        S.R10 = 0x6a000
        -- 0x00045120 ADDI
        S.R10 = BitAnd((S.R10 + (392)), 0xFFFFFFFF)
        -- 0x00045124 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045128 JAL
        S.R1 = 0x4512c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x4511c] = 4

EsoDoom.AotBlocks[0x4512c] = function(S)
        -- 0x0004512c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00045130 LUI
        S.R10 = 0x6a000
        -- 0x00045134 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045138 ADDI
        S.R10 = BitAnd((S.R10 + (400)), 0xFFFFFFFF)
        -- 0x0004513c SW
        S.mem[(S.R3 + (620))] = S.R15
        -- 0x00045140 JAL
        S.R1 = 0x45144
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x4512c] = 6

EsoDoom.AotBlocks[0x45130] = function(S)
        -- 0x00045130 LUI
        S.R10 = 0x6a000
        -- 0x00045134 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045138 ADDI
        S.R10 = BitAnd((S.R10 + (400)), 0xFFFFFFFF)
        -- 0x0004513c SW
        S.mem[(S.R3 + (620))] = S.R15
        -- 0x00045140 JAL
        S.R1 = 0x45144
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x45130] = 5

EsoDoom.AotBlocks[0x45144] = function(S)
        -- 0x00045144 LUI
        S.R15 = 0x6a000
        -- 0x00045148 SW
        S.mem[(S.R3 + (616))] = S.R10
        -- 0x0004514c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045150 ADDI
        S.R10 = BitAnd((S.R15 + (408)), 0xFFFFFFFF)
        -- 0x00045154 JAL
        S.R1 = 0x45158
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x45144] = 5

EsoDoom.AotBlocks[0x45158] = function(S)
        -- 0x00045158 LUI
        S.R15 = 0x6a000
        -- 0x0004515c SW
        S.mem[(S.R3 + (648))] = S.R10
        -- 0x00045160 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045164 ADDI
        S.R10 = BitAnd((S.R15 + (416)), 0xFFFFFFFF)
        -- 0x00045168 JAL
        S.R1 = 0x4516c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x45158] = 5

EsoDoom.AotBlocks[0x4516c] = function(S)
        -- 0x0004516c LUI
        S.R15 = 0x6a000
        -- 0x00045170 SW
        S.mem[(S.R3 + (612))] = S.R10
        -- 0x00045174 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045178 ADDI
        S.R10 = BitAnd((S.R15 + (424)), 0xFFFFFFFF)
        -- 0x0004517c JAL
        S.R1 = 0x45180
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x4516c] = 5

EsoDoom.AotBlocks[0x45180] = function(S)
        -- 0x00045180 LUI
        S.R15 = 0x6a000
        -- 0x00045184 SW
        S.mem[(S.R3 + (604))] = S.R10
        -- 0x00045188 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004518c ADDI
        S.R10 = BitAnd((S.R15 + (432)), 0xFFFFFFFF)
        -- 0x00045190 JAL
        S.R1 = 0x45194
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x45180] = 5

EsoDoom.AotBlocks[0x45194] = function(S)
        -- 0x00045194 LUI
        S.R15 = 0x6a000
        -- 0x00045198 SW
        S.mem[(S.R3 + (608))] = S.R10
        -- 0x0004519c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000451a0 ADDI
        S.R10 = BitAnd((S.R15 + (440)), 0xFFFFFFFF)
        -- 0x000451a4 JAL
        S.R1 = 0x451a8
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x45194] = 5

EsoDoom.AotBlocks[0x451a8] = function(S)
        -- 0x000451a8 LUI
        S.R15 = 0x6a000
        -- 0x000451ac SW
        S.mem[(S.R3 + (600))] = S.R10
        -- 0x000451b0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000451b4 ADDI
        S.R10 = BitAnd((S.R15 + (448)), 0xFFFFFFFF)
        -- 0x000451b8 JAL
        S.R1 = 0x451bc
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x451a8] = 5

EsoDoom.AotBlocks[0x451bc] = function(S)
        -- 0x000451bc LUI
        S.R15 = 0x6a000
        -- 0x000451c0 SW
        S.mem[(S.R3 + (596))] = S.R10
        -- 0x000451c4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000451c8 ADDI
        S.R10 = BitAnd((S.R15 + (456)), 0xFFFFFFFF)
        -- 0x000451cc JAL
        S.R1 = 0x451d0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x451bc] = 5

EsoDoom.AotBlocks[0x451d0] = function(S)
        -- 0x000451d0 LUI
        S.R22 = 0x4cc000
        -- 0x000451d4 LUI
        S.R18 = 0x4cc000
        -- 0x000451d8 LUI
        S.R21 = 0x6a000
        -- 0x000451dc LUI
        S.R19 = 0x6a000
        -- 0x000451e0 SW
        S.mem[(S.R3 + (592))] = S.R10
        -- 0x000451e4 ADDI
        S.R22 = BitAnd((S.R22 + (-1652)), 0xFFFFFFFF)
        -- 0x000451e8 ADDI
        S.R18 = BitAnd((S.R18 + (-1668)), 0xFFFFFFFF)
        -- 0x000451ec ADDI
        S.R21 = BitAnd((S.R21 + (464)), 0xFFFFFFFF)
        -- 0x000451f0 ADDI
        S.R19 = BitAnd((S.R19 + (472)), 0xFFFFFFFF)
        -- 0x000451f4 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000451f8 ADDI
        S.R23 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000451fc ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00045200 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00045204 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00045208 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004520c JAL
        S.R1 = 0x45210
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x451d0] = 16

EsoDoom.AotBlocks[0x451fc] = function(S)
        -- 0x000451fc ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00045200 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00045204 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00045208 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004520c JAL
        S.R1 = 0x45210
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x451fc] = 5

EsoDoom.AotBlocks[0x45210] = function(S)
        -- 0x00045210 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045214 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045218 JAL
        S.R1 = 0x4521c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x45210] = 3

EsoDoom.AotBlocks[0x4521c] = function(S)
        -- 0x0004521c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00045220 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x00045224 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00045228 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004522c ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00045230 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045234 JAL
        S.R1 = 0x45238
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4521c] = 7

EsoDoom.AotBlocks[0x45238] = function(S)
        -- 0x00045238 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004523c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045240 JAL
        S.R1 = 0x45244
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x45238] = 3

EsoDoom.AotBlocks[0x45244] = function(S)
        -- 0x00045244 SW
        S.mem[(S.R18 + (0))] = S.R10
        -- 0x00045248 ADDI
        S.R22 = BitAnd((S.R22 + (4)), 0xFFFFFFFF)
        -- 0x0004524c ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x00045250 BNE
        if S.R9 ~= S.R23 then S.pc = 0x451fc else S.pc = 0x45254 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45244] = 4

EsoDoom.AotBlocks[0x45254] = function(S)
        -- 0x00045254 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045258 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004525c BEQ
        if S.R15 == S.R14 then S.pc = 0x45408 else S.pc = 0x45260 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45254] = 3

EsoDoom.AotBlocks[0x45260] = function(S)
        -- 0x00045260 LW
        S.R13 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045264 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00045268 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0004526c BNE
        if S.R15 ~= S.R14 then S.pc = 0x45274 else S.pc = 0x45270 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45260] = 4

EsoDoom.AotBlocks[0x45270] = function(S)
        -- 0x00045270 BEQ
        if S.R13 == S.R15 then S.pc = 0x45408 else S.pc = 0x45274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45270] = 1

EsoDoom.AotBlocks[0x45274] = function(S)
        -- 0x00045274 LUI
        S.R12 = 0x6a000
        -- 0x00045278 ADDI
        S.R12 = BitAnd((S.R12 + (480)), 0xFFFFFFFF)
        -- 0x0004527c ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00045280 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045284 JAL
        S.R1 = 0x45288
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x45274] = 5

EsoDoom.AotBlocks[0x45288] = function(S)
        -- 0x00045288 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004528c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045290 JAL
        S.R1 = 0x45294
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x45288] = 3

EsoDoom.AotBlocks[0x45294] = function(S)
        -- 0x00045294 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00045298 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004529c SW
        S.mem[(S.R3 + (576))] = S.R10
        -- 0x000452a0 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x000452a4 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x000452a8 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x000452ac LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x000452b0 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x000452b4 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x000452b8 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x000452bc ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000452c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45294] = 12

EsoDoom.AotBlocks[0x452c4] = function(S)
        -- 0x000452c4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000452c8 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000452cc ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000452d0 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000452d4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000452d8 JAL
        S.R1 = 0x452dc
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x452c4] = 6

EsoDoom.AotBlocks[0x452dc] = function(S)
        -- 0x000452dc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000452e0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000452e4 JAL
        S.R1 = 0x452e8
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x452dc] = 3

EsoDoom.AotBlocks[0x452e8] = function(S)
        -- 0x000452e8 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x000452ec LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x000452f0 SW
        S.mem[(S.R9 + (28))] = S.R10
        -- 0x000452f4 JAL
        S.pc = 0x44fe4
        return
end
EsoDoom.AotBlockInsnCounts[0x452e8] = 4

EsoDoom.AotBlocks[0x452f8] = function(S)
        -- 0x000452f8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000452fc ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00045300 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00045304 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00045308 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004530c JAL
        S.R1 = 0x45310
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x452f8] = 6

EsoDoom.AotBlocks[0x45310] = function(S)
        -- 0x00045310 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045314 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045318 JAL
        S.R1 = 0x4531c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x45310] = 3

EsoDoom.AotBlocks[0x4531c] = function(S)
        -- 0x0004531c LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045320 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00045324 SW
        S.mem[(S.R9 + (32))] = S.R10
        -- 0x00045328 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004532c BGE
        do local a = S.R25; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44fa4 else S.pc = 0x45330 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4531c] = 5

EsoDoom.AotBlocks[0x45330] = function(S)
        -- 0x00045330 BEQ
        if S.R13 == S.R22 then S.pc = 0x45434 else S.pc = 0x45334 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45330] = 1

EsoDoom.AotBlocks[0x45334] = function(S)
        -- 0x00045334 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045338 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004533c ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00045340 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00045344 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045348 JAL
        S.R1 = 0x4534c
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x45334] = 6

EsoDoom.AotBlocks[0x4534c] = function(S)
        -- 0x0004534c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045350 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045354 JAL
        S.R1 = 0x45358
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x4534c] = 3

EsoDoom.AotBlocks[0x45358] = function(S)
        -- 0x00045358 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x0004535c LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045360 SW
        S.mem[(S.R9 + (36))] = S.R10
        -- 0x00045364 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00045368 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004536c BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44fa4 else S.pc = 0x45370 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45358] = 6

EsoDoom.AotBlocks[0x45364] = function(S)
        -- 0x00045364 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00045368 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004536c BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44fa4 else S.pc = 0x45370 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45364] = 3

EsoDoom.AotBlocks[0x45370] = function(S)
        -- 0x00045370 LUI
        S.R12 = 0x6a000
        -- 0x00045374 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00045378 ADDI
        S.R12 = BitAnd((S.R12 + (316)), 0xFFFFFFFF)
        -- 0x0004537c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00045380 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00045384 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045388 JAL
        S.R1 = 0x4538c
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x45370] = 7

EsoDoom.AotBlocks[0x4538c] = function(S)
        -- 0x0004538c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045390 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045394 JAL
        S.R1 = 0x45398
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x4538c] = 3

EsoDoom.AotBlocks[0x45398] = function(S)
        -- 0x00045398 LW
        S.R15 = S.mem[(S.R3 + (664))] or 0
        -- 0x0004539c ADDI
        S.R8 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000453a0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45014 else S.pc = 0x453a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45398] = 3

EsoDoom.AotBlocks[0x453a4] = function(S)
        -- 0x000453a4 LUI
        S.R19 = 0x6a000
        -- 0x000453a8 ADDI
        S.R19 = BitAnd((S.R19 + (268)), 0xFFFFFFFF)
        -- 0x000453ac ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000453b0 ADDI
        S.R8 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000453b4 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000453b8 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000453bc ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000453c0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000453c4 JAL
        S.R1 = 0x453c8
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x453a4] = 9

EsoDoom.AotBlocks[0x453b4] = function(S)
        -- 0x000453b4 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000453b8 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000453bc ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000453c0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000453c4 JAL
        S.R1 = 0x453c8
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x453b4] = 5

EsoDoom.AotBlocks[0x453c8] = function(S)
        -- 0x000453c8 LW
        S.R18 = S.mem[(S.R3 + (580))] or 0
        -- 0x000453cc SLLI
        S.R15 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x000453d0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000453d4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000453d8 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x000453dc JAL
        S.R1 = 0x453e0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x453c8] = 6

EsoDoom.AotBlocks[0x453e0] = function(S)
        -- 0x000453e0 LW
        S.R15 = S.mem[(S.R3 + (664))] or 0
        -- 0x000453e4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000453e8 SW
        S.mem[(S.R18 + (0))] = S.R10
        -- 0x000453ec BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x453b4 else S.pc = 0x453f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x453e0] = 4

EsoDoom.AotBlocks[0x453f0] = function(S)
        -- 0x000453f0 JAL
        S.pc = 0x45014
        return
end
EsoDoom.AotBlockInsnCounts[0x453f0] = 1

EsoDoom.AotBlocks[0x453f4] = function(S)
        -- 0x000453f4 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x000453f8 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x000453fc LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00045400 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00045404 JAL
        S.pc = 0x45014
        return
end
EsoDoom.AotBlockInsnCounts[0x453f4] = 5

EsoDoom.AotBlocks[0x45408] = function(S)
        -- 0x00045408 LUI
        S.R11 = 0x64000
        -- 0x0004540c ADDI
        S.R11 = BitAnd((S.R11 + (52)), 0xFFFFFFFF)
        -- 0x00045410 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00045414 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045418 JAL
        S.R1 = 0x4541c
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x45408] = 5

EsoDoom.AotBlocks[0x4541c] = function(S)
        -- 0x0004541c JAL
        S.pc = 0x45288
        return
end
EsoDoom.AotBlockInsnCounts[0x4541c] = 1

EsoDoom.AotBlocks[0x45420] = function(S)
        -- 0x00045420 ADDI
        S.R10 = BitAnd((S.R9 + (384)), 0xFFFFFFFF)
        -- 0x00045424 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045428 JAL
        S.R1 = 0x4542c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x45420] = 3

EsoDoom.AotBlocks[0x4542c] = function(S)
        -- 0x0004542c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00045430 JAL
        S.pc = 0x45130
        return
end
EsoDoom.AotBlockInsnCounts[0x4542c] = 2

EsoDoom.AotBlocks[0x45434] = function(S)
        -- 0x00045434 LUI
        S.R12 = 0x491000
        -- 0x00045438 ADDI
        S.R12 = BitAnd((S.R12 + (-1628)), 0xFFFFFFFF)
        -- 0x0004543c LW
        S.R13 = S.mem[(S.R12 + (260))] or 0
        -- 0x00045440 SW
        S.mem[(S.R9 + (36))] = S.R13
        -- 0x00045444 JAL
        S.pc = 0x45364
        return
end
EsoDoom.AotBlockInsnCounts[0x45434] = 5

EsoDoom.AotBlocks[0x4543c] = function(S)
        -- 0x0004543c LW
        S.R13 = S.mem[(S.R12 + (260))] or 0
        -- 0x00045440 SW
        S.mem[(S.R9 + (36))] = S.R13
        -- 0x00045444 JAL
        S.pc = 0x45364
        return
end
EsoDoom.AotBlockInsnCounts[0x4543c] = 3

EsoDoom.AotBlocks[0x45448] = function(S)
        -- 0x00045448 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x0004544c LW
        S.R11 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045450 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00045454 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00045458 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004545c LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x00045460 BNE
        if S.R11 ~= S.R14 then S.pc = 0x4546c else S.pc = 0x45464 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45448] = 7

EsoDoom.AotBlocks[0x45464] = function(S)
        -- 0x00045464 LW
        S.R14 = S.mem[(S.R3 + (664))] or 0
        -- 0x00045468 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45538 else S.pc = 0x4546c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45464] = 2

EsoDoom.AotBlocks[0x4546c] = function(S)
        -- 0x0004546c LW
        S.R13 = S.mem[(S.R3 + (580))] or 0
        -- 0x00045470 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00045474 ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00045478 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0004547c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045480 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045484 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045488 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004548c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045490 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00045494 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00045498 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004549c SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000454a0 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x000454a4 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x000454a8 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x000454ac JAL
        S.R1 = 0x454b0
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x4546c] = 17

EsoDoom.AotBlocks[0x454b0] = function(S)
        -- 0x000454b0 LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x000454b4 LW
        S.R15 = S.mem[(S.R3 + (580))] or 0
        -- 0x000454b8 LW
        S.R14 = S.mem[(S.R14 + (8))] or 0
        -- 0x000454bc LW
        S.R12 = S.mem[(S.R3 + (640))] or 0
        -- 0x000454c0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000454c4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000454c8 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000454cc LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000454d0 LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000454d4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000454d8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000454dc SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000454e0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000454e4 SLLI
        S.R11 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000454e8 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000454ec BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45530 else S.pc = 0x454f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x454b0] = 16

EsoDoom.AotBlocks[0x454f0] = function(S)
        -- 0x000454f0 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000454f4 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000454f8 ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x000454fc SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045500 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00045504 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00045508 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004550c SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00045510 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00045514 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00045518 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004551c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00045520 ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x00045524 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00045528 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004552c JAL
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x454f0] = 16

EsoDoom.AotBlocks[0x45530] = function(S)
        -- 0x00045530 ADDI
        S.R11 = BitAnd((S.R11 + (3)), 0xFFFFFFFF)
        -- 0x00045534 JAL
        S.pc = 0x454f0
        return
end
EsoDoom.AotBlockInsnCounts[0x45530] = 2

EsoDoom.AotBlocks[0x45538] = function(S)
        -- 0x00045538 BNE
        if S.R14 ~= S.R15 then S.pc = 0x45548 else S.pc = 0x4553c end
        return
end
EsoDoom.AotBlockInsnCounts[0x45538] = 1

EsoDoom.AotBlocks[0x4553c] = function(S)
        -- 0x0004553c LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00045540 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00045544 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4553c] = 3

EsoDoom.AotBlocks[0x45548] = function(S)
        -- 0x00045548 LUI
        S.R15 = 0x7c000
        -- 0x0004554c ADDI
        S.R15 = BitAnd((S.R15 + (-884)), 0xFFFFFFFF)
        -- 0x00045550 LW
        S.R31 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045554 LW
        S.R30 = S.mem[(S.R15 + (4))] or 0
        -- 0x00045558 LW
        S.R29 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004555c LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x00045560 LW
        S.R6 = S.mem[(S.R15 + (16))] or 0
        -- 0x00045564 LW
        S.R17 = S.mem[(S.R15 + (20))] or 0
        -- 0x00045568 LW
        S.R16 = S.mem[(S.R15 + (24))] or 0
        -- 0x0004556c LW
        S.R13 = S.mem[(S.R15 + (28))] or 0
        -- 0x00045570 LW
        S.R14 = S.mem[(S.R15 + (32))] or 0
        -- 0x00045574 LW
        S.R15 = S.mem[(S.R15 + (36))] or 0
        -- 0x00045578 ADDI
        S.R12 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x0004557c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00045580 SW
        S.mem[(S.R2 + (8))] = S.R31
        -- 0x00045584 SW
        S.mem[(S.R2 + (12))] = S.R30
        -- 0x00045588 SW
        S.mem[(S.R2 + (16))] = S.R29
        -- 0x0004558c SW
        S.mem[(S.R2 + (20))] = S.R28
        -- 0x00045590 SW
        S.mem[(S.R2 + (24))] = S.R6
        -- 0x00045594 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00045598 SW
        S.mem[(S.R2 + (32))] = S.R16
        -- 0x0004559c SW
        S.mem[(S.R2 + (36))] = S.R13
        -- 0x000455a0 SW
        S.mem[(S.R2 + (40))] = S.R14
        -- 0x000455a4 SW
        S.mem[(S.R2 + (44))] = S.R15
        -- 0x000455a8 JAL
        S.R1 = 0x455ac
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x45548] = 25

EsoDoom.AotBlocks[0x455ac] = function(S)
        -- 0x000455ac LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000455b0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000455b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x455ac] = 3

EsoDoom.AotBlocks[0x455b8] = function(S)
        -- 0x000455b8 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x000455bc LW
        S.R12 = S.mem[(S.R11 + (0))] or 0
        -- 0x000455c0 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000455c4 LBU
        do local a = S.R12 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000455c8 LBU
        do local a = S.R12 + (4); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000455cc SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x000455d0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000455d4 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000455d8 LUI
        S.R13 = 0x7c000
        -- 0x000455dc SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x000455e0 ADDI
        S.R13 = BitAnd((S.R13 + (-1172)), 0xFFFFFFFF)
        -- 0x000455e4 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000455e8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000455ec OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x000455f0 LW
        S.R16 = S.mem[(S.R14 + (0))] or 0
        -- 0x000455f4 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000455f8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000455fc SUB
        S.R15 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00045600 LW
        S.R17 = S.mem[(S.R14 + (4))] or 0
        -- 0x00045604 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4562c else S.pc = 0x45608 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x455b8] = 20

EsoDoom.AotBlocks[0x45608] = function(S)
        -- 0x00045608 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004560c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045610 ADDI
        S.R13 = BitAnd((S.R0 + (319)), 0xFFFFFFFF)
        -- 0x00045614 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00045618 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R6), 0xFFFFFFFF)
        -- 0x0004561c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00045620 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00045624 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00045628 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x456cc else S.pc = 0x4562c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45608] = 9

EsoDoom.AotBlocks[0x4561c] = function(S)
        -- 0x0004561c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00045620 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00045624 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00045628 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x456cc else S.pc = 0x4562c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4561c] = 4

EsoDoom.AotBlocks[0x4562c] = function(S)
        -- 0x0004562c LW
        S.R14 = S.mem[(S.R11 + (4))] or 0
        -- 0x00045630 BEQ
        if S.R14 == S.R0 then S.pc = 0x456bc else S.pc = 0x45634 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4562c] = 2

EsoDoom.AotBlocks[0x45634] = function(S)
        -- 0x00045634 LBU
        do local a = S.R14 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045638 LBU
        do local a = S.R14 + (4); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004563c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045640 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00045644 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00045648 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004564c SUB
        S.R15 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00045650 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x456bc else S.pc = 0x45654 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45634] = 8

EsoDoom.AotBlocks[0x45654] = function(S)
        -- 0x00045654 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045658 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004565c ADDI
        S.R12 = BitAnd((S.R0 + (319)), 0xFFFFFFFF)
        -- 0x00045660 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00045664 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R6), 0xFFFFFFFF)
        -- 0x00045668 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0004566c SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00045670 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00045674 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x456bc else S.pc = 0x45678 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45654] = 9

EsoDoom.AotBlocks[0x45678] = function(S)
        -- 0x00045678 LBU
        do local a = S.R14 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004567c LBU
        do local a = S.R14 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045680 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045684 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00045688 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004568c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00045690 SUB
        S.R15 = BitAnd((S.R17 - S.R15), 0xFFFFFFFF)
        -- 0x00045694 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x456bc else S.pc = 0x45698 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45678] = 8

EsoDoom.AotBlocks[0x45698] = function(S)
        -- 0x00045698 LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004569c LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000456a0 ADDI
        S.R12 = BitAnd((S.R0 + (199)), 0xFFFFFFFF)
        -- 0x000456a4 SLLI
        S.R14 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x000456a8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R6), 0xFFFFFFFF)
        -- 0x000456ac SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000456b0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000456b4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000456b8 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45728 else S.pc = 0x456bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45698] = 9

EsoDoom.AotBlocks[0x456bc] = function(S)
        -- 0x000456bc LUI
        S.R15 = 0x6a000
        -- 0x000456c0 ADDI
        S.R11 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000456c4 ADDI
        S.R10 = BitAnd((S.R15 + (488)), 0xFFFFFFFF)
        -- 0x000456c8 JAL
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x456bc] = 4

EsoDoom.AotBlocks[0x456cc] = function(S)
        -- 0x000456cc LBU
        do local a = S.R12 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000456d0 LBU
        do local a = S.R12 + (6); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000456d4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000456d8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000456dc SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000456e0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000456e4 SUB
        S.R15 = BitAnd((S.R17 - S.R15), 0xFFFFFFFF)
        -- 0x000456e8 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4562c else S.pc = 0x456ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x456cc] = 8

EsoDoom.AotBlocks[0x456ec] = function(S)
        -- 0x000456ec LBU
        do local a = S.R12 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000456f0 LBU
        do local a = S.R12 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000456f4 ADDI
        S.R13 = BitAnd((S.R0 + (199)), 0xFFFFFFFF)
        -- 0x000456f8 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000456fc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00045700 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00045704 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00045708 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004570c BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4562c else S.pc = 0x45710 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x456ec] = 9

EsoDoom.AotBlocks[0x45710] = function(S)
        -- 0x00045710 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00045714 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00045718 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004571c ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00045720 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00045724 JAL
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x45710] = 6

EsoDoom.AotBlocks[0x45714] = function(S)
        -- 0x00045714 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00045718 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004571c ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00045720 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00045724 JAL
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x45714] = 5

EsoDoom.AotBlocks[0x45728] = function(S)
        -- 0x00045728 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004572c JAL
        S.pc = 0x45714
        return
end
EsoDoom.AotBlockInsnCounts[0x45728] = 2

EsoDoom.AotBlocks[0x45730] = function(S)
        -- 0x00045730 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45964 else S.pc = 0x45734 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45730] = 1

EsoDoom.AotBlocks[0x45734] = function(S)
        -- 0x00045734 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00045738 LUI
        S.R15 = 0x1000
        -- 0x0004573c SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00045740 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00045744 ADDI
        S.R15 = BitAnd((S.R15 + (-497)), 0xFFFFFFFF)
        -- 0x00045748 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004574c BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x458a8 else S.pc = 0x45750 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45734] = 7

EsoDoom.AotBlocks[0x45750] = function(S)
        -- 0x00045750 LUI
        S.R15 = 0x88889000
        -- 0x00045754 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00045758 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0004575c SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00045760 LUI
        S.R19 = 0x4cc000
        -- 0x00045764 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045768 ADDI
        S.R15 = BitAnd((S.R15 + (-1911)), 0xFFFFFFFF)
        -- 0x0004576c LUI
        S.R21 = 0x66666000
        -- 0x00045770 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00045774 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00045778 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0004577c SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00045780 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00045784 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00045788 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0004578c SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00045790 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00045794 ADDI
        S.R23 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00045798 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004579c ADDI
        S.R19 = BitAnd((S.R19 + (-1636)), 0xFFFFFFFF)
        -- 0x000457a0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000457a4 ADDI
        S.R21 = BitAnd((S.R21 + (1639)), 0xFFFFFFFF)
        -- 0x000457a8 DIV
        do local a = S.R23; local b = S.R22; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R14 = r end
        -- 0x000457ac LW
        S.R15 = S.mem[(S.R19 + (0))] or 0
        -- 0x000457b0 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000457b4 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000457b8 SLLI
        S.R8 = BitAnd((S.R8 * 256), 0xFFFFFFFF)
        -- 0x000457bc OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x000457c0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000457c4 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x000457c8 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x000457cc MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R9 = math.floor(p / 0x100000000) end
        -- 0x000457d0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000457d4 ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x000457d8 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 5), 0xFFFFFFFF)
        -- 0x000457dc SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x000457e0 SLLI
        S.R15 = BitAnd((S.R9 * 16), 0xFFFFFFFF)
        -- 0x000457e4 SUB
        S.R15 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x000457e8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000457ec SUB
        S.R9 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000457f0 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000457f4 BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x458a0 else S.pc = 0x457f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45750] = 42

EsoDoom.AotBlocks[0x457a8] = function(S)
        -- 0x000457a8 DIV
        do local a = S.R23; local b = S.R22; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R14 = r end
        -- 0x000457ac LW
        S.R15 = S.mem[(S.R19 + (0))] or 0
        -- 0x000457b0 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000457b4 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000457b8 SLLI
        S.R8 = BitAnd((S.R8 * 256), 0xFFFFFFFF)
        -- 0x000457bc OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x000457c0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000457c4 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x000457c8 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x000457cc MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R9 = math.floor(p / 0x100000000) end
        -- 0x000457d0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000457d4 ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x000457d8 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 5), 0xFFFFFFFF)
        -- 0x000457dc SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x000457e0 SLLI
        S.R15 = BitAnd((S.R9 * 16), 0xFFFFFFFF)
        -- 0x000457e4 SUB
        S.R15 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x000457e8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000457ec SUB
        S.R9 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000457f0 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000457f4 BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x458a0 else S.pc = 0x457f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x457a8] = 20

EsoDoom.AotBlocks[0x457f8] = function(S)
        -- 0x000457f8 ADDI
        S.R24 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000457fc JAL
        S.pc = 0x45804
        return
end
EsoDoom.AotBlockInsnCounts[0x457f8] = 2

EsoDoom.AotBlocks[0x45800] = function(S)
        -- 0x00045800 ADDI
        S.R24 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045804 MULH
        do local a = S.R15; local b = S.R21
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R26 = math.floor(p / 0x100000000) end
        -- 0x00045808 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0004580c SUB
        S.R27 = BitAnd((S.R27 - S.R8), 0xFFFFFFFF)
        -- 0x00045810 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00045814 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00045818 SRAI
        S.R26 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R26, 2), 0xFFFFFFFF)
        -- 0x0004581c SUB
        S.R26 = BitAnd((S.R26 - S.R14), 0xFFFFFFFF)
        -- 0x00045820 SLLI
        S.R14 = BitAnd((S.R26 * 4), 0xFFFFFFFF)
        -- 0x00045824 ADD
        S.R14 = BitAnd((S.R14 + S.R26), 0xFFFFFFFF)
        -- 0x00045828 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0004582c SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00045830 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00045834 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00045838 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004583c JAL
        S.R1 = 0x45840
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x45800] = 16

EsoDoom.AotBlocks[0x45804] = function(S)
        -- 0x00045804 MULH
        do local a = S.R15; local b = S.R21
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R26 = math.floor(p / 0x100000000) end
        -- 0x00045808 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0004580c SUB
        S.R27 = BitAnd((S.R27 - S.R8), 0xFFFFFFFF)
        -- 0x00045810 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00045814 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00045818 SRAI
        S.R26 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R26, 2), 0xFFFFFFFF)
        -- 0x0004581c SUB
        S.R26 = BitAnd((S.R26 - S.R14), 0xFFFFFFFF)
        -- 0x00045820 SLLI
        S.R14 = BitAnd((S.R26 * 4), 0xFFFFFFFF)
        -- 0x00045824 ADD
        S.R14 = BitAnd((S.R14 + S.R26), 0xFFFFFFFF)
        -- 0x00045828 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0004582c SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00045830 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00045834 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00045838 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004583c JAL
        S.R1 = 0x45840
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x45804] = 15

EsoDoom.AotBlocks[0x45840] = function(S)
        -- 0x00045840 ADDI
        S.R15 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00045844 BNE
        if S.R24 ~= S.R20 then S.pc = 0x45800 else S.pc = 0x45848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45840] = 2

EsoDoom.AotBlocks[0x45848] = function(S)
        -- 0x00045848 BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4594c else S.pc = 0x4584c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45848] = 1

EsoDoom.AotBlocks[0x4584c] = function(S)
        -- 0x0004584c SLLI
        S.R8 = BitAnd((S.R22 * 16), 0xFFFFFFFF)
        -- 0x00045850 SUB
        S.R8 = BitAnd((S.R8 - S.R22), 0xFFFFFFFF)
        -- 0x00045854 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00045858 BEQ
        if S.R22 == S.R20 then S.pc = 0x458d8 else S.pc = 0x4585c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4584c] = 4

EsoDoom.AotBlocks[0x4585c] = function(S)
        -- 0x0004585c DIV
        do local a = S.R23; local b = S.R8; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00045860 BNE
        if S.R15 ~= S.R0 then S.pc = 0x45918 else S.pc = 0x45864 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4585c] = 2

EsoDoom.AotBlocks[0x45864] = function(S)
        -- 0x00045864 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00045868 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004586c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00045870 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00045874 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00045878 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004587c LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00045880 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00045884 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00045888 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004588c LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00045890 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00045894 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00045898 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0004589c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45864] = 15

EsoDoom.AotBlocks[0x458a0] = function(S)
        -- 0x000458a0 SUB
        S.R15 = BitAnd((S.R0 - S.R9), 0xFFFFFFFF)
        -- 0x000458a4 JAL
        S.pc = 0x457f8
        return
end
EsoDoom.AotBlockInsnCounts[0x458a0] = 2

EsoDoom.AotBlocks[0x458a8] = function(S)
        -- 0x000458a8 LW
        S.R12 = S.mem[(S.R3 + (604))] or 0
        -- 0x000458ac LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x000458b0 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000458b4 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000458b8 SLLI
        S.R10 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000458bc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x000458c0 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000458c4 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x000458c8 SUB
        S.R10 = BitAnd((S.R27 - S.R10), 0xFFFFFFFF)
        -- 0x000458cc LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x000458d0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000458d4 JAL
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x458a8] = 12

EsoDoom.AotBlocks[0x458d8] = function(S)
        -- 0x000458d8 LW
        S.R12 = S.mem[(S.R3 + (648))] or 0
        -- 0x000458dc ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000458e0 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000458e4 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000458e8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000458ec OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000458f0 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000458f4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000458f8 SUB
        S.R27 = BitAnd((S.R27 - S.R15), 0xFFFFFFFF)
        -- 0x000458fc ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00045900 JAL
        S.R1 = 0x45904
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x458d8] = 11

EsoDoom.AotBlocks[0x45904] = function(S)
        -- 0x00045904 ADDI
        S.R15 = BitAnd((S.R23 + (59)), 0xFFFFFFFF)
        -- 0x00045908 ADDI
        S.R14 = BitAnd((S.R0 + (118)), 0xFFFFFFFF)
        -- 0x0004590c BGEU
        if S.R14 >= S.R15 then S.pc = 0x45864 else S.pc = 0x45910 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45904] = 3

EsoDoom.AotBlocks[0x45910] = function(S)
        -- 0x00045910 ADDI
        S.R22 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045914 JAL
        S.pc = 0x457a8
        return
end
EsoDoom.AotBlockInsnCounts[0x45910] = 2

EsoDoom.AotBlocks[0x45918] = function(S)
        -- 0x00045918 LW
        S.R12 = S.mem[(S.R3 + (648))] or 0
        -- 0x0004591c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00045920 ADDI
        S.R22 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045924 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045928 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004592c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045930 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00045934 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00045938 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004593c SUB
        S.R27 = BitAnd((S.R27 - S.R15), 0xFFFFFFFF)
        -- 0x00045940 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00045944 JAL
        S.R1 = 0x45948
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x45918] = 12

EsoDoom.AotBlocks[0x45948] = function(S)
        -- 0x00045948 JAL
        S.pc = 0x457a8
        return
end
EsoDoom.AotBlockInsnCounts[0x45948] = 1

EsoDoom.AotBlocks[0x4594c] = function(S)
        -- 0x0004594c LW
        S.R12 = S.mem[(S.R3 + (644))] or 0
        -- 0x00045950 ADDI
        S.R27 = BitAnd((S.R27 + (-8)), 0xFFFFFFFF)
        -- 0x00045954 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00045958 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004595c JAL
        S.R1 = 0x45960
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x4594c] = 5

EsoDoom.AotBlocks[0x45960] = function(S)
        -- 0x00045960 JAL
        S.pc = 0x4584c
        return
end
EsoDoom.AotBlockInsnCounts[0x45960] = 1

EsoDoom.AotBlocks[0x45964] = function(S)
        -- 0x00045964 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45964] = 1

EsoDoom.AotBlocks[0x45968] = function(S)
        -- 0x00045968 JAL
        S.pc = 0x44794
        return
end
EsoDoom.AotBlockInsnCounts[0x45968] = 1

EsoDoom.AotBlocks[0x4596c] = function(S)
        -- 0x0004596c LW
        S.R12 = S.mem[(S.R3 + (576))] or 0
        -- 0x00045970 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00045974 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00045978 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004597c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00045980 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00045984 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00045988 JAL
        S.R1 = 0x4598c
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x4596c] = 8

EsoDoom.AotBlocks[0x4598c] = function(S)
        -- 0x0004598c LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045990 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045994 LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045998 BEQ
        if S.R14 == S.R15 then S.pc = 0x45b74 else S.pc = 0x4599c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4598c] = 4

EsoDoom.AotBlocks[0x4599c] = function(S)
        -- 0x0004599c LW
        S.R16 = S.mem[(S.R11 + (0))] or 0
        -- 0x000459a0 BLT
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45a70 else S.pc = 0x459a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4599c] = 2

EsoDoom.AotBlocks[0x459a4] = function(S)
        -- 0x000459a4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000459a8 LUI
        S.R9 = 0x7c000
        -- 0x000459ac ADDI
        S.R9 = BitAnd((S.R9 + (-1188)), 0xFFFFFFFF)
        -- 0x000459b0 SLLI
        S.R12 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x000459b4 ADD
        S.R15 = BitAnd((S.R9 + S.R12), 0xFFFFFFFF)
        -- 0x000459b8 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x000459bc SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x000459c0 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x000459c4 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45a18 else S.pc = 0x459c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x459a4] = 9

EsoDoom.AotBlocks[0x459c8] = function(S)
        -- 0x000459c8 LUI
        S.R20 = 0x7c000
        -- 0x000459cc ADDI
        S.R20 = BitAnd((S.R20 + (-1204)), 0xFFFFFFFF)
        -- 0x000459d0 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000459d4 ADD
        S.R14 = BitAnd((S.R20 + S.R12), 0xFFFFFFFF)
        -- 0x000459d8 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x000459dc SLLI
        S.R15 = BitAnd((S.R19 * 8), 0xFFFFFFFF)
        -- 0x000459e0 SUB
        S.R15 = BitAnd((S.R15 - S.R19), 0xFFFFFFFF)
        -- 0x000459e4 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x000459e8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000459ec LW
        S.R13 = S.mem[(S.R15 + (48))] or 0
        -- 0x000459f0 ADDI
        S.R14 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x000459f4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000459f8 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000459fc BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45b30 else S.pc = 0x45a00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x459c8] = 14

EsoDoom.AotBlocks[0x459d4] = function(S)
        -- 0x000459d4 ADD
        S.R14 = BitAnd((S.R20 + S.R12), 0xFFFFFFFF)
        -- 0x000459d8 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x000459dc SLLI
        S.R15 = BitAnd((S.R19 * 8), 0xFFFFFFFF)
        -- 0x000459e0 SUB
        S.R15 = BitAnd((S.R15 - S.R19), 0xFFFFFFFF)
        -- 0x000459e4 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x000459e8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000459ec LW
        S.R13 = S.mem[(S.R15 + (48))] or 0
        -- 0x000459f0 ADDI
        S.R14 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x000459f4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000459f8 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000459fc BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45b30 else S.pc = 0x45a00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x459d4] = 11

EsoDoom.AotBlocks[0x45a00] = function(S)
        -- 0x00045a00 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00045a04 BLT
        do local a = S.R19; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x459d4 else S.pc = 0x45a08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45a00] = 2

EsoDoom.AotBlocks[0x45a08] = function(S)
        -- 0x00045a08 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045a0c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045a10 BEQ
        if S.R14 == S.R15 then S.pc = 0x45b68 else S.pc = 0x45a14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45a08] = 3

EsoDoom.AotBlocks[0x45a14] = function(S)
        -- 0x00045a14 BLT
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45a64 else S.pc = 0x45a18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45a14] = 1

EsoDoom.AotBlocks[0x45a18] = function(S)
        -- 0x00045a18 LW
        S.R19 = S.mem[(S.R11 + (8))] or 0
        -- 0x00045a1c ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00045a20 BEQ
        if S.R19 == S.R15 then S.pc = 0x45b94 else S.pc = 0x45a24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45a18] = 3

EsoDoom.AotBlocks[0x45a24] = function(S)
        -- 0x00045a24 BLT
        do local a = S.R19; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45a48 else S.pc = 0x45a28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45a24] = 1

EsoDoom.AotBlocks[0x45a28] = function(S)
        -- 0x00045a28 ADDI
        S.R20 = BitAnd((S.R3 + (656)), 0xFFFFFFFF)
        -- 0x00045a2c ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00045a30 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00045a34 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00045a38 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00045a3c JAL
        S.R1 = 0x45a40
        S.pc = 0x455b8
        return
end
EsoDoom.AotBlockInsnCounts[0x45a28] = 6

EsoDoom.AotBlocks[0x45a30] = function(S)
        -- 0x00045a30 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00045a34 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00045a38 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00045a3c JAL
        S.R1 = 0x45a40
        S.pc = 0x455b8
        return
end
EsoDoom.AotBlockInsnCounts[0x45a30] = 4

EsoDoom.AotBlocks[0x45a40] = function(S)
        -- 0x00045a40 BGE
        do local a = S.R19; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45a30 else S.pc = 0x45a44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45a40] = 1

EsoDoom.AotBlocks[0x45a44] = function(S)
        -- 0x00045a44 LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045a48 LW
        S.R15 = S.mem[(S.R11 + (4))] or 0
        -- 0x00045a4c BNE
        if S.R15 ~= S.R0 then S.pc = 0x45ba4 else S.pc = 0x45a50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45a44] = 3

EsoDoom.AotBlocks[0x45a48] = function(S)
        -- 0x00045a48 LW
        S.R15 = S.mem[(S.R11 + (4))] or 0
        -- 0x00045a4c BNE
        if S.R15 ~= S.R0 then S.pc = 0x45ba4 else S.pc = 0x45a50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45a48] = 2

EsoDoom.AotBlocks[0x45a50] = function(S)
        -- 0x00045a50 LW
        S.R15 = S.mem[(S.R3 + (572))] or 0
        -- 0x00045a54 BNE
        if S.R15 ~= S.R0 then S.pc = 0x45bb8 else S.pc = 0x45a58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45a50] = 2

EsoDoom.AotBlocks[0x45a58] = function(S)
        -- 0x00045a58 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045a5c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045a60 BEQ
        if S.R14 == S.R15 then S.pc = 0x45bd8 else S.pc = 0x45a64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45a58] = 3

EsoDoom.AotBlocks[0x45a64] = function(S)
        -- 0x00045a64 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00045a68 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00045a6c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00045a70 LW
        S.R12 = S.mem[(S.R3 + (636))] or 0
        -- 0x00045a74 ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00045a78 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045a7c LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045a80 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045a84 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045a88 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00045a8c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00045a90 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00045a94 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00045a98 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00045a9c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00045aa0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00045aa4 JAL
        S.R1 = 0x45aa8
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x45a64] = 17

EsoDoom.AotBlocks[0x45a70] = function(S)
        -- 0x00045a70 LW
        S.R12 = S.mem[(S.R3 + (636))] or 0
        -- 0x00045a74 ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00045a78 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045a7c LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045a80 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045a84 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045a88 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00045a8c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00045a90 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00045a94 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00045a98 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00045a9c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00045aa0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00045aa4 JAL
        S.R1 = 0x45aa8
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x45a70] = 14

EsoDoom.AotBlocks[0x45aa8] = function(S)
        -- 0x00045aa8 LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045aac LW
        S.R15 = S.mem[(S.R3 + (580))] or 0
        -- 0x00045ab0 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x00045ab4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00045ab8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00045abc LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045ac0 LBU
        do local a = S.R12 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045ac4 LBU
        do local a = S.R12 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045ac8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045acc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00045ad0 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00045ad4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00045ad8 SLLI
        S.R11 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00045adc ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00045ae0 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45ae8 else S.pc = 0x45ae4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45aa8] = 15

EsoDoom.AotBlocks[0x45ae4] = function(S)
        -- 0x00045ae4 ADDI
        S.R11 = BitAnd((S.R11 + (3)), 0xFFFFFFFF)
        -- 0x00045ae8 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045aec LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045af0 ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00045af4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045af8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00045afc SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00045b00 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00045b04 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00045b08 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00045b0c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00045b10 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00045b14 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00045b18 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x00045b1c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00045b20 ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x00045b24 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00045b28 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00045b2c JAL
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x45ae4] = 19

EsoDoom.AotBlocks[0x45ae8] = function(S)
        -- 0x00045ae8 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045aec LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045af0 ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00045af4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045af8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00045afc SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00045b00 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00045b04 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00045b08 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00045b0c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00045b10 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00045b14 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00045b18 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x00045b1c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00045b20 ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x00045b24 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00045b28 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00045b2c JAL
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x45ae8] = 18

EsoDoom.AotBlocks[0x45b30] = function(S)
        -- 0x00045b30 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00045b34 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00045b38 LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x00045b3c ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00045b40 JAL
        S.R1 = 0x45b44
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x45b30] = 5

EsoDoom.AotBlocks[0x45b44] = function(S)
        -- 0x00045b44 LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045b48 LW
        S.R16 = S.mem[(S.R11 + (0))] or 0
        -- 0x00045b4c SLLI
        S.R12 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00045b50 ADD
        S.R15 = BitAnd((S.R9 + S.R12), 0xFFFFFFFF)
        -- 0x00045b54 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045b58 BLT
        do local a = S.R19; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x459d4 else S.pc = 0x45b5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45b44] = 6

EsoDoom.AotBlocks[0x45b5c] = function(S)
        -- 0x00045b5c LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045b60 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045b64 BNE
        if S.R14 ~= S.R15 then S.pc = 0x45a14 else S.pc = 0x45b68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45b5c] = 3

EsoDoom.AotBlocks[0x45b68] = function(S)
        -- 0x00045b68 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00045b6c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00045b70 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00045b74 LW
        S.R14 = S.mem[(S.R11 + (12))] or 0
        -- 0x00045b78 ADDI
        S.R15 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00045b7c BNE
        if S.R14 ~= S.R15 then S.pc = 0x45a70 else S.pc = 0x45b80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45b68] = 6

EsoDoom.AotBlocks[0x45b74] = function(S)
        -- 0x00045b74 LW
        S.R14 = S.mem[(S.R11 + (12))] or 0
        -- 0x00045b78 ADDI
        S.R15 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00045b7c BNE
        if S.R14 ~= S.R15 then S.pc = 0x45a70 else S.pc = 0x45b80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45b74] = 3

EsoDoom.AotBlocks[0x45b80] = function(S)
        -- 0x00045b80 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00045b84 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00045b88 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00045b8c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00045b90 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45b80] = 5

EsoDoom.AotBlocks[0x45b94] = function(S)
        -- 0x00045b94 LW
        S.R19 = S.mem[(S.R11 + (12))] or 0
        -- 0x00045b98 ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x00045b9c BGE
        do local a = S.R19; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45a28 else S.pc = 0x45ba0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45b94] = 3

EsoDoom.AotBlocks[0x45ba0] = function(S)
        -- 0x00045ba0 JAL
        S.pc = 0x45a48
        return
end
EsoDoom.AotBlockInsnCounts[0x45ba0] = 1

EsoDoom.AotBlocks[0x45ba4] = function(S)
        -- 0x00045ba4 ADDI
        S.R11 = BitAnd((S.R3 + (656)), 0xFFFFFFFF)
        -- 0x00045ba8 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00045bac JAL
        S.R1 = 0x45bb0
        S.pc = 0x455b8
        return
end
EsoDoom.AotBlockInsnCounts[0x45ba4] = 3

EsoDoom.AotBlocks[0x45bb0] = function(S)
        -- 0x00045bb0 LW
        S.R15 = S.mem[(S.R3 + (572))] or 0
        -- 0x00045bb4 BEQ
        if S.R15 == S.R0 then S.pc = 0x45a58 else S.pc = 0x45bb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45bb0] = 2

EsoDoom.AotBlocks[0x45bb8] = function(S)
        -- 0x00045bb8 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045bbc LUI
        S.R11 = 0x4cc000
        -- 0x00045bc0 ADDI
        S.R11 = BitAnd((S.R11 + (-1596)), 0xFFFFFFFF)
        -- 0x00045bc4 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00045bc8 JAL
        S.R1 = 0x45bcc
        S.pc = 0x455b8
        return
end
EsoDoom.AotBlockInsnCounts[0x45bb8] = 5

EsoDoom.AotBlocks[0x45bcc] = function(S)
        -- 0x00045bcc LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045bd0 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045bd4 BNE
        if S.R14 ~= S.R15 then S.pc = 0x45a64 else S.pc = 0x45bd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45bcc] = 3

EsoDoom.AotBlocks[0x45bd8] = function(S)
        -- 0x00045bd8 LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045bdc ADDI
        S.R15 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00045be0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00045be4 LW
        S.R14 = S.mem[(S.R11 + (12))] or 0
        -- 0x00045be8 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00045bec LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00045bf0 BNE
        if S.R14 ~= S.R15 then S.pc = 0x45a70 else S.pc = 0x45bf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45bd8] = 7

EsoDoom.AotBlocks[0x45bf4] = function(S)
        -- 0x00045bf4 JAL
        S.pc = 0x45b80
        return
end
EsoDoom.AotBlockInsnCounts[0x45bf4] = 1

EsoDoom.AotBlocks[0x45bf8] = function(S)
        -- 0x00045bf8 LUI
        S.R15 = 0x498000
        -- 0x00045bfc ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00045c00 SW
        S.mem[(S.R3 + (696))] = S.R0
        -- 0x00045c04 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x00045c08 ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00045c0c SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x00045c10 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045c14 SW
        S.mem[(S.R3 + (668))] = S.R12
        -- 0x00045c18 SW
        S.mem[(S.R3 + (568))] = S.R10
        -- 0x00045c1c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045c20 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x00045c24 LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x00045c28 BNE
        if S.R14 ~= S.R0 then S.pc = 0x45c4c else S.pc = 0x45c2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x45bf8] = 13

EsoDoom.AotBlocks[0x45c2c] = function(S)
        -- 0x00045c2c BNE
        if S.R13 ~= S.R0 then S.pc = 0x45c8c else S.pc = 0x45c30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c2c] = 1

EsoDoom.AotBlocks[0x45c30] = function(S)
        -- 0x00045c30 BNE
        if S.R12 ~= S.R0 then S.pc = 0x45d48 else S.pc = 0x45c34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c30] = 1

EsoDoom.AotBlocks[0x45c34] = function(S)
        -- 0x00045c34 BEQ
        if S.R11 == S.R0 then S.pc = 0x45c70 else S.pc = 0x45c38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c34] = 1

EsoDoom.AotBlocks[0x45c38] = function(S)
        -- 0x00045c38 LUI
        S.R14 = 0x4cc000
        -- 0x00045c3c LUI
        S.R15 = 0x4cc000
        -- 0x00045c40 SW
        S.mem[(S.R14 + (-1692))] = S.R0
        -- 0x00045c44 SW
        S.mem[(S.R15 + (-1740))] = S.R0
        -- 0x00045c48 JAL
        S.pc = 0x45c70
        return
end
EsoDoom.AotBlockInsnCounts[0x45c38] = 5

EsoDoom.AotBlocks[0x45c4c] = function(S)
        -- 0x00045c4c BNE
        if S.R13 ~= S.R0 then S.pc = 0x45cdc else S.pc = 0x45c50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c4c] = 1

EsoDoom.AotBlocks[0x45c50] = function(S)
        -- 0x00045c50 LUI
        S.R15 = 0x4cc000
        -- 0x00045c54 BNE
        if S.R12 ~= S.R0 then S.pc = 0x45dac else S.pc = 0x45c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c50] = 2

EsoDoom.AotBlocks[0x45c58] = function(S)
        -- 0x00045c58 LUI
        S.R14 = 0x4cc000
        -- 0x00045c5c ADDI
        S.R15 = BitAnd((S.R15 + (-1732)), 0xFFFFFFFF)
        -- 0x00045c60 ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x00045c64 BNE
        if S.R11 ~= S.R0 then S.pc = 0x45e48 else S.pc = 0x45c68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c58] = 4

EsoDoom.AotBlocks[0x45c68] = function(S)
        -- 0x00045c68 SW
        S.mem[(S.R15 + (60))] = S.R0
        -- 0x00045c6c SW
        S.mem[(S.R14 + (12))] = S.R0
        -- 0x00045c70 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045c74 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045c78 BEQ
        if S.R14 == S.R15 then S.pc = 0x45cd8 else S.pc = 0x45c7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c68] = 5

EsoDoom.AotBlocks[0x45c70] = function(S)
        -- 0x00045c70 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045c74 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045c78 BEQ
        if S.R14 == S.R15 then S.pc = 0x45cd8 else S.pc = 0x45c7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c70] = 3

EsoDoom.AotBlocks[0x45c7c] = function(S)
        -- 0x00045c7c LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045c80 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00045c84 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45cd8 else S.pc = 0x45c88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c7c] = 3

EsoDoom.AotBlocks[0x45c88] = function(S)
        -- 0x00045c88 JAL
        S.pc = 0x44474
        return
end
EsoDoom.AotBlockInsnCounts[0x45c88] = 1

EsoDoom.AotBlocks[0x45c8c] = function(S)
        -- 0x00045c8c LUI
        S.R15 = 0x4cc000
        -- 0x00045c90 ADDI
        S.R15 = BitAnd((S.R15 + (-1732)), 0xFFFFFFFF)
        -- 0x00045c94 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00045c98 BEQ
        if S.R12 == S.R0 then S.pc = 0x45ddc else S.pc = 0x45c9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c8c] = 4

EsoDoom.AotBlocks[0x45c9c] = function(S)
        -- 0x00045c9c SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00045ca0 BEQ
        if S.R11 == S.R0 then S.pc = 0x45e5c else S.pc = 0x45ca4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c9c] = 2

EsoDoom.AotBlocks[0x45ca4] = function(S)
        -- 0x00045ca4 LUI
        S.R14 = 0x4cc000
        -- 0x00045ca8 ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x00045cac SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00045cb0 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00045cb4 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x00045cb8 SW
        S.mem[(S.R15 + (24))] = S.R0
        -- 0x00045cbc SW
        S.mem[(S.R15 + (32))] = S.R0
        -- 0x00045cc0 SW
        S.mem[(S.R15 + (36))] = S.R0
        -- 0x00045cc4 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00045cc8 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00045ccc SW
        S.mem[(S.R15 + (40))] = S.R0
        -- 0x00045cd0 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00045cd4 JAL
        S.pc = 0x45c70
        return
end
EsoDoom.AotBlockInsnCounts[0x45ca4] = 13

EsoDoom.AotBlocks[0x45ccc] = function(S)
        -- 0x00045ccc SW
        S.mem[(S.R15 + (40))] = S.R0
        -- 0x00045cd0 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00045cd4 JAL
        S.pc = 0x45c70
        return
end
EsoDoom.AotBlockInsnCounts[0x45ccc] = 3

EsoDoom.AotBlocks[0x45cd8] = function(S)
        -- 0x00045cd8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45cd8] = 1

EsoDoom.AotBlocks[0x45cdc] = function(S)
        -- 0x00045cdc LUI
        S.R15 = 0x4cc000
        -- 0x00045ce0 ADDI
        S.R15 = BitAnd((S.R15 + (-1732)), 0xFFFFFFFF)
        -- 0x00045ce4 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00045ce8 BEQ
        if S.R12 == S.R0 then S.pc = 0x45d78 else S.pc = 0x45cec end
        return
end
EsoDoom.AotBlockInsnCounts[0x45cdc] = 4

EsoDoom.AotBlocks[0x45cec] = function(S)
        -- 0x00045cec LUI
        S.R14 = 0x4cc000
        -- 0x00045cf0 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00045cf4 ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x00045cf8 BEQ
        if S.R11 == S.R0 then S.pc = 0x45dec else S.pc = 0x45cfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x45cec] = 4

EsoDoom.AotBlocks[0x45cfc] = function(S)
        -- 0x00045cfc SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00045d00 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00045d04 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00045d08 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x00045d0c SW
        S.mem[(S.R15 + (24))] = S.R0
        -- 0x00045d10 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00045d14 SW
        S.mem[(S.R15 + (32))] = S.R0
        -- 0x00045d18 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00045d1c SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00045d20 SW
        S.mem[(S.R15 + (36))] = S.R0
        -- 0x00045d24 SW
        S.mem[(S.R15 + (40))] = S.R0
        -- 0x00045d28 SW
        S.mem[(S.R15 + (44))] = S.R0
        -- 0x00045d2c SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00045d30 BEQ
        if S.R13 == S.R0 then S.pc = 0x45d38 else S.pc = 0x45d34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45cfc] = 14

EsoDoom.AotBlocks[0x45d20] = function(S)
        -- 0x00045d20 SW
        S.mem[(S.R15 + (36))] = S.R0
        -- 0x00045d24 SW
        S.mem[(S.R15 + (40))] = S.R0
        -- 0x00045d28 SW
        S.mem[(S.R15 + (44))] = S.R0
        -- 0x00045d2c SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00045d30 BEQ
        if S.R13 == S.R0 then S.pc = 0x45d38 else S.pc = 0x45d34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45d20] = 5

EsoDoom.AotBlocks[0x45d34] = function(S)
        -- 0x00045d34 SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x00045d38 SW
        S.mem[(S.R15 + (52))] = S.R0
        -- 0x00045d3c BEQ
        if S.R11 == S.R0 then S.pc = 0x45c68 else S.pc = 0x45d40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45d34] = 3

EsoDoom.AotBlocks[0x45d38] = function(S)
        -- 0x00045d38 SW
        S.mem[(S.R15 + (52))] = S.R0
        -- 0x00045d3c BEQ
        if S.R11 == S.R0 then S.pc = 0x45c68 else S.pc = 0x45d40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45d38] = 2

EsoDoom.AotBlocks[0x45d40] = function(S)
        -- 0x00045d40 SW
        S.mem[(S.R15 + (56))] = S.R0
        -- 0x00045d44 JAL
        S.pc = 0x45c68
        return
end
EsoDoom.AotBlockInsnCounts[0x45d40] = 2

EsoDoom.AotBlocks[0x45d48] = function(S)
        -- 0x00045d48 LUI
        S.R15 = 0x4cc000
        -- 0x00045d4c ADDI
        S.R15 = BitAnd((S.R15 + (-1732)), 0xFFFFFFFF)
        -- 0x00045d50 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x00045d54 BEQ
        if S.R11 == S.R0 then S.pc = 0x45dd0 else S.pc = 0x45d58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45d48] = 4

EsoDoom.AotBlocks[0x45d58] = function(S)
        -- 0x00045d58 LUI
        S.R14 = 0x4cc000
        -- 0x00045d5c ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x00045d60 SW
        S.mem[(S.R15 + (24))] = S.R0
        -- 0x00045d64 SW
        S.mem[(S.R15 + (36))] = S.R0
        -- 0x00045d68 SW
        S.mem[(S.R15 + (40))] = S.R0
        -- 0x00045d6c SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00045d70 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00045d74 JAL
        S.pc = 0x45c70
        return
end
EsoDoom.AotBlockInsnCounts[0x45d58] = 8

EsoDoom.AotBlocks[0x45d78] = function(S)
        -- 0x00045d78 LUI
        S.R14 = 0x4cc000
        -- 0x00045d7c ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x00045d80 BEQ
        if S.R11 == S.R0 then S.pc = 0x45e20 else S.pc = 0x45d84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45d78] = 3

EsoDoom.AotBlocks[0x45d84] = function(S)
        -- 0x00045d84 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00045d88 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00045d8c SW
        S.mem[(S.R15 + (32))] = S.R0
        -- 0x00045d90 SW
        S.mem[(S.R15 + (40))] = S.R0
        -- 0x00045d94 SW
        S.mem[(S.R15 + (44))] = S.R0
        -- 0x00045d98 SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x00045d9c SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00045da0 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00045da4 SW
        S.mem[(S.R15 + (56))] = S.R0
        -- 0x00045da8 JAL
        S.pc = 0x45c68
        return
end
EsoDoom.AotBlockInsnCounts[0x45d84] = 10

EsoDoom.AotBlocks[0x45dac] = function(S)
        -- 0x00045dac ADDI
        S.R15 = BitAnd((S.R15 + (-1732)), 0xFFFFFFFF)
        -- 0x00045db0 LUI
        S.R14 = 0x4cc000
        -- 0x00045db4 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x00045db8 ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x00045dbc BEQ
        if S.R11 == S.R0 then S.pc = 0x45e10 else S.pc = 0x45dc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45dac] = 5

EsoDoom.AotBlocks[0x45dc0] = function(S)
        -- 0x00045dc0 SW
        S.mem[(S.R15 + (24))] = S.R0
        -- 0x00045dc4 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00045dc8 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00045dcc JAL
        S.pc = 0x45d20
        return
end
EsoDoom.AotBlockInsnCounts[0x45dc0] = 4

EsoDoom.AotBlocks[0x45dd0] = function(S)
        -- 0x00045dd0 LUI
        S.R15 = 0x4cc000
        -- 0x00045dd4 SW
        S.mem[(S.R15 + (-1744))] = S.R0
        -- 0x00045dd8 JAL
        S.pc = 0x45c70
        return
end
EsoDoom.AotBlockInsnCounts[0x45dd0] = 3

EsoDoom.AotBlocks[0x45ddc] = function(S)
        -- 0x00045ddc BNE
        if S.R11 ~= S.R0 then S.pc = 0x45e30 else S.pc = 0x45de0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45ddc] = 1

EsoDoom.AotBlocks[0x45de0] = function(S)
        -- 0x00045de0 LUI
        S.R15 = 0x4cc000
        -- 0x00045de4 SW
        S.mem[(S.R15 + (-1748))] = S.R0
        -- 0x00045de8 JAL
        S.pc = 0x45c70
        return
end
EsoDoom.AotBlockInsnCounts[0x45de0] = 3

EsoDoom.AotBlocks[0x45dec] = function(S)
        -- 0x00045dec SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00045df0 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00045df4 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x00045df8 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00045dfc SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x00045e00 SW
        S.mem[(S.R15 + (52))] = S.R0
        -- 0x00045e04 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00045e08 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00045e0c JAL
        S.pc = 0x45c68
        return
end
EsoDoom.AotBlockInsnCounts[0x45dec] = 9

EsoDoom.AotBlocks[0x45df0] = function(S)
        -- 0x00045df0 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00045df4 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x00045df8 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00045dfc SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x00045e00 SW
        S.mem[(S.R15 + (52))] = S.R0
        -- 0x00045e04 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00045e08 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00045e0c JAL
        S.pc = 0x45c68
        return
end
EsoDoom.AotBlockInsnCounts[0x45df0] = 8

EsoDoom.AotBlocks[0x45e10] = function(S)
        -- 0x00045e10 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00045e14 SW
        S.mem[(S.R15 + (52))] = S.R0
        -- 0x00045e18 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00045e1c JAL
        S.pc = 0x45c68
        return
end
EsoDoom.AotBlockInsnCounts[0x45e10] = 4

EsoDoom.AotBlocks[0x45e20] = function(S)
        -- 0x00045e20 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00045e24 SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x00045e28 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00045e2c JAL
        S.pc = 0x45c68
        return
end
EsoDoom.AotBlockInsnCounts[0x45e20] = 4

EsoDoom.AotBlocks[0x45e30] = function(S)
        -- 0x00045e30 LUI
        S.R14 = 0x4cc000
        -- 0x00045e34 ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x00045e38 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00045e3c SW
        S.mem[(S.R15 + (32))] = S.R0
        -- 0x00045e40 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00045e44 JAL
        S.pc = 0x45ccc
        return
end
EsoDoom.AotBlockInsnCounts[0x45e30] = 6

EsoDoom.AotBlocks[0x45e48] = function(S)
        -- 0x00045e48 SW
        S.mem[(S.R15 + (40))] = S.R0
        -- 0x00045e4c SW
        S.mem[(S.R15 + (44))] = S.R0
        -- 0x00045e50 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00045e54 SW
        S.mem[(S.R15 + (56))] = S.R0
        -- 0x00045e58 JAL
        S.pc = 0x45c68
        return
end
EsoDoom.AotBlockInsnCounts[0x45e48] = 5

EsoDoom.AotBlocks[0x45e5c] = function(S)
        -- 0x00045e5c LUI
        S.R14 = 0x4cc000
        -- 0x00045e60 ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x00045e64 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00045e68 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x00045e6c SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00045e70 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00045e74 JAL
        S.pc = 0x45c70
        return
end
EsoDoom.AotBlockInsnCounts[0x45e5c] = 7

EsoDoom.AotBlocks[0x45e78] = function(S)
        -- 0x00045e78 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045e7c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00045e80 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00045e84 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045e88 BEQ
        if S.R14 == S.R15 then S.pc = 0x45e9c else S.pc = 0x45e8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x45e78] = 5

EsoDoom.AotBlocks[0x45e8c] = function(S)
        -- 0x00045e8c LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045e90 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00045e94 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45e9c else S.pc = 0x45e98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45e8c] = 3

EsoDoom.AotBlocks[0x45e98] = function(S)
        -- 0x00045e98 JAL
        S.R1 = 0x45e9c
        S.pc = 0x445a8
        return
end
EsoDoom.AotBlockInsnCounts[0x45e98] = 1

EsoDoom.AotBlocks[0x45e9c] = function(S)
        -- 0x00045e9c LW
        S.R11 = S.mem[(S.R3 + (704))] or 0
        -- 0x00045ea0 LW
        S.R15 = S.mem[(S.R3 + (568))] or 0
        -- 0x00045ea4 BEQ
        if S.R11 == S.R0 then S.pc = 0x45ef8 else S.pc = 0x45ea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45e9c] = 3

EsoDoom.AotBlocks[0x45ea8] = function(S)
        -- 0x00045ea8 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00045eac BEQ
        if S.R15 == S.R12 then S.pc = 0x46100 else S.pc = 0x45eb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45ea8] = 2

EsoDoom.AotBlocks[0x45eb0] = function(S)
        -- 0x00045eb0 LUI
        S.R15 = 0x498000
        -- 0x00045eb4 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00045eb8 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x00045ebc SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x00045ec0 LW
        S.R6 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045ec4 LW
        S.R17 = S.mem[(S.R15 + (4))] or 0
        -- 0x00045ec8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x46124 else S.pc = 0x45ecc end
        return
end
EsoDoom.AotBlockInsnCounts[0x45eb0] = 7

EsoDoom.AotBlocks[0x45ecc] = function(S)
        -- 0x00045ecc BNE
        if S.R6 ~= S.R0 then S.pc = 0x462c0 else S.pc = 0x45ed0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45ecc] = 1

EsoDoom.AotBlocks[0x45ed0] = function(S)
        -- 0x00045ed0 BNE
        if S.R17 ~= S.R0 then S.pc = 0x46728 else S.pc = 0x45ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45ed0] = 1

EsoDoom.AotBlocks[0x45ed4] = function(S)
        -- 0x00045ed4 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x00045ed8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x46394 else S.pc = 0x45edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x45ed4] = 2

EsoDoom.AotBlocks[0x45edc] = function(S)
        -- 0x00045edc LW
        S.R15 = S.mem[(S.R3 + (704))] or 0
        -- 0x00045ee0 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00045ee4 SW
        S.mem[(S.R3 + (568))] = S.R12
        -- 0x00045ee8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x46100 else S.pc = 0x45eec end
        return
end
EsoDoom.AotBlockInsnCounts[0x45edc] = 4

EsoDoom.AotBlocks[0x45eec] = function(S)
        -- 0x00045eec LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00045ef0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00045ef4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45eec] = 3

EsoDoom.AotBlocks[0x45ef8] = function(S)
        -- 0x00045ef8 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045efc BEQ
        if S.R15 == S.R14 then S.pc = 0x45f3c else S.pc = 0x45f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45ef8] = 2

EsoDoom.AotBlocks[0x45f00] = function(S)
        -- 0x00045f00 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00045f04 BEQ
        if S.R15 == S.R14 then S.pc = 0x45eec else S.pc = 0x45f08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45f00] = 2

EsoDoom.AotBlocks[0x45f08] = function(S)
        -- 0x00045f08 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00045f0c BEQ
        if S.R14 == S.R0 then S.pc = 0x45eec else S.pc = 0x45f10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45f08] = 2

EsoDoom.AotBlocks[0x45f10] = function(S)
        -- 0x00045f10 LW
        S.R14 = S.mem[(S.R3 + (668))] or 0
        -- 0x00045f14 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00045f18 SW
        S.mem[(S.R3 + (668))] = S.R14
        -- 0x00045f1c BNE
        if S.R14 ~= S.R0 then S.pc = 0x45eec else S.pc = 0x45f20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45f10] = 4

EsoDoom.AotBlocks[0x45f20] = function(S)
        -- 0x00045f20 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00045f24 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00045f28 ADDI
        S.R14 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00045f2c SW
        S.mem[(S.R3 + (568))] = S.R15
        -- 0x00045f30 SW
        S.mem[(S.R3 + (668))] = S.R14
        -- 0x00045f34 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00045f38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45f20] = 7

EsoDoom.AotBlocks[0x45f3c] = function(S)
        -- 0x00045f3c LUI
        S.R15 = 0x498000
        -- 0x00045f40 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00045f44 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x00045f48 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x00045f4c SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00045f50 LW
        S.R31 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045f54 LW
        S.R7 = S.mem[(S.R15 + (4))] or 0
        -- 0x00045f58 LW
        S.R5 = S.mem[(S.R3 + (688))] or 0
        -- 0x00045f5c ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00045f60 BNE
        if S.R28 ~= S.R0 then S.pc = 0x45f88 else S.pc = 0x45f64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45f3c] = 10

EsoDoom.AotBlocks[0x45f64] = function(S)
        -- 0x00045f64 BNE
        if S.R31 ~= S.R0 then S.pc = 0x46470 else S.pc = 0x45f68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45f64] = 1

EsoDoom.AotBlocks[0x45f68] = function(S)
        -- 0x00045f68 BNE
        if S.R7 ~= S.R0 then S.pc = 0x46aa8 else S.pc = 0x45f6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x45f68] = 1

EsoDoom.AotBlocks[0x45f6c] = function(S)
        -- 0x00045f6c BNE
        if S.R12 ~= S.R0 then S.pc = 0x46bbc else S.pc = 0x45f70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45f6c] = 1

EsoDoom.AotBlocks[0x45f70] = function(S)
        -- 0x00045f70 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00045f74 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00045f78 SW
        S.mem[(S.R3 + (568))] = S.R15
        -- 0x00045f7c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00045f80 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00045f84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45f70] = 6

EsoDoom.AotBlocks[0x45f88] = function(S)
        -- 0x00045f88 LUI
        S.R16 = 0x4cc000
        -- 0x00045f8c LUI
        S.R12 = 0x4cc000
        -- 0x00045f90 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00045f94 ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x00045f98 ADDI
        S.R29 = BitAnd((S.R5 + (20)), 0xFFFFFFFF)
        -- 0x00045f9c ADDI
        S.R30 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00045fa0 ADDI
        S.R17 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00045fa4 ADDI
        S.R6 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00045fa8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00045fac ADDI
        S.R28 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00045fb0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045fb4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x46184 else S.pc = 0x45fb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45f88] = 12

EsoDoom.AotBlocks[0x45fb0] = function(S)
        -- 0x00045fb0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045fb4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x46184 else S.pc = 0x45fb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45fb0] = 2

EsoDoom.AotBlocks[0x45fb8] = function(S)
        -- 0x00045fb8 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00045fbc ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00045fc0 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00045fc4 ADDI
        S.R30 = BitAnd((S.R30 + (4)), 0xFFFFFFFF)
        -- 0x00045fc8 ADDI
        S.R29 = BitAnd((S.R29 + (44)), 0xFFFFFFFF)
        -- 0x00045fcc ADDI
        S.R17 = BitAnd((S.R17 + (16)), 0xFFFFFFFF)
        -- 0x00045fd0 ADDI
        S.R6 = BitAnd((S.R6 + (40)), 0xFFFFFFFF)
        -- 0x00045fd4 BNE
        if S.R10 ~= S.R14 then S.pc = 0x45fb0 else S.pc = 0x45fd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45fb8] = 8

EsoDoom.AotBlocks[0x45fd8] = function(S)
        -- 0x00045fd8 BEQ
        if S.R31 == S.R0 then S.pc = 0x46010 else S.pc = 0x45fdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x45fd8] = 1

EsoDoom.AotBlocks[0x45fdc] = function(S)
        -- 0x00045fdc LW
        S.R15 = S.mem[(S.R12 + (48))] or 0
        -- 0x00045fe0 LW
        S.R14 = S.mem[(S.R5 + (140))] or 0
        -- 0x00045fe4 BEQ
        if S.R15 == S.R14 then S.pc = 0x46010 else S.pc = 0x45fe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45fdc] = 3

EsoDoom.AotBlocks[0x45fe8] = function(S)
        -- 0x00045fe8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46ae4 else S.pc = 0x45fec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45fe8] = 1

EsoDoom.AotBlocks[0x45fec] = function(S)
        -- 0x00045fec ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00045ff0 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00045ff4 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45ffc else S.pc = 0x45ff8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45fec] = 3

EsoDoom.AotBlocks[0x45ff0] = function(S)
        -- 0x00045ff0 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00045ff4 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45ffc else S.pc = 0x45ff8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45ff0] = 2

EsoDoom.AotBlocks[0x45ff8] = function(S)
        -- 0x00045ff8 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00045ffc ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046000 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46008 else S.pc = 0x46004 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45ff8] = 3

EsoDoom.AotBlocks[0x45ffc] = function(S)
        -- 0x00045ffc ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046000 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46008 else S.pc = 0x46004 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45ffc] = 2

EsoDoom.AotBlocks[0x46004] = function(S)
        -- 0x00046004 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046008 SW
        S.mem[(S.R12 + (48))] = S.R15
        -- 0x0004600c ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046010 BEQ
        if S.R7 == S.R0 then S.pc = 0x46048 else S.pc = 0x46014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46004] = 4

EsoDoom.AotBlocks[0x46008] = function(S)
        -- 0x00046008 SW
        S.mem[(S.R12 + (48))] = S.R15
        -- 0x0004600c ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046010 BEQ
        if S.R7 == S.R0 then S.pc = 0x46048 else S.pc = 0x46014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46008] = 3

EsoDoom.AotBlocks[0x46010] = function(S)
        -- 0x00046010 BEQ
        if S.R7 == S.R0 then S.pc = 0x46048 else S.pc = 0x46014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46010] = 1

EsoDoom.AotBlocks[0x46014] = function(S)
        -- 0x00046014 LW
        S.R15 = S.mem[(S.R12 + (52))] or 0
        -- 0x00046018 LW
        S.R14 = S.mem[(S.R5 + (144))] or 0
        -- 0x0004601c BEQ
        if S.R15 == S.R14 then S.pc = 0x46048 else S.pc = 0x46020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46014] = 3

EsoDoom.AotBlocks[0x46020] = function(S)
        -- 0x00046020 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46b0c else S.pc = 0x46024 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46020] = 1

EsoDoom.AotBlocks[0x46024] = function(S)
        -- 0x00046024 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00046028 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x0004602c BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46034 else S.pc = 0x46030 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46024] = 3

EsoDoom.AotBlocks[0x46028] = function(S)
        -- 0x00046028 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x0004602c BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46034 else S.pc = 0x46030 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46028] = 2

EsoDoom.AotBlocks[0x46030] = function(S)
        -- 0x00046030 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046034 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046038 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46040 else S.pc = 0x4603c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46030] = 3

EsoDoom.AotBlocks[0x46034] = function(S)
        -- 0x00046034 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046038 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46040 else S.pc = 0x4603c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46034] = 2

EsoDoom.AotBlocks[0x4603c] = function(S)
        -- 0x0004603c ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046040 SW
        S.mem[(S.R12 + (52))] = S.R15
        -- 0x00046044 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046048 BEQ
        if S.R9 == S.R0 then S.pc = 0x46080 else S.pc = 0x4604c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4603c] = 4

EsoDoom.AotBlocks[0x46040] = function(S)
        -- 0x00046040 SW
        S.mem[(S.R12 + (52))] = S.R15
        -- 0x00046044 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046048 BEQ
        if S.R9 == S.R0 then S.pc = 0x46080 else S.pc = 0x4604c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46040] = 3

EsoDoom.AotBlocks[0x46048] = function(S)
        -- 0x00046048 BEQ
        if S.R9 == S.R0 then S.pc = 0x46080 else S.pc = 0x4604c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46048] = 1

EsoDoom.AotBlocks[0x4604c] = function(S)
        -- 0x0004604c LW
        S.R15 = S.mem[(S.R12 + (56))] or 0
        -- 0x00046050 LW
        S.R14 = S.mem[(S.R5 + (148))] or 0
        -- 0x00046054 BEQ
        if S.R15 == S.R14 then S.pc = 0x46080 else S.pc = 0x46058 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4604c] = 3

EsoDoom.AotBlocks[0x46058] = function(S)
        -- 0x00046058 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46b04 else S.pc = 0x4605c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46058] = 1

EsoDoom.AotBlocks[0x4605c] = function(S)
        -- 0x0004605c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00046060 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046064 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4606c else S.pc = 0x46068 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4605c] = 3

EsoDoom.AotBlocks[0x46060] = function(S)
        -- 0x00046060 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046064 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4606c else S.pc = 0x46068 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46060] = 2

EsoDoom.AotBlocks[0x46068] = function(S)
        -- 0x00046068 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004606c ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046070 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46078 else S.pc = 0x46074 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46068] = 3

EsoDoom.AotBlocks[0x4606c] = function(S)
        -- 0x0004606c ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046070 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46078 else S.pc = 0x46074 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4606c] = 2

EsoDoom.AotBlocks[0x46074] = function(S)
        -- 0x00046074 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046078 SW
        S.mem[(S.R12 + (56))] = S.R15
        -- 0x0004607c ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046080 LW
        S.R14 = S.mem[(S.R12 + (60))] or 0
        -- 0x00046084 LW
        S.R15 = S.mem[(S.R5 + (152))] or 0
        -- 0x00046088 BEQ
        if S.R14 == S.R15 then S.pc = 0x460b4 else S.pc = 0x4608c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46074] = 6

EsoDoom.AotBlocks[0x46078] = function(S)
        -- 0x00046078 SW
        S.mem[(S.R12 + (56))] = S.R15
        -- 0x0004607c ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046080 LW
        S.R14 = S.mem[(S.R12 + (60))] or 0
        -- 0x00046084 LW
        S.R15 = S.mem[(S.R5 + (152))] or 0
        -- 0x00046088 BEQ
        if S.R14 == S.R15 then S.pc = 0x460b4 else S.pc = 0x4608c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46078] = 5

EsoDoom.AotBlocks[0x46080] = function(S)
        -- 0x00046080 LW
        S.R14 = S.mem[(S.R12 + (60))] or 0
        -- 0x00046084 LW
        S.R15 = S.mem[(S.R5 + (152))] or 0
        -- 0x00046088 BEQ
        if S.R14 == S.R15 then S.pc = 0x460b4 else S.pc = 0x4608c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46080] = 3

EsoDoom.AotBlocks[0x4608c] = function(S)
        -- 0x0004608c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46aec else S.pc = 0x46090 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4608c] = 1

EsoDoom.AotBlocks[0x46090] = function(S)
        -- 0x00046090 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00046094 ADDI
        S.R10 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046098 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x460a0 else S.pc = 0x4609c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46090] = 3

EsoDoom.AotBlocks[0x46094] = function(S)
        -- 0x00046094 ADDI
        S.R10 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046098 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x460a0 else S.pc = 0x4609c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46094] = 2

EsoDoom.AotBlocks[0x4609c] = function(S)
        -- 0x0004609c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000460a0 ADDI
        S.R10 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000460a4 BGE
        do local a = S.R10; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x460ac else S.pc = 0x460a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4609c] = 3

EsoDoom.AotBlocks[0x460a0] = function(S)
        -- 0x000460a0 ADDI
        S.R10 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000460a4 BGE
        do local a = S.R10; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x460ac else S.pc = 0x460a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x460a0] = 2

EsoDoom.AotBlocks[0x460a8] = function(S)
        -- 0x000460a8 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000460ac SW
        S.mem[(S.R12 + (60))] = S.R14
        -- 0x000460b0 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000460b4 BEQ
        if S.R31 == S.R0 then S.pc = 0x460bc else S.pc = 0x460b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x460a8] = 4

EsoDoom.AotBlocks[0x460ac] = function(S)
        -- 0x000460ac SW
        S.mem[(S.R12 + (60))] = S.R14
        -- 0x000460b0 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000460b4 BEQ
        if S.R31 == S.R0 then S.pc = 0x460bc else S.pc = 0x460b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x460ac] = 3

EsoDoom.AotBlocks[0x460b4] = function(S)
        -- 0x000460b4 BEQ
        if S.R31 == S.R0 then S.pc = 0x460bc else S.pc = 0x460b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x460b4] = 1

EsoDoom.AotBlocks[0x460b8] = function(S)
        -- 0x000460b8 LW
        S.R11 = S.mem[(S.R5 + (140))] or 0
        -- 0x000460bc BEQ
        if S.R7 == S.R0 then S.pc = 0x460c8 else S.pc = 0x460c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x460b8] = 2

EsoDoom.AotBlocks[0x460bc] = function(S)
        -- 0x000460bc BEQ
        if S.R7 == S.R0 then S.pc = 0x460c8 else S.pc = 0x460c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x460bc] = 1

EsoDoom.AotBlocks[0x460c0] = function(S)
        -- 0x000460c0 LW
        S.R14 = S.mem[(S.R5 + (144))] or 0
        -- 0x000460c4 ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x000460c8 BEQ
        if S.R9 == S.R0 then S.pc = 0x460d4 else S.pc = 0x460cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x460c0] = 3

EsoDoom.AotBlocks[0x460c8] = function(S)
        -- 0x000460c8 BEQ
        if S.R9 == S.R0 then S.pc = 0x460d4 else S.pc = 0x460cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x460c8] = 1

EsoDoom.AotBlocks[0x460cc] = function(S)
        -- 0x000460cc LW
        S.R14 = S.mem[(S.R5 + (148))] or 0
        -- 0x000460d0 ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x000460d4 SUB
        S.R15 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x000460d8 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000460dc BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46464 else S.pc = 0x460e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x460cc] = 5

EsoDoom.AotBlocks[0x460d4] = function(S)
        -- 0x000460d4 SUB
        S.R15 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x000460d8 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000460dc BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46464 else S.pc = 0x460e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x460d4] = 3

EsoDoom.AotBlocks[0x460e0] = function(S)
        -- 0x000460e0 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000460e4 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46468 else S.pc = 0x460e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x460e0] = 2

EsoDoom.AotBlocks[0x460e8] = function(S)
        -- 0x000460e8 SW
        S.mem[(S.R16 + (12))] = S.R14
        -- 0x000460ec BEQ
        if S.R28 == S.R0 then S.pc = 0x45f70 else S.pc = 0x460f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x460e8] = 2

EsoDoom.AotBlocks[0x460ec] = function(S)
        -- 0x000460ec BEQ
        if S.R28 == S.R0 then S.pc = 0x45f70 else S.pc = 0x460f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x460ec] = 1

EsoDoom.AotBlocks[0x460f0] = function(S)
        -- 0x000460f0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000460f4 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000460f8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000460fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x460f0] = 4

EsoDoom.AotBlocks[0x46100] = function(S)
        -- 0x00046100 LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00046104 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00046108 SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x0004610c BNE
        if S.R13 ~= S.R15 then S.pc = 0x4631c else S.pc = 0x46110 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46100] = 4

EsoDoom.AotBlocks[0x46110] = function(S)
        -- 0x00046110 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00046114 ADDI
        S.R14 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00046118 SW
        S.mem[(S.R3 + (696))] = S.R12
        -- 0x0004611c SW
        S.mem[(S.R3 + (684))] = S.R14
        -- 0x00046120 JAL
        S.pc = 0x45eec
        return
end
EsoDoom.AotBlockInsnCounts[0x46110] = 5

EsoDoom.AotBlocks[0x46124] = function(S)
        -- 0x00046124 LW
        S.R11 = S.mem[(S.R3 + (688))] or 0
        -- 0x00046128 BNE
        if S.R6 ~= S.R0 then S.pc = 0x463bc else S.pc = 0x4612c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46124] = 2

EsoDoom.AotBlocks[0x4612c] = function(S)
        -- 0x0004612c BNE
        if S.R17 ~= S.R0 then S.pc = 0x4642c else S.pc = 0x46130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4612c] = 1

EsoDoom.AotBlocks[0x46130] = function(S)
        -- 0x00046130 LW
        S.R29 = S.mem[(S.R11 + (108))] or 0
        -- 0x00046134 LUI
        S.R12 = 0x4cc000
        -- 0x00046138 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x0004613c ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x00046140 SW
        S.mem[(S.R12 + (40))] = S.R29
        -- 0x00046144 BEQ
        if S.R15 == S.R0 then S.pc = 0x46344 else S.pc = 0x46148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46130] = 6

EsoDoom.AotBlocks[0x46148] = function(S)
        -- 0x00046148 LW
        S.R15 = S.mem[(S.R11 + (112))] or 0
        -- 0x0004614c LUI
        S.R16 = 0x4cc000
        -- 0x00046150 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046154 SUB
        S.R29 = BitAnd((S.R15 - S.R29), 0xFFFFFFFF)
        -- 0x00046158 SW
        S.mem[(S.R12 + (44))] = S.R15
        -- 0x0004615c SW
        S.mem[(S.R16 + (8))] = S.R29
        -- 0x00046160 ADDI
        S.R28 = BitAnd((S.R11 + (120)), 0xFFFFFFFF)
        -- 0x00046164 LW
        S.R15 = S.mem[(S.R28 + (28))] or 0
        -- 0x00046168 SW
        S.mem[(S.R12 + (56))] = S.R15
        -- 0x0004616c LW
        S.R17 = S.mem[(S.R28 + (32))] or 0
        -- 0x00046170 SW
        S.mem[(S.R12 + (60))] = S.R17
        -- 0x00046174 LW
        S.R12 = S.mem[(S.R11 + (152))] or 0
        -- 0x00046178 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0004617c SW
        S.mem[(S.R16 + (12))] = S.R15
        -- 0x00046180 JAL
        S.pc = 0x45edc
        return
end
EsoDoom.AotBlockInsnCounts[0x46148] = 15

EsoDoom.AotBlocks[0x46164] = function(S)
        -- 0x00046164 LW
        S.R15 = S.mem[(S.R28 + (28))] or 0
        -- 0x00046168 SW
        S.mem[(S.R12 + (56))] = S.R15
        -- 0x0004616c LW
        S.R17 = S.mem[(S.R28 + (32))] or 0
        -- 0x00046170 SW
        S.mem[(S.R12 + (60))] = S.R17
        -- 0x00046174 LW
        S.R12 = S.mem[(S.R11 + (152))] or 0
        -- 0x00046178 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0004617c SW
        S.mem[(S.R16 + (12))] = S.R15
        -- 0x00046180 JAL
        S.pc = 0x45edc
        return
end
EsoDoom.AotBlockInsnCounts[0x46164] = 8

EsoDoom.AotBlocks[0x46174] = function(S)
        -- 0x00046174 LW
        S.R12 = S.mem[(S.R11 + (152))] or 0
        -- 0x00046178 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0004617c SW
        S.mem[(S.R16 + (12))] = S.R15
        -- 0x00046180 JAL
        S.pc = 0x45edc
        return
end
EsoDoom.AotBlockInsnCounts[0x46174] = 4

EsoDoom.AotBlocks[0x46184] = function(S)
        -- 0x00046184 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00046188 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004618c BEQ
        if S.R31 == S.R0 then S.pc = 0x461c4 else S.pc = 0x46190 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46184] = 3

EsoDoom.AotBlocks[0x46190] = function(S)
        -- 0x00046190 LW
        S.R14 = S.mem[(S.R17 + (0))] or 0
        -- 0x00046194 LW
        S.R8 = S.mem[(S.R6 + (0))] or 0
        -- 0x00046198 BEQ
        if S.R14 == S.R8 then S.pc = 0x461c4 else S.pc = 0x4619c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46190] = 3

EsoDoom.AotBlocks[0x4619c] = function(S)
        -- 0x0004619c BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x468ac else S.pc = 0x461a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4619c] = 1

EsoDoom.AotBlocks[0x461a0] = function(S)
        -- 0x000461a0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000461a4 ADDI
        S.R28 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000461a8 BGE
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x461b0 else S.pc = 0x461ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x461a0] = 3

EsoDoom.AotBlocks[0x461a4] = function(S)
        -- 0x000461a4 ADDI
        S.R28 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000461a8 BGE
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x461b0 else S.pc = 0x461ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x461a4] = 2

EsoDoom.AotBlocks[0x461ac] = function(S)
        -- 0x000461ac ADDI
        S.R14 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000461b0 ADDI
        S.R28 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000461b4 BGE
        do local a = S.R28; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x461bc else S.pc = 0x461b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x461ac] = 3

EsoDoom.AotBlocks[0x461b0] = function(S)
        -- 0x000461b0 ADDI
        S.R28 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000461b4 BGE
        do local a = S.R28; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x461bc else S.pc = 0x461b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x461b0] = 2

EsoDoom.AotBlocks[0x461b8] = function(S)
        -- 0x000461b8 ADDI
        S.R14 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000461bc SW
        S.mem[(S.R17 + (0))] = S.R14
        -- 0x000461c0 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000461c4 BEQ
        if S.R7 == S.R0 then S.pc = 0x461fc else S.pc = 0x461c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x461b8] = 4

EsoDoom.AotBlocks[0x461bc] = function(S)
        -- 0x000461bc SW
        S.mem[(S.R17 + (0))] = S.R14
        -- 0x000461c0 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000461c4 BEQ
        if S.R7 == S.R0 then S.pc = 0x461fc else S.pc = 0x461c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x461bc] = 3

EsoDoom.AotBlocks[0x461c4] = function(S)
        -- 0x000461c4 BEQ
        if S.R7 == S.R0 then S.pc = 0x461fc else S.pc = 0x461c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x461c4] = 1

EsoDoom.AotBlocks[0x461c8] = function(S)
        -- 0x000461c8 LW
        S.R14 = S.mem[(S.R17 + (4))] or 0
        -- 0x000461cc LW
        S.R8 = S.mem[(S.R6 + (4))] or 0
        -- 0x000461d0 BEQ
        if S.R14 == S.R8 then S.pc = 0x461fc else S.pc = 0x461d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x461c8] = 3

EsoDoom.AotBlocks[0x461d4] = function(S)
        -- 0x000461d4 BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x468a4 else S.pc = 0x461d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x461d4] = 1

EsoDoom.AotBlocks[0x461d8] = function(S)
        -- 0x000461d8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000461dc ADDI
        S.R28 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000461e0 BGE
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x461e8 else S.pc = 0x461e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x461d8] = 3

EsoDoom.AotBlocks[0x461dc] = function(S)
        -- 0x000461dc ADDI
        S.R28 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000461e0 BGE
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x461e8 else S.pc = 0x461e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x461dc] = 2

EsoDoom.AotBlocks[0x461e4] = function(S)
        -- 0x000461e4 ADDI
        S.R14 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000461e8 ADDI
        S.R28 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000461ec BGE
        do local a = S.R28; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x461f4 else S.pc = 0x461f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x461e4] = 3

EsoDoom.AotBlocks[0x461e8] = function(S)
        -- 0x000461e8 ADDI
        S.R28 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000461ec BGE
        do local a = S.R28; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x461f4 else S.pc = 0x461f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x461e8] = 2

EsoDoom.AotBlocks[0x461f0] = function(S)
        -- 0x000461f0 ADDI
        S.R14 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000461f4 SW
        S.mem[(S.R17 + (4))] = S.R14
        -- 0x000461f8 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000461fc BEQ
        if S.R9 == S.R0 then S.pc = 0x46234 else S.pc = 0x46200 end
        return
end
EsoDoom.AotBlockInsnCounts[0x461f0] = 4

EsoDoom.AotBlocks[0x461f4] = function(S)
        -- 0x000461f4 SW
        S.mem[(S.R17 + (4))] = S.R14
        -- 0x000461f8 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000461fc BEQ
        if S.R9 == S.R0 then S.pc = 0x46234 else S.pc = 0x46200 end
        return
end
EsoDoom.AotBlockInsnCounts[0x461f4] = 3

EsoDoom.AotBlocks[0x461fc] = function(S)
        -- 0x000461fc BEQ
        if S.R9 == S.R0 then S.pc = 0x46234 else S.pc = 0x46200 end
        return
end
EsoDoom.AotBlockInsnCounts[0x461fc] = 1

EsoDoom.AotBlocks[0x46200] = function(S)
        -- 0x00046200 LW
        S.R14 = S.mem[(S.R17 + (8))] or 0
        -- 0x00046204 LW
        S.R8 = S.mem[(S.R6 + (8))] or 0
        -- 0x00046208 BEQ
        if S.R14 == S.R8 then S.pc = 0x46234 else S.pc = 0x4620c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46200] = 3

EsoDoom.AotBlocks[0x4620c] = function(S)
        -- 0x0004620c BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x468b4 else S.pc = 0x46210 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4620c] = 1

EsoDoom.AotBlocks[0x46210] = function(S)
        -- 0x00046210 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00046214 ADDI
        S.R28 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046218 BGE
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46220 else S.pc = 0x4621c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46210] = 3

EsoDoom.AotBlocks[0x46214] = function(S)
        -- 0x00046214 ADDI
        S.R28 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046218 BGE
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46220 else S.pc = 0x4621c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46214] = 2

EsoDoom.AotBlocks[0x4621c] = function(S)
        -- 0x0004621c ADDI
        S.R14 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00046220 ADDI
        S.R28 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046224 BGE
        do local a = S.R28; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4622c else S.pc = 0x46228 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4621c] = 3

EsoDoom.AotBlocks[0x46220] = function(S)
        -- 0x00046220 ADDI
        S.R28 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046224 BGE
        do local a = S.R28; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4622c else S.pc = 0x46228 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46220] = 2

EsoDoom.AotBlocks[0x46228] = function(S)
        -- 0x00046228 ADDI
        S.R14 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004622c SW
        S.mem[(S.R17 + (8))] = S.R14
        -- 0x00046230 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046234 LW
        S.R8 = S.mem[(S.R6 + (12))] or 0
        -- 0x00046238 LW
        S.R14 = S.mem[(S.R17 + (12))] or 0
        -- 0x0004623c ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00046240 BEQ
        if S.R14 == S.R8 then S.pc = 0x4626c else S.pc = 0x46244 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46228] = 7

EsoDoom.AotBlocks[0x4622c] = function(S)
        -- 0x0004622c SW
        S.mem[(S.R17 + (8))] = S.R14
        -- 0x00046230 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046234 LW
        S.R8 = S.mem[(S.R6 + (12))] or 0
        -- 0x00046238 LW
        S.R14 = S.mem[(S.R17 + (12))] or 0
        -- 0x0004623c ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00046240 BEQ
        if S.R14 == S.R8 then S.pc = 0x4626c else S.pc = 0x46244 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4622c] = 6

EsoDoom.AotBlocks[0x46234] = function(S)
        -- 0x00046234 LW
        S.R8 = S.mem[(S.R6 + (12))] or 0
        -- 0x00046238 LW
        S.R14 = S.mem[(S.R17 + (12))] or 0
        -- 0x0004623c ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00046240 BEQ
        if S.R14 == S.R8 then S.pc = 0x4626c else S.pc = 0x46244 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46234] = 4

EsoDoom.AotBlocks[0x46244] = function(S)
        -- 0x00046244 BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4638c else S.pc = 0x46248 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46244] = 1

EsoDoom.AotBlocks[0x46248] = function(S)
        -- 0x00046248 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004624c ADDI
        S.R28 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046250 BGE
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46258 else S.pc = 0x46254 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46248] = 3

EsoDoom.AotBlocks[0x4624c] = function(S)
        -- 0x0004624c ADDI
        S.R28 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046250 BGE
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46258 else S.pc = 0x46254 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4624c] = 2

EsoDoom.AotBlocks[0x46254] = function(S)
        -- 0x00046254 ADDI
        S.R14 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00046258 ADDI
        S.R28 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x0004625c BGE
        do local a = S.R28; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46264 else S.pc = 0x46260 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46254] = 3

EsoDoom.AotBlocks[0x46258] = function(S)
        -- 0x00046258 ADDI
        S.R28 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x0004625c BGE
        do local a = S.R28; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46264 else S.pc = 0x46260 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46258] = 2

EsoDoom.AotBlocks[0x46260] = function(S)
        -- 0x00046260 ADDI
        S.R14 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00046264 SW
        S.mem[(S.R17 + (12))] = S.R14
        -- 0x00046268 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004626c BEQ
        if S.R31 == S.R0 then S.pc = 0x46380 else S.pc = 0x46270 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46260] = 4

EsoDoom.AotBlocks[0x46264] = function(S)
        -- 0x00046264 SW
        S.mem[(S.R17 + (12))] = S.R14
        -- 0x00046268 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004626c BEQ
        if S.R31 == S.R0 then S.pc = 0x46380 else S.pc = 0x46270 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46264] = 3

EsoDoom.AotBlocks[0x4626c] = function(S)
        -- 0x0004626c BEQ
        if S.R31 == S.R0 then S.pc = 0x46380 else S.pc = 0x46270 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4626c] = 1

EsoDoom.AotBlocks[0x46270] = function(S)
        -- 0x00046270 BEQ
        if S.R10 == S.R0 then S.pc = 0x468e8 else S.pc = 0x46274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46270] = 1

EsoDoom.AotBlocks[0x46274] = function(S)
        -- 0x00046274 LW
        S.R14 = S.mem[(S.R6 + (0))] or 0
        -- 0x00046278 BEQ
        if S.R7 == S.R0 then S.pc = 0x4628c else S.pc = 0x4627c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46274] = 2

EsoDoom.AotBlocks[0x4627c] = function(S)
        -- 0x0004627c ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046280 BEQ
        if S.R10 == S.R8 then S.pc = 0x463b4 else S.pc = 0x46284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4627c] = 2

EsoDoom.AotBlocks[0x46284] = function(S)
        -- 0x00046284 LW
        S.R8 = S.mem[(S.R6 + (4))] or 0
        -- 0x00046288 ADD
        S.R14 = BitAnd((S.R14 + S.R8), 0xFFFFFFFF)
        -- 0x0004628c BNE
        if S.R9 ~= S.R0 then S.pc = 0x46354 else S.pc = 0x46290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46284] = 3

EsoDoom.AotBlocks[0x4628c] = function(S)
        -- 0x0004628c BNE
        if S.R9 ~= S.R0 then S.pc = 0x46354 else S.pc = 0x46290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4628c] = 1

EsoDoom.AotBlocks[0x46290] = function(S)
        -- 0x00046290 LW
        S.R8 = S.mem[(S.R29 + (0))] or 0
        -- 0x00046294 ADD
        S.R14 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x00046298 SUB
        S.R14 = BitAnd((S.R14 - S.R8), 0xFFFFFFFF)
        -- 0x0004629c ADDI
        S.R8 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000462a0 BLT
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46314 else S.pc = 0x462a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46290] = 5

EsoDoom.AotBlocks[0x462a4] = function(S)
        -- 0x000462a4 ADDI
        S.R8 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000462a8 BGE
        do local a = S.R14; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x462b0 else S.pc = 0x462ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x462a4] = 2

EsoDoom.AotBlocks[0x462ac] = function(S)
        -- 0x000462ac ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000462b0 SW
        S.mem[(S.R30 + (0))] = S.R14
        -- 0x000462b4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000462b8 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x000462bc JAL
        S.pc = 0x45fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x462ac] = 5

EsoDoom.AotBlocks[0x462b0] = function(S)
        -- 0x000462b0 SW
        S.mem[(S.R30 + (0))] = S.R14
        -- 0x000462b4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000462b8 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x000462bc JAL
        S.pc = 0x45fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x462b0] = 4

EsoDoom.AotBlocks[0x462c0] = function(S)
        -- 0x000462c0 LW
        S.R11 = S.mem[(S.R3 + (688))] or 0
        -- 0x000462c4 LUI
        S.R12 = 0x4cc000
        -- 0x000462c8 ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x000462cc LW
        S.R6 = S.mem[(S.R11 + (20))] or 0
        -- 0x000462d0 SW
        S.mem[(S.R12 + (0))] = S.R6
        -- 0x000462d4 BEQ
        if S.R17 == S.R0 then S.pc = 0x46368 else S.pc = 0x462d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x462c0] = 6

EsoDoom.AotBlocks[0x462d8] = function(S)
        -- 0x000462d8 LW
        S.R16 = S.mem[(S.R11 + (24))] or 0
        -- 0x000462dc LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x000462e0 SW
        S.mem[(S.R12 + (4))] = S.R16
        -- 0x000462e4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x46950 else S.pc = 0x462e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x462d8] = 4

EsoDoom.AotBlocks[0x462e8] = function(S)
        -- 0x000462e8 LW
        S.R17 = S.mem[(S.R11 + (60))] or 0
        -- 0x000462ec LW
        S.R11 = S.mem[(S.R11 + (64))] or 0
        -- 0x000462f0 LUI
        S.R15 = 0x4cc000
        -- 0x000462f4 SUB
        S.R16 = BitAnd((S.R16 - S.R6), 0xFFFFFFFF)
        -- 0x000462f8 ADDI
        S.R15 = BitAnd((S.R15 + (-1748)), 0xFFFFFFFF)
        -- 0x000462fc SUB
        S.R6 = BitAnd((S.R17 - S.R11), 0xFFFFFFFF)
        -- 0x00046300 SW
        S.mem[(S.R15 + (0))] = S.R16
        -- 0x00046304 SW
        S.mem[(S.R12 + (16))] = S.R17
        -- 0x00046308 SW
        S.mem[(S.R15 + (4))] = S.R6
        -- 0x0004630c SW
        S.mem[(S.R12 + (20))] = S.R11
        -- 0x00046310 JAL
        S.pc = 0x45edc
        return
end
EsoDoom.AotBlockInsnCounts[0x462e8] = 11

EsoDoom.AotBlocks[0x46314] = function(S)
        -- 0x00046314 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046318 JAL
        S.pc = 0x462b0
        return
end
EsoDoom.AotBlockInsnCounts[0x46314] = 2

EsoDoom.AotBlocks[0x4631c] = function(S)
        -- 0x0004631c LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00046320 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046324 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00046328 ADDI
        S.R12 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x0004632c SW
        S.mem[(S.R3 + (696))] = S.R10
        -- 0x00046330 SW
        S.mem[(S.R3 + (684))] = S.R12
        -- 0x00046334 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45eec else S.pc = 0x46338 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4631c] = 7

EsoDoom.AotBlocks[0x46338] = function(S)
        -- 0x00046338 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004633c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00046340 JAL
        S.pc = 0x44474
        return
end
EsoDoom.AotBlockInsnCounts[0x46338] = 3

EsoDoom.AotBlocks[0x46344] = function(S)
        -- 0x00046344 SUB
        S.R29 = BitAnd((S.R0 - S.R29), 0xFFFFFFFF)
        -- 0x00046348 LUI
        S.R15 = 0x4cc000
        -- 0x0004634c SW
        S.mem[(S.R15 + (-1740))] = S.R29
        -- 0x00046350 JAL
        S.pc = 0x45edc
        return
end
EsoDoom.AotBlockInsnCounts[0x46344] = 4

EsoDoom.AotBlocks[0x46354] = function(S)
        -- 0x00046354 ADDI
        S.R8 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00046358 BEQ
        if S.R10 == S.R8 then S.pc = 0x46290 else S.pc = 0x4635c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46354] = 2

EsoDoom.AotBlocks[0x4635c] = function(S)
        -- 0x0004635c LW
        S.R8 = S.mem[(S.R6 + (8))] or 0
        -- 0x00046360 ADD
        S.R14 = BitAnd((S.R14 + S.R8), 0xFFFFFFFF)
        -- 0x00046364 JAL
        S.pc = 0x46290
        return
end
EsoDoom.AotBlockInsnCounts[0x4635c] = 3

EsoDoom.AotBlocks[0x46368] = function(S)
        -- 0x00046368 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x0004636c BNE
        if S.R15 ~= S.R0 then S.pc = 0x468bc else S.pc = 0x46370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46368] = 2

EsoDoom.AotBlocks[0x46370] = function(S)
        -- 0x00046370 SUB
        S.R6 = BitAnd((S.R0 - S.R6), 0xFFFFFFFF)
        -- 0x00046374 LUI
        S.R15 = 0x4cc000
        -- 0x00046378 SW
        S.mem[(S.R15 + (-1748))] = S.R6
        -- 0x0004637c JAL
        S.pc = 0x45edc
        return
end
EsoDoom.AotBlockInsnCounts[0x46370] = 4

EsoDoom.AotBlocks[0x46380] = function(S)
        -- 0x00046380 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046384 BEQ
        if S.R7 == S.R0 then S.pc = 0x4628c else S.pc = 0x46388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46380] = 2

EsoDoom.AotBlocks[0x46388] = function(S)
        -- 0x00046388 JAL
        S.pc = 0x4627c
        return
end
EsoDoom.AotBlockInsnCounts[0x46388] = 1

EsoDoom.AotBlocks[0x4638c] = function(S)
        -- 0x0004638c ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00046390 JAL
        S.pc = 0x4624c
        return
end
EsoDoom.AotBlockInsnCounts[0x4638c] = 2

EsoDoom.AotBlocks[0x46394] = function(S)
        -- 0x00046394 LW
        S.R11 = S.mem[(S.R3 + (688))] or 0
        -- 0x00046398 LUI
        S.R12 = 0x4cc000
        -- 0x0004639c LUI
        S.R16 = 0x4cc000
        -- 0x000463a0 LW
        S.R17 = S.mem[(S.R11 + (152))] or 0
        -- 0x000463a4 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x000463a8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000463ac SW
        S.mem[(S.R12 + (-1672))] = S.R17
        -- 0x000463b0 JAL
        S.pc = 0x46174
        return
end
EsoDoom.AotBlockInsnCounts[0x46394] = 8

EsoDoom.AotBlocks[0x463b4] = function(S)
        -- 0x000463b4 BNE
        if S.R9 ~= S.R0 then S.pc = 0x4635c else S.pc = 0x463b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x463b4] = 1

EsoDoom.AotBlocks[0x463b8] = function(S)
        -- 0x000463b8 JAL
        S.pc = 0x46290
        return
end
EsoDoom.AotBlockInsnCounts[0x463b8] = 1

EsoDoom.AotBlocks[0x463bc] = function(S)
        -- 0x000463bc LW
        S.R31 = S.mem[(S.R11 + (20))] or 0
        -- 0x000463c0 LUI
        S.R12 = 0x4cc000
        -- 0x000463c4 ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x000463c8 SW
        S.mem[(S.R12 + (0))] = S.R31
        -- 0x000463cc BNE
        if S.R17 ~= S.R0 then S.pc = 0x46678 else S.pc = 0x463d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x463bc] = 5

EsoDoom.AotBlocks[0x463d0] = function(S)
        -- 0x000463d0 LW
        S.R28 = S.mem[(S.R11 + (28))] or 0
        -- 0x000463d4 LW
        S.R16 = S.mem[(S.R15 + (12))] or 0
        -- 0x000463d8 SW
        S.mem[(S.R12 + (8))] = S.R28
        -- 0x000463dc BNE
        if S.R16 ~= S.R0 then S.pc = 0x4692c else S.pc = 0x463e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x463d0] = 4

EsoDoom.AotBlocks[0x463e0] = function(S)
        -- 0x000463e0 LUI
        S.R16 = 0x4cc000
        -- 0x000463e4 SUB
        S.R28 = BitAnd((S.R28 - S.R31), 0xFFFFFFFF)
        -- 0x000463e8 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x000463ec ADDI
        S.R11 = BitAnd((S.R11 + (80)), 0xFFFFFFFF)
        -- 0x000463f0 SW
        S.mem[(S.R16 + (0))] = S.R28
        -- 0x000463f4 LW
        S.R28 = S.mem[(S.R11 + (20))] or 0
        -- 0x000463f8 SW
        S.mem[(S.R12 + (32))] = S.R28
        -- 0x000463fc BEQ
        if S.R17 == S.R0 then S.pc = 0x46c10 else S.pc = 0x46400 end
        return
end
EsoDoom.AotBlockInsnCounts[0x463e0] = 8

EsoDoom.AotBlocks[0x463f4] = function(S)
        -- 0x000463f4 LW
        S.R28 = S.mem[(S.R11 + (20))] or 0
        -- 0x000463f8 SW
        S.mem[(S.R12 + (32))] = S.R28
        -- 0x000463fc BEQ
        if S.R17 == S.R0 then S.pc = 0x46c10 else S.pc = 0x46400 end
        return
end
EsoDoom.AotBlockInsnCounts[0x463f4] = 3

EsoDoom.AotBlocks[0x46400] = function(S)
        -- 0x00046400 LW
        S.R29 = S.mem[(S.R11 + (24))] or 0
        -- 0x00046404 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x00046408 SW
        S.mem[(S.R12 + (36))] = S.R29
        -- 0x0004640c LW
        S.R29 = S.mem[(S.R11 + (28))] or 0
        -- 0x00046410 SW
        S.mem[(S.R12 + (40))] = S.R29
        -- 0x00046414 BNE
        if S.R28 ~= S.R0 then S.pc = 0x469b0 else S.pc = 0x46418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46400] = 6

EsoDoom.AotBlocks[0x46418] = function(S)
        -- 0x00046418 BNE
        if S.R6 ~= S.R0 then S.pc = 0x46bf8 else S.pc = 0x4641c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46418] = 1

EsoDoom.AotBlocks[0x4641c] = function(S)
        -- 0x0004641c LW
        S.R15 = S.mem[(S.R11 + (24))] or 0
        -- 0x00046420 SUB
        S.R15 = BitAnd((S.R15 - S.R29), 0xFFFFFFFF)
        -- 0x00046424 SW
        S.mem[(S.R16 + (8))] = S.R15
        -- 0x00046428 JAL
        S.pc = 0x45edc
        return
end
EsoDoom.AotBlockInsnCounts[0x4641c] = 4

EsoDoom.AotBlocks[0x4642c] = function(S)
        -- 0x0004642c LW
        S.R29 = S.mem[(S.R11 + (64))] or 0
        -- 0x00046430 LW
        S.R28 = S.mem[(S.R11 + (68))] or 0
        -- 0x00046434 LUI
        S.R12 = 0x4cc000
        -- 0x00046438 LW
        S.R16 = S.mem[(S.R15 + (12))] or 0
        -- 0x0004643c ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x00046440 SW
        S.mem[(S.R12 + (20))] = S.R29
        -- 0x00046444 SW
        S.mem[(S.R12 + (24))] = S.R28
        -- 0x00046448 BNE
        if S.R16 ~= S.R0 then S.pc = 0x46b44 else S.pc = 0x4644c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4642c] = 8

EsoDoom.AotBlocks[0x4644c] = function(S)
        -- 0x0004644c LUI
        S.R16 = 0x4cc000
        -- 0x00046450 SUB
        S.R28 = BitAnd((S.R28 - S.R29), 0xFFFFFFFF)
        -- 0x00046454 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046458 ADDI
        S.R11 = BitAnd((S.R11 + (80)), 0xFFFFFFFF)
        -- 0x0004645c SW
        S.mem[(S.R16 + (4))] = S.R28
        -- 0x00046460 JAL
        S.pc = 0x46400
        return
end
EsoDoom.AotBlockInsnCounts[0x4644c] = 6

EsoDoom.AotBlocks[0x46464] = function(S)
        -- 0x00046464 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046468 SW
        S.mem[(S.R16 + (12))] = S.R15
        -- 0x0004646c JAL
        S.pc = 0x460ec
        return
end
EsoDoom.AotBlockInsnCounts[0x46464] = 3

EsoDoom.AotBlocks[0x46468] = function(S)
        -- 0x00046468 SW
        S.mem[(S.R16 + (12))] = S.R15
        -- 0x0004646c JAL
        S.pc = 0x460ec
        return
end
EsoDoom.AotBlockInsnCounts[0x46468] = 2

EsoDoom.AotBlocks[0x46470] = function(S)
        -- 0x00046470 LUI
        S.R12 = 0x4cc000
        -- 0x00046474 ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x00046478 LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x0004647c LW
        S.R10 = S.mem[(S.R5 + (20))] or 0
        -- 0x00046480 BEQ
        if S.R15 == S.R10 then S.pc = 0x464ac else S.pc = 0x46484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46470] = 5

EsoDoom.AotBlocks[0x46484] = function(S)
        -- 0x00046484 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46adc else S.pc = 0x46488 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46484] = 1

EsoDoom.AotBlocks[0x46488] = function(S)
        -- 0x00046488 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004648c ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046490 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46498 else S.pc = 0x46494 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46488] = 3

EsoDoom.AotBlocks[0x4648c] = function(S)
        -- 0x0004648c ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046490 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46498 else S.pc = 0x46494 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4648c] = 2

EsoDoom.AotBlocks[0x46494] = function(S)
        -- 0x00046494 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046498 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x0004649c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x464a4 else S.pc = 0x464a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46494] = 3

EsoDoom.AotBlocks[0x46498] = function(S)
        -- 0x00046498 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x0004649c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x464a4 else S.pc = 0x464a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46498] = 2

EsoDoom.AotBlocks[0x464a0] = function(S)
        -- 0x000464a0 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000464a4 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x000464a8 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000464ac BNE
        if S.R7 ~= S.R0 then S.pc = 0x464cc else S.pc = 0x464b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x464a0] = 4

EsoDoom.AotBlocks[0x464a4] = function(S)
        -- 0x000464a4 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x000464a8 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000464ac BNE
        if S.R7 ~= S.R0 then S.pc = 0x464cc else S.pc = 0x464b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x464a4] = 3

EsoDoom.AotBlocks[0x464ac] = function(S)
        -- 0x000464ac BNE
        if S.R7 ~= S.R0 then S.pc = 0x464cc else S.pc = 0x464b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x464ac] = 1

EsoDoom.AotBlocks[0x464b0] = function(S)
        -- 0x000464b0 BNE
        if S.R9 ~= S.R0 then S.pc = 0x46a64 else S.pc = 0x464b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x464b0] = 1

EsoDoom.AotBlocks[0x464b4] = function(S)
        -- 0x000464b4 ADDI
        S.R15 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000464b8 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46ca0 else S.pc = 0x464bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x464b4] = 2

EsoDoom.AotBlocks[0x464bc] = function(S)
        -- 0x000464bc LUI
        S.R15 = 0x4cc000
        -- 0x000464c0 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000464c4 SW
        S.mem[(S.R15 + (-1748))] = S.R14
        -- 0x000464c8 JAL
        S.pc = 0x460ec
        return
end
EsoDoom.AotBlockInsnCounts[0x464bc] = 4

EsoDoom.AotBlocks[0x464cc] = function(S)
        -- 0x000464cc LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x000464d0 LW
        S.R14 = S.mem[(S.R5 + (24))] or 0
        -- 0x000464d4 BEQ
        if S.R15 == S.R14 then S.pc = 0x46760 else S.pc = 0x464d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x464cc] = 3

EsoDoom.AotBlocks[0x464d8] = function(S)
        -- 0x000464d8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46afc else S.pc = 0x464dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x464d8] = 1

EsoDoom.AotBlocks[0x464dc] = function(S)
        -- 0x000464dc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000464e0 ADDI
        S.R16 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000464e4 BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x464ec else S.pc = 0x464e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x464dc] = 3

EsoDoom.AotBlocks[0x464e0] = function(S)
        -- 0x000464e0 ADDI
        S.R16 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000464e4 BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x464ec else S.pc = 0x464e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x464e0] = 2

EsoDoom.AotBlocks[0x464e8] = function(S)
        -- 0x000464e8 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000464ec ADDI
        S.R16 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000464f0 BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x464f8 else S.pc = 0x464f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x464e8] = 3

EsoDoom.AotBlocks[0x464ec] = function(S)
        -- 0x000464ec ADDI
        S.R16 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000464f0 BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x464f8 else S.pc = 0x464f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x464ec] = 2

EsoDoom.AotBlocks[0x464f4] = function(S)
        -- 0x000464f4 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000464f8 SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x000464fc BEQ
        if S.R9 == S.R0 then S.pc = 0x46c44 else S.pc = 0x46500 end
        return
end
EsoDoom.AotBlockInsnCounts[0x464f4] = 3

EsoDoom.AotBlocks[0x464f8] = function(S)
        -- 0x000464f8 SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x000464fc BEQ
        if S.R9 == S.R0 then S.pc = 0x46c44 else S.pc = 0x46500 end
        return
end
EsoDoom.AotBlockInsnCounts[0x464f8] = 2

EsoDoom.AotBlocks[0x46500] = function(S)
        -- 0x00046500 LW
        S.R15 = S.mem[(S.R12 + (8))] or 0
        -- 0x00046504 LW
        S.R16 = S.mem[(S.R5 + (28))] or 0
        -- 0x00046508 BEQ
        if S.R16 == S.R15 then S.pc = 0x4663c else S.pc = 0x4650c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46500] = 3

EsoDoom.AotBlocks[0x4650c] = function(S)
        -- 0x0004650c BLT
        do local a = S.R16; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46af4 else S.pc = 0x46510 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4650c] = 1

EsoDoom.AotBlocks[0x46510] = function(S)
        -- 0x00046510 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00046514 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046518 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46520 else S.pc = 0x4651c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46510] = 3

EsoDoom.AotBlocks[0x46514] = function(S)
        -- 0x00046514 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046518 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46520 else S.pc = 0x4651c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46514] = 2

EsoDoom.AotBlocks[0x4651c] = function(S)
        -- 0x0004651c ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046520 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046524 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4652c else S.pc = 0x46528 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4651c] = 3

EsoDoom.AotBlocks[0x46520] = function(S)
        -- 0x00046520 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046524 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4652c else S.pc = 0x46528 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46520] = 2

EsoDoom.AotBlocks[0x46528] = function(S)
        -- 0x00046528 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004652c SW
        S.mem[(S.R12 + (8))] = S.R15
        -- 0x00046530 BNE
        if S.R7 ~= S.R0 then S.pc = 0x46648 else S.pc = 0x46534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46528] = 3

EsoDoom.AotBlocks[0x4652c] = function(S)
        -- 0x0004652c SW
        S.mem[(S.R12 + (8))] = S.R15
        -- 0x00046530 BNE
        if S.R7 ~= S.R0 then S.pc = 0x46648 else S.pc = 0x46534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4652c] = 2

EsoDoom.AotBlocks[0x46534] = function(S)
        -- 0x00046534 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046538 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004653c ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00046540 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00046544 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046548 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46658 else S.pc = 0x4654c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46534] = 6

EsoDoom.AotBlocks[0x4653c] = function(S)
        -- 0x0004653c ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00046540 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00046544 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046548 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46658 else S.pc = 0x4654c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4653c] = 4

EsoDoom.AotBlocks[0x4654c] = function(S)
        -- 0x0004654c LUI
        S.R16 = 0x4cc000
        -- 0x00046550 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046554 SW
        S.mem[(S.R16 + (0))] = S.R14
        -- 0x00046558 BNE
        if S.R7 ~= S.R0 then S.pc = 0x4677c else S.pc = 0x4655c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4654c] = 4

EsoDoom.AotBlocks[0x4655c] = function(S)
        -- 0x0004655c LW
        S.R15 = S.mem[(S.R12 + (32))] or 0
        -- 0x00046560 LW
        S.R14 = S.mem[(S.R5 + (100))] or 0
        -- 0x00046564 BEQ
        if S.R15 == S.R14 then S.pc = 0x46c64 else S.pc = 0x46568 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4655c] = 3

EsoDoom.AotBlocks[0x46568] = function(S)
        -- 0x00046568 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46b1c else S.pc = 0x4656c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46568] = 1

EsoDoom.AotBlocks[0x4656c] = function(S)
        -- 0x0004656c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00046570 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046574 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4657c else S.pc = 0x46578 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4656c] = 3

EsoDoom.AotBlocks[0x46570] = function(S)
        -- 0x00046570 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046574 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4657c else S.pc = 0x46578 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46570] = 2

EsoDoom.AotBlocks[0x46578] = function(S)
        -- 0x00046578 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004657c ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046580 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46588 else S.pc = 0x46584 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46578] = 3

EsoDoom.AotBlocks[0x4657c] = function(S)
        -- 0x0004657c ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046580 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46588 else S.pc = 0x46584 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4657c] = 2

EsoDoom.AotBlocks[0x46584] = function(S)
        -- 0x00046584 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046588 SW
        S.mem[(S.R12 + (32))] = S.R15
        -- 0x0004658c BEQ
        if S.R7 == S.R0 then S.pc = 0x46ba0 else S.pc = 0x46590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46584] = 3

EsoDoom.AotBlocks[0x46588] = function(S)
        -- 0x00046588 SW
        S.mem[(S.R12 + (32))] = S.R15
        -- 0x0004658c BEQ
        if S.R7 == S.R0 then S.pc = 0x46ba0 else S.pc = 0x46590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46588] = 2

EsoDoom.AotBlocks[0x46590] = function(S)
        -- 0x00046590 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046594 LW
        S.R15 = S.mem[(S.R12 + (36))] or 0
        -- 0x00046598 LW
        S.R14 = S.mem[(S.R5 + (104))] or 0
        -- 0x0004659c ADDI
        S.R17 = BitAnd((S.R5 + (80)), 0xFFFFFFFF)
        -- 0x000465a0 BEQ
        if S.R15 == S.R14 then S.pc = 0x465cc else S.pc = 0x465a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46590] = 5

EsoDoom.AotBlocks[0x46594] = function(S)
        -- 0x00046594 LW
        S.R15 = S.mem[(S.R12 + (36))] or 0
        -- 0x00046598 LW
        S.R14 = S.mem[(S.R5 + (104))] or 0
        -- 0x0004659c ADDI
        S.R17 = BitAnd((S.R5 + (80)), 0xFFFFFFFF)
        -- 0x000465a0 BEQ
        if S.R15 == S.R14 then S.pc = 0x465cc else S.pc = 0x465a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46594] = 4

EsoDoom.AotBlocks[0x465a4] = function(S)
        -- 0x000465a4 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46b24 else S.pc = 0x465a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465a4] = 1

EsoDoom.AotBlocks[0x465a8] = function(S)
        -- 0x000465a8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000465ac ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000465b0 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x465b8 else S.pc = 0x465b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465a8] = 3

EsoDoom.AotBlocks[0x465ac] = function(S)
        -- 0x000465ac ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000465b0 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x465b8 else S.pc = 0x465b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465ac] = 2

EsoDoom.AotBlocks[0x465b4] = function(S)
        -- 0x000465b4 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000465b8 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000465bc BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x465c4 else S.pc = 0x465c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465b4] = 3

EsoDoom.AotBlocks[0x465b8] = function(S)
        -- 0x000465b8 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000465bc BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x465c4 else S.pc = 0x465c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465b8] = 2

EsoDoom.AotBlocks[0x465c0] = function(S)
        -- 0x000465c0 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000465c4 SW
        S.mem[(S.R12 + (36))] = S.R15
        -- 0x000465c8 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000465cc LW
        S.R15 = S.mem[(S.R12 + (40))] or 0
        -- 0x000465d0 LW
        S.R14 = S.mem[(S.R5 + (108))] or 0
        -- 0x000465d4 BEQ
        if S.R15 == S.R14 then S.pc = 0x46628 else S.pc = 0x465d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x465c0] = 6

EsoDoom.AotBlocks[0x465c4] = function(S)
        -- 0x000465c4 SW
        S.mem[(S.R12 + (36))] = S.R15
        -- 0x000465c8 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000465cc LW
        S.R15 = S.mem[(S.R12 + (40))] or 0
        -- 0x000465d0 LW
        S.R14 = S.mem[(S.R5 + (108))] or 0
        -- 0x000465d4 BEQ
        if S.R15 == S.R14 then S.pc = 0x46628 else S.pc = 0x465d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x465c4] = 5

EsoDoom.AotBlocks[0x465cc] = function(S)
        -- 0x000465cc LW
        S.R15 = S.mem[(S.R12 + (40))] or 0
        -- 0x000465d0 LW
        S.R14 = S.mem[(S.R5 + (108))] or 0
        -- 0x000465d4 BEQ
        if S.R15 == S.R14 then S.pc = 0x46628 else S.pc = 0x465d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x465cc] = 3

EsoDoom.AotBlocks[0x465d8] = function(S)
        -- 0x000465d8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46b2c else S.pc = 0x465dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465d8] = 1

EsoDoom.AotBlocks[0x465dc] = function(S)
        -- 0x000465dc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000465e0 ADDI
        S.R10 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000465e4 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x465ec else S.pc = 0x465e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465dc] = 3

EsoDoom.AotBlocks[0x465e0] = function(S)
        -- 0x000465e0 ADDI
        S.R10 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000465e4 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x465ec else S.pc = 0x465e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465e0] = 2

EsoDoom.AotBlocks[0x465e8] = function(S)
        -- 0x000465e8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000465ec ADDI
        S.R10 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000465f0 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x465f8 else S.pc = 0x465f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465e8] = 3

EsoDoom.AotBlocks[0x465ec] = function(S)
        -- 0x000465ec ADDI
        S.R10 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000465f0 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x465f8 else S.pc = 0x465f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465ec] = 2

EsoDoom.AotBlocks[0x465f4] = function(S)
        -- 0x000465f4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000465f8 SW
        S.mem[(S.R12 + (40))] = S.R15
        -- 0x000465fc BEQ
        if S.R31 == S.R0 then S.pc = 0x46604 else S.pc = 0x46600 end
        return
end
EsoDoom.AotBlockInsnCounts[0x465f4] = 3

EsoDoom.AotBlocks[0x465f8] = function(S)
        -- 0x000465f8 SW
        S.mem[(S.R12 + (40))] = S.R15
        -- 0x000465fc BEQ
        if S.R31 == S.R0 then S.pc = 0x46604 else S.pc = 0x46600 end
        return
end
EsoDoom.AotBlockInsnCounts[0x465f8] = 2

EsoDoom.AotBlocks[0x46600] = function(S)
        -- 0x00046600 LW
        S.R11 = S.mem[(S.R17 + (20))] or 0
        -- 0x00046604 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046608 BNE
        if S.R7 ~= S.R0 then S.pc = 0x46630 else S.pc = 0x4660c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46600] = 3

EsoDoom.AotBlocks[0x46604] = function(S)
        -- 0x00046604 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046608 BNE
        if S.R7 ~= S.R0 then S.pc = 0x46630 else S.pc = 0x4660c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46604] = 2

EsoDoom.AotBlocks[0x4660c] = function(S)
        -- 0x0004660c SUB
        S.R15 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00046610 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046614 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46754 else S.pc = 0x46618 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4660c] = 3

EsoDoom.AotBlocks[0x46618] = function(S)
        -- 0x00046618 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x0004661c BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46758 else S.pc = 0x46620 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46618] = 2

EsoDoom.AotBlocks[0x46620] = function(S)
        -- 0x00046620 SW
        S.mem[(S.R16 + (8))] = S.R14
        -- 0x00046624 JAL
        S.pc = 0x460ec
        return
end
EsoDoom.AotBlockInsnCounts[0x46620] = 2

EsoDoom.AotBlocks[0x46628] = function(S)
        -- 0x00046628 BEQ
        if S.R31 == S.R0 then S.pc = 0x46630 else S.pc = 0x4662c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46628] = 1

EsoDoom.AotBlocks[0x4662c] = function(S)
        -- 0x0004662c LW
        S.R11 = S.mem[(S.R5 + (100))] or 0
        -- 0x00046630 LW
        S.R15 = S.mem[(S.R17 + (24))] or 0
        -- 0x00046634 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00046638 JAL
        S.pc = 0x4660c
        return
end
EsoDoom.AotBlockInsnCounts[0x4662c] = 4

EsoDoom.AotBlocks[0x46630] = function(S)
        -- 0x00046630 LW
        S.R15 = S.mem[(S.R17 + (24))] or 0
        -- 0x00046634 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00046638 JAL
        S.pc = 0x4660c
        return
end
EsoDoom.AotBlockInsnCounts[0x46630] = 3

EsoDoom.AotBlocks[0x4663c] = function(S)
        -- 0x0004663c ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046640 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046644 JAL
        S.pc = 0x4653c
        return
end
EsoDoom.AotBlockInsnCounts[0x4663c] = 3

EsoDoom.AotBlocks[0x46648] = function(S)
        -- 0x00046648 LW
        S.R15 = S.mem[(S.R5 + (24))] or 0
        -- 0x0004664c ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046650 JAL
        S.pc = 0x4653c
        return
end
EsoDoom.AotBlockInsnCounts[0x46648] = 3

EsoDoom.AotBlocks[0x46654] = function(S)
        -- 0x00046654 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046658 LUI
        S.R16 = 0x4cc000
        -- 0x0004665c ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046660 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046664 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x468f8 else S.pc = 0x46668 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46654] = 5

EsoDoom.AotBlocks[0x46658] = function(S)
        -- 0x00046658 LUI
        S.R16 = 0x4cc000
        -- 0x0004665c ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046660 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046664 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x468f8 else S.pc = 0x46668 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46658] = 4

EsoDoom.AotBlocks[0x46668] = function(S)
        -- 0x00046668 SW
        S.mem[(S.R16 + (0))] = S.R14
        -- 0x0004666c BNE
        if S.R7 ~= S.R0 then S.pc = 0x4677c else S.pc = 0x46670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46668] = 2

EsoDoom.AotBlocks[0x4666c] = function(S)
        -- 0x0004666c BNE
        if S.R7 ~= S.R0 then S.pc = 0x4677c else S.pc = 0x46670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4666c] = 1

EsoDoom.AotBlocks[0x46670] = function(S)
        -- 0x00046670 BEQ
        if S.R9 == S.R0 then S.pc = 0x460ec else S.pc = 0x46674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46670] = 1

EsoDoom.AotBlocks[0x46674] = function(S)
        -- 0x00046674 JAL
        S.pc = 0x4655c
        return
end
EsoDoom.AotBlockInsnCounts[0x46674] = 1

EsoDoom.AotBlocks[0x46678] = function(S)
        -- 0x00046678 LW
        S.R16 = S.mem[(S.R11 + (24))] or 0
        -- 0x0004667c LW
        S.R28 = S.mem[(S.R11 + (28))] or 0
        -- 0x00046680 LW
        S.R29 = S.mem[(S.R15 + (12))] or 0
        -- 0x00046684 SW
        S.mem[(S.R12 + (4))] = S.R16
        -- 0x00046688 SW
        S.mem[(S.R12 + (8))] = S.R28
        -- 0x0004668c BNE
        if S.R29 ~= S.R0 then S.pc = 0x466d0 else S.pc = 0x46690 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46678] = 6

EsoDoom.AotBlocks[0x46690] = function(S)
        -- 0x00046690 LW
        S.R7 = S.mem[(S.R11 + (60))] or 0
        -- 0x00046694 LW
        S.R5 = S.mem[(S.R11 + (68))] or 0
        -- 0x00046698 ADD
        S.R16 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x0004669c LW
        S.R29 = S.mem[(S.R11 + (64))] or 0
        -- 0x000466a0 SUB
        S.R28 = BitAnd((S.R16 - S.R31), 0xFFFFFFFF)
        -- 0x000466a4 LUI
        S.R16 = 0x4cc000
        -- 0x000466a8 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x000466ac SW
        S.mem[(S.R16 + (0))] = S.R28
        -- 0x000466b0 ADD
        S.R28 = BitAnd((S.R5 + S.R7), 0xFFFFFFFF)
        -- 0x000466b4 SUB
        S.R28 = BitAnd((S.R28 - S.R29), 0xFFFFFFFF)
        -- 0x000466b8 SW
        S.mem[(S.R12 + (16))] = S.R7
        -- 0x000466bc SW
        S.mem[(S.R12 + (24))] = S.R5
        -- 0x000466c0 SW
        S.mem[(S.R16 + (4))] = S.R28
        -- 0x000466c4 SW
        S.mem[(S.R12 + (20))] = S.R29
        -- 0x000466c8 ADDI
        S.R11 = BitAnd((S.R11 + (80)), 0xFFFFFFFF)
        -- 0x000466cc JAL
        S.pc = 0x463f4
        return
end
EsoDoom.AotBlockInsnCounts[0x46690] = 16

EsoDoom.AotBlocks[0x466d0] = function(S)
        -- 0x000466d0 LW
        S.R5 = S.mem[(S.R11 + (68))] or 0
        -- 0x000466d4 ADD
        S.R28 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x000466d8 LW
        S.R16 = S.mem[(S.R11 + (60))] or 0
        -- 0x000466dc LW
        S.R7 = S.mem[(S.R11 + (72))] or 0
        -- 0x000466e0 SW
        S.mem[(S.R12 + (24))] = S.R5
        -- 0x000466e4 ADD
        S.R29 = BitAnd((S.R5 + S.R16), 0xFFFFFFFF)
        -- 0x000466e8 LW
        S.R5 = S.mem[(S.R11 + (32))] or 0
        -- 0x000466ec ADD
        S.R29 = BitAnd((S.R29 + S.R7), 0xFFFFFFFF)
        -- 0x000466f0 SW
        S.mem[(S.R12 + (28))] = S.R7
        -- 0x000466f4 LW
        S.R7 = S.mem[(S.R11 + (64))] or 0
        -- 0x000466f8 SW
        S.mem[(S.R12 + (16))] = S.R16
        -- 0x000466fc ADD
        S.R28 = BitAnd((S.R28 + S.R5), 0xFFFFFFFF)
        -- 0x00046700 LUI
        S.R16 = 0x4cc000
        -- 0x00046704 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046708 SUB
        S.R28 = BitAnd((S.R28 - S.R31), 0xFFFFFFFF)
        -- 0x0004670c SUB
        S.R29 = BitAnd((S.R29 - S.R7), 0xFFFFFFFF)
        -- 0x00046710 SW
        S.mem[(S.R12 + (20))] = S.R7
        -- 0x00046714 SW
        S.mem[(S.R16 + (4))] = S.R29
        -- 0x00046718 SW
        S.mem[(S.R16 + (0))] = S.R28
        -- 0x0004671c SW
        S.mem[(S.R12 + (12))] = S.R5
        -- 0x00046720 ADDI
        S.R11 = BitAnd((S.R11 + (80)), 0xFFFFFFFF)
        -- 0x00046724 JAL
        S.pc = 0x463f4
        return
end
EsoDoom.AotBlockInsnCounts[0x466d0] = 22

EsoDoom.AotBlocks[0x46728] = function(S)
        -- 0x00046728 LW
        S.R11 = S.mem[(S.R3 + (688))] or 0
        -- 0x0004672c LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x00046730 LUI
        S.R12 = 0x4cc000
        -- 0x00046734 LW
        S.R17 = S.mem[(S.R11 + (64))] or 0
        -- 0x00046738 ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x0004673c SW
        S.mem[(S.R12 + (20))] = S.R17
        -- 0x00046740 BNE
        if S.R15 ~= S.R0 then S.pc = 0x46900 else S.pc = 0x46744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46728] = 7

EsoDoom.AotBlocks[0x46744] = function(S)
        -- 0x00046744 SUB
        S.R17 = BitAnd((S.R0 - S.R17), 0xFFFFFFFF)
        -- 0x00046748 LUI
        S.R15 = 0x4cc000
        -- 0x0004674c SW
        S.mem[(S.R15 + (-1744))] = S.R17
        -- 0x00046750 JAL
        S.pc = 0x45edc
        return
end
EsoDoom.AotBlockInsnCounts[0x46744] = 4

EsoDoom.AotBlocks[0x46754] = function(S)
        -- 0x00046754 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046758 SW
        S.mem[(S.R16 + (8))] = S.R15
        -- 0x0004675c JAL
        S.pc = 0x460ec
        return
end
EsoDoom.AotBlockInsnCounts[0x46754] = 3

EsoDoom.AotBlocks[0x46758] = function(S)
        -- 0x00046758 SW
        S.mem[(S.R16 + (8))] = S.R15
        -- 0x0004675c JAL
        S.pc = 0x460ec
        return
end
EsoDoom.AotBlockInsnCounts[0x46758] = 2

EsoDoom.AotBlocks[0x46760] = function(S)
        -- 0x00046760 BNE
        if S.R9 ~= S.R0 then S.pc = 0x46b8c else S.pc = 0x46764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46760] = 1

EsoDoom.AotBlocks[0x46764] = function(S)
        -- 0x00046764 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00046768 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x0004676c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46658 else S.pc = 0x46770 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46764] = 3

EsoDoom.AotBlocks[0x46770] = function(S)
        -- 0x00046770 LUI
        S.R16 = 0x4cc000
        -- 0x00046774 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046778 SW
        S.mem[(S.R16 + (0))] = S.R14
        -- 0x0004677c LW
        S.R15 = S.mem[(S.R12 + (16))] or 0
        -- 0x00046780 LW
        S.R14 = S.mem[(S.R5 + (60))] or 0
        -- 0x00046784 BEQ
        if S.R15 == S.R14 then S.pc = 0x46c88 else S.pc = 0x46788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46770] = 6

EsoDoom.AotBlocks[0x4677c] = function(S)
        -- 0x0004677c LW
        S.R15 = S.mem[(S.R12 + (16))] or 0
        -- 0x00046780 LW
        S.R14 = S.mem[(S.R5 + (60))] or 0
        -- 0x00046784 BEQ
        if S.R15 == S.R14 then S.pc = 0x46c88 else S.pc = 0x46788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4677c] = 3

EsoDoom.AotBlocks[0x46788] = function(S)
        -- 0x00046788 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46b3c else S.pc = 0x4678c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46788] = 1

EsoDoom.AotBlocks[0x4678c] = function(S)
        -- 0x0004678c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00046790 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046794 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4679c else S.pc = 0x46798 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4678c] = 3

EsoDoom.AotBlocks[0x46790] = function(S)
        -- 0x00046790 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046794 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4679c else S.pc = 0x46798 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46790] = 2

EsoDoom.AotBlocks[0x46798] = function(S)
        -- 0x00046798 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004679c ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000467a0 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x467a8 else S.pc = 0x467a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46798] = 3

EsoDoom.AotBlocks[0x4679c] = function(S)
        -- 0x0004679c ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000467a0 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x467a8 else S.pc = 0x467a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4679c] = 2

EsoDoom.AotBlocks[0x467a4] = function(S)
        -- 0x000467a4 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000467a8 SW
        S.mem[(S.R12 + (16))] = S.R15
        -- 0x000467ac LW
        S.R10 = S.mem[(S.R5 + (64))] or 0
        -- 0x000467b0 LW
        S.R15 = S.mem[(S.R12 + (20))] or 0
        -- 0x000467b4 ADDI
        S.R6 = BitAnd((S.R5 + (40)), 0xFFFFFFFF)
        -- 0x000467b8 BEQ
        if S.R10 == S.R15 then S.pc = 0x4680c else S.pc = 0x467bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x467a4] = 6

EsoDoom.AotBlocks[0x467a8] = function(S)
        -- 0x000467a8 SW
        S.mem[(S.R12 + (16))] = S.R15
        -- 0x000467ac LW
        S.R10 = S.mem[(S.R5 + (64))] or 0
        -- 0x000467b0 LW
        S.R15 = S.mem[(S.R12 + (20))] or 0
        -- 0x000467b4 ADDI
        S.R6 = BitAnd((S.R5 + (40)), 0xFFFFFFFF)
        -- 0x000467b8 BEQ
        if S.R10 == S.R15 then S.pc = 0x4680c else S.pc = 0x467bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x467a8] = 5

EsoDoom.AotBlocks[0x467bc] = function(S)
        -- 0x000467bc BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46b34 else S.pc = 0x467c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x467bc] = 1

EsoDoom.AotBlocks[0x467c0] = function(S)
        -- 0x000467c0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000467c4 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000467c8 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x467d0 else S.pc = 0x467cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x467c0] = 3

EsoDoom.AotBlocks[0x467c4] = function(S)
        -- 0x000467c4 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000467c8 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x467d0 else S.pc = 0x467cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x467c4] = 2

EsoDoom.AotBlocks[0x467cc] = function(S)
        -- 0x000467cc ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000467d0 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000467d4 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x467dc else S.pc = 0x467d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x467cc] = 3

EsoDoom.AotBlocks[0x467d0] = function(S)
        -- 0x000467d0 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000467d4 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x467dc else S.pc = 0x467d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x467d0] = 2

EsoDoom.AotBlocks[0x467d8] = function(S)
        -- 0x000467d8 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000467dc SW
        S.mem[(S.R12 + (20))] = S.R15
        -- 0x000467e0 BNE
        if S.R9 ~= S.R0 then S.pc = 0x4689c else S.pc = 0x467e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x467d8] = 3

EsoDoom.AotBlocks[0x467dc] = function(S)
        -- 0x000467dc SW
        S.mem[(S.R12 + (20))] = S.R15
        -- 0x000467e0 BNE
        if S.R9 ~= S.R0 then S.pc = 0x4689c else S.pc = 0x467e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x467dc] = 2

EsoDoom.AotBlocks[0x467e4] = function(S)
        -- 0x000467e4 BEQ
        if S.R31 == S.R0 then S.pc = 0x46c38 else S.pc = 0x467e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x467e4] = 1

EsoDoom.AotBlocks[0x467e8] = function(S)
        -- 0x000467e8 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000467ec LW
        S.R11 = S.mem[(S.R6 + (20))] or 0
        -- 0x000467f0 SUB
        S.R10 = BitAnd((S.R11 - S.R10), 0xFFFFFFFF)
        -- 0x000467f4 ADDI
        S.R15 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000467f8 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46ad4 else S.pc = 0x467fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x467e8] = 5

EsoDoom.AotBlocks[0x467ec] = function(S)
        -- 0x000467ec LW
        S.R11 = S.mem[(S.R6 + (20))] or 0
        -- 0x000467f0 SUB
        S.R10 = BitAnd((S.R11 - S.R10), 0xFFFFFFFF)
        -- 0x000467f4 ADDI
        S.R15 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000467f8 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46ad4 else S.pc = 0x467fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x467ec] = 4

EsoDoom.AotBlocks[0x467f0] = function(S)
        -- 0x000467f0 SUB
        S.R10 = BitAnd((S.R11 - S.R10), 0xFFFFFFFF)
        -- 0x000467f4 ADDI
        S.R15 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000467f8 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46ad4 else S.pc = 0x467fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x467f0] = 3

EsoDoom.AotBlocks[0x467fc] = function(S)
        -- 0x000467fc ADDI
        S.R15 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046800 BLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46ad4 else S.pc = 0x46804 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x467fc] = 2

EsoDoom.AotBlocks[0x46804] = function(S)
        -- 0x00046804 SW
        S.mem[(S.R16 + (4))] = S.R10
        -- 0x00046808 JAL
        S.pc = 0x460ec
        return
end
EsoDoom.AotBlockInsnCounts[0x46804] = 2

EsoDoom.AotBlocks[0x4680c] = function(S)
        -- 0x0004680c ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046810 BEQ
        if S.R9 == S.R0 then S.pc = 0x467ec else S.pc = 0x46814 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4680c] = 2

EsoDoom.AotBlocks[0x46814] = function(S)
        -- 0x00046814 LW
        S.R15 = S.mem[(S.R12 + (24))] or 0
        -- 0x00046818 LW
        S.R14 = S.mem[(S.R6 + (28))] or 0
        -- 0x0004681c BEQ
        if S.R14 == S.R15 then S.pc = 0x46a88 else S.pc = 0x46820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46814] = 3

EsoDoom.AotBlocks[0x46820] = function(S)
        -- 0x00046820 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46b14 else S.pc = 0x46824 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46820] = 1

EsoDoom.AotBlocks[0x46824] = function(S)
        -- 0x00046824 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00046828 ADDI
        S.R17 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x0004682c BGE
        do local a = S.R15; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46834 else S.pc = 0x46830 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46824] = 3

EsoDoom.AotBlocks[0x46828] = function(S)
        -- 0x00046828 ADDI
        S.R17 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x0004682c BGE
        do local a = S.R15; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46834 else S.pc = 0x46830 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46828] = 2

EsoDoom.AotBlocks[0x46830] = function(S)
        -- 0x00046830 ADDI
        S.R15 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00046834 ADDI
        S.R17 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046838 BGE
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46840 else S.pc = 0x4683c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46830] = 3

EsoDoom.AotBlocks[0x46834] = function(S)
        -- 0x00046834 ADDI
        S.R17 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046838 BGE
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46840 else S.pc = 0x4683c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46834] = 2

EsoDoom.AotBlocks[0x4683c] = function(S)
        -- 0x0004683c ADDI
        S.R15 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00046840 SW
        S.mem[(S.R12 + (24))] = S.R15
        -- 0x00046844 BNE
        if S.R31 ~= S.R0 then S.pc = 0x4687c else S.pc = 0x46848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4683c] = 3

EsoDoom.AotBlocks[0x46840] = function(S)
        -- 0x00046840 SW
        S.mem[(S.R12 + (24))] = S.R15
        -- 0x00046844 BNE
        if S.R31 ~= S.R0 then S.pc = 0x4687c else S.pc = 0x46848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46840] = 2

EsoDoom.AotBlocks[0x46848] = function(S)
        -- 0x00046848 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x0004684c ADDI
        S.R15 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046850 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4685c else S.pc = 0x46854 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46848] = 3

EsoDoom.AotBlocks[0x46854] = function(S)
        -- 0x00046854 ADDI
        S.R15 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046858 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46ce0 else S.pc = 0x4685c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46854] = 2

EsoDoom.AotBlocks[0x4685c] = function(S)
        -- 0x0004685c SW
        S.mem[(S.R16 + (4))] = S.R15
        -- 0x00046860 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046864 BNE
        if S.R7 ~= S.R0 then S.pc = 0x46594 else S.pc = 0x46868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4685c] = 3

EsoDoom.AotBlocks[0x46864] = function(S)
        -- 0x00046864 BNE
        if S.R7 ~= S.R0 then S.pc = 0x46594 else S.pc = 0x46868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46864] = 1

EsoDoom.AotBlocks[0x46868] = function(S)
        -- 0x00046868 LW
        S.R15 = S.mem[(S.R12 + (40))] or 0
        -- 0x0004686c LW
        S.R14 = S.mem[(S.R5 + (108))] or 0
        -- 0x00046870 BEQ
        if S.R14 == S.R15 then S.pc = 0x4660c else S.pc = 0x46874 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46868] = 3

EsoDoom.AotBlocks[0x46874] = function(S)
        -- 0x00046874 ADDI
        S.R17 = BitAnd((S.R5 + (80)), 0xFFFFFFFF)
        -- 0x00046878 JAL
        S.pc = 0x465d8
        return
end
EsoDoom.AotBlockInsnCounts[0x46874] = 2

EsoDoom.AotBlocks[0x4687c] = function(S)
        -- 0x0004687c LW
        S.R15 = S.mem[(S.R6 + (20))] or 0
        -- 0x00046880 ADDI
        S.R17 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046884 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00046888 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0004688c BGE
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46ccc else S.pc = 0x46890 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4687c] = 5

EsoDoom.AotBlocks[0x46890] = function(S)
        -- 0x00046890 SW
        S.mem[(S.R16 + (4))] = S.R17
        -- 0x00046894 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046898 JAL
        S.pc = 0x4655c
        return
end
EsoDoom.AotBlockInsnCounts[0x46890] = 3

EsoDoom.AotBlocks[0x4689c] = function(S)
        -- 0x0004689c ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000468a0 JAL
        S.pc = 0x46814
        return
end
EsoDoom.AotBlockInsnCounts[0x4689c] = 2

EsoDoom.AotBlocks[0x468a4] = function(S)
        -- 0x000468a4 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000468a8 JAL
        S.pc = 0x461dc
        return
end
EsoDoom.AotBlockInsnCounts[0x468a4] = 2

EsoDoom.AotBlocks[0x468ac] = function(S)
        -- 0x000468ac ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000468b0 JAL
        S.pc = 0x461a4
        return
end
EsoDoom.AotBlockInsnCounts[0x468ac] = 2

EsoDoom.AotBlocks[0x468b4] = function(S)
        -- 0x000468b4 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000468b8 JAL
        S.pc = 0x46214
        return
end
EsoDoom.AotBlockInsnCounts[0x468b4] = 2

EsoDoom.AotBlocks[0x468bc] = function(S)
        -- 0x000468bc LW
        S.R17 = S.mem[(S.R11 + (32))] or 0
        -- 0x000468c0 LW
        S.R15 = S.mem[(S.R11 + (140))] or 0
        -- 0x000468c4 LW
        S.R28 = S.mem[(S.R11 + (152))] or 0
        -- 0x000468c8 LUI
        S.R16 = 0x4cc000
        -- 0x000468cc SUB
        S.R6 = BitAnd((S.R17 - S.R6), 0xFFFFFFFF)
        -- 0x000468d0 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x000468d4 SW
        S.mem[(S.R12 + (12))] = S.R17
        -- 0x000468d8 SW
        S.mem[(S.R16 + (0))] = S.R6
        -- 0x000468dc SW
        S.mem[(S.R12 + (48))] = S.R15
        -- 0x000468e0 SW
        S.mem[(S.R12 + (60))] = S.R28
        -- 0x000468e4 JAL
        S.pc = 0x46174
        return
end
EsoDoom.AotBlockInsnCounts[0x468bc] = 11

EsoDoom.AotBlocks[0x468e8] = function(S)
        -- 0x000468e8 BEQ
        if S.R7 == S.R0 then S.pc = 0x46a78 else S.pc = 0x468ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x468e8] = 1

EsoDoom.AotBlocks[0x468ec] = function(S)
        -- 0x000468ec LW
        S.R14 = S.mem[(S.R6 + (4))] or 0
        -- 0x000468f0 BNE
        if S.R9 ~= S.R0 then S.pc = 0x4635c else S.pc = 0x468f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x468ec] = 2

EsoDoom.AotBlocks[0x468f4] = function(S)
        -- 0x000468f4 JAL
        S.pc = 0x46290
        return
end
EsoDoom.AotBlockInsnCounts[0x468f4] = 1

EsoDoom.AotBlocks[0x468f8] = function(S)
        -- 0x000468f8 SW
        S.mem[(S.R16 + (0))] = S.R15
        -- 0x000468fc JAL
        S.pc = 0x4666c
        return
end
EsoDoom.AotBlockInsnCounts[0x468f8] = 2

EsoDoom.AotBlocks[0x46900] = function(S)
        -- 0x00046900 LW
        S.R6 = S.mem[(S.R11 + (72))] or 0
        -- 0x00046904 LW
        S.R15 = S.mem[(S.R11 + (144))] or 0
        -- 0x00046908 LW
        S.R28 = S.mem[(S.R11 + (152))] or 0
        -- 0x0004690c LUI
        S.R16 = 0x4cc000
        -- 0x00046910 SUB
        S.R17 = BitAnd((S.R6 - S.R17), 0xFFFFFFFF)
        -- 0x00046914 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046918 SW
        S.mem[(S.R12 + (28))] = S.R6
        -- 0x0004691c SW
        S.mem[(S.R16 + (4))] = S.R17
        -- 0x00046920 SW
        S.mem[(S.R12 + (52))] = S.R15
        -- 0x00046924 SW
        S.mem[(S.R12 + (60))] = S.R28
        -- 0x00046928 JAL
        S.pc = 0x46174
        return
end
EsoDoom.AotBlockInsnCounts[0x46900] = 11

EsoDoom.AotBlocks[0x4692c] = function(S)
        -- 0x0004692c LW
        S.R29 = S.mem[(S.R11 + (32))] or 0
        -- 0x00046930 LUI
        S.R16 = 0x4cc000
        -- 0x00046934 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046938 ADD
        S.R28 = BitAnd((S.R28 + S.R29), 0xFFFFFFFF)
        -- 0x0004693c SUB
        S.R28 = BitAnd((S.R28 - S.R31), 0xFFFFFFFF)
        -- 0x00046940 SW
        S.mem[(S.R12 + (12))] = S.R29
        -- 0x00046944 ADDI
        S.R11 = BitAnd((S.R11 + (80)), 0xFFFFFFFF)
        -- 0x00046948 SW
        S.mem[(S.R16 + (0))] = S.R28
        -- 0x0004694c JAL
        S.pc = 0x463f4
        return
end
EsoDoom.AotBlockInsnCounts[0x4692c] = 9

EsoDoom.AotBlocks[0x46950] = function(S)
        -- 0x00046950 LW
        S.R5 = S.mem[(S.R11 + (32))] or 0
        -- 0x00046954 LW
        S.R31 = S.mem[(S.R11 + (60))] or 0
        -- 0x00046958 LW
        S.R30 = S.mem[(S.R11 + (72))] or 0
        -- 0x0004695c LW
        S.R29 = S.mem[(S.R11 + (64))] or 0
        -- 0x00046960 LW
        S.R15 = S.mem[(S.R11 + (140))] or 0
        -- 0x00046964 LW
        S.R28 = S.mem[(S.R11 + (144))] or 0
        -- 0x00046968 ADD
        S.R16 = BitAnd((S.R16 + S.R5), 0xFFFFFFFF)
        -- 0x0004696c LW
        S.R7 = S.mem[(S.R11 + (152))] or 0
        -- 0x00046970 SUB
        S.R17 = BitAnd((S.R16 - S.R6), 0xFFFFFFFF)
        -- 0x00046974 LUI
        S.R16 = 0x4cc000
        -- 0x00046978 ADD
        S.R6 = BitAnd((S.R30 + S.R31), 0xFFFFFFFF)
        -- 0x0004697c ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046980 SUB
        S.R6 = BitAnd((S.R6 - S.R29), 0xFFFFFFFF)
        -- 0x00046984 SW
        S.mem[(S.R12 + (48))] = S.R15
        -- 0x00046988 SW
        S.mem[(S.R12 + (12))] = S.R5
        -- 0x0004698c SW
        S.mem[(S.R16 + (0))] = S.R17
        -- 0x00046990 SW
        S.mem[(S.R12 + (16))] = S.R31
        -- 0x00046994 SW
        S.mem[(S.R12 + (28))] = S.R30
        -- 0x00046998 SW
        S.mem[(S.R16 + (4))] = S.R6
        -- 0x0004699c SW
        S.mem[(S.R12 + (20))] = S.R29
        -- 0x000469a0 ADD
        S.R15 = BitAnd((S.R15 + S.R28), 0xFFFFFFFF)
        -- 0x000469a4 SW
        S.mem[(S.R12 + (52))] = S.R28
        -- 0x000469a8 SW
        S.mem[(S.R12 + (60))] = S.R7
        -- 0x000469ac JAL
        S.pc = 0x46174
        return
end
EsoDoom.AotBlockInsnCounts[0x46950] = 24

EsoDoom.AotBlocks[0x469b0] = function(S)
        -- 0x000469b0 LW
        S.R28 = S.mem[(S.R11 + (32))] or 0
        -- 0x000469b4 SW
        S.mem[(S.R12 + (44))] = S.R28
        -- 0x000469b8 BEQ
        if S.R6 == S.R0 then S.pc = 0x46b68 else S.pc = 0x469bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x469b0] = 3

EsoDoom.AotBlocks[0x469bc] = function(S)
        -- 0x000469bc LW
        S.R28 = S.mem[(S.R11 + (20))] or 0
        -- 0x000469c0 LW
        S.R31 = S.mem[(S.R11 + (24))] or 0
        -- 0x000469c4 ADD
        S.R28 = BitAnd((S.R28 + S.R31), 0xFFFFFFFF)
        -- 0x000469c8 LW
        S.R11 = S.mem[(S.R11 + (32))] or 0
        -- 0x000469cc ADD
        S.R11 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x000469d0 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x000469d4 SUB
        S.R15 = BitAnd((S.R11 - S.R29), 0xFFFFFFFF)
        -- 0x000469d8 SW
        S.mem[(S.R16 + (8))] = S.R15
        -- 0x000469dc BEQ
        if S.R28 == S.R0 then S.pc = 0x45edc else S.pc = 0x469e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x469bc] = 9

EsoDoom.AotBlocks[0x469c8] = function(S)
        -- 0x000469c8 LW
        S.R11 = S.mem[(S.R11 + (32))] or 0
        -- 0x000469cc ADD
        S.R11 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x000469d0 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x000469d4 SUB
        S.R15 = BitAnd((S.R11 - S.R29), 0xFFFFFFFF)
        -- 0x000469d8 SW
        S.mem[(S.R16 + (8))] = S.R15
        -- 0x000469dc BEQ
        if S.R28 == S.R0 then S.pc = 0x45edc else S.pc = 0x469e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x469c8] = 6

EsoDoom.AotBlocks[0x469d0] = function(S)
        -- 0x000469d0 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x000469d4 SUB
        S.R15 = BitAnd((S.R11 - S.R29), 0xFFFFFFFF)
        -- 0x000469d8 SW
        S.mem[(S.R16 + (8))] = S.R15
        -- 0x000469dc BEQ
        if S.R28 == S.R0 then S.pc = 0x45edc else S.pc = 0x469e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x469d0] = 4

EsoDoom.AotBlocks[0x469e0] = function(S)
        -- 0x000469e0 LW
        S.R11 = S.mem[(S.R3 + (688))] or 0
        -- 0x000469e4 ADDI
        S.R28 = BitAnd((S.R11 + (120)), 0xFFFFFFFF)
        -- 0x000469e8 BEQ
        if S.R6 == S.R0 then S.pc = 0x46a24 else S.pc = 0x469ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x469e0] = 3

EsoDoom.AotBlocks[0x469ec] = function(S)
        -- 0x000469ec LW
        S.R15 = S.mem[(S.R28 + (20))] or 0
        -- 0x000469f0 SW
        S.mem[(S.R12 + (48))] = S.R15
        -- 0x000469f4 BEQ
        if S.R17 == S.R0 then S.pc = 0x46a48 else S.pc = 0x469f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x469ec] = 3

EsoDoom.AotBlocks[0x469f8] = function(S)
        -- 0x000469f8 LW
        S.R15 = S.mem[(S.R28 + (24))] or 0
        -- 0x000469fc SW
        S.mem[(S.R12 + (52))] = S.R15
        -- 0x00046a00 LW
        S.R15 = S.mem[(S.R28 + (28))] or 0
        -- 0x00046a04 SW
        S.mem[(S.R12 + (56))] = S.R15
        -- 0x00046a08 LW
        S.R17 = S.mem[(S.R28 + (32))] or 0
        -- 0x00046a0c SW
        S.mem[(S.R12 + (60))] = S.R17
        -- 0x00046a10 LW
        S.R17 = S.mem[(S.R28 + (20))] or 0
        -- 0x00046a14 LW
        S.R12 = S.mem[(S.R28 + (24))] or 0
        -- 0x00046a18 ADD
        S.R12 = BitAnd((S.R17 + S.R12), 0xFFFFFFFF)
        -- 0x00046a1c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00046a20 JAL
        S.pc = 0x46174
        return
end
EsoDoom.AotBlockInsnCounts[0x469f8] = 11

EsoDoom.AotBlocks[0x46a14] = function(S)
        -- 0x00046a14 LW
        S.R12 = S.mem[(S.R28 + (24))] or 0
        -- 0x00046a18 ADD
        S.R12 = BitAnd((S.R17 + S.R12), 0xFFFFFFFF)
        -- 0x00046a1c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00046a20 JAL
        S.pc = 0x46174
        return
end
EsoDoom.AotBlockInsnCounts[0x46a14] = 4

EsoDoom.AotBlocks[0x46a24] = function(S)
        -- 0x00046a24 BEQ
        if S.R17 == S.R0 then S.pc = 0x46164 else S.pc = 0x46a28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46a24] = 1

EsoDoom.AotBlocks[0x46a28] = function(S)
        -- 0x00046a28 LW
        S.R15 = S.mem[(S.R28 + (24))] or 0
        -- 0x00046a2c ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046a30 SW
        S.mem[(S.R12 + (52))] = S.R15
        -- 0x00046a34 LW
        S.R15 = S.mem[(S.R28 + (28))] or 0
        -- 0x00046a38 SW
        S.mem[(S.R12 + (56))] = S.R15
        -- 0x00046a3c LW
        S.R6 = S.mem[(S.R28 + (32))] or 0
        -- 0x00046a40 SW
        S.mem[(S.R12 + (60))] = S.R6
        -- 0x00046a44 JAL
        S.pc = 0x46a14
        return
end
EsoDoom.AotBlockInsnCounts[0x46a28] = 8

EsoDoom.AotBlocks[0x46a48] = function(S)
        -- 0x00046a48 LW
        S.R15 = S.mem[(S.R28 + (28))] or 0
        -- 0x00046a4c SW
        S.mem[(S.R12 + (56))] = S.R15
        -- 0x00046a50 LW
        S.R17 = S.mem[(S.R28 + (32))] or 0
        -- 0x00046a54 SW
        S.mem[(S.R12 + (60))] = S.R17
        -- 0x00046a58 LW
        S.R12 = S.mem[(S.R28 + (20))] or 0
        -- 0x00046a5c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00046a60 JAL
        S.pc = 0x46174
        return
end
EsoDoom.AotBlockInsnCounts[0x46a48] = 7

EsoDoom.AotBlocks[0x46a64] = function(S)
        -- 0x00046a64 LW
        S.R15 = S.mem[(S.R12 + (8))] or 0
        -- 0x00046a68 LW
        S.R16 = S.mem[(S.R5 + (28))] or 0
        -- 0x00046a6c BNE
        if S.R16 ~= S.R15 then S.pc = 0x4650c else S.pc = 0x46a70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46a64] = 3

EsoDoom.AotBlocks[0x46a70] = function(S)
        -- 0x00046a70 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046a74 JAL
        S.pc = 0x4653c
        return
end
EsoDoom.AotBlockInsnCounts[0x46a70] = 2

EsoDoom.AotBlocks[0x46a78] = function(S)
        -- 0x00046a78 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00046a7c BEQ
        if S.R9 == S.R0 then S.pc = 0x46290 else S.pc = 0x46a80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46a78] = 2

EsoDoom.AotBlocks[0x46a80] = function(S)
        -- 0x00046a80 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046a84 JAL
        S.pc = 0x4635c
        return
end
EsoDoom.AotBlockInsnCounts[0x46a80] = 2

EsoDoom.AotBlocks[0x46a88] = function(S)
        -- 0x00046a88 BEQ
        if S.R31 == S.R0 then S.pc = 0x46b70 else S.pc = 0x46a8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46a88] = 1

EsoDoom.AotBlocks[0x46a8c] = function(S)
        -- 0x00046a8c LW
        S.R15 = S.mem[(S.R6 + (20))] or 0
        -- 0x00046a90 ADDI
        S.R17 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046a94 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00046a98 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00046a9c BGE
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46be0 else S.pc = 0x46aa0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46a8c] = 5

EsoDoom.AotBlocks[0x46aa0] = function(S)
        -- 0x00046aa0 SW
        S.mem[(S.R16 + (4))] = S.R17
        -- 0x00046aa4 JAL
        S.pc = 0x4655c
        return
end
EsoDoom.AotBlockInsnCounts[0x46aa0] = 2

EsoDoom.AotBlocks[0x46aa8] = function(S)
        -- 0x00046aa8 LUI
        S.R12 = 0x4cc000
        -- 0x00046aac ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x00046ab0 LW
        S.R15 = S.mem[(S.R12 + (20))] or 0
        -- 0x00046ab4 LW
        S.R10 = S.mem[(S.R5 + (64))] or 0
        -- 0x00046ab8 LUI
        S.R16 = 0x4cc000
        -- 0x00046abc ADDI
        S.R6 = BitAnd((S.R5 + (40)), 0xFFFFFFFF)
        -- 0x00046ac0 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046ac4 BNE
        if S.R10 ~= S.R15 then S.pc = 0x467bc else S.pc = 0x46ac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46aa8] = 8

EsoDoom.AotBlocks[0x46ac8] = function(S)
        -- 0x00046ac8 BNE
        if S.R9 ~= S.R0 then S.pc = 0x46814 else S.pc = 0x46acc end
        return
end
EsoDoom.AotBlockInsnCounts[0x46ac8] = 1

EsoDoom.AotBlocks[0x46acc] = function(S)
        -- 0x00046acc ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00046ad0 JAL
        S.pc = 0x467f0
        return
end
EsoDoom.AotBlockInsnCounts[0x46acc] = 2

EsoDoom.AotBlocks[0x46ad4] = function(S)
        -- 0x00046ad4 SW
        S.mem[(S.R16 + (4))] = S.R15
        -- 0x00046ad8 JAL
        S.pc = 0x460ec
        return
end
EsoDoom.AotBlockInsnCounts[0x46ad4] = 2

EsoDoom.AotBlocks[0x46adc] = function(S)
        -- 0x00046adc ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046ae0 JAL
        S.pc = 0x4648c
        return
end
EsoDoom.AotBlockInsnCounts[0x46adc] = 2

EsoDoom.AotBlocks[0x46ae4] = function(S)
        -- 0x00046ae4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046ae8 JAL
        S.pc = 0x45ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x46ae4] = 2

EsoDoom.AotBlocks[0x46aec] = function(S)
        -- 0x00046aec ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00046af0 JAL
        S.pc = 0x46094
        return
end
EsoDoom.AotBlockInsnCounts[0x46aec] = 2

EsoDoom.AotBlocks[0x46af4] = function(S)
        -- 0x00046af4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046af8 JAL
        S.pc = 0x46514
        return
end
EsoDoom.AotBlockInsnCounts[0x46af4] = 2

EsoDoom.AotBlocks[0x46afc] = function(S)
        -- 0x00046afc ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046b00 JAL
        S.pc = 0x464e0
        return
end
EsoDoom.AotBlockInsnCounts[0x46afc] = 2

EsoDoom.AotBlocks[0x46b04] = function(S)
        -- 0x00046b04 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046b08 JAL
        S.pc = 0x46060
        return
end
EsoDoom.AotBlockInsnCounts[0x46b04] = 2

EsoDoom.AotBlocks[0x46b0c] = function(S)
        -- 0x00046b0c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046b10 JAL
        S.pc = 0x46028
        return
end
EsoDoom.AotBlockInsnCounts[0x46b0c] = 2

EsoDoom.AotBlocks[0x46b14] = function(S)
        -- 0x00046b14 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046b18 JAL
        S.pc = 0x46828
        return
end
EsoDoom.AotBlockInsnCounts[0x46b14] = 2

EsoDoom.AotBlocks[0x46b1c] = function(S)
        -- 0x00046b1c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046b20 JAL
        S.pc = 0x46570
        return
end
EsoDoom.AotBlockInsnCounts[0x46b1c] = 2

EsoDoom.AotBlocks[0x46b24] = function(S)
        -- 0x00046b24 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046b28 JAL
        S.pc = 0x465ac
        return
end
EsoDoom.AotBlockInsnCounts[0x46b24] = 2

EsoDoom.AotBlocks[0x46b2c] = function(S)
        -- 0x00046b2c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046b30 JAL
        S.pc = 0x465e0
        return
end
EsoDoom.AotBlockInsnCounts[0x46b2c] = 2

EsoDoom.AotBlocks[0x46b34] = function(S)
        -- 0x00046b34 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046b38 JAL
        S.pc = 0x467c4
        return
end
EsoDoom.AotBlockInsnCounts[0x46b34] = 2

EsoDoom.AotBlocks[0x46b3c] = function(S)
        -- 0x00046b3c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046b40 JAL
        S.pc = 0x46790
        return
end
EsoDoom.AotBlockInsnCounts[0x46b3c] = 2

EsoDoom.AotBlocks[0x46b44] = function(S)
        -- 0x00046b44 LW
        S.R31 = S.mem[(S.R11 + (72))] or 0
        -- 0x00046b48 LUI
        S.R16 = 0x4cc000
        -- 0x00046b4c ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046b50 ADD
        S.R28 = BitAnd((S.R28 + S.R31), 0xFFFFFFFF)
        -- 0x00046b54 SUB
        S.R28 = BitAnd((S.R28 - S.R29), 0xFFFFFFFF)
        -- 0x00046b58 SW
        S.mem[(S.R12 + (28))] = S.R31
        -- 0x00046b5c ADDI
        S.R11 = BitAnd((S.R11 + (80)), 0xFFFFFFFF)
        -- 0x00046b60 SW
        S.mem[(S.R16 + (4))] = S.R28
        -- 0x00046b64 JAL
        S.pc = 0x46400
        return
end
EsoDoom.AotBlockInsnCounts[0x46b44] = 9

EsoDoom.AotBlocks[0x46b68] = function(S)
        -- 0x00046b68 LW
        S.R28 = S.mem[(S.R11 + (24))] or 0
        -- 0x00046b6c JAL
        S.pc = 0x469c8
        return
end
EsoDoom.AotBlockInsnCounts[0x46b68] = 2

EsoDoom.AotBlocks[0x46b70] = function(S)
        -- 0x00046b70 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00046b74 ADDI
        S.R15 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046b78 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46b84 else S.pc = 0x46b7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46b70] = 3

EsoDoom.AotBlocks[0x46b7c] = function(S)
        -- 0x00046b7c ADDI
        S.R15 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046b80 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46c80 else S.pc = 0x46b84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46b7c] = 2

EsoDoom.AotBlocks[0x46b84] = function(S)
        -- 0x00046b84 SW
        S.mem[(S.R16 + (4))] = S.R15
        -- 0x00046b88 JAL
        S.pc = 0x46864
        return
end
EsoDoom.AotBlockInsnCounts[0x46b84] = 2

EsoDoom.AotBlocks[0x46b8c] = function(S)
        -- 0x00046b8c LW
        S.R15 = S.mem[(S.R12 + (8))] or 0
        -- 0x00046b90 LW
        S.R16 = S.mem[(S.R5 + (28))] or 0
        -- 0x00046b94 BNE
        if S.R16 ~= S.R15 then S.pc = 0x4650c else S.pc = 0x46b98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46b8c] = 3

EsoDoom.AotBlocks[0x46b98] = function(S)
        -- 0x00046b98 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046b9c JAL
        S.pc = 0x4653c
        return
end
EsoDoom.AotBlockInsnCounts[0x46b98] = 2

EsoDoom.AotBlocks[0x46ba0] = function(S)
        -- 0x00046ba0 LW
        S.R15 = S.mem[(S.R12 + (40))] or 0
        -- 0x00046ba4 LW
        S.R14 = S.mem[(S.R5 + (108))] or 0
        -- 0x00046ba8 ADDI
        S.R17 = BitAnd((S.R5 + (80)), 0xFFFFFFFF)
        -- 0x00046bac BNE
        if S.R14 ~= S.R15 then S.pc = 0x465d8 else S.pc = 0x46bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46ba0] = 4

EsoDoom.AotBlocks[0x46bb0] = function(S)
        -- 0x00046bb0 LW
        S.R11 = S.mem[(S.R17 + (20))] or 0
        -- 0x00046bb4 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046bb8 JAL
        S.pc = 0x4660c
        return
end
EsoDoom.AotBlockInsnCounts[0x46bb0] = 3

EsoDoom.AotBlocks[0x46bbc] = function(S)
        -- 0x00046bbc LUI
        S.R12 = 0x4cc000
        -- 0x00046bc0 ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x00046bc4 LW
        S.R15 = S.mem[(S.R12 + (40))] or 0
        -- 0x00046bc8 LW
        S.R14 = S.mem[(S.R5 + (108))] or 0
        -- 0x00046bcc LUI
        S.R16 = 0x4cc000
        -- 0x00046bd0 BEQ
        if S.R14 == S.R15 then S.pc = 0x46bf0 else S.pc = 0x46bd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46bbc] = 6

EsoDoom.AotBlocks[0x46bd4] = function(S)
        -- 0x00046bd4 ADDI
        S.R17 = BitAnd((S.R5 + (80)), 0xFFFFFFFF)
        -- 0x00046bd8 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046bdc JAL
        S.pc = 0x465d8
        return
end
EsoDoom.AotBlockInsnCounts[0x46bd4] = 3

EsoDoom.AotBlocks[0x46be0] = function(S)
        -- 0x00046be0 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046be4 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46cb4 else S.pc = 0x46be8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46be0] = 2

EsoDoom.AotBlocks[0x46be8] = function(S)
        -- 0x00046be8 SW
        S.mem[(S.R16 + (4))] = S.R14
        -- 0x00046bec JAL
        S.pc = 0x4655c
        return
end
EsoDoom.AotBlockInsnCounts[0x46be8] = 2

EsoDoom.AotBlocks[0x46bf0] = function(S)
        -- 0x00046bf0 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046bf4 JAL
        S.pc = 0x4660c
        return
end
EsoDoom.AotBlockInsnCounts[0x46bf0] = 2

EsoDoom.AotBlocks[0x46bf8] = function(S)
        -- 0x00046bf8 LW
        S.R15 = S.mem[(S.R11 + (20))] or 0
        -- 0x00046bfc LW
        S.R12 = S.mem[(S.R11 + (24))] or 0
        -- 0x00046c00 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00046c04 SUB
        S.R15 = BitAnd((S.R15 - S.R29), 0xFFFFFFFF)
        -- 0x00046c08 SW
        S.mem[(S.R16 + (8))] = S.R15
        -- 0x00046c0c JAL
        S.pc = 0x45edc
        return
end
EsoDoom.AotBlockInsnCounts[0x46bf8] = 6

EsoDoom.AotBlocks[0x46c10] = function(S)
        -- 0x00046c10 LW
        S.R29 = S.mem[(S.R11 + (28))] or 0
        -- 0x00046c14 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x00046c18 SW
        S.mem[(S.R12 + (40))] = S.R29
        -- 0x00046c1c BEQ
        if S.R28 == S.R0 then S.pc = 0x46c30 else S.pc = 0x46c20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46c10] = 4

EsoDoom.AotBlocks[0x46c20] = function(S)
        -- 0x00046c20 LW
        S.R28 = S.mem[(S.R11 + (32))] or 0
        -- 0x00046c24 SW
        S.mem[(S.R12 + (44))] = S.R28
        -- 0x00046c28 LW
        S.R28 = S.mem[(S.R11 + (20))] or 0
        -- 0x00046c2c JAL
        S.pc = 0x469c8
        return
end
EsoDoom.AotBlockInsnCounts[0x46c20] = 4

EsoDoom.AotBlocks[0x46c30] = function(S)
        -- 0x00046c30 LW
        S.R11 = S.mem[(S.R11 + (20))] or 0
        -- 0x00046c34 JAL
        S.pc = 0x469d0
        return
end
EsoDoom.AotBlockInsnCounts[0x46c30] = 2

EsoDoom.AotBlocks[0x46c38] = function(S)
        -- 0x00046c38 ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046c3c ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00046c40 JAL
        S.pc = 0x467f0
        return
end
EsoDoom.AotBlockInsnCounts[0x46c38] = 3

EsoDoom.AotBlocks[0x46c44] = function(S)
        -- 0x00046c44 SUB
        S.R15 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00046c48 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046c4c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46654 else S.pc = 0x46c50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46c44] = 3

EsoDoom.AotBlocks[0x46c50] = function(S)
        -- 0x00046c50 LUI
        S.R16 = 0x4cc000
        -- 0x00046c54 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046c58 SW
        S.mem[(S.R16 + (0))] = S.R14
        -- 0x00046c5c ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046c60 JAL
        S.pc = 0x4677c
        return
end
EsoDoom.AotBlockInsnCounts[0x46c50] = 5

EsoDoom.AotBlocks[0x46c64] = function(S)
        -- 0x00046c64 BNE
        if S.R7 ~= S.R0 then S.pc = 0x46594 else S.pc = 0x46c68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46c64] = 1

EsoDoom.AotBlocks[0x46c68] = function(S)
        -- 0x00046c68 LW
        S.R15 = S.mem[(S.R12 + (40))] or 0
        -- 0x00046c6c LW
        S.R14 = S.mem[(S.R5 + (108))] or 0
        -- 0x00046c70 ADDI
        S.R17 = BitAnd((S.R5 + (80)), 0xFFFFFFFF)
        -- 0x00046c74 BNE
        if S.R15 ~= S.R14 then S.pc = 0x465d8 else S.pc = 0x46c78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46c68] = 4

EsoDoom.AotBlocks[0x46c78] = function(S)
        -- 0x00046c78 LW
        S.R11 = S.mem[(S.R17 + (20))] or 0
        -- 0x00046c7c JAL
        S.pc = 0x4660c
        return
end
EsoDoom.AotBlockInsnCounts[0x46c78] = 2

EsoDoom.AotBlocks[0x46c80] = function(S)
        -- 0x00046c80 SW
        S.mem[(S.R16 + (4))] = S.R14
        -- 0x00046c84 JAL
        S.pc = 0x46864
        return
end
EsoDoom.AotBlockInsnCounts[0x46c80] = 2

EsoDoom.AotBlocks[0x46c88] = function(S)
        -- 0x00046c88 LW
        S.R15 = S.mem[(S.R12 + (20))] or 0
        -- 0x00046c8c LW
        S.R10 = S.mem[(S.R5 + (64))] or 0
        -- 0x00046c90 ADDI
        S.R6 = BitAnd((S.R5 + (40)), 0xFFFFFFFF)
        -- 0x00046c94 BNE
        if S.R10 ~= S.R15 then S.pc = 0x467bc else S.pc = 0x46c98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46c88] = 4

EsoDoom.AotBlocks[0x46c98] = function(S)
        -- 0x00046c98 BNE
        if S.R9 ~= S.R0 then S.pc = 0x46814 else S.pc = 0x46c9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46c98] = 1

EsoDoom.AotBlocks[0x46c9c] = function(S)
        -- 0x00046c9c JAL
        S.pc = 0x467ec
        return
end
EsoDoom.AotBlockInsnCounts[0x46c9c] = 1

EsoDoom.AotBlocks[0x46ca0] = function(S)
        -- 0x00046ca0 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046ca4 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46cbc else S.pc = 0x46ca8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46ca0] = 2

EsoDoom.AotBlocks[0x46ca8] = function(S)
        -- 0x00046ca8 LUI
        S.R14 = 0x4cc000
        -- 0x00046cac SW
        S.mem[(S.R14 + (-1748))] = S.R15
        -- 0x00046cb0 JAL
        S.pc = 0x460ec
        return
end
EsoDoom.AotBlockInsnCounts[0x46ca8] = 3

EsoDoom.AotBlocks[0x46cb4] = function(S)
        -- 0x00046cb4 SW
        S.mem[(S.R16 + (4))] = S.R15
        -- 0x00046cb8 JAL
        S.pc = 0x4655c
        return
end
EsoDoom.AotBlockInsnCounts[0x46cb4] = 2

EsoDoom.AotBlocks[0x46cbc] = function(S)
        -- 0x00046cbc SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00046cc0 LUI
        S.R15 = 0x4cc000
        -- 0x00046cc4 SW
        S.mem[(S.R15 + (-1748))] = S.R10
        -- 0x00046cc8 JAL
        S.pc = 0x460ec
        return
end
EsoDoom.AotBlockInsnCounts[0x46cbc] = 4

EsoDoom.AotBlocks[0x46ccc] = function(S)
        -- 0x00046ccc ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046cd0 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46cec else S.pc = 0x46cd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46ccc] = 2

EsoDoom.AotBlocks[0x46cd4] = function(S)
        -- 0x00046cd4 SW
        S.mem[(S.R16 + (4))] = S.R14
        -- 0x00046cd8 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046cdc JAL
        S.pc = 0x4655c
        return
end
EsoDoom.AotBlockInsnCounts[0x46cd4] = 3

EsoDoom.AotBlocks[0x46ce0] = function(S)
        -- 0x00046ce0 SW
        S.mem[(S.R16 + (4))] = S.R14
        -- 0x00046ce4 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046ce8 JAL
        S.pc = 0x46864
        return
end
EsoDoom.AotBlockInsnCounts[0x46ce0] = 3

EsoDoom.AotBlocks[0x46cec] = function(S)
        -- 0x00046cec SW
        S.mem[(S.R16 + (4))] = S.R15
        -- 0x00046cf0 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046cf4 JAL
        S.pc = 0x4655c
        return
end
EsoDoom.AotBlockInsnCounts[0x46cec] = 3

EsoDoom.AotBlocks[0x46cf8] = function(S)
        -- 0x00046cf8 LW
        S.R12 = S.mem[(S.R3 + (576))] or 0
        -- 0x00046cfc ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00046d00 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046d04 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046d08 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00046d0c SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00046d10 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00046d14 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00046d18 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00046d1c SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00046d20 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00046d24 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00046d28 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00046d2c SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00046d30 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00046d34 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00046d38 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00046d3c JAL
        S.R1 = 0x46d40
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x46cf8] = 18

EsoDoom.AotBlocks[0x46d40] = function(S)
        -- 0x00046d40 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00046d44 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00046d48 BEQ
        if S.R14 == S.R15 then S.pc = 0x46dfc else S.pc = 0x46d4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46d40] = 3

EsoDoom.AotBlocks[0x46d4c] = function(S)
        -- 0x00046d4c LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00046d50 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00046d54 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46dfc else S.pc = 0x46d58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46d4c] = 3

EsoDoom.AotBlocks[0x46d58] = function(S)
        -- 0x00046d58 LUI
        S.R18 = 0x7c000
        -- 0x00046d5c SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00046d60 ADDI
        S.R18 = BitAnd((S.R18 + (-1188)), 0xFFFFFFFF)
        -- 0x00046d64 ADD
        S.R15 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x00046d68 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00046d6c BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46dfc else S.pc = 0x46d70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46d58] = 6

EsoDoom.AotBlocks[0x46d70] = function(S)
        -- 0x00046d70 LUI
        S.R19 = 0x7c000
        -- 0x00046d74 ADDI
        S.R19 = BitAnd((S.R19 + (-1204)), 0xFFFFFFFF)
        -- 0x00046d78 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046d7c ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046d80 ADD
        S.R15 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x00046d84 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00046d88 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00046d8c LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x00046d90 ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00046d94 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00046d98 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00046d9c BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46dcc else S.pc = 0x46da0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46d70] = 12

EsoDoom.AotBlocks[0x46d80] = function(S)
        -- 0x00046d80 ADD
        S.R15 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x00046d84 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00046d88 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00046d8c LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x00046d90 ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00046d94 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00046d98 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00046d9c BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46dcc else S.pc = 0x46da0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46d80] = 8

EsoDoom.AotBlocks[0x46da0] = function(S)
        -- 0x00046da0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00046da4 BGE
        do local a = S.R8; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46dfc else S.pc = 0x46da8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46da0] = 2

EsoDoom.AotBlocks[0x46da8] = function(S)
        -- 0x00046da8 ADD
        S.R15 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x00046dac LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00046db0 ADDI
        S.R9 = BitAnd((S.R9 + (56)), 0xFFFFFFFF)
        -- 0x00046db4 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00046db8 LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x00046dbc ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00046dc0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00046dc4 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00046dc8 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46da0 else S.pc = 0x46dcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46da8] = 9

EsoDoom.AotBlocks[0x46dcc] = function(S)
        -- 0x00046dcc LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00046dd0 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00046dd4 LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x00046dd8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00046ddc ADDI
        S.R9 = BitAnd((S.R9 + (56)), 0xFFFFFFFF)
        -- 0x00046de0 JAL
        S.R1 = 0x46de4
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x46dcc] = 6

EsoDoom.AotBlocks[0x46de4] = function(S)
        -- 0x00046de4 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00046de8 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00046dec SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00046df0 ADD
        S.R15 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x00046df4 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00046df8 BLT
        do local a = S.R8; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46d80 else S.pc = 0x46dfc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46de4] = 6

EsoDoom.AotBlocks[0x46dfc] = function(S)
        -- 0x00046dfc JAL
        S.R1 = 0x46e00
        S.pc = 0x45448
        return
end
EsoDoom.AotBlockInsnCounts[0x46dfc] = 1

EsoDoom.AotBlocks[0x46e00] = function(S)
        -- 0x00046e00 LW
        S.R12 = S.mem[(S.R3 + (592))] or 0
        -- 0x00046e04 ADDI
        S.R10 = BitAnd((S.R0 + (269)), 0xFFFFFFFF)
        -- 0x00046e08 ADDI
        S.R11 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x00046e0c LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00046e10 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00046e14 LUI
        S.R26 = 0x498000
        -- 0x00046e18 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00046e1c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00046e20 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00046e24 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00046e28 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00046e2c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00046e30 SLLI
        S.R14 = BitAnd((S.R15 * 32768), 0xFFFFFFFF)
        -- 0x00046e34 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00046e38 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00046e3c JAL
        S.R1 = 0x46e40
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x46e00] = 16

EsoDoom.AotBlocks[0x46e40] = function(S)
        -- 0x00046e40 LW
        S.R12 = S.mem[(S.R3 + (600))] or 0
        -- 0x00046e44 ADDI
        S.R11 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00046e48 ADDI
        S.R10 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00046e4c JAL
        S.R1 = 0x46e50
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x46e40] = 4

EsoDoom.AotBlocks[0x46e50] = function(S)
        -- 0x00046e50 LW
        S.R12 = S.mem[(S.R3 + (596))] or 0
        -- 0x00046e54 ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x00046e58 ADDI
        S.R10 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00046e5c JAL
        S.R1 = 0x46e60
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x46e50] = 4

EsoDoom.AotBlocks[0x46e60] = function(S)
        -- 0x00046e60 ADDI
        S.R26 = BitAnd((S.R26 + (980)), 0xFFFFFFFF)
        -- 0x00046e64 LW
        S.R15 = S.mem[(S.R26 + (0))] or 0
        -- 0x00046e68 BNE
        if S.R15 ~= S.R0 then S.pc = 0x471e0 else S.pc = 0x46e6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46e60] = 3

EsoDoom.AotBlocks[0x46e6c] = function(S)
        -- 0x00046e6c LW
        S.R15 = S.mem[(S.R26 + (4))] or 0
        -- 0x00046e70 BNE
        if S.R15 ~= S.R0 then S.pc = 0x473ec else S.pc = 0x46e74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46e6c] = 2

EsoDoom.AotBlocks[0x46e74] = function(S)
        -- 0x00046e74 LW
        S.R15 = S.mem[(S.R26 + (8))] or 0
        -- 0x00046e78 BNE
        if S.R15 ~= S.R0 then S.pc = 0x472e4 else S.pc = 0x46e7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46e74] = 2

EsoDoom.AotBlocks[0x46e7c] = function(S)
        -- 0x00046e7c LW
        S.R15 = S.mem[(S.R26 + (12))] or 0
        -- 0x00046e80 BNE
        if S.R15 ~= S.R0 then S.pc = 0x470d8 else S.pc = 0x46e84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46e7c] = 2

EsoDoom.AotBlocks[0x46e84] = function(S)
        -- 0x00046e84 LUI
        S.R9 = 0x4cc000
        -- 0x00046e88 ADDI
        S.R9 = BitAnd((S.R9 + (-1636)), 0xFFFFFFFF)
        -- 0x00046e8c LW
        S.R14 = S.mem[(S.R9 + (0))] or 0
        -- 0x00046e90 LUI
        S.R22 = 0x4cc000
        -- 0x00046e94 LUI
        S.R21 = 0x4cc000
        -- 0x00046e98 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00046e9c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00046ea0 ADDI
        S.R13 = BitAnd((S.R22 + (-1748)), 0xFFFFFFFF)
        -- 0x00046ea4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00046ea8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00046eac SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00046eb0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00046eb4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00046eb8 ADDI
        S.R15 = BitAnd((S.R21 + (-1732)), 0xFFFFFFFF)
        -- 0x00046ebc SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00046ec0 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x00046ec4 ADDI
        S.R19 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00046ec8 ADDI
        S.R8 = BitAnd((S.R0 + (78)), 0xFFFFFFFF)
        -- 0x00046ecc LW
        S.R15 = S.mem[(S.R19 + (0))] or 0
        -- 0x00046ed0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x46f38 else S.pc = 0x46ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46e84] = 20

EsoDoom.AotBlocks[0x46ecc] = function(S)
        -- 0x00046ecc LW
        S.R15 = S.mem[(S.R19 + (0))] or 0
        -- 0x00046ed0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x46f38 else S.pc = 0x46ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46ecc] = 2

EsoDoom.AotBlocks[0x46ed4] = function(S)
        -- 0x00046ed4 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00046ed8 ADDI
        S.R8 = BitAnd((S.R8 + (33)), 0xFFFFFFFF)
        -- 0x00046edc ADDI
        S.R15 = BitAnd((S.R0 + (210)), 0xFFFFFFFF)
        -- 0x00046ee0 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00046ee4 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x00046ee8 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00046eec ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x00046ef0 ADDI
        S.R14 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x00046ef4 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00046ef8 BNE
        if S.R8 ~= S.R15 then S.pc = 0x46ecc else S.pc = 0x46efc end
        return
end
EsoDoom.AotBlockInsnCounts[0x46ed4] = 10

EsoDoom.AotBlocks[0x46efc] = function(S)
        -- 0x00046efc LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00046f00 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00046f04 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00046f08 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00046f0c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00046f10 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00046f14 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00046f18 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00046f1c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00046f20 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00046f24 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00046f28 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00046f2c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00046f30 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00046f34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46efc] = 15

EsoDoom.AotBlocks[0x46f38] = function(S)
        -- 0x00046f38 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00046f3c LW
        S.R14 = S.mem[(S.R9 + (0))] or 0
        -- 0x00046f40 LW
        S.R23 = S.mem[(S.R2 + (0))] or 0
        -- 0x00046f44 LUI
        S.R20 = 0x66666000
        -- 0x00046f48 ADDI
        S.R20 = BitAnd((S.R20 + (1639)), 0xFFFFFFFF)
        -- 0x00046f4c ADDI
        S.R24 = BitAnd((S.R15 + (82)), 0xFFFFFFFF)
        -- 0x00046f50 ADDI
        S.R27 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00046f54 LW
        S.R15 = S.mem[(S.R27 + (0))] or 0
        -- 0x00046f58 BNE
        if S.R15 ~= S.R0 then S.pc = 0x47024 else S.pc = 0x46f5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46f38] = 9

EsoDoom.AotBlocks[0x46f54] = function(S)
        -- 0x00046f54 LW
        S.R15 = S.mem[(S.R27 + (0))] or 0
        -- 0x00046f58 BNE
        if S.R15 ~= S.R0 then S.pc = 0x47024 else S.pc = 0x46f5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46f54] = 2

EsoDoom.AotBlocks[0x46f5c] = function(S)
        -- 0x00046f5c LUI
        S.R15 = 0x498000
        -- 0x00046f60 ADDI
        S.R27 = BitAnd((S.R27 + (4)), 0xFFFFFFFF)
        -- 0x00046f64 ADDI
        S.R15 = BitAnd((S.R15 + (996)), 0xFFFFFFFF)
        -- 0x00046f68 ADDI
        S.R23 = BitAnd((S.R23 + (4)), 0xFFFFFFFF)
        -- 0x00046f6c ADDI
        S.R24 = BitAnd((S.R24 + (40)), 0xFFFFFFFF)
        -- 0x00046f70 BNE
        if S.R15 ~= S.R27 then S.pc = 0x46f54 else S.pc = 0x46f74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46f5c] = 6

EsoDoom.AotBlocks[0x46f74] = function(S)
        -- 0x00046f74 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00046f78 LW
        S.R21 = S.mem[(S.R15 + (0))] or 0
        -- 0x00046f7c ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00046f80 BGE
        do local a = S.R21; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46f88 else S.pc = 0x46f84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46f74] = 4

EsoDoom.AotBlocks[0x46f84] = function(S)
        -- 0x00046f84 SUB
        S.R13 = BitAnd((S.R0 - S.R21), 0xFFFFFFFF)
        -- 0x00046f88 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00046f8c BEQ
        if S.R13 == S.R15 then S.pc = 0x46ed4 else S.pc = 0x46f90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46f84] = 3

EsoDoom.AotBlocks[0x46f88] = function(S)
        -- 0x00046f88 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00046f8c BEQ
        if S.R13 == S.R15 then S.pc = 0x46ed4 else S.pc = 0x46f90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46f88] = 2

EsoDoom.AotBlocks[0x46f90] = function(S)
        -- 0x00046f90 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00046f94 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00046f98 LUI
        S.R23 = 0x66666000
        -- 0x00046f9c SLLI
        S.R20 = BitAnd((S.R20 * 256), 0xFFFFFFFF)
        -- 0x00046fa0 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x00046fa4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00046fa8 SLLI
        S.R20 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00046fac SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00046fb0 ADDI
        S.R23 = BitAnd((S.R23 + (1639)), 0xFFFFFFFF)
        -- 0x00046fb4 ADDI
        S.R27 = BitAnd((S.R15 + (269)), 0xFFFFFFFF)
        -- 0x00046fb8 ADDI
        S.R18 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00046fbc ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046fc0 JAL
        S.pc = 0x46fc8
        return
end
EsoDoom.AotBlockInsnCounts[0x46f90] = 13

EsoDoom.AotBlocks[0x46fc4] = function(S)
        -- 0x00046fc4 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046fc8 MULH
        do local a = S.R13; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x00046fcc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00046fd0 SUB
        S.R27 = BitAnd((S.R27 - S.R20), 0xFFFFFFFF)
        -- 0x00046fd4 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00046fd8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00046fdc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00046fe0 SUB
        S.R24 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00046fe4 SLLI
        S.R15 = BitAnd((S.R24 * 4), 0xFFFFFFFF)
        -- 0x00046fe8 ADD
        S.R15 = BitAnd((S.R15 + S.R24), 0xFFFFFFFF)
        -- 0x00046fec SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00046ff0 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00046ff4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00046ff8 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00046ffc LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00047000 JAL
        S.R1 = 0x47004
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x46fc4] = 16

EsoDoom.AotBlocks[0x46fc8] = function(S)
        -- 0x00046fc8 MULH
        do local a = S.R13; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x00046fcc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00046fd0 SUB
        S.R27 = BitAnd((S.R27 - S.R20), 0xFFFFFFFF)
        -- 0x00046fd4 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00046fd8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00046fdc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00046fe0 SUB
        S.R24 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00046fe4 SLLI
        S.R15 = BitAnd((S.R24 * 4), 0xFFFFFFFF)
        -- 0x00046fe8 ADD
        S.R15 = BitAnd((S.R15 + S.R24), 0xFFFFFFFF)
        -- 0x00046fec SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00046ff0 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00046ff4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00046ff8 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00046ffc LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00047000 JAL
        S.R1 = 0x47004
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x46fc8] = 15

EsoDoom.AotBlocks[0x47004] = function(S)
        -- 0x00047004 ADDI
        S.R13 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00047008 BNE
        if S.R18 ~= S.R22 then S.pc = 0x46fc4 else S.pc = 0x4700c end
        return
end
EsoDoom.AotBlockInsnCounts[0x47004] = 2

EsoDoom.AotBlocks[0x4700c] = function(S)
        -- 0x0004700c BGE
        do local a = S.R21; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46ed4 else S.pc = 0x47010 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4700c] = 1

EsoDoom.AotBlocks[0x47010] = function(S)
        -- 0x00047010 LW
        S.R12 = S.mem[(S.R3 + (644))] or 0
        -- 0x00047014 ADDI
        S.R10 = BitAnd((S.R27 + (-8)), 0xFFFFFFFF)
        -- 0x00047018 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004701c JAL
        S.R1 = 0x47020
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x47010] = 4

EsoDoom.AotBlocks[0x47020] = function(S)
        -- 0x00047020 JAL
        S.pc = 0x46ed4
        return
end
EsoDoom.AotBlockInsnCounts[0x47020] = 1

EsoDoom.AotBlocks[0x47024] = function(S)
        -- 0x00047024 LW
        S.R15 = S.mem[(S.R23 + (0))] or 0
        -- 0x00047028 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004702c ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00047030 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x47038 else S.pc = 0x47034 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47024] = 4

EsoDoom.AotBlocks[0x47034] = function(S)
        -- 0x00047034 SUB
        S.R13 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00047038 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x0004703c BEQ
        if S.R13 == S.R15 then S.pc = 0x46f5c else S.pc = 0x47040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47034] = 3

EsoDoom.AotBlocks[0x47038] = function(S)
        -- 0x00047038 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x0004703c BEQ
        if S.R13 == S.R15 then S.pc = 0x46f5c else S.pc = 0x47040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47038] = 2

EsoDoom.AotBlocks[0x47040] = function(S)
        -- 0x00047040 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R18 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047044 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047048 ADDI
        S.R21 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004704c SLLI
        S.R18 = BitAnd((S.R18 * 256), 0xFFFFFFFF)
        -- 0x00047050 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x00047054 SLLI
        S.R18 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x00047058 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x0004705c ADDI
        S.R22 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00047060 JAL
        S.pc = 0x47068
        return
end
EsoDoom.AotBlockInsnCounts[0x47040] = 9

EsoDoom.AotBlocks[0x47064] = function(S)
        -- 0x00047064 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00047068 MULH
        do local a = S.R13; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x0004706c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00047070 SUB
        S.R21 = BitAnd((S.R21 - S.R18), 0xFFFFFFFF)
        -- 0x00047074 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00047078 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004707c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00047080 SUB
        S.R25 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00047084 SLLI
        S.R15 = BitAnd((S.R25 * 4), 0xFFFFFFFF)
        -- 0x00047088 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0004708c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00047090 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00047094 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00047098 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0004709c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x000470a0 JAL
        S.R1 = 0x470a4
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x47064] = 16

EsoDoom.AotBlocks[0x47068] = function(S)
        -- 0x00047068 MULH
        do local a = S.R13; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x0004706c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00047070 SUB
        S.R21 = BitAnd((S.R21 - S.R18), 0xFFFFFFFF)
        -- 0x00047074 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00047078 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004707c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00047080 SUB
        S.R25 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00047084 SLLI
        S.R15 = BitAnd((S.R25 * 4), 0xFFFFFFFF)
        -- 0x00047088 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0004708c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00047090 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00047094 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00047098 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0004709c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x000470a0 JAL
        S.R1 = 0x470a4
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x47068] = 15

EsoDoom.AotBlocks[0x470a4] = function(S)
        -- 0x000470a4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000470a8 ADDI
        S.R13 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000470ac BNE
        if S.R22 ~= S.R15 then S.pc = 0x47064 else S.pc = 0x470b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x470a4] = 3

EsoDoom.AotBlocks[0x470b0] = function(S)
        -- 0x000470b0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000470b4 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x470c0 else S.pc = 0x470b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x470b0] = 2

EsoDoom.AotBlocks[0x470b8] = function(S)
        -- 0x000470b8 LW
        S.R14 = S.mem[(S.R9 + (0))] or 0
        -- 0x000470bc JAL
        S.pc = 0x46f5c
        return
end
EsoDoom.AotBlockInsnCounts[0x470b8] = 2

EsoDoom.AotBlocks[0x470c0] = function(S)
        -- 0x000470c0 LW
        S.R12 = S.mem[(S.R3 + (644))] or 0
        -- 0x000470c4 ADDI
        S.R10 = BitAnd((S.R21 + (-8)), 0xFFFFFFFF)
        -- 0x000470c8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000470cc JAL
        S.R1 = 0x470d0
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x470c0] = 4

EsoDoom.AotBlocks[0x470d0] = function(S)
        -- 0x000470d0 LW
        S.R14 = S.mem[(S.R9 + (0))] or 0
        -- 0x000470d4 JAL
        S.pc = 0x46f5c
        return
end
EsoDoom.AotBlockInsnCounts[0x470d0] = 2

EsoDoom.AotBlocks[0x470d8] = function(S)
        -- 0x000470d8 LUI
        S.R8 = 0x4cc000
        -- 0x000470dc ADDI
        S.R8 = BitAnd((S.R8 + (-1652)), 0xFFFFFFFF)
        -- 0x000470e0 LW
        S.R12 = S.mem[(S.R8 + (12))] or 0
        -- 0x000470e4 ADDI
        S.R18 = BitAnd((S.R0 + (202)), 0xFFFFFFFF)
        -- 0x000470e8 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x000470ec LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000470f0 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000470f4 ADDI
        S.R9 = BitAnd((S.R0 + (42)), 0xFFFFFFFF)
        -- 0x000470f8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000470fc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00047100 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00047104 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00047108 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x0004710c ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00047110 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x00047114 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00047118 SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x0004711c JAL
        S.R1 = 0x47120
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x470d8] = 18

EsoDoom.AotBlocks[0x47120] = function(S)
        -- 0x00047120 LW
        S.R12 = S.mem[(S.R8 + (12))] or 0
        -- 0x00047124 ADDI
        S.R11 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x00047128 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004712c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047130 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00047134 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00047138 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004713c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00047140 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00047144 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00047148 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x0004714c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00047150 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00047154 JAL
        S.R1 = 0x47158
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x47120] = 14

EsoDoom.AotBlocks[0x47158] = function(S)
        -- 0x00047158 LW
        S.R14 = S.mem[(S.R3 + (700))] or 0
        -- 0x0004715c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00047160 BNE
        if S.R14 ~= S.R15 then S.pc = 0x46e84 else S.pc = 0x47164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47158] = 3

EsoDoom.AotBlocks[0x47164] = function(S)
        -- 0x00047164 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x00047168 LW
        S.R12 = S.mem[(S.R3 + (584))] or 0
        -- 0x0004716c LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047170 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047174 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00047178 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0004717c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00047180 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00047184 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00047188 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x0004718c ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00047190 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x00047194 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00047198 SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x0004719c JAL
        S.R1 = 0x471a0
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x47164] = 15

EsoDoom.AotBlocks[0x471a0] = function(S)
        -- 0x000471a0 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x000471a4 LW
        S.R12 = S.mem[(S.R3 + (588))] or 0
        -- 0x000471a8 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000471ac LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000471b0 ADDI
        S.R11 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x000471b4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000471b8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000471bc SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000471c0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000471c4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x000471c8 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000471cc SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x000471d0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000471d4 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x000471d8 JAL
        S.R1 = 0x471dc
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x471a0] = 15

EsoDoom.AotBlocks[0x471dc] = function(S)
        -- 0x000471dc JAL
        S.pc = 0x46e84
        return
end
EsoDoom.AotBlockInsnCounts[0x471dc] = 1

EsoDoom.AotBlocks[0x471e0] = function(S)
        -- 0x000471e0 LUI
        S.R8 = 0x4cc000
        -- 0x000471e4 ADDI
        S.R8 = BitAnd((S.R8 + (-1652)), 0xFFFFFFFF)
        -- 0x000471e8 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x000471ec ADDI
        S.R18 = BitAnd((S.R0 + (82)), 0xFFFFFFFF)
        -- 0x000471f0 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x000471f4 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000471f8 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000471fc ADDI
        S.R9 = BitAnd((S.R0 + (42)), 0xFFFFFFFF)
        -- 0x00047200 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00047204 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00047208 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004720c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00047210 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00047214 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00047218 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x0004721c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00047220 SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00047224 JAL
        S.R1 = 0x47228
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x471e0] = 18

EsoDoom.AotBlocks[0x47228] = function(S)
        -- 0x00047228 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004722c ADDI
        S.R11 = BitAnd((S.R0 + (68)), 0xFFFFFFFF)
        -- 0x00047230 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047234 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047238 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0004723c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00047240 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00047244 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00047248 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x0004724c ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00047250 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x00047254 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00047258 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x0004725c JAL
        S.R1 = 0x47260
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x47228] = 14

EsoDoom.AotBlocks[0x47260] = function(S)
        -- 0x00047260 LW
        S.R15 = S.mem[(S.R3 + (700))] or 0
        -- 0x00047264 BNE
        if S.R15 ~= S.R0 then S.pc = 0x46e6c else S.pc = 0x47268 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47260] = 2

EsoDoom.AotBlocks[0x47268] = function(S)
        -- 0x00047268 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004726c LW
        S.R12 = S.mem[(S.R3 + (584))] or 0
        -- 0x00047270 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047274 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047278 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x0004727c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00047280 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00047284 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00047288 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0004728c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00047290 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00047294 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x00047298 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004729c SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x000472a0 JAL
        S.R1 = 0x472a4
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x47268] = 15

EsoDoom.AotBlocks[0x472a4] = function(S)
        -- 0x000472a4 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x000472a8 LW
        S.R12 = S.mem[(S.R3 + (588))] or 0
        -- 0x000472ac LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000472b0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000472b4 ADDI
        S.R11 = BitAnd((S.R0 + (68)), 0xFFFFFFFF)
        -- 0x000472b8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000472bc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000472c0 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000472c4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000472c8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x000472cc ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000472d0 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x000472d4 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000472d8 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x000472dc JAL
        S.R1 = 0x472e0
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x472a4] = 15

EsoDoom.AotBlocks[0x472e0] = function(S)
        -- 0x000472e0 JAL
        S.pc = 0x46e6c
        return
end
EsoDoom.AotBlockInsnCounts[0x472e0] = 1

EsoDoom.AotBlocks[0x472e4] = function(S)
        -- 0x000472e4 LUI
        S.R8 = 0x4cc000
        -- 0x000472e8 ADDI
        S.R8 = BitAnd((S.R8 + (-1652)), 0xFFFFFFFF)
        -- 0x000472ec LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x000472f0 ADDI
        S.R18 = BitAnd((S.R0 + (162)), 0xFFFFFFFF)
        -- 0x000472f4 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x000472f8 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000472fc LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047300 ADDI
        S.R9 = BitAnd((S.R0 + (42)), 0xFFFFFFFF)
        -- 0x00047304 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00047308 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0004730c SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00047310 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00047314 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00047318 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0004731c SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x00047320 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00047324 SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00047328 JAL
        S.R1 = 0x4732c
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x472e4] = 18

EsoDoom.AotBlocks[0x4732c] = function(S)
        -- 0x0004732c LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x00047330 ADDI
        S.R11 = BitAnd((S.R0 + (134)), 0xFFFFFFFF)
        -- 0x00047334 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047338 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004733c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00047340 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00047344 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00047348 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0004734c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00047350 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00047354 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x00047358 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004735c SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00047360 JAL
        S.R1 = 0x47364
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x4732c] = 14

EsoDoom.AotBlocks[0x47364] = function(S)
        -- 0x00047364 LW
        S.R14 = S.mem[(S.R3 + (700))] or 0
        -- 0x00047368 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004736c BNE
        if S.R14 ~= S.R15 then S.pc = 0x46e7c else S.pc = 0x47370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47364] = 3

EsoDoom.AotBlocks[0x47370] = function(S)
        -- 0x00047370 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00047374 LW
        S.R12 = S.mem[(S.R3 + (584))] or 0
        -- 0x00047378 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004737c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047380 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00047384 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00047388 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0004738c SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00047390 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00047394 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00047398 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0004739c SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x000473a0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000473a4 SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x000473a8 JAL
        S.R1 = 0x473ac
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x47370] = 15

EsoDoom.AotBlocks[0x473ac] = function(S)
        -- 0x000473ac LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x000473b0 LW
        S.R12 = S.mem[(S.R3 + (588))] or 0
        -- 0x000473b4 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000473b8 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000473bc ADDI
        S.R11 = BitAnd((S.R0 + (134)), 0xFFFFFFFF)
        -- 0x000473c0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000473c4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000473c8 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000473cc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000473d0 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x000473d4 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000473d8 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x000473dc SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000473e0 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x000473e4 JAL
        S.R1 = 0x473e8
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x473ac] = 15

EsoDoom.AotBlocks[0x473e8] = function(S)
        -- 0x000473e8 JAL
        S.pc = 0x46e7c
        return
end
EsoDoom.AotBlockInsnCounts[0x473e8] = 1

EsoDoom.AotBlocks[0x473ec] = function(S)
        -- 0x000473ec LUI
        S.R8 = 0x4cc000
        -- 0x000473f0 ADDI
        S.R8 = BitAnd((S.R8 + (-1652)), 0xFFFFFFFF)
        -- 0x000473f4 LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x000473f8 ADDI
        S.R18 = BitAnd((S.R0 + (122)), 0xFFFFFFFF)
        -- 0x000473fc ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00047400 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047404 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047408 ADDI
        S.R9 = BitAnd((S.R0 + (42)), 0xFFFFFFFF)
        -- 0x0004740c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00047410 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00047414 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00047418 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0004741c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00047420 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00047424 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x00047428 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004742c SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00047430 JAL
        S.R1 = 0x47434
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x473ec] = 18

EsoDoom.AotBlocks[0x47434] = function(S)
        -- 0x00047434 LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x00047438 ADDI
        S.R11 = BitAnd((S.R0 + (101)), 0xFFFFFFFF)
        -- 0x0004743c LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047440 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047444 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00047448 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0004744c SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00047450 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00047454 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00047458 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0004745c SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x00047460 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00047464 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00047468 JAL
        S.R1 = 0x4746c
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x47434] = 14

EsoDoom.AotBlocks[0x4746c] = function(S)
        -- 0x0004746c LW
        S.R14 = S.mem[(S.R3 + (700))] or 0
        -- 0x00047470 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00047474 BNE
        if S.R14 ~= S.R15 then S.pc = 0x46e74 else S.pc = 0x47478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4746c] = 3

EsoDoom.AotBlocks[0x47478] = function(S)
        -- 0x00047478 LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004747c LW
        S.R12 = S.mem[(S.R3 + (584))] or 0
        -- 0x00047480 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047484 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047488 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x0004748c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00047490 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00047494 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00047498 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0004749c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x000474a0 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000474a4 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x000474a8 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000474ac SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x000474b0 JAL
        S.R1 = 0x474b4
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x47478] = 15

EsoDoom.AotBlocks[0x474b4] = function(S)
        -- 0x000474b4 LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x000474b8 LW
        S.R12 = S.mem[(S.R3 + (588))] or 0
        -- 0x000474bc LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000474c0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000474c4 ADDI
        S.R11 = BitAnd((S.R0 + (101)), 0xFFFFFFFF)
        -- 0x000474c8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000474cc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000474d0 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000474d4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000474d8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x000474dc ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000474e0 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x000474e4 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000474e8 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x000474ec JAL
        S.R1 = 0x474f0
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x474b4] = 15

EsoDoom.AotBlocks[0x474f0] = function(S)
        -- 0x000474f0 JAL
        S.pc = 0x46e74
        return
end
EsoDoom.AotBlockInsnCounts[0x474f0] = 1

EsoDoom.AotBlocks[0x474f4] = function(S)
        -- 0x000474f4 LUI
        S.R15 = 0x498000
        -- 0x000474f8 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x000474fc SW
        S.mem[(S.R3 + (696))] = S.R0
        -- 0x00047500 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00047504 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00047508 SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x0004750c SW
        S.mem[(S.R3 + (560))] = S.R12
        -- 0x00047510 ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00047514 SW
        S.mem[(S.R3 + (668))] = S.R12
        -- 0x00047518 LW
        S.R6 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004751c LW
        S.R28 = S.mem[(S.R15 + (8))] or 0
        -- 0x00047520 LW
        S.R29 = S.mem[(S.R15 + (12))] or 0
        -- 0x00047524 LW
        S.R16 = S.mem[(S.R3 + (688))] or 0
        -- 0x00047528 LW
        S.R15 = S.mem[(S.R3 + (564))] or 0
        -- 0x0004752c BNE
        if S.R14 ~= S.R0 then S.pc = 0x47598 else S.pc = 0x47530 end
        return
end
EsoDoom.AotBlockInsnCounts[0x474f4] = 15

EsoDoom.AotBlocks[0x47530] = function(S)
        -- 0x00047530 BNE
        if S.R6 ~= S.R0 then S.pc = 0x476c0 else S.pc = 0x47534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47530] = 1

EsoDoom.AotBlocks[0x47534] = function(S)
        -- 0x00047534 BEQ
        if S.R28 == S.R0 then S.pc = 0x47774 else S.pc = 0x47538 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47534] = 1

EsoDoom.AotBlocks[0x47538] = function(S)
        -- 0x00047538 LUI
        S.R11 = 0x4cc000
        -- 0x0004753c LUI
        S.R12 = 0x4cc000
        -- 0x00047540 LUI
        S.R13 = 0x4cc000
        -- 0x00047544 LUI
        S.R14 = 0x4cc000
        -- 0x00047548 ADDI
        S.R11 = BitAnd((S.R11 + (-1764)), 0xFFFFFFFF)
        -- 0x0004754c ADDI
        S.R12 = BitAnd((S.R12 + (-1584)), 0xFFFFFFFF)
        -- 0x00047550 ADDI
        S.R13 = BitAnd((S.R13 + (-1568)), 0xFFFFFFFF)
        -- 0x00047554 ADDI
        S.R14 = BitAnd((S.R14 + (-1552)), 0xFFFFFFFF)
        -- 0x00047558 SW
        S.mem[(S.R11 + (8))] = S.R0
        -- 0x0004755c SW
        S.mem[(S.R12 + (8))] = S.R0
        -- 0x00047560 SW
        S.mem[(S.R13 + (8))] = S.R0
        -- 0x00047564 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00047568 BNE
        if S.R29 ~= S.R0 then S.pc = 0x47870 else S.pc = 0x4756c end
        return
end
EsoDoom.AotBlockInsnCounts[0x47538] = 13

EsoDoom.AotBlocks[0x4756c] = function(S)
        -- 0x0004756c LW
        S.R14 = S.mem[(S.R16 + (108))] or 0
        -- 0x00047570 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00047574 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00047578 SLTU
        S.R15 = (S.R0 < S.R15) and 1 or 0
        -- 0x0004757c SW
        S.mem[(S.R3 + (564))] = S.R15
        -- 0x00047580 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00047584 BEQ
        if S.R14 == S.R15 then S.pc = 0x476bc else S.pc = 0x47588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4756c] = 7

EsoDoom.AotBlocks[0x47574] = function(S)
        -- 0x00047574 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00047578 SLTU
        S.R15 = (S.R0 < S.R15) and 1 or 0
        -- 0x0004757c SW
        S.mem[(S.R3 + (564))] = S.R15
        -- 0x00047580 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00047584 BEQ
        if S.R14 == S.R15 then S.pc = 0x476bc else S.pc = 0x47588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47574] = 5

EsoDoom.AotBlocks[0x47588] = function(S)
        -- 0x00047588 LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x0004758c LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00047590 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x476bc else S.pc = 0x47594 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47588] = 3

EsoDoom.AotBlocks[0x47594] = function(S)
        -- 0x00047594 JAL
        S.pc = 0x44474
        return
end
EsoDoom.AotBlockInsnCounts[0x47594] = 1

EsoDoom.AotBlocks[0x47598] = function(S)
        -- 0x00047598 LUI
        S.R11 = 0x4cc000
        -- 0x0004759c LUI
        S.R12 = 0x4cc000
        -- 0x000475a0 LUI
        S.R13 = 0x4cc000
        -- 0x000475a4 LUI
        S.R14 = 0x4cc000
        -- 0x000475a8 ADDI
        S.R11 = BitAnd((S.R11 + (-1764)), 0xFFFFFFFF)
        -- 0x000475ac ADDI
        S.R12 = BitAnd((S.R12 + (-1584)), 0xFFFFFFFF)
        -- 0x000475b0 ADDI
        S.R13 = BitAnd((S.R13 + (-1568)), 0xFFFFFFFF)
        -- 0x000475b4 ADDI
        S.R14 = BitAnd((S.R14 + (-1552)), 0xFFFFFFFF)
        -- 0x000475b8 SW
        S.mem[(S.R11 + (0))] = S.R0
        -- 0x000475bc SW
        S.mem[(S.R12 + (0))] = S.R0
        -- 0x000475c0 SW
        S.mem[(S.R13 + (0))] = S.R0
        -- 0x000475c4 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x000475c8 BNE
        if S.R6 ~= S.R0 then S.pc = 0x475e0 else S.pc = 0x475cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x47598] = 13

EsoDoom.AotBlocks[0x475cc] = function(S)
        -- 0x000475cc BNE
        if S.R28 ~= S.R0 then S.pc = 0x4772c else S.pc = 0x475d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x475cc] = 1

EsoDoom.AotBlocks[0x475d0] = function(S)
        -- 0x000475d0 BNE
        if S.R29 ~= S.R0 then S.pc = 0x478f8 else S.pc = 0x475d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x475d0] = 1

EsoDoom.AotBlocks[0x475d4] = function(S)
        -- 0x000475d4 LW
        S.R14 = S.mem[(S.R16 + (20))] or 0
        -- 0x000475d8 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000475dc JAL
        S.pc = 0x47574
        return
end
EsoDoom.AotBlockInsnCounts[0x475d4] = 3

EsoDoom.AotBlocks[0x475e0] = function(S)
        -- 0x000475e0 LW
        S.R10 = S.mem[(S.R16 + (24))] or 0
        -- 0x000475e4 BNE
        if S.R28 ~= S.R0 then S.pc = 0x47730 else S.pc = 0x475e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x475e0] = 2

EsoDoom.AotBlocks[0x475e8] = function(S)
        -- 0x000475e8 BEQ
        if S.R29 == S.R0 then S.pc = 0x4789c else S.pc = 0x475ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x475e8] = 1

EsoDoom.AotBlocks[0x475ec] = function(S)
        -- 0x000475ec LW
        S.R31 = S.mem[(S.R16 + (32))] or 0
        -- 0x000475f0 LW
        S.R30 = S.mem[(S.R16 + (20))] or 0
        -- 0x000475f4 ADD
        S.R10 = BitAnd((S.R10 + S.R31), 0xFFFFFFFF)
        -- 0x000475f8 SUB
        S.R10 = BitAnd((S.R10 - S.R30), 0xFFFFFFFF)
        -- 0x000475fc ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00047600 SW
        S.mem[(S.R11 + (4))] = S.R0
        -- 0x00047604 SW
        S.mem[(S.R12 + (4))] = S.R0
        -- 0x00047608 SW
        S.mem[(S.R13 + (4))] = S.R0
        -- 0x0004760c SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00047610 LW
        S.R30 = S.mem[(S.R16 + (60))] or 0
        -- 0x00047614 BEQ
        if S.R28 == S.R0 then S.pc = 0x47924 else S.pc = 0x47618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x475ec] = 11

EsoDoom.AotBlocks[0x47600] = function(S)
        -- 0x00047600 SW
        S.mem[(S.R11 + (4))] = S.R0
        -- 0x00047604 SW
        S.mem[(S.R12 + (4))] = S.R0
        -- 0x00047608 SW
        S.mem[(S.R13 + (4))] = S.R0
        -- 0x0004760c SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00047610 LW
        S.R30 = S.mem[(S.R16 + (60))] or 0
        -- 0x00047614 BEQ
        if S.R28 == S.R0 then S.pc = 0x47924 else S.pc = 0x47618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47600] = 6

EsoDoom.AotBlocks[0x47618] = function(S)
        -- 0x00047618 LW
        S.R10 = S.mem[(S.R16 + (68))] or 0
        -- 0x0004761c LW
        S.R5 = S.mem[(S.R16 + (72))] or 0
        -- 0x00047620 LW
        S.R31 = S.mem[(S.R16 + (64))] or 0
        -- 0x00047624 ADD
        S.R10 = BitAnd((S.R30 + S.R10), 0xFFFFFFFF)
        -- 0x00047628 ADD
        S.R10 = BitAnd((S.R10 + S.R5), 0xFFFFFFFF)
        -- 0x0004762c SUB
        S.R10 = BitAnd((S.R10 - S.R31), 0xFFFFFFFF)
        -- 0x00047630 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00047634 SW
        S.mem[(S.R11 + (8))] = S.R0
        -- 0x00047638 LW
        S.R10 = S.mem[(S.R16 + (100))] or 0
        -- 0x0004763c LW
        S.R31 = S.mem[(S.R16 + (104))] or 0
        -- 0x00047640 SW
        S.mem[(S.R12 + (8))] = S.R0
        -- 0x00047644 SW
        S.mem[(S.R13 + (8))] = S.R0
        -- 0x00047648 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x0004764c ADDI
        S.R30 = BitAnd((S.R16 + (80)), 0xFFFFFFFF)
        -- 0x00047650 ADD
        S.R10 = BitAnd((S.R10 + S.R31), 0xFFFFFFFF)
        -- 0x00047654 BEQ
        if S.R29 == S.R0 then S.pc = 0x477d8 else S.pc = 0x47658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47618] = 16

EsoDoom.AotBlocks[0x47638] = function(S)
        -- 0x00047638 LW
        S.R10 = S.mem[(S.R16 + (100))] or 0
        -- 0x0004763c LW
        S.R31 = S.mem[(S.R16 + (104))] or 0
        -- 0x00047640 SW
        S.mem[(S.R12 + (8))] = S.R0
        -- 0x00047644 SW
        S.mem[(S.R13 + (8))] = S.R0
        -- 0x00047648 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x0004764c ADDI
        S.R30 = BitAnd((S.R16 + (80)), 0xFFFFFFFF)
        -- 0x00047650 ADD
        S.R10 = BitAnd((S.R10 + S.R31), 0xFFFFFFFF)
        -- 0x00047654 BEQ
        if S.R29 == S.R0 then S.pc = 0x477d8 else S.pc = 0x47658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47638] = 8

EsoDoom.AotBlocks[0x47658] = function(S)
        -- 0x00047658 LW
        S.R31 = S.mem[(S.R30 + (32))] or 0
        -- 0x0004765c LW
        S.R29 = S.mem[(S.R30 + (28))] or 0
        -- 0x00047660 SW
        S.mem[(S.R13 + (12))] = S.R0
        -- 0x00047664 ADD
        S.R10 = BitAnd((S.R10 + S.R31), 0xFFFFFFFF)
        -- 0x00047668 SW
        S.mem[(S.R14 + (12))] = S.R0
        -- 0x0004766c SW
        S.mem[(S.R11 + (12))] = S.R0
        -- 0x00047670 SUB
        S.R14 = BitAnd((S.R10 - S.R29), 0xFFFFFFFF)
        -- 0x00047674 SW
        S.mem[(S.R12 + (12))] = S.R0
        -- 0x00047678 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004767c ADDI
        S.R13 = BitAnd((S.R16 + (120)), 0xFFFFFFFF)
        -- 0x00047680 LW
        S.R14 = S.mem[(S.R16 + (140))] or 0
        -- 0x00047684 BEQ
        if S.R6 == S.R0 then S.pc = 0x47690 else S.pc = 0x47688 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47658] = 12

EsoDoom.AotBlocks[0x47688] = function(S)
        -- 0x00047688 LW
        S.R12 = S.mem[(S.R16 + (144))] or 0
        -- 0x0004768c ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00047690 BEQ
        if S.R28 == S.R0 then S.pc = 0x4769c else S.pc = 0x47694 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47688] = 3

EsoDoom.AotBlocks[0x47690] = function(S)
        -- 0x00047690 BEQ
        if S.R28 == S.R0 then S.pc = 0x4769c else S.pc = 0x47694 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47690] = 1

EsoDoom.AotBlocks[0x47694] = function(S)
        -- 0x00047694 LW
        S.R12 = S.mem[(S.R13 + (28))] or 0
        -- 0x00047698 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004769c LW
        S.R13 = S.mem[(S.R13 + (32))] or 0
        -- 0x000476a0 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x000476a4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000476a8 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000476ac SLTU
        S.R15 = (S.R0 < S.R15) and 1 or 0
        -- 0x000476b0 SW
        S.mem[(S.R3 + (564))] = S.R15
        -- 0x000476b4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000476b8 BNE
        if S.R14 ~= S.R15 then S.pc = 0x47588 else S.pc = 0x476bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x47694] = 10

EsoDoom.AotBlocks[0x4769c] = function(S)
        -- 0x0004769c LW
        S.R13 = S.mem[(S.R13 + (32))] or 0
        -- 0x000476a0 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x000476a4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000476a8 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000476ac SLTU
        S.R15 = (S.R0 < S.R15) and 1 or 0
        -- 0x000476b0 SW
        S.mem[(S.R3 + (564))] = S.R15
        -- 0x000476b4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000476b8 BNE
        if S.R14 ~= S.R15 then S.pc = 0x47588 else S.pc = 0x476bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4769c] = 8

EsoDoom.AotBlocks[0x476bc] = function(S)
        -- 0x000476bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x476bc] = 1

EsoDoom.AotBlocks[0x476c0] = function(S)
        -- 0x000476c0 LUI
        S.R30 = 0x4cc000
        -- 0x000476c4 LUI
        S.R6 = 0x4cc000
        -- 0x000476c8 LUI
        S.R10 = 0x4cc000
        -- 0x000476cc LUI
        S.R13 = 0x4cc000
        -- 0x000476d0 ADDI
        S.R30 = BitAnd((S.R30 + (-1764)), 0xFFFFFFFF)
        -- 0x000476d4 ADDI
        S.R6 = BitAnd((S.R6 + (-1584)), 0xFFFFFFFF)
        -- 0x000476d8 ADDI
        S.R10 = BitAnd((S.R10 + (-1568)), 0xFFFFFFFF)
        -- 0x000476dc ADDI
        S.R13 = BitAnd((S.R13 + (-1552)), 0xFFFFFFFF)
        -- 0x000476e0 SW
        S.mem[(S.R30 + (4))] = S.R0
        -- 0x000476e4 SW
        S.mem[(S.R6 + (4))] = S.R0
        -- 0x000476e8 SW
        S.mem[(S.R10 + (4))] = S.R0
        -- 0x000476ec SW
        S.mem[(S.R13 + (4))] = S.R0
        -- 0x000476f0 BEQ
        if S.R28 == S.R0 then S.pc = 0x478ac else S.pc = 0x476f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x476c0] = 13

EsoDoom.AotBlocks[0x476f4] = function(S)
        -- 0x000476f4 LW
        S.R14 = S.mem[(S.R16 + (68))] or 0
        -- 0x000476f8 BNE
        if S.R29 ~= S.R0 then S.pc = 0x477e8 else S.pc = 0x476fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x476f4] = 2

EsoDoom.AotBlocks[0x476fc] = function(S)
        -- 0x000476fc LW
        S.R28 = S.mem[(S.R16 + (64))] or 0
        -- 0x00047700 LW
        S.R12 = S.mem[(S.R16 + (104))] or 0
        -- 0x00047704 LW
        S.R11 = S.mem[(S.R16 + (108))] or 0
        -- 0x00047708 SUB
        S.R14 = BitAnd((S.R14 - S.R28), 0xFFFFFFFF)
        -- 0x0004770c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00047710 SUB
        S.R14 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00047714 SW
        S.mem[(S.R30 + (8))] = S.R0
        -- 0x00047718 SW
        S.mem[(S.R6 + (8))] = S.R0
        -- 0x0004771c SW
        S.mem[(S.R10 + (8))] = S.R0
        -- 0x00047720 SW
        S.mem[(S.R13 + (8))] = S.R0
        -- 0x00047724 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00047728 JAL
        S.pc = 0x47574
        return
end
EsoDoom.AotBlockInsnCounts[0x476fc] = 12

EsoDoom.AotBlocks[0x4772c] = function(S)
        -- 0x0004772c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00047730 LW
        S.R30 = S.mem[(S.R16 + (28))] or 0
        -- 0x00047734 ADD
        S.R10 = BitAnd((S.R10 + S.R30), 0xFFFFFFFF)
        -- 0x00047738 BNE
        if S.R29 ~= S.R0 then S.pc = 0x477a4 else S.pc = 0x4773c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4772c] = 4

EsoDoom.AotBlocks[0x47730] = function(S)
        -- 0x00047730 LW
        S.R30 = S.mem[(S.R16 + (28))] or 0
        -- 0x00047734 ADD
        S.R10 = BitAnd((S.R10 + S.R30), 0xFFFFFFFF)
        -- 0x00047738 BNE
        if S.R29 ~= S.R0 then S.pc = 0x477a4 else S.pc = 0x4773c end
        return
end
EsoDoom.AotBlockInsnCounts[0x47730] = 3

EsoDoom.AotBlocks[0x4773c] = function(S)
        -- 0x0004773c LW
        S.R30 = S.mem[(S.R16 + (20))] or 0
        -- 0x00047740 SUB
        S.R10 = BitAnd((S.R10 - S.R30), 0xFFFFFFFF)
        -- 0x00047744 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00047748 BEQ
        if S.R6 == S.R0 then S.pc = 0x478dc else S.pc = 0x4774c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4773c] = 4

EsoDoom.AotBlocks[0x4774c] = function(S)
        -- 0x0004774c SW
        S.mem[(S.R11 + (4))] = S.R0
        -- 0x00047750 SW
        S.mem[(S.R12 + (4))] = S.R0
        -- 0x00047754 SW
        S.mem[(S.R13 + (4))] = S.R0
        -- 0x00047758 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x0004775c LW
        S.R10 = S.mem[(S.R16 + (60))] or 0
        -- 0x00047760 BNE
        if S.R28 ~= S.R0 then S.pc = 0x47854 else S.pc = 0x47764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4774c] = 6

EsoDoom.AotBlocks[0x47764] = function(S)
        -- 0x00047764 LW
        S.R14 = S.mem[(S.R16 + (64))] or 0
        -- 0x00047768 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0004776c ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00047770 JAL
        S.pc = 0x47574
        return
end
EsoDoom.AotBlockInsnCounts[0x47764] = 4

EsoDoom.AotBlocks[0x47774] = function(S)
        -- 0x00047774 BEQ
        if S.R29 == S.R0 then S.pc = 0x47574 else S.pc = 0x47778 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47774] = 1

EsoDoom.AotBlocks[0x47778] = function(S)
        -- 0x00047778 LUI
        S.R14 = 0x4cc000
        -- 0x0004777c LUI
        S.R10 = 0x4cc000
        -- 0x00047780 LUI
        S.R11 = 0x4cc000
        -- 0x00047784 LUI
        S.R12 = 0x4cc000
        -- 0x00047788 SW
        S.mem[(S.R14 + (-1540))] = S.R0
        -- 0x0004778c ADDI
        S.R13 = BitAnd((S.R16 + (120)), 0xFFFFFFFF)
        -- 0x00047790 SW
        S.mem[(S.R10 + (-1752))] = S.R0
        -- 0x00047794 SW
        S.mem[(S.R11 + (-1572))] = S.R0
        -- 0x00047798 SW
        S.mem[(S.R12 + (-1556))] = S.R0
        -- 0x0004779c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000477a0 JAL
        S.pc = 0x4769c
        return
end
EsoDoom.AotBlockInsnCounts[0x47778] = 11

EsoDoom.AotBlocks[0x477a4] = function(S)
        -- 0x000477a4 LW
        S.R31 = S.mem[(S.R16 + (32))] or 0
        -- 0x000477a8 LW
        S.R30 = S.mem[(S.R16 + (20))] or 0
        -- 0x000477ac ADD
        S.R10 = BitAnd((S.R10 + S.R31), 0xFFFFFFFF)
        -- 0x000477b0 SUB
        S.R10 = BitAnd((S.R10 - S.R30), 0xFFFFFFFF)
        -- 0x000477b4 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x000477b8 BNE
        if S.R6 ~= S.R0 then S.pc = 0x47600 else S.pc = 0x477bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x477a4] = 6

EsoDoom.AotBlocks[0x477bc] = function(S)
        -- 0x000477bc SW
        S.mem[(S.R11 + (8))] = S.R0
        -- 0x000477c0 SW
        S.mem[(S.R12 + (8))] = S.R0
        -- 0x000477c4 SW
        S.mem[(S.R13 + (8))] = S.R0
        -- 0x000477c8 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x000477cc LW
        S.R10 = S.mem[(S.R16 + (100))] or 0
        -- 0x000477d0 ADDI
        S.R30 = BitAnd((S.R16 + (80)), 0xFFFFFFFF)
        -- 0x000477d4 BNE
        if S.R29 ~= S.R0 then S.pc = 0x47658 else S.pc = 0x477d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x477bc] = 7

EsoDoom.AotBlocks[0x477d8] = function(S)
        -- 0x000477d8 LW
        S.R14 = S.mem[(S.R30 + (28))] or 0
        -- 0x000477dc SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x000477e0 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x000477e4 JAL
        S.pc = 0x47574
        return
end
EsoDoom.AotBlockInsnCounts[0x477d8] = 4

EsoDoom.AotBlocks[0x477e8] = function(S)
        -- 0x000477e8 LW
        S.R11 = S.mem[(S.R16 + (72))] or 0
        -- 0x000477ec LW
        S.R5 = S.mem[(S.R16 + (64))] or 0
        -- 0x000477f0 LW
        S.R12 = S.mem[(S.R16 + (112))] or 0
        -- 0x000477f4 LW
        S.R31 = S.mem[(S.R16 + (104))] or 0
        -- 0x000477f8 LW
        S.R29 = S.mem[(S.R16 + (108))] or 0
        -- 0x000477fc LW
        S.R28 = S.mem[(S.R16 + (144))] or 0
        -- 0x00047800 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00047804 LW
        S.R11 = S.mem[(S.R16 + (148))] or 0
        -- 0x00047808 SUB
        S.R14 = BitAnd((S.R14 - S.R5), 0xFFFFFFFF)
        -- 0x0004780c ADD
        S.R12 = BitAnd((S.R12 + S.R31), 0xFFFFFFFF)
        -- 0x00047810 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00047814 SUB
        S.R14 = BitAnd((S.R12 - S.R29), 0xFFFFFFFF)
        -- 0x00047818 SW
        S.mem[(S.R30 + (8))] = S.R0
        -- 0x0004781c SW
        S.mem[(S.R6 + (8))] = S.R0
        -- 0x00047820 SW
        S.mem[(S.R10 + (8))] = S.R0
        -- 0x00047824 SW
        S.mem[(S.R13 + (8))] = S.R0
        -- 0x00047828 SW
        S.mem[(S.R30 + (12))] = S.R0
        -- 0x0004782c SW
        S.mem[(S.R6 + (12))] = S.R0
        -- 0x00047830 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x00047834 SW
        S.mem[(S.R13 + (12))] = S.R0
        -- 0x00047838 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004783c ADD
        S.R12 = BitAnd((S.R11 + S.R28), 0xFFFFFFFF)
        -- 0x00047840 ADDI
        S.R16 = BitAnd((S.R16 + (120)), 0xFFFFFFFF)
        -- 0x00047844 LW
        S.R14 = S.mem[(S.R16 + (32))] or 0
        -- 0x00047848 SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x0004784c ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00047850 JAL
        S.pc = 0x47574
        return
end
EsoDoom.AotBlockInsnCounts[0x477e8] = 27

EsoDoom.AotBlocks[0x47844] = function(S)
        -- 0x00047844 LW
        S.R14 = S.mem[(S.R16 + (32))] or 0
        -- 0x00047848 SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x0004784c ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00047850 JAL
        S.pc = 0x47574
        return
end
EsoDoom.AotBlockInsnCounts[0x47844] = 4

EsoDoom.AotBlocks[0x47854] = function(S)
        -- 0x00047854 LW
        S.R31 = S.mem[(S.R16 + (68))] or 0
        -- 0x00047858 LW
        S.R30 = S.mem[(S.R16 + (64))] or 0
        -- 0x0004785c SW
        S.mem[(S.R11 + (8))] = S.R0
        -- 0x00047860 ADD
        S.R10 = BitAnd((S.R10 + S.R31), 0xFFFFFFFF)
        -- 0x00047864 SUB
        S.R10 = BitAnd((S.R10 - S.R30), 0xFFFFFFFF)
        -- 0x00047868 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0004786c JAL
        S.pc = 0x47638
        return
end
EsoDoom.AotBlockInsnCounts[0x47854] = 7

EsoDoom.AotBlocks[0x47870] = function(S)
        -- 0x00047870 LW
        S.R10 = S.mem[(S.R16 + (112))] or 0
        -- 0x00047874 LW
        S.R6 = S.mem[(S.R16 + (108))] or 0
        -- 0x00047878 SW
        S.mem[(S.R12 + (12))] = S.R0
        -- 0x0004787c SW
        S.mem[(S.R13 + (12))] = S.R0
        -- 0x00047880 SUB
        S.R12 = BitAnd((S.R10 - S.R6), 0xFFFFFFFF)
        -- 0x00047884 SW
        S.mem[(S.R14 + (12))] = S.R0
        -- 0x00047888 SW
        S.mem[(S.R11 + (12))] = S.R0
        -- 0x0004788c LW
        S.R14 = S.mem[(S.R16 + (148))] or 0
        -- 0x00047890 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00047894 ADDI
        S.R13 = BitAnd((S.R16 + (120)), 0xFFFFFFFF)
        -- 0x00047898 JAL
        S.pc = 0x4769c
        return
end
EsoDoom.AotBlockInsnCounts[0x47870] = 11

EsoDoom.AotBlocks[0x4789c] = function(S)
        -- 0x0004789c LW
        S.R30 = S.mem[(S.R16 + (20))] or 0
        -- 0x000478a0 SUB
        S.R10 = BitAnd((S.R10 - S.R30), 0xFFFFFFFF)
        -- 0x000478a4 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x000478a8 JAL
        S.pc = 0x4774c
        return
end
EsoDoom.AotBlockInsnCounts[0x4789c] = 4

EsoDoom.AotBlocks[0x478ac] = function(S)
        -- 0x000478ac BEQ
        if S.R29 == S.R0 then S.pc = 0x4795c else S.pc = 0x478b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x478ac] = 1

EsoDoom.AotBlocks[0x478b0] = function(S)
        -- 0x000478b0 LW
        S.R14 = S.mem[(S.R16 + (72))] or 0
        -- 0x000478b4 LW
        S.R11 = S.mem[(S.R16 + (64))] or 0
        -- 0x000478b8 LW
        S.R12 = S.mem[(S.R16 + (144))] or 0
        -- 0x000478bc SW
        S.mem[(S.R30 + (12))] = S.R0
        -- 0x000478c0 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x000478c4 SW
        S.mem[(S.R6 + (12))] = S.R0
        -- 0x000478c8 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x000478cc SW
        S.mem[(S.R13 + (12))] = S.R0
        -- 0x000478d0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000478d4 ADDI
        S.R16 = BitAnd((S.R16 + (120)), 0xFFFFFFFF)
        -- 0x000478d8 JAL
        S.pc = 0x47844
        return
end
EsoDoom.AotBlockInsnCounts[0x478b0] = 11

EsoDoom.AotBlocks[0x478dc] = function(S)
        -- 0x000478dc LW
        S.R10 = S.mem[(S.R16 + (100))] or 0
        -- 0x000478e0 SW
        S.mem[(S.R11 + (8))] = S.R0
        -- 0x000478e4 SW
        S.mem[(S.R12 + (8))] = S.R0
        -- 0x000478e8 SW
        S.mem[(S.R13 + (8))] = S.R0
        -- 0x000478ec SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x000478f0 ADDI
        S.R30 = BitAnd((S.R16 + (80)), 0xFFFFFFFF)
        -- 0x000478f4 JAL
        S.pc = 0x477d8
        return
end
EsoDoom.AotBlockInsnCounts[0x478dc] = 7

EsoDoom.AotBlocks[0x478f8] = function(S)
        -- 0x000478f8 LW
        S.R10 = S.mem[(S.R16 + (32))] or 0
        -- 0x000478fc LW
        S.R6 = S.mem[(S.R16 + (20))] or 0
        -- 0x00047900 SW
        S.mem[(S.R12 + (12))] = S.R0
        -- 0x00047904 SW
        S.mem[(S.R13 + (12))] = S.R0
        -- 0x00047908 SUB
        S.R12 = BitAnd((S.R10 - S.R6), 0xFFFFFFFF)
        -- 0x0004790c SW
        S.mem[(S.R14 + (12))] = S.R0
        -- 0x00047910 SW
        S.mem[(S.R11 + (12))] = S.R0
        -- 0x00047914 LW
        S.R14 = S.mem[(S.R16 + (140))] or 0
        -- 0x00047918 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0004791c ADDI
        S.R13 = BitAnd((S.R16 + (120)), 0xFFFFFFFF)
        -- 0x00047920 JAL
        S.pc = 0x4769c
        return
end
EsoDoom.AotBlockInsnCounts[0x478f8] = 11

EsoDoom.AotBlocks[0x47924] = function(S)
        -- 0x00047924 LW
        S.R6 = S.mem[(S.R16 + (72))] or 0
        -- 0x00047928 LW
        S.R29 = S.mem[(S.R16 + (64))] or 0
        -- 0x0004792c LW
        S.R10 = S.mem[(S.R16 + (140))] or 0
        -- 0x00047930 LW
        S.R28 = S.mem[(S.R16 + (144))] or 0
        -- 0x00047934 ADD
        S.R6 = BitAnd((S.R30 + S.R6), 0xFFFFFFFF)
        -- 0x00047938 SUB
        S.R6 = BitAnd((S.R6 - S.R29), 0xFFFFFFFF)
        -- 0x0004793c SW
        S.mem[(S.R13 + (12))] = S.R0
        -- 0x00047940 SW
        S.mem[(S.R14 + (12))] = S.R0
        -- 0x00047944 SW
        S.mem[(S.R11 + (12))] = S.R0
        -- 0x00047948 SW
        S.mem[(S.R12 + (12))] = S.R0
        -- 0x0004794c ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00047950 ADD
        S.R14 = BitAnd((S.R10 + S.R28), 0xFFFFFFFF)
        -- 0x00047954 ADDI
        S.R13 = BitAnd((S.R16 + (120)), 0xFFFFFFFF)
        -- 0x00047958 JAL
        S.pc = 0x4769c
        return
end
EsoDoom.AotBlockInsnCounts[0x47924] = 14

EsoDoom.AotBlocks[0x4795c] = function(S)
        -- 0x0004795c LW
        S.R14 = S.mem[(S.R16 + (64))] or 0
        -- 0x00047960 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00047964 JAL
        S.pc = 0x47574
        return
end
EsoDoom.AotBlockInsnCounts[0x4795c] = 3

EsoDoom.AotBlocks[0x47968] = function(S)
        -- 0x00047968 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0004796c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00047970 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00047974 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00047978 BEQ
        if S.R14 == S.R15 then S.pc = 0x4798c else S.pc = 0x4797c end
        return
end
EsoDoom.AotBlockInsnCounts[0x47968] = 5

EsoDoom.AotBlocks[0x4797c] = function(S)
        -- 0x0004797c LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00047980 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00047984 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4798c else S.pc = 0x47988 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4797c] = 3

EsoDoom.AotBlocks[0x47988] = function(S)
        -- 0x00047988 JAL
        S.R1 = 0x4798c
        S.pc = 0x445a8
        return
end
EsoDoom.AotBlockInsnCounts[0x47988] = 1

EsoDoom.AotBlocks[0x4798c] = function(S)
        -- 0x0004798c LW
        S.R12 = S.mem[(S.R3 + (704))] or 0
        -- 0x00047990 LW
        S.R15 = S.mem[(S.R3 + (560))] or 0
        -- 0x00047994 BEQ
        if S.R12 == S.R0 then S.pc = 0x47a54 else S.pc = 0x47998 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4798c] = 3

EsoDoom.AotBlocks[0x47998] = function(S)
        -- 0x00047998 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004799c BEQ
        if S.R15 == S.R12 then S.pc = 0x47bc8 else S.pc = 0x479a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47998] = 2

EsoDoom.AotBlocks[0x479a0] = function(S)
        -- 0x000479a0 LW
        S.R12 = S.mem[(S.R3 + (564))] or 0
        -- 0x000479a4 LUI
        S.R15 = 0x498000
        -- 0x000479a8 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x000479ac SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x000479b0 LW
        S.R16 = S.mem[(S.R15 + (0))] or 0
        -- 0x000479b4 LW
        S.R17 = S.mem[(S.R15 + (4))] or 0
        -- 0x000479b8 LW
        S.R30 = S.mem[(S.R15 + (8))] or 0
        -- 0x000479bc LW
        S.R31 = S.mem[(S.R15 + (12))] or 0
        -- 0x000479c0 LW
        S.R13 = S.mem[(S.R3 + (692))] or 0
        -- 0x000479c4 LW
        S.R15 = S.mem[(S.R3 + (688))] or 0
        -- 0x000479c8 BEQ
        if S.R12 == S.R0 then S.pc = 0x47a74 else S.pc = 0x479cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x479a0] = 11

EsoDoom.AotBlocks[0x479cc] = function(S)
        -- 0x000479cc SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000479d0 BEQ
        if S.R16 == S.R0 then S.pc = 0x47f8c else S.pc = 0x479d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x479cc] = 2

EsoDoom.AotBlocks[0x479d4] = function(S)
        -- 0x000479d4 LW
        S.R7 = S.mem[(S.R15 + (4))] or 0
        -- 0x000479d8 LW
        S.R5 = S.mem[(S.R15 + (8))] or 0
        -- 0x000479dc LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x000479e0 ADDI
        S.R11 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x000479e4 MUL
        do local a = S.R7; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R7 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000479e8 LW
        S.R6 = S.mem[(S.R13 + (16))] or 0
        -- 0x000479ec LW
        S.R28 = S.mem[(S.R13 + (20))] or 0
        -- 0x000479f0 LW
        S.R29 = S.mem[(S.R13 + (24))] or 0
        -- 0x000479f4 LUI
        S.R12 = 0x4cc000
        -- 0x000479f8 LUI
        S.R13 = 0x4cc000
        -- 0x000479fc ADDI
        S.R12 = BitAnd((S.R12 + (-1552)), 0xFFFFFFFF)
        -- 0x00047a00 ADDI
        S.R13 = BitAnd((S.R13 + (-1568)), 0xFFFFFFFF)
        -- 0x00047a04 MUL
        do local a = S.R5; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R5 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047a08 MUL
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047a0c LUI
        S.R11 = 0x4cc000
        -- 0x00047a10 ADDI
        S.R11 = BitAnd((S.R11 + (-1584)), 0xFFFFFFFF)
        -- 0x00047a14 DIV
        do local a = S.R7; local b = S.R6; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R7 = r end
        -- 0x00047a18 DIV
        do local a = S.R5; local b = S.R28; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R5 = r end
        -- 0x00047a1c SW
        S.mem[(S.R12 + (0))] = S.R7
        -- 0x00047a20 DIV
        do local a = S.R10; local b = S.R29; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R10 = r end
        -- 0x00047a24 SW
        S.mem[(S.R13 + (0))] = S.R5
        -- 0x00047a28 SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x00047a2c BNE
        if S.R17 ~= S.R0 then S.pc = 0x482b0 else S.pc = 0x47a30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x479d4] = 23

EsoDoom.AotBlocks[0x47a30] = function(S)
        -- 0x00047a30 BEQ
        if S.R30 == S.R0 then S.pc = 0x48294 else S.pc = 0x47a34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47a30] = 1

EsoDoom.AotBlocks[0x47a34] = function(S)
        -- 0x00047a34 LW
        S.R5 = S.mem[(S.R15 + (28))] or 0
        -- 0x00047a38 BNE
        if S.R31 ~= S.R0 then S.pc = 0x48390 else S.pc = 0x47a3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x47a34] = 2

EsoDoom.AotBlocks[0x47a3c] = function(S)
        -- 0x00047a3c LW
        S.R7 = S.mem[(S.R15 + (20))] or 0
        -- 0x00047a40 LUI
        S.R10 = 0x4cc000
        -- 0x00047a44 ADDI
        S.R10 = BitAnd((S.R10 + (-1764)), 0xFFFFFFFF)
        -- 0x00047a48 SUB
        S.R5 = BitAnd((S.R5 - S.R7), 0xFFFFFFFF)
        -- 0x00047a4c SW
        S.mem[(S.R10 + (0))] = S.R5
        -- 0x00047a50 JAL
        S.pc = 0x48048
        return
end
EsoDoom.AotBlockInsnCounts[0x47a3c] = 6

EsoDoom.AotBlocks[0x47a54] = function(S)
        -- 0x00047a54 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00047a58 BLTU
        if S.R13 < S.R15 then S.pc = 0x47be8 else S.pc = 0x47a5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x47a54] = 2

EsoDoom.AotBlocks[0x47a5c] = function(S)
        -- 0x00047a5c LUI
        S.R11 = 0x7c000
        -- 0x00047a60 ADDI
        S.R11 = BitAnd((S.R11 + (-1292)), 0xFFFFFFFF)
        -- 0x00047a64 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00047a68 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00047a6c LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00047a70 JALR
        do local t = S.R13 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47a5c] = 6

EsoDoom.AotBlocks[0x47a74] = function(S)
        -- 0x00047a74 BEQ
        if S.R16 == S.R0 then S.pc = 0x47ac4 else S.pc = 0x47a78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47a74] = 1

EsoDoom.AotBlocks[0x47a78] = function(S)
        -- 0x00047a78 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x00047a7c LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x00047a80 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00047a84 ADDI
        S.R16 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047a88 MUL
        do local a = S.R10; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047a8c LW
        S.R6 = S.mem[(S.R13 + (16))] or 0
        -- 0x00047a90 LW
        S.R5 = S.mem[(S.R13 + (20))] or 0
        -- 0x00047a94 LW
        S.R29 = S.mem[(S.R13 + (24))] or 0
        -- 0x00047a98 LUI
        S.R7 = 0x4cc000
        -- 0x00047a9c LUI
        S.R28 = 0x4cc000
        -- 0x00047aa0 MUL
        do local a = S.R11; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047aa4 MUL
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047aa8 DIV
        do local a = S.R10; local b = S.R6; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R10 = r end
        -- 0x00047aac LUI
        S.R6 = 0x4cc000
        -- 0x00047ab0 DIV
        do local a = S.R11; local b = S.R5; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R11 = r end
        -- 0x00047ab4 SW
        S.mem[(S.R7 + (-1552))] = S.R10
        -- 0x00047ab8 DIV
        do local a = S.R12; local b = S.R29; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R12 = r end
        -- 0x00047abc SW
        S.mem[(S.R28 + (-1568))] = S.R11
        -- 0x00047ac0 SW
        S.mem[(S.R6 + (-1584))] = S.R12
        -- 0x00047ac4 BEQ
        if S.R17 == S.R0 then S.pc = 0x47b14 else S.pc = 0x47ac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47a78] = 20

EsoDoom.AotBlocks[0x47ac4] = function(S)
        -- 0x00047ac4 BEQ
        if S.R17 == S.R0 then S.pc = 0x47b14 else S.pc = 0x47ac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47ac4] = 1

EsoDoom.AotBlocks[0x47ac8] = function(S)
        -- 0x00047ac8 LW
        S.R10 = S.mem[(S.R15 + (44))] or 0
        -- 0x00047acc LW
        S.R11 = S.mem[(S.R15 + (48))] or 0
        -- 0x00047ad0 LW
        S.R12 = S.mem[(S.R15 + (52))] or 0
        -- 0x00047ad4 ADDI
        S.R16 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047ad8 MUL
        do local a = S.R10; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047adc LW
        S.R7 = S.mem[(S.R13 + (16))] or 0
        -- 0x00047ae0 LW
        S.R29 = S.mem[(S.R13 + (20))] or 0
        -- 0x00047ae4 LW
        S.R28 = S.mem[(S.R13 + (24))] or 0
        -- 0x00047ae8 LUI
        S.R5 = 0x4cc000
        -- 0x00047aec LUI
        S.R6 = 0x4cc000
        -- 0x00047af0 LUI
        S.R17 = 0x4cc000
        -- 0x00047af4 MUL
        do local a = S.R11; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047af8 MUL
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047afc DIV
        do local a = S.R10; local b = S.R7; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R10 = r end
        -- 0x00047b00 DIV
        do local a = S.R11; local b = S.R29; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R11 = r end
        -- 0x00047b04 SW
        S.mem[(S.R5 + (-1548))] = S.R10
        -- 0x00047b08 DIV
        do local a = S.R12; local b = S.R28; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R12 = r end
        -- 0x00047b0c SW
        S.mem[(S.R6 + (-1564))] = S.R11
        -- 0x00047b10 SW
        S.mem[(S.R17 + (-1580))] = S.R12
        -- 0x00047b14 BEQ
        if S.R30 == S.R0 then S.pc = 0x47b64 else S.pc = 0x47b18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47ac8] = 20

EsoDoom.AotBlocks[0x47b14] = function(S)
        -- 0x00047b14 BEQ
        if S.R30 == S.R0 then S.pc = 0x47b64 else S.pc = 0x47b18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47b14] = 1

EsoDoom.AotBlocks[0x47b18] = function(S)
        -- 0x00047b18 LW
        S.R10 = S.mem[(S.R15 + (84))] or 0
        -- 0x00047b1c LW
        S.R11 = S.mem[(S.R15 + (88))] or 0
        -- 0x00047b20 LW
        S.R12 = S.mem[(S.R15 + (92))] or 0
        -- 0x00047b24 ADDI
        S.R16 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047b28 MUL
        do local a = S.R10; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047b2c LW
        S.R5 = S.mem[(S.R13 + (16))] or 0
        -- 0x00047b30 LW
        S.R30 = S.mem[(S.R13 + (20))] or 0
        -- 0x00047b34 LW
        S.R28 = S.mem[(S.R13 + (24))] or 0
        -- 0x00047b38 LUI
        S.R29 = 0x4cc000
        -- 0x00047b3c LUI
        S.R6 = 0x4cc000
        -- 0x00047b40 LUI
        S.R17 = 0x4cc000
        -- 0x00047b44 MUL
        do local a = S.R11; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047b48 MUL
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047b4c DIV
        do local a = S.R10; local b = S.R5; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R10 = r end
        -- 0x00047b50 DIV
        do local a = S.R11; local b = S.R30; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R11 = r end
        -- 0x00047b54 SW
        S.mem[(S.R29 + (-1544))] = S.R10
        -- 0x00047b58 DIV
        do local a = S.R12; local b = S.R28; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R12 = r end
        -- 0x00047b5c SW
        S.mem[(S.R6 + (-1560))] = S.R11
        -- 0x00047b60 SW
        S.mem[(S.R17 + (-1576))] = S.R12
        -- 0x00047b64 BEQ
        if S.R31 == S.R0 then S.pc = 0x47bb4 else S.pc = 0x47b68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47b18] = 20

EsoDoom.AotBlocks[0x47b64] = function(S)
        -- 0x00047b64 BEQ
        if S.R31 == S.R0 then S.pc = 0x47bb4 else S.pc = 0x47b68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47b64] = 1

EsoDoom.AotBlocks[0x47b68] = function(S)
        -- 0x00047b68 LW
        S.R12 = S.mem[(S.R15 + (128))] or 0
        -- 0x00047b6c LW
        S.R11 = S.mem[(S.R15 + (124))] or 0
        -- 0x00047b70 LW
        S.R15 = S.mem[(S.R15 + (132))] or 0
        -- 0x00047b74 ADDI
        S.R10 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047b78 LW
        S.R30 = S.mem[(S.R13 + (16))] or 0
        -- 0x00047b7c LW
        S.R29 = S.mem[(S.R13 + (20))] or 0
        -- 0x00047b80 LW
        S.R6 = S.mem[(S.R13 + (24))] or 0
        -- 0x00047b84 MUL
        do local a = S.R11; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047b88 LUI
        S.R28 = 0x4cc000
        -- 0x00047b8c LUI
        S.R17 = 0x4cc000
        -- 0x00047b90 LUI
        S.R16 = 0x4cc000
        -- 0x00047b94 MUL
        do local a = S.R12; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047b98 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047b9c DIV
        do local a = S.R11; local b = S.R30; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R12 = r end
        -- 0x00047ba0 DIV
        do local a = S.R13; local b = S.R29; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R13 = r end
        -- 0x00047ba4 SW
        S.mem[(S.R28 + (-1540))] = S.R12
        -- 0x00047ba8 DIV
        do local a = S.R15; local b = S.R6; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00047bac SW
        S.mem[(S.R17 + (-1556))] = S.R13
        -- 0x00047bb0 SW
        S.mem[(S.R16 + (-1572))] = S.R15
        -- 0x00047bb4 ADDI
        S.R15 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00047bb8 SW
        S.mem[(S.R3 + (560))] = S.R15
        -- 0x00047bbc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00047bc0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00047bc4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47b68] = 24

EsoDoom.AotBlocks[0x47bb4] = function(S)
        -- 0x00047bb4 ADDI
        S.R15 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00047bb8 SW
        S.mem[(S.R3 + (560))] = S.R15
        -- 0x00047bbc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00047bc0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00047bc4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47bb4] = 5

EsoDoom.AotBlocks[0x47bbc] = function(S)
        -- 0x00047bbc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00047bc0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00047bc4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47bbc] = 3

EsoDoom.AotBlocks[0x47bc8] = function(S)
        -- 0x00047bc8 LW
        S.R12 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00047bcc ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00047bd0 BNE
        if S.R12 ~= S.R14 then S.pc = 0x48330 else S.pc = 0x47bd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47bc8] = 3

EsoDoom.AotBlocks[0x47bd4] = function(S)
        -- 0x00047bd4 SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x00047bd8 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00047bdc SW
        S.mem[(S.R3 + (696))] = S.R12
        -- 0x00047be0 SW
        S.mem[(S.R3 + (684))] = S.R15
        -- 0x00047be4 JAL
        S.pc = 0x47bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x47bd4] = 5

EsoDoom.AotBlocks[0x47be8] = function(S)
        -- 0x00047be8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00047bec BEQ
        if S.R13 == S.R0 then S.pc = 0x47bbc else S.pc = 0x47bf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47be8] = 2

EsoDoom.AotBlocks[0x47bf0] = function(S)
        -- 0x00047bf0 LW
        S.R13 = S.mem[(S.R3 + (668))] or 0
        -- 0x00047bf4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00047bf8 SW
        S.mem[(S.R3 + (668))] = S.R13
        -- 0x00047bfc BNE
        if S.R13 ~= S.R0 then S.pc = 0x47bbc else S.pc = 0x47c00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47bf0] = 4

EsoDoom.AotBlocks[0x47c00] = function(S)
        -- 0x00047c00 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00047c04 ADDI
        S.R13 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00047c08 SW
        S.mem[(S.R3 + (560))] = S.R15
        -- 0x00047c0c SW
        S.mem[(S.R3 + (668))] = S.R13
        -- 0x00047c10 JAL
        S.pc = 0x47bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x47c00] = 5

EsoDoom.AotBlocks[0x47c14] = function(S)
        -- 0x00047c14 LUI
        S.R15 = 0x498000
        -- 0x00047c18 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00047c1c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00047c20 LW
        S.R10 = S.mem[(S.R3 + (688))] or 0
        -- 0x00047c24 LW
        S.R17 = S.mem[(S.R3 + (692))] or 0
        -- 0x00047c28 BEQ
        if S.R13 == S.R0 then S.pc = 0x48224 else S.pc = 0x47c2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x47c14] = 6

EsoDoom.AotBlocks[0x47c2c] = function(S)
        -- 0x00047c2c LW
        S.R11 = S.mem[(S.R10 + (4))] or 0
        -- 0x00047c30 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047c34 LW
        S.R13 = S.mem[(S.R17 + (16))] or 0
        -- 0x00047c38 MUL
        do local a = S.R11; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047c3c LUI
        S.R12 = 0x4cc000
        -- 0x00047c40 LW
        S.R16 = S.mem[(S.R12 + (-1552))] or 0
        -- 0x00047c44 ADDI
        S.R16 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x00047c48 SW
        S.mem[(S.R12 + (-1552))] = S.R16
        -- 0x00047c4c DIV
        do local a = S.R11; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R13 = r end
        -- 0x00047c50 BGE
        do local a = S.R16; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x48220 else S.pc = 0x47c54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47c2c] = 10

EsoDoom.AotBlocks[0x47c54] = function(S)
        -- 0x00047c54 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00047c58 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x00047c5c BEQ
        if S.R13 == S.R0 then S.pc = 0x47c90 else S.pc = 0x47c60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47c54] = 3

EsoDoom.AotBlocks[0x47c58] = function(S)
        -- 0x00047c58 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x00047c5c BEQ
        if S.R13 == S.R0 then S.pc = 0x47c90 else S.pc = 0x47c60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47c58] = 2

