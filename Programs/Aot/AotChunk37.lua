-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x47c60] = function(S)
        -- 0x00047c60 LW
        S.R11 = S.mem[(S.R10 + (44))] or 0
        -- 0x00047c64 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047c68 LW
        S.R13 = S.mem[(S.R17 + (16))] or 0
        -- 0x00047c6c MUL
        do local a = S.R11; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047c70 LUI
        S.R12 = 0x4cc000
        -- 0x00047c74 ADDI
        S.R12 = BitAnd((S.R12 + (-1552)), 0xFFFFFFFF)
        -- 0x00047c78 LW
        S.R16 = S.mem[(S.R12 + (4))] or 0
        -- 0x00047c7c ADDI
        S.R16 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x00047c80 SW
        S.mem[(S.R12 + (4))] = S.R16
        -- 0x00047c84 DIV
        do local a = S.R11; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R11 = r end
        -- 0x00047c88 BLT
        do local a = S.R16; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4835c else S.pc = 0x47c8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47c60] = 11

EsoDoom.AotBlocks[0x47c8c] = function(S)
        -- 0x00047c8c SW
        S.mem[(S.R12 + (4))] = S.R11
        -- 0x00047c90 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x00047c94 BEQ
        if S.R13 == S.R0 then S.pc = 0x47cc8 else S.pc = 0x47c98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47c8c] = 3

EsoDoom.AotBlocks[0x47c90] = function(S)
        -- 0x00047c90 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x00047c94 BEQ
        if S.R13 == S.R0 then S.pc = 0x47cc8 else S.pc = 0x47c98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47c90] = 2

EsoDoom.AotBlocks[0x47c98] = function(S)
        -- 0x00047c98 LW
        S.R13 = S.mem[(S.R17 + (16))] or 0
        -- 0x00047c9c LUI
        S.R12 = 0x4cc000
        -- 0x00047ca0 ADDI
        S.R12 = BitAnd((S.R12 + (-1552)), 0xFFFFFFFF)
        -- 0x00047ca4 LW
        S.R11 = S.mem[(S.R10 + (84))] or 0
        -- 0x00047ca8 ADDI
        S.R28 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047cac LW
        S.R16 = S.mem[(S.R12 + (8))] or 0
        -- 0x00047cb0 MUL
        do local a = S.R11; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047cb4 ADDI
        S.R16 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x00047cb8 SW
        S.mem[(S.R12 + (8))] = S.R16
        -- 0x00047cbc DIV
        do local a = S.R11; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R11 = r end
        -- 0x00047cc0 BLT
        do local a = S.R16; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x482ec else S.pc = 0x47cc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47c98] = 11

EsoDoom.AotBlocks[0x47ca4] = function(S)
        -- 0x00047ca4 LW
        S.R11 = S.mem[(S.R10 + (84))] or 0
        -- 0x00047ca8 ADDI
        S.R28 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047cac LW
        S.R16 = S.mem[(S.R12 + (8))] or 0
        -- 0x00047cb0 MUL
        do local a = S.R11; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047cb4 ADDI
        S.R16 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x00047cb8 SW
        S.mem[(S.R12 + (8))] = S.R16
        -- 0x00047cbc DIV
        do local a = S.R11; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R11 = r end
        -- 0x00047cc0 BLT
        do local a = S.R16; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x482ec else S.pc = 0x47cc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47ca4] = 8

EsoDoom.AotBlocks[0x47cc4] = function(S)
        -- 0x00047cc4 SW
        S.mem[(S.R12 + (8))] = S.R11
        -- 0x00047cc8 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x00047ccc BEQ
        if S.R15 == S.R0 then S.pc = 0x47d00 else S.pc = 0x47cd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47cc4] = 3

EsoDoom.AotBlocks[0x47cc8] = function(S)
        -- 0x00047cc8 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x00047ccc BEQ
        if S.R15 == S.R0 then S.pc = 0x47d00 else S.pc = 0x47cd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47cc8] = 2

EsoDoom.AotBlocks[0x47cd0] = function(S)
        -- 0x00047cd0 LW
        S.R13 = S.mem[(S.R17 + (16))] or 0
        -- 0x00047cd4 LUI
        S.R12 = 0x4cc000
        -- 0x00047cd8 ADDI
        S.R12 = BitAnd((S.R12 + (-1552)), 0xFFFFFFFF)
        -- 0x00047cdc LW
        S.R15 = S.mem[(S.R10 + (124))] or 0
        -- 0x00047ce0 ADDI
        S.R10 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047ce4 LW
        S.R11 = S.mem[(S.R12 + (12))] or 0
        -- 0x00047ce8 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047cec ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x00047cf0 SW
        S.mem[(S.R12 + (12))] = S.R11
        -- 0x00047cf4 DIV
        do local a = S.R15; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00047cf8 BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x47cfc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47cd0] = 11

EsoDoom.AotBlocks[0x47cdc] = function(S)
        -- 0x00047cdc LW
        S.R15 = S.mem[(S.R10 + (124))] or 0
        -- 0x00047ce0 ADDI
        S.R10 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047ce4 LW
        S.R11 = S.mem[(S.R12 + (12))] or 0
        -- 0x00047ce8 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047cec ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x00047cf0 SW
        S.mem[(S.R12 + (12))] = S.R11
        -- 0x00047cf4 DIV
        do local a = S.R15; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00047cf8 BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x47cfc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47cdc] = 8

EsoDoom.AotBlocks[0x47cfc] = function(S)
        -- 0x00047cfc SW
        S.mem[(S.R12 + (12))] = S.R15
        -- 0x00047d00 BNE
        if S.R6 ~= S.R0 then S.pc = 0x47bbc else S.pc = 0x47d04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47cfc] = 2

EsoDoom.AotBlocks[0x47d00] = function(S)
        -- 0x00047d00 BNE
        if S.R6 ~= S.R0 then S.pc = 0x47bbc else S.pc = 0x47d04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47d00] = 1

EsoDoom.AotBlocks[0x47d04] = function(S)
        -- 0x00047d04 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00047d08 SW
        S.mem[(S.R3 + (560))] = S.R15
        -- 0x00047d0c JAL
        S.pc = 0x47bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x47d04] = 3

EsoDoom.AotBlocks[0x47d10] = function(S)
        -- 0x00047d10 LUI
        S.R15 = 0x498000
        -- 0x00047d14 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00047d18 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00047d1c LW
        S.R10 = S.mem[(S.R3 + (688))] or 0
        -- 0x00047d20 LW
        S.R17 = S.mem[(S.R3 + (692))] or 0
        -- 0x00047d24 BEQ
        if S.R13 == S.R0 then S.pc = 0x48218 else S.pc = 0x47d28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47d10] = 6

EsoDoom.AotBlocks[0x47d28] = function(S)
        -- 0x00047d28 LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x00047d2c ADDI
        S.R11 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047d30 LW
        S.R13 = S.mem[(S.R17 + (24))] or 0
        -- 0x00047d34 MUL
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047d38 LUI
        S.R11 = 0x4cc000
        -- 0x00047d3c LW
        S.R16 = S.mem[(S.R11 + (-1584))] or 0
        -- 0x00047d40 ADDI
        S.R16 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x00047d44 SW
        S.mem[(S.R11 + (-1584))] = S.R16
        -- 0x00047d48 DIV
        do local a = S.R12; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R13 = r end
        -- 0x00047d4c BGE
        do local a = S.R16; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x48214 else S.pc = 0x47d50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47d28] = 10

EsoDoom.AotBlocks[0x47d50] = function(S)
        -- 0x00047d50 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00047d54 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x00047d58 BEQ
        if S.R13 == S.R0 then S.pc = 0x47d8c else S.pc = 0x47d5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x47d50] = 3

EsoDoom.AotBlocks[0x47d54] = function(S)
        -- 0x00047d54 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x00047d58 BEQ
        if S.R13 == S.R0 then S.pc = 0x47d8c else S.pc = 0x47d5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x47d54] = 2

EsoDoom.AotBlocks[0x47d5c] = function(S)
        -- 0x00047d5c LW
        S.R12 = S.mem[(S.R10 + (52))] or 0
        -- 0x00047d60 ADDI
        S.R11 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047d64 LW
        S.R13 = S.mem[(S.R17 + (24))] or 0
        -- 0x00047d68 MUL
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047d6c LUI
        S.R11 = 0x4cc000
        -- 0x00047d70 ADDI
        S.R11 = BitAnd((S.R11 + (-1584)), 0xFFFFFFFF)
        -- 0x00047d74 LW
        S.R16 = S.mem[(S.R11 + (4))] or 0
        -- 0x00047d78 ADDI
        S.R16 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x00047d7c SW
        S.mem[(S.R11 + (4))] = S.R16
        -- 0x00047d80 DIV
        do local a = S.R12; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R12 = r end
        -- 0x00047d84 BLT
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4836c else S.pc = 0x47d88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47d5c] = 11

EsoDoom.AotBlocks[0x47d88] = function(S)
        -- 0x00047d88 SW
        S.mem[(S.R11 + (4))] = S.R12
        -- 0x00047d8c LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x00047d90 BEQ
        if S.R13 == S.R0 then S.pc = 0x47dc4 else S.pc = 0x47d94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47d88] = 3

EsoDoom.AotBlocks[0x47d8c] = function(S)
        -- 0x00047d8c LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x00047d90 BEQ
        if S.R13 == S.R0 then S.pc = 0x47dc4 else S.pc = 0x47d94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47d8c] = 2

EsoDoom.AotBlocks[0x47d94] = function(S)
        -- 0x00047d94 LW
        S.R13 = S.mem[(S.R17 + (24))] or 0
        -- 0x00047d98 LUI
        S.R11 = 0x4cc000
        -- 0x00047d9c ADDI
        S.R11 = BitAnd((S.R11 + (-1584)), 0xFFFFFFFF)
        -- 0x00047da0 LW
        S.R12 = S.mem[(S.R10 + (92))] or 0
        -- 0x00047da4 ADDI
        S.R28 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047da8 LW
        S.R16 = S.mem[(S.R11 + (8))] or 0
        -- 0x00047dac MUL
        do local a = S.R12; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047db0 ADDI
        S.R16 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x00047db4 SW
        S.mem[(S.R11 + (8))] = S.R16
        -- 0x00047db8 DIV
        do local a = S.R12; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R12 = r end
        -- 0x00047dbc BLT
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x482dc else S.pc = 0x47dc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47d94] = 11

EsoDoom.AotBlocks[0x47da0] = function(S)
        -- 0x00047da0 LW
        S.R12 = S.mem[(S.R10 + (92))] or 0
        -- 0x00047da4 ADDI
        S.R28 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047da8 LW
        S.R16 = S.mem[(S.R11 + (8))] or 0
        -- 0x00047dac MUL
        do local a = S.R12; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047db0 ADDI
        S.R16 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x00047db4 SW
        S.mem[(S.R11 + (8))] = S.R16
        -- 0x00047db8 DIV
        do local a = S.R12; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R12 = r end
        -- 0x00047dbc BLT
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x482dc else S.pc = 0x47dc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47da0] = 8

EsoDoom.AotBlocks[0x47dc0] = function(S)
        -- 0x00047dc0 SW
        S.mem[(S.R11 + (8))] = S.R12
        -- 0x00047dc4 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x00047dc8 BEQ
        if S.R15 == S.R0 then S.pc = 0x47dfc else S.pc = 0x47dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x47dc0] = 3

EsoDoom.AotBlocks[0x47dc4] = function(S)
        -- 0x00047dc4 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x00047dc8 BEQ
        if S.R15 == S.R0 then S.pc = 0x47dfc else S.pc = 0x47dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x47dc4] = 2

EsoDoom.AotBlocks[0x47dcc] = function(S)
        -- 0x00047dcc LW
        S.R13 = S.mem[(S.R17 + (24))] or 0
        -- 0x00047dd0 LUI
        S.R11 = 0x4cc000
        -- 0x00047dd4 ADDI
        S.R11 = BitAnd((S.R11 + (-1584)), 0xFFFFFFFF)
        -- 0x00047dd8 LW
        S.R15 = S.mem[(S.R10 + (132))] or 0
        -- 0x00047ddc ADDI
        S.R10 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047de0 LW
        S.R12 = S.mem[(S.R11 + (12))] or 0
        -- 0x00047de4 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047de8 ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x00047dec SW
        S.mem[(S.R11 + (12))] = S.R12
        -- 0x00047df0 DIV
        do local a = S.R15; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00047df4 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x47df8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47dcc] = 11

EsoDoom.AotBlocks[0x47dd8] = function(S)
        -- 0x00047dd8 LW
        S.R15 = S.mem[(S.R10 + (132))] or 0
        -- 0x00047ddc ADDI
        S.R10 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047de0 LW
        S.R12 = S.mem[(S.R11 + (12))] or 0
        -- 0x00047de4 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047de8 ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x00047dec SW
        S.mem[(S.R11 + (12))] = S.R12
        -- 0x00047df0 DIV
        do local a = S.R15; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00047df4 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x47df8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47dd8] = 8

EsoDoom.AotBlocks[0x47df8] = function(S)
        -- 0x00047df8 SW
        S.mem[(S.R11 + (12))] = S.R15
        -- 0x00047dfc BNE
        if S.R6 ~= S.R0 then S.pc = 0x47bbc else S.pc = 0x47e00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47df8] = 2

EsoDoom.AotBlocks[0x47dfc] = function(S)
        -- 0x00047dfc BNE
        if S.R6 ~= S.R0 then S.pc = 0x47bbc else S.pc = 0x47e00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47dfc] = 1

EsoDoom.AotBlocks[0x47e00] = function(S)
        -- 0x00047e00 LW
        S.R15 = S.mem[(S.R3 + (564))] or 0
        -- 0x00047e04 BEQ
        if S.R15 == S.R0 then S.pc = 0x481f8 else S.pc = 0x47e08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47e00] = 2

EsoDoom.AotBlocks[0x47e08] = function(S)
        -- 0x00047e08 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00047e0c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00047e10 SW
        S.mem[(S.R3 + (560))] = S.R15
        -- 0x00047e14 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00047e18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47e08] = 5

EsoDoom.AotBlocks[0x47e0c] = function(S)
        -- 0x00047e0c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00047e10 SW
        S.mem[(S.R3 + (560))] = S.R15
        -- 0x00047e14 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00047e18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47e0c] = 4

EsoDoom.AotBlocks[0x47e1c] = function(S)
        -- 0x00047e1c LUI
        S.R15 = 0x498000
        -- 0x00047e20 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00047e24 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00047e28 LW
        S.R10 = S.mem[(S.R3 + (688))] or 0
        -- 0x00047e2c LW
        S.R17 = S.mem[(S.R3 + (692))] or 0
        -- 0x00047e30 BEQ
        if S.R13 == S.R0 then S.pc = 0x4820c else S.pc = 0x47e34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47e1c] = 6

EsoDoom.AotBlocks[0x47e34] = function(S)
        -- 0x00047e34 LW
        S.R11 = S.mem[(S.R10 + (8))] or 0
        -- 0x00047e38 ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047e3c LW
        S.R12 = S.mem[(S.R17 + (20))] or 0
        -- 0x00047e40 MUL
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047e44 LUI
        S.R13 = 0x4cc000
        -- 0x00047e48 LW
        S.R16 = S.mem[(S.R13 + (-1568))] or 0
        -- 0x00047e4c ADDI
        S.R16 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x00047e50 SW
        S.mem[(S.R13 + (-1568))] = S.R16
        -- 0x00047e54 DIV
        do local a = S.R11; local b = S.R12; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R12 = r end
        -- 0x00047e58 BGE
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x48208 else S.pc = 0x47e5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47e34] = 10

EsoDoom.AotBlocks[0x47e5c] = function(S)
        -- 0x00047e5c ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00047e60 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x00047e64 BEQ
        if S.R13 == S.R0 then S.pc = 0x47e98 else S.pc = 0x47e68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47e5c] = 3

EsoDoom.AotBlocks[0x47e60] = function(S)
        -- 0x00047e60 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x00047e64 BEQ
        if S.R13 == S.R0 then S.pc = 0x47e98 else S.pc = 0x47e68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47e60] = 2

EsoDoom.AotBlocks[0x47e68] = function(S)
        -- 0x00047e68 LW
        S.R11 = S.mem[(S.R10 + (48))] or 0
        -- 0x00047e6c ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047e70 LW
        S.R12 = S.mem[(S.R17 + (20))] or 0
        -- 0x00047e74 MUL
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047e78 LUI
        S.R13 = 0x4cc000
        -- 0x00047e7c ADDI
        S.R13 = BitAnd((S.R13 + (-1568)), 0xFFFFFFFF)
        -- 0x00047e80 LW
        S.R16 = S.mem[(S.R13 + (4))] or 0
        -- 0x00047e84 ADDI
        S.R16 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x00047e88 SW
        S.mem[(S.R13 + (4))] = S.R16
        -- 0x00047e8c DIV
        do local a = S.R11; local b = S.R12; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R11 = r end
        -- 0x00047e90 BLT
        do local a = S.R16; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4837c else S.pc = 0x47e94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47e68] = 11

EsoDoom.AotBlocks[0x47e94] = function(S)
        -- 0x00047e94 SW
        S.mem[(S.R13 + (4))] = S.R11
        -- 0x00047e98 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x00047e9c BEQ
        if S.R13 == S.R0 then S.pc = 0x47ed0 else S.pc = 0x47ea0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47e94] = 3

EsoDoom.AotBlocks[0x47e98] = function(S)
        -- 0x00047e98 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x00047e9c BEQ
        if S.R13 == S.R0 then S.pc = 0x47ed0 else S.pc = 0x47ea0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47e98] = 2

EsoDoom.AotBlocks[0x47ea0] = function(S)
        -- 0x00047ea0 LW
        S.R12 = S.mem[(S.R17 + (20))] or 0
        -- 0x00047ea4 LUI
        S.R13 = 0x4cc000
        -- 0x00047ea8 ADDI
        S.R13 = BitAnd((S.R13 + (-1568)), 0xFFFFFFFF)
        -- 0x00047eac LW
        S.R11 = S.mem[(S.R10 + (88))] or 0
        -- 0x00047eb0 ADDI
        S.R28 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047eb4 LW
        S.R16 = S.mem[(S.R13 + (8))] or 0
        -- 0x00047eb8 MUL
        do local a = S.R11; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047ebc ADDI
        S.R16 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x00047ec0 SW
        S.mem[(S.R13 + (8))] = S.R16
        -- 0x00047ec4 DIV
        do local a = S.R11; local b = S.R12; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R11 = r end
        -- 0x00047ec8 BLT
        do local a = S.R16; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x482fc else S.pc = 0x47ecc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47ea0] = 11

EsoDoom.AotBlocks[0x47eac] = function(S)
        -- 0x00047eac LW
        S.R11 = S.mem[(S.R10 + (88))] or 0
        -- 0x00047eb0 ADDI
        S.R28 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047eb4 LW
        S.R16 = S.mem[(S.R13 + (8))] or 0
        -- 0x00047eb8 MUL
        do local a = S.R11; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047ebc ADDI
        S.R16 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x00047ec0 SW
        S.mem[(S.R13 + (8))] = S.R16
        -- 0x00047ec4 DIV
        do local a = S.R11; local b = S.R12; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R11 = r end
        -- 0x00047ec8 BLT
        do local a = S.R16; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x482fc else S.pc = 0x47ecc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47eac] = 8

EsoDoom.AotBlocks[0x47ecc] = function(S)
        -- 0x00047ecc SW
        S.mem[(S.R13 + (8))] = S.R11
        -- 0x00047ed0 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x00047ed4 BEQ
        if S.R15 == S.R0 then S.pc = 0x47f08 else S.pc = 0x47ed8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47ecc] = 3

EsoDoom.AotBlocks[0x47ed0] = function(S)
        -- 0x00047ed0 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x00047ed4 BEQ
        if S.R15 == S.R0 then S.pc = 0x47f08 else S.pc = 0x47ed8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47ed0] = 2

EsoDoom.AotBlocks[0x47ed8] = function(S)
        -- 0x00047ed8 LW
        S.R12 = S.mem[(S.R17 + (20))] or 0
        -- 0x00047edc LUI
        S.R13 = 0x4cc000
        -- 0x00047ee0 ADDI
        S.R13 = BitAnd((S.R13 + (-1568)), 0xFFFFFFFF)
        -- 0x00047ee4 LW
        S.R15 = S.mem[(S.R10 + (128))] or 0
        -- 0x00047ee8 ADDI
        S.R10 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047eec LW
        S.R11 = S.mem[(S.R13 + (12))] or 0
        -- 0x00047ef0 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047ef4 ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x00047ef8 SW
        S.mem[(S.R13 + (12))] = S.R11
        -- 0x00047efc DIV
        do local a = S.R15; local b = S.R12; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00047f00 BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x47f04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47ed8] = 11

EsoDoom.AotBlocks[0x47ee4] = function(S)
        -- 0x00047ee4 LW
        S.R15 = S.mem[(S.R10 + (128))] or 0
        -- 0x00047ee8 ADDI
        S.R10 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047eec LW
        S.R11 = S.mem[(S.R13 + (12))] or 0
        -- 0x00047ef0 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047ef4 ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x00047ef8 SW
        S.mem[(S.R13 + (12))] = S.R11
        -- 0x00047efc DIV
        do local a = S.R15; local b = S.R12; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00047f00 BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x47f04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47ee4] = 8

EsoDoom.AotBlocks[0x47f04] = function(S)
        -- 0x00047f04 SW
        S.mem[(S.R13 + (12))] = S.R15
        -- 0x00047f08 BNE
        if S.R6 ~= S.R0 then S.pc = 0x47bbc else S.pc = 0x47f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x47f04] = 2

EsoDoom.AotBlocks[0x47f08] = function(S)
        -- 0x00047f08 BNE
        if S.R6 ~= S.R0 then S.pc = 0x47bbc else S.pc = 0x47f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x47f08] = 1

EsoDoom.AotBlocks[0x47f0c] = function(S)
        -- 0x00047f0c ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00047f10 SW
        S.mem[(S.R3 + (560))] = S.R15
        -- 0x00047f14 JAL
        S.pc = 0x47bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x47f0c] = 3

EsoDoom.AotBlocks[0x47f18] = function(S)
        -- 0x00047f18 LUI
        S.R15 = 0x498000
        -- 0x00047f1c ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00047f20 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00047f24 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x00047f28 LW
        S.R16 = S.mem[(S.R15 + (8))] or 0
        -- 0x00047f2c LW
        S.R17 = S.mem[(S.R15 + (12))] or 0
        -- 0x00047f30 LW
        S.R15 = S.mem[(S.R3 + (688))] or 0
        -- 0x00047f34 BNE
        if S.R13 ~= S.R0 then S.pc = 0x48154 else S.pc = 0x47f38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47f18] = 8

EsoDoom.AotBlocks[0x47f38] = function(S)
        -- 0x00047f38 BNE
        if S.R11 ~= S.R0 then S.pc = 0x48260 else S.pc = 0x47f3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x47f38] = 1

EsoDoom.AotBlocks[0x47f3c] = function(S)
        -- 0x00047f3c BEQ
        if S.R16 == S.R0 then S.pc = 0x484ec else S.pc = 0x47f40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47f3c] = 1

EsoDoom.AotBlocks[0x47f40] = function(S)
        -- 0x00047f40 LUI
        S.R13 = 0x4cc000
        -- 0x00047f44 ADDI
        S.R13 = BitAnd((S.R13 + (-1764)), 0xFFFFFFFF)
        -- 0x00047f48 LW
        S.R12 = S.mem[(S.R13 + (8))] or 0
        -- 0x00047f4c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00047f50 SW
        S.mem[(S.R13 + (8))] = S.R12
        -- 0x00047f54 BEQ
        if S.R17 == S.R0 then S.pc = 0x484d4 else S.pc = 0x47f58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47f40] = 6

EsoDoom.AotBlocks[0x47f58] = function(S)
        -- 0x00047f58 LW
        S.R11 = S.mem[(S.R15 + (112))] or 0
        -- 0x00047f5c LW
        S.R10 = S.mem[(S.R15 + (108))] or 0
        -- 0x00047f60 SUB
        S.R11 = BitAnd((S.R11 - S.R10), 0xFFFFFFFF)
        -- 0x00047f64 BGE
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4864c else S.pc = 0x47f68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47f58] = 4

EsoDoom.AotBlocks[0x47f68] = function(S)
        -- 0x00047f68 LW
        S.R14 = S.mem[(S.R13 + (12))] or 0
        -- 0x00047f6c LW
        S.R12 = S.mem[(S.R15 + (148))] or 0
        -- 0x00047f70 LW
        S.R11 = S.mem[(S.R15 + (152))] or 0
        -- 0x00047f74 ADDI
        S.R15 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00047f78 SW
        S.mem[(S.R13 + (12))] = S.R15
        -- 0x00047f7c SUB
        S.R14 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00047f80 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x47f84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47f68] = 7

EsoDoom.AotBlocks[0x47f84] = function(S)
        -- 0x00047f84 SW
        S.mem[(S.R13 + (12))] = S.R14
        -- 0x00047f88 JAL
        S.pc = 0x47bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x47f84] = 2

EsoDoom.AotBlocks[0x47f8c] = function(S)
        -- 0x00047f8c BEQ
        if S.R17 == S.R0 then S.pc = 0x48018 else S.pc = 0x47f90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47f8c] = 1

EsoDoom.AotBlocks[0x47f90] = function(S)
        -- 0x00047f90 LW
        S.R6 = S.mem[(S.R13 + (16))] or 0
        -- 0x00047f94 LW
        S.R28 = S.mem[(S.R13 + (20))] or 0
        -- 0x00047f98 LW
        S.R29 = S.mem[(S.R13 + (24))] or 0
        -- 0x00047f9c LUI
        S.R12 = 0x4cc000
        -- 0x00047fa0 LUI
        S.R13 = 0x4cc000
        -- 0x00047fa4 LUI
        S.R11 = 0x4cc000
        -- 0x00047fa8 LUI
        S.R10 = 0x4cc000
        -- 0x00047fac ADDI
        S.R12 = BitAnd((S.R12 + (-1552)), 0xFFFFFFFF)
        -- 0x00047fb0 ADDI
        S.R13 = BitAnd((S.R13 + (-1568)), 0xFFFFFFFF)
        -- 0x00047fb4 ADDI
        S.R11 = BitAnd((S.R11 + (-1584)), 0xFFFFFFFF)
        -- 0x00047fb8 ADDI
        S.R10 = BitAnd((S.R10 + (-1764)), 0xFFFFFFFF)
        -- 0x00047fbc LW
        S.R5 = S.mem[(S.R15 + (44))] or 0
        -- 0x00047fc0 ADDI
        S.R8 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047fc4 LW
        S.R7 = S.mem[(S.R15 + (48))] or 0
        -- 0x00047fc8 MUL
        do local a = S.R5; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R5 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047fcc DIV
        do local a = S.R5; local b = S.R6; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R5 = r end
        -- 0x00047fd0 SW
        S.mem[(S.R12 + (4))] = S.R5
        -- 0x00047fd4 LW
        S.R5 = S.mem[(S.R15 + (52))] or 0
        -- 0x00047fd8 MUL
        do local a = S.R7; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R7 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047fdc MUL
        do local a = S.R5; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R5 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047fe0 DIV
        do local a = S.R7; local b = S.R28; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R7 = r end
        -- 0x00047fe4 DIV
        do local a = S.R5; local b = S.R29; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R5 = r end
        -- 0x00047fe8 SW
        S.mem[(S.R13 + (4))] = S.R7
        -- 0x00047fec SW
        S.mem[(S.R11 + (4))] = S.R5
        -- 0x00047ff0 BEQ
        if S.R16 == S.R0 then S.pc = 0x48144 else S.pc = 0x47ff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47f90] = 25

EsoDoom.AotBlocks[0x47fbc] = function(S)
        -- 0x00047fbc LW
        S.R5 = S.mem[(S.R15 + (44))] or 0
        -- 0x00047fc0 ADDI
        S.R8 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00047fc4 LW
        S.R7 = S.mem[(S.R15 + (48))] or 0
        -- 0x00047fc8 MUL
        do local a = S.R5; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R5 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047fcc DIV
        do local a = S.R5; local b = S.R6; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R5 = r end
        -- 0x00047fd0 SW
        S.mem[(S.R12 + (4))] = S.R5
        -- 0x00047fd4 LW
        S.R5 = S.mem[(S.R15 + (52))] or 0
        -- 0x00047fd8 MUL
        do local a = S.R7; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R7 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047fdc MUL
        do local a = S.R5; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R5 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00047fe0 DIV
        do local a = S.R7; local b = S.R28; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R7 = r end
        -- 0x00047fe4 DIV
        do local a = S.R5; local b = S.R29; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R5 = r end
        -- 0x00047fe8 SW
        S.mem[(S.R13 + (4))] = S.R7
        -- 0x00047fec SW
        S.mem[(S.R11 + (4))] = S.R5
        -- 0x00047ff0 BEQ
        if S.R16 == S.R0 then S.pc = 0x48144 else S.pc = 0x47ff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47fbc] = 14

EsoDoom.AotBlocks[0x47ff4] = function(S)
        -- 0x00047ff4 LW
        S.R5 = S.mem[(S.R15 + (60))] or 0
        -- 0x00047ff8 BNE
        if S.R30 ~= S.R0 then S.pc = 0x4830c else S.pc = 0x47ffc end
        return
end
EsoDoom.AotBlockInsnCounts[0x47ff4] = 2

EsoDoom.AotBlocks[0x47ff8] = function(S)
        -- 0x00047ff8 BNE
        if S.R30 ~= S.R0 then S.pc = 0x4830c else S.pc = 0x47ffc end
        return
end
EsoDoom.AotBlockInsnCounts[0x47ff8] = 1

EsoDoom.AotBlocks[0x47ffc] = function(S)
        -- 0x00047ffc BEQ
        if S.R31 == S.R0 then S.pc = 0x48638 else S.pc = 0x48000 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47ffc] = 1

EsoDoom.AotBlocks[0x48000] = function(S)
        -- 0x00048000 LW
        S.R31 = S.mem[(S.R15 + (72))] or 0
        -- 0x00048004 LW
        S.R7 = S.mem[(S.R15 + (64))] or 0
        -- 0x00048008 ADD
        S.R31 = BitAnd((S.R5 + S.R31), 0xFFFFFFFF)
        -- 0x0004800c SUB
        S.R31 = BitAnd((S.R31 - S.R7), 0xFFFFFFFF)
        -- 0x00048010 SW
        S.mem[(S.R10 + (4))] = S.R31
        -- 0x00048014 JAL
        S.pc = 0x480dc
        return
end
EsoDoom.AotBlockInsnCounts[0x48000] = 6

EsoDoom.AotBlocks[0x48018] = function(S)
        -- 0x00048018 BEQ
        if S.R30 == S.R0 then S.pc = 0x480ac else S.pc = 0x4801c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48018] = 1

EsoDoom.AotBlocks[0x4801c] = function(S)
        -- 0x0004801c LW
        S.R6 = S.mem[(S.R13 + (16))] or 0
        -- 0x00048020 LW
        S.R28 = S.mem[(S.R13 + (20))] or 0
        -- 0x00048024 LW
        S.R29 = S.mem[(S.R13 + (24))] or 0
        -- 0x00048028 LUI
        S.R12 = 0x4cc000
        -- 0x0004802c LUI
        S.R13 = 0x4cc000
        -- 0x00048030 LUI
        S.R11 = 0x4cc000
        -- 0x00048034 LUI
        S.R10 = 0x4cc000
        -- 0x00048038 ADDI
        S.R12 = BitAnd((S.R12 + (-1552)), 0xFFFFFFFF)
        -- 0x0004803c ADDI
        S.R13 = BitAnd((S.R13 + (-1568)), 0xFFFFFFFF)
        -- 0x00048040 ADDI
        S.R11 = BitAnd((S.R11 + (-1584)), 0xFFFFFFFF)
        -- 0x00048044 ADDI
        S.R10 = BitAnd((S.R10 + (-1764)), 0xFFFFFFFF)
        -- 0x00048048 LW
        S.R5 = S.mem[(S.R15 + (84))] or 0
        -- 0x0004804c ADDI
        S.R8 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00048050 LW
        S.R7 = S.mem[(S.R15 + (88))] or 0
        -- 0x00048054 MUL
        do local a = S.R5; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R5 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00048058 DIV
        do local a = S.R5; local b = S.R6; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R5 = r end
        -- 0x0004805c SW
        S.mem[(S.R12 + (8))] = S.R5
        -- 0x00048060 LW
        S.R5 = S.mem[(S.R15 + (92))] or 0
        -- 0x00048064 MUL
        do local a = S.R7; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R7 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00048068 MUL
        do local a = S.R5; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R5 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004806c DIV
        do local a = S.R7; local b = S.R28; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R7 = r end
        -- 0x00048070 DIV
        do local a = S.R5; local b = S.R29; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R5 = r end
        -- 0x00048074 SW
        S.mem[(S.R13 + (8))] = S.R7
        -- 0x00048078 SW
        S.mem[(S.R11 + (8))] = S.R5
        -- 0x0004807c BEQ
        if S.R16 == S.R0 then S.pc = 0x4814c else S.pc = 0x48080 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4801c] = 25

EsoDoom.AotBlocks[0x48048] = function(S)
        -- 0x00048048 LW
        S.R5 = S.mem[(S.R15 + (84))] or 0
        -- 0x0004804c ADDI
        S.R8 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00048050 LW
        S.R7 = S.mem[(S.R15 + (88))] or 0
        -- 0x00048054 MUL
        do local a = S.R5; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R5 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00048058 DIV
        do local a = S.R5; local b = S.R6; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R5 = r end
        -- 0x0004805c SW
        S.mem[(S.R12 + (8))] = S.R5
        -- 0x00048060 LW
        S.R5 = S.mem[(S.R15 + (92))] or 0
        -- 0x00048064 MUL
        do local a = S.R7; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R7 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00048068 MUL
        do local a = S.R5; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R5 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004806c DIV
        do local a = S.R7; local b = S.R28; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R7 = r end
        -- 0x00048070 DIV
        do local a = S.R5; local b = S.R29; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R5 = r end
        -- 0x00048074 SW
        S.mem[(S.R13 + (8))] = S.R7
        -- 0x00048078 SW
        S.mem[(S.R11 + (8))] = S.R5
        -- 0x0004807c BEQ
        if S.R16 == S.R0 then S.pc = 0x4814c else S.pc = 0x48080 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48048] = 14

EsoDoom.AotBlocks[0x48080] = function(S)
        -- 0x00048080 LW
        S.R5 = S.mem[(S.R15 + (100))] or 0
        -- 0x00048084 BEQ
        if S.R17 == S.R0 then S.pc = 0x48090 else S.pc = 0x48088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48080] = 2

EsoDoom.AotBlocks[0x48084] = function(S)
        -- 0x00048084 BEQ
        if S.R17 == S.R0 then S.pc = 0x48090 else S.pc = 0x48088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48084] = 1

EsoDoom.AotBlocks[0x48088] = function(S)
        -- 0x00048088 LW
        S.R7 = S.mem[(S.R15 + (104))] or 0
        -- 0x0004808c ADD
        S.R5 = BitAnd((S.R5 + S.R7), 0xFFFFFFFF)
        -- 0x00048090 BEQ
        if S.R31 == S.R0 then S.pc = 0x4843c else S.pc = 0x48094 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48088] = 3

EsoDoom.AotBlocks[0x48090] = function(S)
        -- 0x00048090 BEQ
        if S.R31 == S.R0 then S.pc = 0x4843c else S.pc = 0x48094 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48090] = 1

EsoDoom.AotBlocks[0x48094] = function(S)
        -- 0x00048094 LW
        S.R31 = S.mem[(S.R15 + (112))] or 0
        -- 0x00048098 LW
        S.R7 = S.mem[(S.R15 + (108))] or 0
        -- 0x0004809c ADD
        S.R31 = BitAnd((S.R5 + S.R31), 0xFFFFFFFF)
        -- 0x000480a0 SUB
        S.R31 = BitAnd((S.R31 - S.R7), 0xFFFFFFFF)
        -- 0x000480a4 SW
        S.mem[(S.R10 + (8))] = S.R31
        -- 0x000480a8 JAL
        S.pc = 0x480dc
        return
end
EsoDoom.AotBlockInsnCounts[0x48094] = 6

EsoDoom.AotBlocks[0x480ac] = function(S)
        -- 0x000480ac BEQ
        if S.R31 == S.R0 then S.pc = 0x48450 else S.pc = 0x480b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x480ac] = 1

EsoDoom.AotBlocks[0x480b0] = function(S)
        -- 0x000480b0 LW
        S.R6 = S.mem[(S.R13 + (16))] or 0
        -- 0x000480b4 LW
        S.R28 = S.mem[(S.R13 + (20))] or 0
        -- 0x000480b8 LW
        S.R29 = S.mem[(S.R13 + (24))] or 0
        -- 0x000480bc LUI
        S.R12 = 0x4cc000
        -- 0x000480c0 LUI
        S.R13 = 0x4cc000
        -- 0x000480c4 LUI
        S.R11 = 0x4cc000
        -- 0x000480c8 LUI
        S.R10 = 0x4cc000
        -- 0x000480cc ADDI
        S.R12 = BitAnd((S.R12 + (-1552)), 0xFFFFFFFF)
        -- 0x000480d0 ADDI
        S.R13 = BitAnd((S.R13 + (-1568)), 0xFFFFFFFF)
        -- 0x000480d4 ADDI
        S.R11 = BitAnd((S.R11 + (-1584)), 0xFFFFFFFF)
        -- 0x000480d8 ADDI
        S.R10 = BitAnd((S.R10 + (-1764)), 0xFFFFFFFF)
        -- 0x000480dc LW
        S.R5 = S.mem[(S.R15 + (124))] or 0
        -- 0x000480e0 ADDI
        S.R7 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x000480e4 LW
        S.R31 = S.mem[(S.R15 + (128))] or 0
        -- 0x000480e8 MUL
        do local a = S.R5; local b = S.R7
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R5 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000480ec DIV
        do local a = S.R5; local b = S.R6; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R5 = r end
        -- 0x000480f0 LW
        S.R6 = S.mem[(S.R15 + (132))] or 0
        -- 0x000480f4 MUL
        do local a = S.R31; local b = S.R7
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R31 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000480f8 SW
        S.mem[(S.R12 + (12))] = S.R5
        -- 0x000480fc MUL
        do local a = S.R6; local b = S.R7
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00048100 DIV
        do local a = S.R31; local b = S.R28; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R6 = r end
        -- 0x00048104 DIV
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
        -- 0x00048108 SW
        S.mem[(S.R13 + (12))] = S.R6
        -- 0x0004810c SW
        S.mem[(S.R11 + (12))] = S.R12
        -- 0x00048110 BEQ
        if S.R16 == S.R0 then S.pc = 0x48200 else S.pc = 0x48114 end
        return
end
EsoDoom.AotBlockInsnCounts[0x480b0] = 25

EsoDoom.AotBlocks[0x480dc] = function(S)
        -- 0x000480dc LW
        S.R5 = S.mem[(S.R15 + (124))] or 0
        -- 0x000480e0 ADDI
        S.R7 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x000480e4 LW
        S.R31 = S.mem[(S.R15 + (128))] or 0
        -- 0x000480e8 MUL
        do local a = S.R5; local b = S.R7
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R5 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000480ec DIV
        do local a = S.R5; local b = S.R6; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R5 = r end
        -- 0x000480f0 LW
        S.R6 = S.mem[(S.R15 + (132))] or 0
        -- 0x000480f4 MUL
        do local a = S.R31; local b = S.R7
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R31 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000480f8 SW
        S.mem[(S.R12 + (12))] = S.R5
        -- 0x000480fc MUL
        do local a = S.R6; local b = S.R7
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00048100 DIV
        do local a = S.R31; local b = S.R28; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R6 = r end
        -- 0x00048104 DIV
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
        -- 0x00048108 SW
        S.mem[(S.R13 + (12))] = S.R6
        -- 0x0004810c SW
        S.mem[(S.R11 + (12))] = S.R12
        -- 0x00048110 BEQ
        if S.R16 == S.R0 then S.pc = 0x48200 else S.pc = 0x48114 end
        return
end
EsoDoom.AotBlockInsnCounts[0x480dc] = 14

EsoDoom.AotBlocks[0x48114] = function(S)
        -- 0x00048114 LW
        S.R13 = S.mem[(S.R15 + (140))] or 0
        -- 0x00048118 BEQ
        if S.R17 == S.R0 then S.pc = 0x48124 else S.pc = 0x4811c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48114] = 2

EsoDoom.AotBlocks[0x48118] = function(S)
        -- 0x00048118 BEQ
        if S.R17 == S.R0 then S.pc = 0x48124 else S.pc = 0x4811c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48118] = 1

EsoDoom.AotBlocks[0x4811c] = function(S)
        -- 0x0004811c LW
        S.R12 = S.mem[(S.R15 + (144))] or 0
        -- 0x00048120 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00048124 BEQ
        if S.R30 == S.R0 then S.pc = 0x48130 else S.pc = 0x48128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4811c] = 3

EsoDoom.AotBlocks[0x48124] = function(S)
        -- 0x00048124 BEQ
        if S.R30 == S.R0 then S.pc = 0x48130 else S.pc = 0x48128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48124] = 1

EsoDoom.AotBlocks[0x48128] = function(S)
        -- 0x00048128 LW
        S.R12 = S.mem[(S.R15 + (148))] or 0
        -- 0x0004812c ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00048130 LW
        S.R15 = S.mem[(S.R15 + (152))] or 0
        -- 0x00048134 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00048138 SUB
        S.R13 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0004813c SW
        S.mem[(S.R10 + (12))] = S.R13
        -- 0x00048140 JAL
        S.pc = 0x47bb4
        return
end
EsoDoom.AotBlockInsnCounts[0x48128] = 7

EsoDoom.AotBlocks[0x48130] = function(S)
        -- 0x00048130 LW
        S.R15 = S.mem[(S.R15 + (152))] or 0
        -- 0x00048134 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00048138 SUB
        S.R13 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0004813c SW
        S.mem[(S.R10 + (12))] = S.R13
        -- 0x00048140 JAL
        S.pc = 0x47bb4
        return
end
EsoDoom.AotBlockInsnCounts[0x48130] = 5

EsoDoom.AotBlocks[0x48144] = function(S)
        -- 0x00048144 ADDI
        S.R5 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048148 JAL
        S.pc = 0x47ff8
        return
end
EsoDoom.AotBlockInsnCounts[0x48144] = 2

EsoDoom.AotBlocks[0x4814c] = function(S)
        -- 0x0004814c ADDI
        S.R5 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048150 JAL
        S.pc = 0x48084
        return
end
EsoDoom.AotBlockInsnCounts[0x4814c] = 2

EsoDoom.AotBlocks[0x48154] = function(S)
        -- 0x00048154 LUI
        S.R10 = 0x4cc000
        -- 0x00048158 ADDI
        S.R10 = BitAnd((S.R10 + (-1764)), 0xFFFFFFFF)
        -- 0x0004815c LW
        S.R13 = S.mem[(S.R10 + (0))] or 0
        -- 0x00048160 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00048164 SW
        S.mem[(S.R10 + (0))] = S.R13
        -- 0x00048168 BNE
        if S.R11 ~= S.R0 then S.pc = 0x4822c else S.pc = 0x4816c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48154] = 6

EsoDoom.AotBlocks[0x4816c] = function(S)
        -- 0x0004816c BNE
        if S.R16 ~= S.R0 then S.pc = 0x48234 else S.pc = 0x48170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4816c] = 1

EsoDoom.AotBlocks[0x48170] = function(S)
        -- 0x00048170 BNE
        if S.R17 ~= S.R0 then S.pc = 0x48240 else S.pc = 0x48174 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48170] = 1

EsoDoom.AotBlocks[0x48174] = function(S)
        -- 0x00048174 LW
        S.R12 = S.mem[(S.R15 + (20))] or 0
        -- 0x00048178 SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x0004817c BLT
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x48180 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48174] = 3

EsoDoom.AotBlocks[0x48180] = function(S)
        -- 0x00048180 SW
        S.mem[(S.R10 + (0))] = S.R12
        -- 0x00048184 BEQ
        if S.R11 == S.R0 then S.pc = 0x485c8 else S.pc = 0x48188 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48180] = 2

EsoDoom.AotBlocks[0x48188] = function(S)
        -- 0x00048188 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004818c LW
        S.R6 = S.mem[(S.R10 + (4))] or 0
        -- 0x00048190 LW
        S.R12 = S.mem[(S.R15 + (60))] or 0
        -- 0x00048194 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x00048198 SW
        S.mem[(S.R10 + (4))] = S.R6
        -- 0x0004819c BNE
        if S.R16 ~= S.R0 then S.pc = 0x483b8 else S.pc = 0x481a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48188] = 6

EsoDoom.AotBlocks[0x4818c] = function(S)
        -- 0x0004818c LW
        S.R6 = S.mem[(S.R10 + (4))] or 0
        -- 0x00048190 LW
        S.R12 = S.mem[(S.R15 + (60))] or 0
        -- 0x00048194 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x00048198 SW
        S.mem[(S.R10 + (4))] = S.R6
        -- 0x0004819c BNE
        if S.R16 ~= S.R0 then S.pc = 0x483b8 else S.pc = 0x481a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4818c] = 5

EsoDoom.AotBlocks[0x481a0] = function(S)
        -- 0x000481a0 BEQ
        if S.R17 == S.R0 then S.pc = 0x48684 else S.pc = 0x481a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x481a0] = 1

EsoDoom.AotBlocks[0x481a4] = function(S)
        -- 0x000481a4 LW
        S.R17 = S.mem[(S.R15 + (72))] or 0
        -- 0x000481a8 LW
        S.R11 = S.mem[(S.R15 + (64))] or 0
        -- 0x000481ac ADD
        S.R12 = BitAnd((S.R12 + S.R17), 0xFFFFFFFF)
        -- 0x000481b0 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x000481b4 BGE
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x486d8 else S.pc = 0x481b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x481a4] = 5

EsoDoom.AotBlocks[0x481b8] = function(S)
        -- 0x000481b8 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000481bc LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x000481c0 ADDI
        S.R17 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x000481c4 LW
        S.R15 = S.mem[(S.R15 + (140))] or 0
        -- 0x000481c8 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000481cc SW
        S.mem[(S.R10 + (12))] = S.R12
        -- 0x000481d0 LW
        S.R11 = S.mem[(S.R17 + (24))] or 0
        -- 0x000481d4 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000481d8 BEQ
        if S.R16 == S.R0 then S.pc = 0x481e4 else S.pc = 0x481dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x481b8] = 9

EsoDoom.AotBlocks[0x481bc] = function(S)
        -- 0x000481bc LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x000481c0 ADDI
        S.R17 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x000481c4 LW
        S.R15 = S.mem[(S.R15 + (140))] or 0
        -- 0x000481c8 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000481cc SW
        S.mem[(S.R10 + (12))] = S.R12
        -- 0x000481d0 LW
        S.R11 = S.mem[(S.R17 + (24))] or 0
        -- 0x000481d4 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000481d8 BEQ
        if S.R16 == S.R0 then S.pc = 0x481e4 else S.pc = 0x481dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x481bc] = 8

EsoDoom.AotBlocks[0x481d0] = function(S)
        -- 0x000481d0 LW
        S.R11 = S.mem[(S.R17 + (24))] or 0
        -- 0x000481d4 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000481d8 BEQ
        if S.R16 == S.R0 then S.pc = 0x481e4 else S.pc = 0x481dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x481d0] = 3

EsoDoom.AotBlocks[0x481d8] = function(S)
        -- 0x000481d8 BEQ
        if S.R16 == S.R0 then S.pc = 0x481e4 else S.pc = 0x481dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x481d8] = 1

EsoDoom.AotBlocks[0x481dc] = function(S)
        -- 0x000481dc LW
        S.R11 = S.mem[(S.R17 + (28))] or 0
        -- 0x000481e0 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000481e4 LW
        S.R11 = S.mem[(S.R17 + (32))] or 0
        -- 0x000481e8 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x000481ec BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x481f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x481dc] = 5

EsoDoom.AotBlocks[0x481e4] = function(S)
        -- 0x000481e4 LW
        S.R11 = S.mem[(S.R17 + (32))] or 0
        -- 0x000481e8 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x000481ec BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x481f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x481e4] = 3

EsoDoom.AotBlocks[0x481f0] = function(S)
        -- 0x000481f0 SW
        S.mem[(S.R10 + (12))] = S.R15
        -- 0x000481f4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x47bbc else S.pc = 0x481f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x481f0] = 2

EsoDoom.AotBlocks[0x481f8] = function(S)
        -- 0x000481f8 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000481fc JAL
        S.pc = 0x47e0c
        return
end
EsoDoom.AotBlockInsnCounts[0x481f8] = 2

EsoDoom.AotBlocks[0x48200] = function(S)
        -- 0x00048200 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048204 JAL
        S.pc = 0x48118
        return
end
EsoDoom.AotBlockInsnCounts[0x48200] = 2

EsoDoom.AotBlocks[0x48208] = function(S)
        -- 0x00048208 SW
        S.mem[(S.R13 + (-1568))] = S.R12
        -- 0x0004820c ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048210 JAL
        S.pc = 0x47e60
        return
end
EsoDoom.AotBlockInsnCounts[0x48208] = 3

EsoDoom.AotBlocks[0x4820c] = function(S)
        -- 0x0004820c ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048210 JAL
        S.pc = 0x47e60
        return
end
EsoDoom.AotBlockInsnCounts[0x4820c] = 2

EsoDoom.AotBlocks[0x48214] = function(S)
        -- 0x00048214 SW
        S.mem[(S.R11 + (-1584))] = S.R13
        -- 0x00048218 ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004821c JAL
        S.pc = 0x47d54
        return
end
EsoDoom.AotBlockInsnCounts[0x48214] = 3

EsoDoom.AotBlocks[0x48218] = function(S)
        -- 0x00048218 ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004821c JAL
        S.pc = 0x47d54
        return
end
EsoDoom.AotBlockInsnCounts[0x48218] = 2

EsoDoom.AotBlocks[0x48220] = function(S)
        -- 0x00048220 SW
        S.mem[(S.R12 + (-1552))] = S.R13
        -- 0x00048224 ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048228 JAL
        S.pc = 0x47c58
        return
end
EsoDoom.AotBlockInsnCounts[0x48220] = 3

EsoDoom.AotBlocks[0x48224] = function(S)
        -- 0x00048224 ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048228 JAL
        S.pc = 0x47c58
        return
end
EsoDoom.AotBlockInsnCounts[0x48224] = 2

EsoDoom.AotBlocks[0x4822c] = function(S)
        -- 0x0004822c LW
        S.R12 = S.mem[(S.R15 + (24))] or 0
        -- 0x00048230 BEQ
        if S.R16 == S.R0 then S.pc = 0x4823c else S.pc = 0x48234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4822c] = 2

EsoDoom.AotBlocks[0x48234] = function(S)
        -- 0x00048234 LW
        S.R6 = S.mem[(S.R15 + (28))] or 0
        -- 0x00048238 ADD
        S.R12 = BitAnd((S.R12 + S.R6), 0xFFFFFFFF)
        -- 0x0004823c BEQ
        if S.R17 == S.R0 then S.pc = 0x48248 else S.pc = 0x48240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48234] = 3

EsoDoom.AotBlocks[0x4823c] = function(S)
        -- 0x0004823c BEQ
        if S.R17 == S.R0 then S.pc = 0x48248 else S.pc = 0x48240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4823c] = 1

EsoDoom.AotBlocks[0x48240] = function(S)
        -- 0x00048240 LW
        S.R6 = S.mem[(S.R15 + (32))] or 0
        -- 0x00048244 ADD
        S.R12 = BitAnd((S.R12 + S.R6), 0xFFFFFFFF)
        -- 0x00048248 LW
        S.R6 = S.mem[(S.R15 + (20))] or 0
        -- 0x0004824c SUB
        S.R12 = BitAnd((S.R12 - S.R6), 0xFFFFFFFF)
        -- 0x00048250 BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x48180 else S.pc = 0x48254 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48240] = 5

EsoDoom.AotBlocks[0x48248] = function(S)
        -- 0x00048248 LW
        S.R6 = S.mem[(S.R15 + (20))] or 0
        -- 0x0004824c SUB
        S.R12 = BitAnd((S.R12 - S.R6), 0xFFFFFFFF)
        -- 0x00048250 BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x48180 else S.pc = 0x48254 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48248] = 3

EsoDoom.AotBlocks[0x48254] = function(S)
        -- 0x00048254 BEQ
        if S.R11 == S.R0 then S.pc = 0x48604 else S.pc = 0x48258 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48254] = 1

EsoDoom.AotBlocks[0x48258] = function(S)
        -- 0x00048258 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004825c JAL
        S.pc = 0x4818c
        return
end
EsoDoom.AotBlockInsnCounts[0x48258] = 2

EsoDoom.AotBlocks[0x48260] = function(S)
        -- 0x00048260 LUI
        S.R10 = 0x4cc000
        -- 0x00048264 ADDI
        S.R10 = BitAnd((S.R10 + (-1764)), 0xFFFFFFFF)
        -- 0x00048268 LW
        S.R12 = S.mem[(S.R10 + (4))] or 0
        -- 0x0004826c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00048270 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00048274 BNE
        if S.R16 ~= S.R0 then S.pc = 0x4849c else S.pc = 0x48278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48260] = 6

EsoDoom.AotBlocks[0x48278] = function(S)
        -- 0x00048278 BNE
        if S.R17 ~= S.R0 then S.pc = 0x486a4 else S.pc = 0x4827c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48278] = 1

EsoDoom.AotBlocks[0x4827c] = function(S)
        -- 0x0004827c LW
        S.R15 = S.mem[(S.R15 + (64))] or 0
        -- 0x00048280 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00048284 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x48288 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4827c] = 3

EsoDoom.AotBlocks[0x48288] = function(S)
        -- 0x00048288 SW
        S.mem[(S.R10 + (4))] = S.R15
        -- 0x0004828c ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00048290 JAL
        S.pc = 0x47e0c
        return
end
EsoDoom.AotBlockInsnCounts[0x48288] = 3

EsoDoom.AotBlocks[0x48294] = function(S)
        -- 0x00048294 BNE
        if S.R31 ~= S.R0 then S.pc = 0x4869c else S.pc = 0x48298 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48294] = 1

EsoDoom.AotBlocks[0x48298] = function(S)
        -- 0x00048298 LW
        S.R15 = S.mem[(S.R15 + (20))] or 0
        -- 0x0004829c LUI
        S.R13 = 0x4cc000
        -- 0x000482a0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000482a4 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000482a8 SW
        S.mem[(S.R13 + (-1764))] = S.R15
        -- 0x000482ac JAL
        S.pc = 0x47bb4
        return
end
EsoDoom.AotBlockInsnCounts[0x48298] = 6

EsoDoom.AotBlocks[0x482b0] = function(S)
        -- 0x000482b0 LW
        S.R5 = S.mem[(S.R15 + (24))] or 0
        -- 0x000482b4 BEQ
        if S.R30 == S.R0 then S.pc = 0x4838c else S.pc = 0x482b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x482b0] = 2

EsoDoom.AotBlocks[0x482b8] = function(S)
        -- 0x000482b8 LW
        S.R10 = S.mem[(S.R15 + (28))] or 0
        -- 0x000482bc ADD
        S.R5 = BitAnd((S.R5 + S.R10), 0xFFFFFFFF)
        -- 0x000482c0 BNE
        if S.R31 ~= S.R0 then S.pc = 0x48390 else S.pc = 0x482c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x482b8] = 3

EsoDoom.AotBlocks[0x482c4] = function(S)
        -- 0x000482c4 LW
        S.R7 = S.mem[(S.R15 + (20))] or 0
        -- 0x000482c8 LUI
        S.R10 = 0x4cc000
        -- 0x000482cc ADDI
        S.R10 = BitAnd((S.R10 + (-1764)), 0xFFFFFFFF)
        -- 0x000482d0 SUB
        S.R5 = BitAnd((S.R5 - S.R7), 0xFFFFFFFF)
        -- 0x000482d4 SW
        S.mem[(S.R10 + (0))] = S.R5
        -- 0x000482d8 JAL
        S.pc = 0x47fbc
        return
end
EsoDoom.AotBlockInsnCounts[0x482c4] = 6

EsoDoom.AotBlocks[0x482dc] = function(S)
        -- 0x000482dc LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x000482e0 BEQ
        if S.R15 == S.R0 then S.pc = 0x47bbc else S.pc = 0x482e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x482dc] = 2

EsoDoom.AotBlocks[0x482e4] = function(S)
        -- 0x000482e4 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000482e8 JAL
        S.pc = 0x47dd8
        return
end
EsoDoom.AotBlockInsnCounts[0x482e4] = 2

EsoDoom.AotBlocks[0x482ec] = function(S)
        -- 0x000482ec LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x000482f0 BEQ
        if S.R15 == S.R0 then S.pc = 0x47bbc else S.pc = 0x482f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x482ec] = 2

EsoDoom.AotBlocks[0x482f4] = function(S)
        -- 0x000482f4 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000482f8 JAL
        S.pc = 0x47cdc
        return
end
EsoDoom.AotBlockInsnCounts[0x482f4] = 2

EsoDoom.AotBlocks[0x482fc] = function(S)
        -- 0x000482fc LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x00048300 BEQ
        if S.R15 == S.R0 then S.pc = 0x47bbc else S.pc = 0x48304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x482fc] = 2

EsoDoom.AotBlocks[0x48304] = function(S)
        -- 0x00048304 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00048308 JAL
        S.pc = 0x47ee4
        return
end
EsoDoom.AotBlockInsnCounts[0x48304] = 2

EsoDoom.AotBlocks[0x4830c] = function(S)
        -- 0x0004830c LW
        S.R7 = S.mem[(S.R15 + (68))] or 0
        -- 0x00048310 ADD
        S.R5 = BitAnd((S.R5 + S.R7), 0xFFFFFFFF)
        -- 0x00048314 BEQ
        if S.R31 == S.R0 then S.pc = 0x4842c else S.pc = 0x48318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4830c] = 3

EsoDoom.AotBlocks[0x48318] = function(S)
        -- 0x00048318 LW
        S.R8 = S.mem[(S.R15 + (72))] or 0
        -- 0x0004831c LW
        S.R7 = S.mem[(S.R15 + (64))] or 0
        -- 0x00048320 ADD
        S.R5 = BitAnd((S.R5 + S.R8), 0xFFFFFFFF)
        -- 0x00048324 SUB
        S.R5 = BitAnd((S.R5 - S.R7), 0xFFFFFFFF)
        -- 0x00048328 SW
        S.mem[(S.R10 + (4))] = S.R5
        -- 0x0004832c JAL
        S.pc = 0x48048
        return
end
EsoDoom.AotBlockInsnCounts[0x48318] = 6

EsoDoom.AotBlocks[0x48330] = function(S)
        -- 0x00048330 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00048334 SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x00048338 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004833c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00048340 ADDI
        S.R12 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x00048344 SW
        S.mem[(S.R3 + (696))] = S.R10
        -- 0x00048348 SW
        S.mem[(S.R3 + (684))] = S.R12
        -- 0x0004834c BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x48350 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48330] = 8

EsoDoom.AotBlocks[0x48350] = function(S)
        -- 0x00048350 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00048354 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00048358 JAL
        S.pc = 0x44474
        return
end
EsoDoom.AotBlockInsnCounts[0x48350] = 3

EsoDoom.AotBlocks[0x4835c] = function(S)
        -- 0x0004835c LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x00048360 BEQ
        if S.R11 == S.R0 then S.pc = 0x482ec else S.pc = 0x48364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4835c] = 2

EsoDoom.AotBlocks[0x48364] = function(S)
        -- 0x00048364 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00048368 JAL
        S.pc = 0x47ca4
        return
end
EsoDoom.AotBlockInsnCounts[0x48364] = 2

EsoDoom.AotBlocks[0x4836c] = function(S)
        -- 0x0004836c LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x00048370 BEQ
        if S.R12 == S.R0 then S.pc = 0x482dc else S.pc = 0x48374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4836c] = 2

EsoDoom.AotBlocks[0x48374] = function(S)
        -- 0x00048374 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00048378 JAL
        S.pc = 0x47da0
        return
end
EsoDoom.AotBlockInsnCounts[0x48374] = 2

EsoDoom.AotBlocks[0x4837c] = function(S)
        -- 0x0004837c LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x00048380 BEQ
        if S.R11 == S.R0 then S.pc = 0x482fc else S.pc = 0x48384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4837c] = 2

EsoDoom.AotBlocks[0x48384] = function(S)
        -- 0x00048384 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00048388 JAL
        S.pc = 0x47eac
        return
end
EsoDoom.AotBlockInsnCounts[0x48384] = 2

EsoDoom.AotBlocks[0x4838c] = function(S)
        -- 0x0004838c BEQ
        if S.R31 == S.R0 then S.pc = 0x482c4 else S.pc = 0x48390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4838c] = 1

EsoDoom.AotBlocks[0x48390] = function(S)
        -- 0x00048390 LW
        S.R7 = S.mem[(S.R15 + (32))] or 0
        -- 0x00048394 LW
        S.R10 = S.mem[(S.R15 + (20))] or 0
        -- 0x00048398 ADD
        S.R5 = BitAnd((S.R5 + S.R7), 0xFFFFFFFF)
        -- 0x0004839c SUB
        S.R5 = BitAnd((S.R5 - S.R10), 0xFFFFFFFF)
        -- 0x000483a0 LUI
        S.R10 = 0x4cc000
        -- 0x000483a4 ADDI
        S.R10 = BitAnd((S.R10 + (-1764)), 0xFFFFFFFF)
        -- 0x000483a8 SW
        S.mem[(S.R10 + (0))] = S.R5
        -- 0x000483ac BNE
        if S.R17 ~= S.R0 then S.pc = 0x47fbc else S.pc = 0x483b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48390] = 8

EsoDoom.AotBlocks[0x483b0] = function(S)
        -- 0x000483b0 BNE
        if S.R30 ~= S.R0 then S.pc = 0x48048 else S.pc = 0x483b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x483b0] = 1

EsoDoom.AotBlocks[0x483b4] = function(S)
        -- 0x000483b4 JAL
        S.pc = 0x480dc
        return
end
EsoDoom.AotBlockInsnCounts[0x483b4] = 1

EsoDoom.AotBlocks[0x483b8] = function(S)
        -- 0x000483b8 LW
        S.R28 = S.mem[(S.R15 + (68))] or 0
        -- 0x000483bc ADD
        S.R12 = BitAnd((S.R12 + S.R28), 0xFFFFFFFF)
        -- 0x000483c0 BEQ
        if S.R17 == S.R0 then S.pc = 0x48458 else S.pc = 0x483c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x483b8] = 3

EsoDoom.AotBlocks[0x483c4] = function(S)
        -- 0x000483c4 LW
        S.R28 = S.mem[(S.R15 + (72))] or 0
        -- 0x000483c8 LW
        S.R17 = S.mem[(S.R15 + (64))] or 0
        -- 0x000483cc ADD
        S.R12 = BitAnd((S.R12 + S.R28), 0xFFFFFFFF)
        -- 0x000483d0 SUB
        S.R12 = BitAnd((S.R12 - S.R17), 0xFFFFFFFF)
        -- 0x000483d4 BGE
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4851c else S.pc = 0x483d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x483c4] = 5

EsoDoom.AotBlocks[0x483d8] = function(S)
        -- 0x000483d8 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000483dc LW
        S.R6 = S.mem[(S.R10 + (8))] or 0
        -- 0x000483e0 LW
        S.R12 = S.mem[(S.R15 + (100))] or 0
        -- 0x000483e4 LW
        S.R17 = S.mem[(S.R15 + (104))] or 0
        -- 0x000483e8 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x000483ec SW
        S.mem[(S.R10 + (8))] = S.R6
        -- 0x000483f0 ADD
        S.R12 = BitAnd((S.R12 + S.R17), 0xFFFFFFFF)
        -- 0x000483f4 ADDI
        S.R28 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x000483f8 LW
        S.R29 = S.mem[(S.R28 + (32))] or 0
        -- 0x000483fc LW
        S.R17 = S.mem[(S.R28 + (28))] or 0
        -- 0x00048400 ADD
        S.R12 = BitAnd((S.R12 + S.R29), 0xFFFFFFFF)
        -- 0x00048404 SUB
        S.R12 = BitAnd((S.R12 - S.R17), 0xFFFFFFFF)
        -- 0x00048408 BLT
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x485c0 else S.pc = 0x4840c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x483d8] = 13

EsoDoom.AotBlocks[0x483dc] = function(S)
        -- 0x000483dc LW
        S.R6 = S.mem[(S.R10 + (8))] or 0
        -- 0x000483e0 LW
        S.R12 = S.mem[(S.R15 + (100))] or 0
        -- 0x000483e4 LW
        S.R17 = S.mem[(S.R15 + (104))] or 0
        -- 0x000483e8 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x000483ec SW
        S.mem[(S.R10 + (8))] = S.R6
        -- 0x000483f0 ADD
        S.R12 = BitAnd((S.R12 + S.R17), 0xFFFFFFFF)
        -- 0x000483f4 ADDI
        S.R28 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x000483f8 LW
        S.R29 = S.mem[(S.R28 + (32))] or 0
        -- 0x000483fc LW
        S.R17 = S.mem[(S.R28 + (28))] or 0
        -- 0x00048400 ADD
        S.R12 = BitAnd((S.R12 + S.R29), 0xFFFFFFFF)
        -- 0x00048404 SUB
        S.R12 = BitAnd((S.R12 - S.R17), 0xFFFFFFFF)
        -- 0x00048408 BLT
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x485c0 else S.pc = 0x4840c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x483dc] = 12

EsoDoom.AotBlocks[0x483f8] = function(S)
        -- 0x000483f8 LW
        S.R29 = S.mem[(S.R28 + (32))] or 0
        -- 0x000483fc LW
        S.R17 = S.mem[(S.R28 + (28))] or 0
        -- 0x00048400 ADD
        S.R12 = BitAnd((S.R12 + S.R29), 0xFFFFFFFF)
        -- 0x00048404 SUB
        S.R12 = BitAnd((S.R12 - S.R17), 0xFFFFFFFF)
        -- 0x00048408 BLT
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x485c0 else S.pc = 0x4840c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x483f8] = 5

EsoDoom.AotBlocks[0x4840c] = function(S)
        -- 0x0004840c SW
        S.mem[(S.R10 + (8))] = S.R12
        -- 0x00048410 LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x00048414 ADDI
        S.R17 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x00048418 LW
        S.R15 = S.mem[(S.R15 + (140))] or 0
        -- 0x0004841c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00048420 SW
        S.mem[(S.R10 + (12))] = S.R12
        -- 0x00048424 BEQ
        if S.R11 == S.R0 then S.pc = 0x481d8 else S.pc = 0x48428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4840c] = 7

EsoDoom.AotBlocks[0x48410] = function(S)
        -- 0x00048410 LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x00048414 ADDI
        S.R17 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x00048418 LW
        S.R15 = S.mem[(S.R15 + (140))] or 0
        -- 0x0004841c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00048420 SW
        S.mem[(S.R10 + (12))] = S.R12
        -- 0x00048424 BEQ
        if S.R11 == S.R0 then S.pc = 0x481d8 else S.pc = 0x48428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48410] = 6

EsoDoom.AotBlocks[0x48428] = function(S)
        -- 0x00048428 JAL
        S.pc = 0x481d0
        return
end
EsoDoom.AotBlockInsnCounts[0x48428] = 1

EsoDoom.AotBlocks[0x4842c] = function(S)
        -- 0x0004842c LW
        S.R7 = S.mem[(S.R15 + (64))] or 0
        -- 0x00048430 SUB
        S.R5 = BitAnd((S.R5 - S.R7), 0xFFFFFFFF)
        -- 0x00048434 SW
        S.mem[(S.R10 + (4))] = S.R5
        -- 0x00048438 JAL
        S.pc = 0x48048
        return
end
EsoDoom.AotBlockInsnCounts[0x4842c] = 4

EsoDoom.AotBlocks[0x4843c] = function(S)
        -- 0x0004843c LW
        S.R15 = S.mem[(S.R15 + (108))] or 0
        -- 0x00048440 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00048444 SUB
        S.R5 = BitAnd((S.R5 - S.R15), 0xFFFFFFFF)
        -- 0x00048448 SW
        S.mem[(S.R10 + (8))] = S.R5
        -- 0x0004844c JAL
        S.pc = 0x47bb4
        return
end
EsoDoom.AotBlockInsnCounts[0x4843c] = 5

EsoDoom.AotBlocks[0x48450] = function(S)
        -- 0x00048450 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00048454 JAL
        S.pc = 0x47bb4
        return
end
EsoDoom.AotBlockInsnCounts[0x48450] = 2

EsoDoom.AotBlocks[0x48458] = function(S)
        -- 0x00048458 LW
        S.R11 = S.mem[(S.R15 + (64))] or 0
        -- 0x0004845c SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00048460 BGE
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x48524 else S.pc = 0x48464 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48458] = 3

EsoDoom.AotBlocks[0x48464] = function(S)
        -- 0x00048464 LW
        S.R6 = S.mem[(S.R10 + (8))] or 0
        -- 0x00048468 LW
        S.R13 = S.mem[(S.R15 + (100))] or 0
        -- 0x0004846c LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x00048470 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x00048474 SW
        S.mem[(S.R10 + (8))] = S.R6
        -- 0x00048478 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004847c ADDI
        S.R28 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x00048480 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00048484 LW
        S.R15 = S.mem[(S.R28 + (28))] or 0
        -- 0x00048488 SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0004848c BLT
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x48490 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48464] = 11

EsoDoom.AotBlocks[0x48484] = function(S)
        -- 0x00048484 LW
        S.R15 = S.mem[(S.R28 + (28))] or 0
        -- 0x00048488 SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0004848c BLT
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x48490 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48484] = 3

EsoDoom.AotBlocks[0x48490] = function(S)
        -- 0x00048490 SW
        S.mem[(S.R10 + (8))] = S.R12
        -- 0x00048494 BEQ
        if S.R13 == S.R0 then S.pc = 0x481f8 else S.pc = 0x48498 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48490] = 2

EsoDoom.AotBlocks[0x48498] = function(S)
        -- 0x00048498 JAL
        S.pc = 0x47bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x48498] = 1

EsoDoom.AotBlocks[0x4849c] = function(S)
        -- 0x0004849c LW
        S.R11 = S.mem[(S.R15 + (68))] or 0
        -- 0x000484a0 BNE
        if S.R17 ~= S.R0 then S.pc = 0x485a4 else S.pc = 0x484a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4849c] = 2

EsoDoom.AotBlocks[0x484a4] = function(S)
        -- 0x000484a4 LW
        S.R16 = S.mem[(S.R15 + (64))] or 0
        -- 0x000484a8 SUB
        S.R11 = BitAnd((S.R11 - S.R16), 0xFFFFFFFF)
        -- 0x000484ac BGE
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x48548 else S.pc = 0x484b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x484a4] = 3

EsoDoom.AotBlocks[0x484b0] = function(S)
        -- 0x000484b0 LW
        S.R13 = S.mem[(S.R10 + (8))] or 0
        -- 0x000484b4 LW
        S.R14 = S.mem[(S.R15 + (104))] or 0
        -- 0x000484b8 LW
        S.R15 = S.mem[(S.R15 + (108))] or 0
        -- 0x000484bc ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000484c0 SW
        S.mem[(S.R10 + (8))] = S.R13
        -- 0x000484c4 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000484c8 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x484cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x484b0] = 7

EsoDoom.AotBlocks[0x484cc] = function(S)
        -- 0x000484cc SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x000484d0 JAL
        S.pc = 0x47bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x484cc] = 2

EsoDoom.AotBlocks[0x484d4] = function(S)
        -- 0x000484d4 LW
        S.R15 = S.mem[(S.R15 + (108))] or 0
        -- 0x000484d8 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000484dc BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x484e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x484d4] = 3

EsoDoom.AotBlocks[0x484e0] = function(S)
        -- 0x000484e0 SW
        S.mem[(S.R13 + (8))] = S.R15
        -- 0x000484e4 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000484e8 JAL
        S.pc = 0x47e0c
        return
end
EsoDoom.AotBlockInsnCounts[0x484e0] = 3

EsoDoom.AotBlocks[0x484ec] = function(S)
        -- 0x000484ec BEQ
        if S.R17 == S.R0 then S.pc = 0x481f8 else S.pc = 0x484f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x484ec] = 1

EsoDoom.AotBlocks[0x484f0] = function(S)
        -- 0x000484f0 LUI
        S.R13 = 0x4cc000
        -- 0x000484f4 ADDI
        S.R13 = BitAnd((S.R13 + (-1764)), 0xFFFFFFFF)
        -- 0x000484f8 LW
        S.R12 = S.mem[(S.R13 + (12))] or 0
        -- 0x000484fc LW
        S.R11 = S.mem[(S.R15 + (152))] or 0
        -- 0x00048500 ADDI
        S.R15 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00048504 SW
        S.mem[(S.R13 + (12))] = S.R15
        -- 0x00048508 SUB
        S.R12 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0004850c BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x48510 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x484f0] = 8

EsoDoom.AotBlocks[0x48510] = function(S)
        -- 0x00048510 SW
        S.mem[(S.R13 + (12))] = S.R12
        -- 0x00048514 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00048518 JAL
        S.pc = 0x47e0c
        return
end
EsoDoom.AotBlockInsnCounts[0x48510] = 3

EsoDoom.AotBlocks[0x4851c] = function(S)
        -- 0x0004851c SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00048520 JAL
        S.pc = 0x483dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4851c] = 2

EsoDoom.AotBlocks[0x48524] = function(S)
        -- 0x00048524 LW
        S.R6 = S.mem[(S.R10 + (8))] or 0
        -- 0x00048528 LW
        S.R11 = S.mem[(S.R15 + (104))] or 0
        -- 0x0004852c SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00048530 LW
        S.R12 = S.mem[(S.R15 + (100))] or 0
        -- 0x00048534 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x00048538 SW
        S.mem[(S.R10 + (8))] = S.R6
        -- 0x0004853c ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00048540 ADDI
        S.R28 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x00048544 JAL
        S.pc = 0x48484
        return
end
EsoDoom.AotBlockInsnCounts[0x48524] = 9

EsoDoom.AotBlocks[0x48548] = function(S)
        -- 0x00048548 SW
        S.mem[(S.R10 + (4))] = S.R11
        -- 0x0004854c LW
        S.R12 = S.mem[(S.R10 + (8))] or 0
        -- 0x00048550 LW
        S.R11 = S.mem[(S.R15 + (104))] or 0
        -- 0x00048554 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00048558 SW
        S.mem[(S.R10 + (8))] = S.R12
        -- 0x0004855c BEQ
        if S.R17 == S.R0 then S.pc = 0x485ec else S.pc = 0x48560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48548] = 6

EsoDoom.AotBlocks[0x4854c] = function(S)
        -- 0x0004854c LW
        S.R12 = S.mem[(S.R10 + (8))] or 0
        -- 0x00048550 LW
        S.R11 = S.mem[(S.R15 + (104))] or 0
        -- 0x00048554 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00048558 SW
        S.mem[(S.R10 + (8))] = S.R12
        -- 0x0004855c BEQ
        if S.R17 == S.R0 then S.pc = 0x485ec else S.pc = 0x48560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4854c] = 5

EsoDoom.AotBlocks[0x48560] = function(S)
        -- 0x00048560 LW
        S.R17 = S.mem[(S.R15 + (112))] or 0
        -- 0x00048564 LW
        S.R16 = S.mem[(S.R15 + (108))] or 0
        -- 0x00048568 ADD
        S.R11 = BitAnd((S.R11 + S.R17), 0xFFFFFFFF)
        -- 0x0004856c SUB
        S.R11 = BitAnd((S.R11 - S.R16), 0xFFFFFFFF)
        -- 0x00048570 BLT
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x48610 else S.pc = 0x48574 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48560] = 5

EsoDoom.AotBlocks[0x48574] = function(S)
        -- 0x00048574 SW
        S.mem[(S.R10 + (8))] = S.R11
        -- 0x00048578 LW
        S.R11 = S.mem[(S.R10 + (12))] or 0
        -- 0x0004857c LW
        S.R16 = S.mem[(S.R15 + (148))] or 0
        -- 0x00048580 LW
        S.R12 = S.mem[(S.R15 + (144))] or 0
        -- 0x00048584 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00048588 SW
        S.mem[(S.R10 + (12))] = S.R11
        -- 0x0004858c ADD
        S.R12 = BitAnd((S.R12 + S.R16), 0xFFFFFFFF)
        -- 0x00048590 ADDI
        S.R16 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x00048594 LW
        S.R15 = S.mem[(S.R16 + (32))] or 0
        -- 0x00048598 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0004859c BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x485a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48574] = 11

EsoDoom.AotBlocks[0x48578] = function(S)
        -- 0x00048578 LW
        S.R11 = S.mem[(S.R10 + (12))] or 0
        -- 0x0004857c LW
        S.R16 = S.mem[(S.R15 + (148))] or 0
        -- 0x00048580 LW
        S.R12 = S.mem[(S.R15 + (144))] or 0
        -- 0x00048584 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00048588 SW
        S.mem[(S.R10 + (12))] = S.R11
        -- 0x0004858c ADD
        S.R12 = BitAnd((S.R12 + S.R16), 0xFFFFFFFF)
        -- 0x00048590 ADDI
        S.R16 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x00048594 LW
        S.R15 = S.mem[(S.R16 + (32))] or 0
        -- 0x00048598 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0004859c BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x485a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48578] = 10

EsoDoom.AotBlocks[0x48594] = function(S)
        -- 0x00048594 LW
        S.R15 = S.mem[(S.R16 + (32))] or 0
        -- 0x00048598 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0004859c BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x485a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48594] = 3

EsoDoom.AotBlocks[0x485a0] = function(S)
        -- 0x000485a0 JAL
        S.pc = 0x481f0
        return
end
EsoDoom.AotBlockInsnCounts[0x485a0] = 1

EsoDoom.AotBlocks[0x485a4] = function(S)
        -- 0x000485a4 LW
        S.R6 = S.mem[(S.R15 + (72))] or 0
        -- 0x000485a8 LW
        S.R16 = S.mem[(S.R15 + (64))] or 0
        -- 0x000485ac ADD
        S.R11 = BitAnd((S.R11 + S.R6), 0xFFFFFFFF)
        -- 0x000485b0 SUB
        S.R11 = BitAnd((S.R11 - S.R16), 0xFFFFFFFF)
        -- 0x000485b4 BGE
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x48548 else S.pc = 0x485b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x485a4] = 5

EsoDoom.AotBlocks[0x485b8] = function(S)
        -- 0x000485b8 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000485bc JAL
        S.pc = 0x4854c
        return
end
EsoDoom.AotBlockInsnCounts[0x485b8] = 2

EsoDoom.AotBlocks[0x485c0] = function(S)
        -- 0x000485c0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000485c4 JAL
        S.pc = 0x48410
        return
end
EsoDoom.AotBlockInsnCounts[0x485c0] = 2

EsoDoom.AotBlocks[0x485c8] = function(S)
        -- 0x000485c8 BEQ
        if S.R16 == S.R0 then S.pc = 0x48618 else S.pc = 0x485cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x485c8] = 1

EsoDoom.AotBlocks[0x485cc] = function(S)
        -- 0x000485cc ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000485d0 LW
        S.R6 = S.mem[(S.R10 + (8))] or 0
        -- 0x000485d4 LW
        S.R12 = S.mem[(S.R15 + (100))] or 0
        -- 0x000485d8 ADDI
        S.R28 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x000485dc ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x000485e0 SW
        S.mem[(S.R10 + (8))] = S.R6
        -- 0x000485e4 BNE
        if S.R17 ~= S.R0 then S.pc = 0x483f8 else S.pc = 0x485e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x485cc] = 7

EsoDoom.AotBlocks[0x485d0] = function(S)
        -- 0x000485d0 LW
        S.R6 = S.mem[(S.R10 + (8))] or 0
        -- 0x000485d4 LW
        S.R12 = S.mem[(S.R15 + (100))] or 0
        -- 0x000485d8 ADDI
        S.R28 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x000485dc ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x000485e0 SW
        S.mem[(S.R10 + (8))] = S.R6
        -- 0x000485e4 BNE
        if S.R17 ~= S.R0 then S.pc = 0x483f8 else S.pc = 0x485e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x485d0] = 6

EsoDoom.AotBlocks[0x485e8] = function(S)
        -- 0x000485e8 JAL
        S.pc = 0x48484
        return
end
EsoDoom.AotBlockInsnCounts[0x485e8] = 1

EsoDoom.AotBlocks[0x485ec] = function(S)
        -- 0x000485ec LW
        S.R15 = S.mem[(S.R15 + (108))] or 0
        -- 0x000485f0 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x000485f4 BLT
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x485f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x485ec] = 3

EsoDoom.AotBlocks[0x485f8] = function(S)
        -- 0x000485f8 SW
        S.mem[(S.R10 + (8))] = S.R11
        -- 0x000485fc BEQ
        if S.R13 == S.R0 then S.pc = 0x481f8 else S.pc = 0x48600 end
        return
end
EsoDoom.AotBlockInsnCounts[0x485f8] = 2

EsoDoom.AotBlocks[0x48600] = function(S)
        -- 0x00048600 JAL
        S.pc = 0x47bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x48600] = 1

EsoDoom.AotBlocks[0x48604] = function(S)
        -- 0x00048604 BEQ
        if S.R16 == S.R0 then S.pc = 0x48678 else S.pc = 0x48608 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48604] = 1

EsoDoom.AotBlocks[0x48608] = function(S)
        -- 0x00048608 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004860c JAL
        S.pc = 0x485d0
        return
end
EsoDoom.AotBlockInsnCounts[0x48608] = 2

EsoDoom.AotBlocks[0x48610] = function(S)
        -- 0x00048610 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00048614 JAL
        S.pc = 0x48578
        return
end
EsoDoom.AotBlockInsnCounts[0x48610] = 2

EsoDoom.AotBlocks[0x48618] = function(S)
        -- 0x00048618 BEQ
        if S.R17 == S.R0 then S.pc = 0x481f8 else S.pc = 0x4861c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48618] = 1

EsoDoom.AotBlocks[0x4861c] = function(S)
        -- 0x0004861c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048620 LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x00048624 ADDI
        S.R17 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x00048628 LW
        S.R15 = S.mem[(S.R15 + (140))] or 0
        -- 0x0004862c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00048630 SW
        S.mem[(S.R10 + (12))] = S.R12
        -- 0x00048634 JAL
        S.pc = 0x481e4
        return
end
EsoDoom.AotBlockInsnCounts[0x4861c] = 7

EsoDoom.AotBlocks[0x48620] = function(S)
        -- 0x00048620 LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x00048624 ADDI
        S.R17 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x00048628 LW
        S.R15 = S.mem[(S.R15 + (140))] or 0
        -- 0x0004862c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00048630 SW
        S.mem[(S.R10 + (12))] = S.R12
        -- 0x00048634 JAL
        S.pc = 0x481e4
        return
end
EsoDoom.AotBlockInsnCounts[0x48620] = 6

EsoDoom.AotBlocks[0x48638] = function(S)
        -- 0x00048638 LW
        S.R15 = S.mem[(S.R15 + (64))] or 0
        -- 0x0004863c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00048640 SUB
        S.R5 = BitAnd((S.R5 - S.R15), 0xFFFFFFFF)
        -- 0x00048644 SW
        S.mem[(S.R10 + (4))] = S.R5
        -- 0x00048648 JAL
        S.pc = 0x47bb4
        return
end
EsoDoom.AotBlockInsnCounts[0x48638] = 5

EsoDoom.AotBlocks[0x4864c] = function(S)
        -- 0x0004864c SW
        S.mem[(S.R13 + (8))] = S.R11
        -- 0x00048650 LW
        S.R11 = S.mem[(S.R13 + (12))] or 0
        -- 0x00048654 LW
        S.R12 = S.mem[(S.R15 + (148))] or 0
        -- 0x00048658 LW
        S.R15 = S.mem[(S.R15 + (152))] or 0
        -- 0x0004865c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00048660 SW
        S.mem[(S.R13 + (12))] = S.R11
        -- 0x00048664 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00048668 BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x4866c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4864c] = 8

EsoDoom.AotBlocks[0x4866c] = function(S)
        -- 0x0004866c SW
        S.mem[(S.R13 + (12))] = S.R15
        -- 0x00048670 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00048674 JAL
        S.pc = 0x47e0c
        return
end
EsoDoom.AotBlockInsnCounts[0x4866c] = 3

EsoDoom.AotBlocks[0x48678] = function(S)
        -- 0x00048678 BEQ
        if S.R17 == S.R0 then S.pc = 0x47bbc else S.pc = 0x4867c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48678] = 1

EsoDoom.AotBlocks[0x4867c] = function(S)
        -- 0x0004867c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00048680 JAL
        S.pc = 0x48620
        return
end
EsoDoom.AotBlockInsnCounts[0x4867c] = 2

EsoDoom.AotBlocks[0x48684] = function(S)
        -- 0x00048684 LW
        S.R15 = S.mem[(S.R15 + (64))] or 0
        -- 0x00048688 SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0004868c BLT
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47bbc else S.pc = 0x48690 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48684] = 3

EsoDoom.AotBlocks[0x48690] = function(S)
        -- 0x00048690 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00048694 BEQ
        if S.R13 == S.R0 then S.pc = 0x481f8 else S.pc = 0x48698 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48690] = 2

EsoDoom.AotBlocks[0x48698] = function(S)
        -- 0x00048698 JAL
        S.pc = 0x47bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x48698] = 1

EsoDoom.AotBlocks[0x4869c] = function(S)
        -- 0x0004869c ADDI
        S.R5 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000486a0 JAL
        S.pc = 0x48390
        return
end
EsoDoom.AotBlockInsnCounts[0x4869c] = 2

EsoDoom.AotBlocks[0x486a4] = function(S)
        -- 0x000486a4 LW
        S.R11 = S.mem[(S.R15 + (72))] or 0
        -- 0x000486a8 LW
        S.R16 = S.mem[(S.R15 + (64))] or 0
        -- 0x000486ac SUB
        S.R11 = BitAnd((S.R11 - S.R16), 0xFFFFFFFF)
        -- 0x000486b0 BGE
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x486d0 else S.pc = 0x486b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x486a4] = 4

EsoDoom.AotBlocks[0x486b4] = function(S)
        -- 0x000486b4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000486b8 LW
        S.R11 = S.mem[(S.R10 + (12))] or 0
        -- 0x000486bc LW
        S.R12 = S.mem[(S.R15 + (144))] or 0
        -- 0x000486c0 ADDI
        S.R16 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x000486c4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000486c8 SW
        S.mem[(S.R10 + (12))] = S.R11
        -- 0x000486cc JAL
        S.pc = 0x48594
        return
end
EsoDoom.AotBlockInsnCounts[0x486b4] = 7

EsoDoom.AotBlocks[0x486b8] = function(S)
        -- 0x000486b8 LW
        S.R11 = S.mem[(S.R10 + (12))] or 0
        -- 0x000486bc LW
        S.R12 = S.mem[(S.R15 + (144))] or 0
        -- 0x000486c0 ADDI
        S.R16 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x000486c4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000486c8 SW
        S.mem[(S.R10 + (12))] = S.R11
        -- 0x000486cc JAL
        S.pc = 0x48594
        return
end
EsoDoom.AotBlockInsnCounts[0x486b8] = 6

EsoDoom.AotBlocks[0x486d0] = function(S)
        -- 0x000486d0 SW
        S.mem[(S.R10 + (4))] = S.R11
        -- 0x000486d4 JAL
        S.pc = 0x486b8
        return
end
EsoDoom.AotBlockInsnCounts[0x486d0] = 2

EsoDoom.AotBlocks[0x486d8] = function(S)
        -- 0x000486d8 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x000486dc JAL
        S.pc = 0x481bc
        return
end
EsoDoom.AotBlockInsnCounts[0x486d8] = 2

EsoDoom.AotBlocks[0x486e0] = function(S)
        -- 0x000486e0 LW
        S.R14 = S.mem[(S.R3 + (652))] or 0
        -- 0x000486e4 LW
        S.R12 = S.mem[(S.R3 + (576))] or 0
        -- 0x000486e8 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000486ec LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000486f0 ADDI
        S.R2 = BitAnd((S.R2 + (-112)), 0xFFFFFFFF)
        -- 0x000486f4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000486f8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000486fc SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00048700 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00048704 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048708 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004870c SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00048710 SW
        S.mem[(S.R2 + (108))] = S.R1
        -- 0x00048714 SW
        S.mem[(S.R2 + (104))] = S.R8
        -- 0x00048718 SW
        S.mem[(S.R2 + (100))] = S.R9
        -- 0x0004871c SW
        S.mem[(S.R2 + (96))] = S.R18
        -- 0x00048720 SW
        S.mem[(S.R2 + (92))] = S.R19
        -- 0x00048724 SW
        S.mem[(S.R2 + (88))] = S.R20
        -- 0x00048728 SW
        S.mem[(S.R2 + (84))] = S.R21
        -- 0x0004872c SW
        S.mem[(S.R2 + (80))] = S.R22
        -- 0x00048730 SW
        S.mem[(S.R2 + (76))] = S.R23
        -- 0x00048734 SW
        S.mem[(S.R2 + (72))] = S.R24
        -- 0x00048738 SW
        S.mem[(S.R2 + (68))] = S.R25
        -- 0x0004873c SW
        S.mem[(S.R2 + (64))] = S.R26
        -- 0x00048740 SW
        S.mem[(S.R2 + (60))] = S.R27
        -- 0x00048744 JAL
        S.R1 = 0x48748
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x486e0] = 26

EsoDoom.AotBlocks[0x48748] = function(S)
        -- 0x00048748 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0004874c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00048750 BEQ
        if S.R14 == S.R15 then S.pc = 0x48804 else S.pc = 0x48754 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48748] = 3

EsoDoom.AotBlocks[0x48754] = function(S)
        -- 0x00048754 LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00048758 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0004875c BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x48804 else S.pc = 0x48760 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48754] = 3

EsoDoom.AotBlocks[0x48760] = function(S)
        -- 0x00048760 LUI
        S.R9 = 0x7c000
        -- 0x00048764 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00048768 ADDI
        S.R9 = BitAnd((S.R9 + (-1188)), 0xFFFFFFFF)
        -- 0x0004876c ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00048770 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048774 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x48804 else S.pc = 0x48778 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48760] = 6

EsoDoom.AotBlocks[0x48778] = function(S)
        -- 0x00048778 LUI
        S.R19 = 0x7c000
        -- 0x0004877c ADDI
        S.R19 = BitAnd((S.R19 + (-1204)), 0xFFFFFFFF)
        -- 0x00048780 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048784 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048788 ADD
        S.R15 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x0004878c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048790 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00048794 LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x00048798 ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0004879c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000487a0 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000487a4 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x487d4 else S.pc = 0x487a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48778] = 12

EsoDoom.AotBlocks[0x48788] = function(S)
        -- 0x00048788 ADD
        S.R15 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x0004878c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048790 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00048794 LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x00048798 ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0004879c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000487a0 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000487a4 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x487d4 else S.pc = 0x487a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48788] = 8

EsoDoom.AotBlocks[0x487a8] = function(S)
        -- 0x000487a8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000487ac BGE
        do local a = S.R8; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x48804 else S.pc = 0x487b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x487a8] = 2

EsoDoom.AotBlocks[0x487b0] = function(S)
        -- 0x000487b0 ADD
        S.R15 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x000487b4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000487b8 ADDI
        S.R18 = BitAnd((S.R18 + (56)), 0xFFFFFFFF)
        -- 0x000487bc ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x000487c0 LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x000487c4 ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000487c8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000487cc ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000487d0 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x487a8 else S.pc = 0x487d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x487b0] = 9

EsoDoom.AotBlocks[0x487d4] = function(S)
        -- 0x000487d4 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x000487d8 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x000487dc LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x000487e0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000487e4 ADDI
        S.R18 = BitAnd((S.R18 + (56)), 0xFFFFFFFF)
        -- 0x000487e8 JAL
        S.R1 = 0x487ec
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x487d4] = 6

EsoDoom.AotBlocks[0x487ec] = function(S)
        -- 0x000487ec LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x000487f0 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000487f4 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000487f8 ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x000487fc LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048800 BLT
        do local a = S.R8; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x48788 else S.pc = 0x48804 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x487ec] = 6

EsoDoom.AotBlocks[0x48804] = function(S)
        -- 0x00048804 JAL
        S.R1 = 0x48808
        S.pc = 0x45448
        return
end
EsoDoom.AotBlockInsnCounts[0x48804] = 1

EsoDoom.AotBlocks[0x48808] = function(S)
        -- 0x00048808 LW
        S.R14 = S.mem[(S.R3 + (588))] or 0
        -- 0x0004880c LW
        S.R12 = S.mem[(S.R3 + (628))] or 0
        -- 0x00048810 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048814 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048818 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0004881c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00048820 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00048824 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00048828 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x0004882c LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048830 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00048834 LW
        S.R14 = S.mem[(S.R3 + (564))] or 0
        -- 0x00048838 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004883c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00048840 ADDI
        S.R15 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x00048844 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00048848 SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x0004884c SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x00048850 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00048854 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00048858 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004885c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00048860 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00048864 ADDI
        S.R15 = BitAnd((S.R15 + (64)), 0xFFFFFFFF)
        -- 0x00048868 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0004886c SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00048870 ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x00048874 JAL
        S.R1 = 0x48878
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x48808] = 28

EsoDoom.AotBlocks[0x48878] = function(S)
        -- 0x00048878 LW
        S.R14 = S.mem[(S.R3 + (588))] or 0
        -- 0x0004887c LW
        S.R12 = S.mem[(S.R3 + (620))] or 0
        -- 0x00048880 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048884 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048888 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004888c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00048890 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00048894 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00048898 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0004889c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x000488a0 LW
        S.R14 = S.mem[(S.R3 + (564))] or 0
        -- 0x000488a4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000488a8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000488ac LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000488b0 ADDI
        S.R15 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x000488b4 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000488b8 SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x000488bc SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x000488c0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x000488c4 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000488c8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000488cc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000488d0 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000488d4 ADDI
        S.R15 = BitAnd((S.R15 + (128)), 0xFFFFFFFF)
        -- 0x000488d8 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x000488dc SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x000488e0 ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x000488e4 JAL
        S.R1 = 0x488e8
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x48878] = 28

EsoDoom.AotBlocks[0x488e8] = function(S)
        -- 0x000488e8 LW
        S.R14 = S.mem[(S.R3 + (588))] or 0
        -- 0x000488ec LW
        S.R12 = S.mem[(S.R3 + (624))] or 0
        -- 0x000488f0 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000488f4 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000488f8 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000488fc SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00048900 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00048904 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00048908 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0004890c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00048910 LW
        S.R14 = S.mem[(S.R3 + (564))] or 0
        -- 0x00048914 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00048918 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0004891c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048920 ADDI
        S.R15 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x00048924 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00048928 SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x0004892c SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x00048930 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00048934 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00048938 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004893c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00048940 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00048944 ADDI
        S.R15 = BitAnd((S.R15 + (192)), 0xFFFFFFFF)
        -- 0x00048948 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0004894c SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00048950 ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x00048954 JAL
        S.R1 = 0x48958
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x488e8] = 28

EsoDoom.AotBlocks[0x48958] = function(S)
        -- 0x00048958 LW
        S.R15 = S.mem[(S.R3 + (564))] or 0
        -- 0x0004895c BNE
        if S.R15 ~= S.R0 then S.pc = 0x48f7c else S.pc = 0x48960 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48958] = 2

EsoDoom.AotBlocks[0x48960] = function(S)
        -- 0x00048960 LW
        S.R15 = S.mem[(S.R3 + (628))] or 0
        -- 0x00048964 LUI
        S.R12 = 0x4cc000
        -- 0x00048968 LUI
        S.R13 = 0x4cc000
        -- 0x0004896c LBU
        do local a = S.R15 + (3); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048970 LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048974 LUI
        S.R14 = 0x4cc000
        -- 0x00048978 SLLI
        S.R20 = BitAnd((S.R20 * 256), 0xFFFFFFFF)
        -- 0x0004897c OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x00048980 SLLI
        S.R20 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00048984 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00048988 LUI
        S.R15 = 0x4cc000
        -- 0x0004898c LUI
        S.R23 = 0x498000
        -- 0x00048990 LUI
        S.R24 = 0x4cc000
        -- 0x00048994 ADDI
        S.R11 = BitAnd((S.R20 + (50)), 0xFFFFFFFF)
        -- 0x00048998 ADDI
        S.R12 = BitAnd((S.R12 + (-1764)), 0xFFFFFFFF)
        -- 0x0004899c ADDI
        S.R13 = BitAnd((S.R13 + (-1552)), 0xFFFFFFFF)
        -- 0x000489a0 ADDI
        S.R14 = BitAnd((S.R14 + (-1568)), 0xFFFFFFFF)
        -- 0x000489a4 ADDI
        S.R15 = BitAnd((S.R15 + (-1584)), 0xFFFFFFFF)
        -- 0x000489a8 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x000489ac ADDI
        S.R23 = BitAnd((S.R23 + (980)), 0xFFFFFFFF)
        -- 0x000489b0 SW
        S.mem[(S.R2 + (20))] = S.R12
        -- 0x000489b4 ADDI
        S.R24 = BitAnd((S.R24 + (-1652)), 0xFFFFFFFF)
        -- 0x000489b8 SW
        S.mem[(S.R2 + (28))] = S.R13
        -- 0x000489bc SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x000489c0 SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x000489c4 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000489c8 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000489cc LW
        S.R15 = S.mem[(S.R23 + (0))] or 0
        -- 0x000489d0 BEQ
        if S.R15 == S.R0 then S.pc = 0x48da4 else S.pc = 0x489d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48960] = 29

EsoDoom.AotBlocks[0x489cc] = function(S)
        -- 0x000489cc LW
        S.R15 = S.mem[(S.R23 + (0))] or 0
        -- 0x000489d0 BEQ
        if S.R15 == S.R0 then S.pc = 0x48da4 else S.pc = 0x489d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x489cc] = 2

EsoDoom.AotBlocks[0x489d4] = function(S)
        -- 0x000489d4 LW
        S.R13 = S.mem[(S.R3 + (588))] or 0
        -- 0x000489d8 LW
        S.R12 = S.mem[(S.R24 + (0))] or 0
        -- 0x000489dc LW
        S.R14 = S.mem[(S.R3 + (564))] or 0
        -- 0x000489e0 LBU
        do local a = S.R13 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000489e4 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000489e8 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000489ec SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000489f0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x000489f4 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000489f8 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000489fc SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00048a00 ADD
        S.R8 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x00048a04 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048a08 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x00048a0c ADDI
        S.R8 = BitAnd((S.R8 + (32)), 0xFFFFFFFF)
        -- 0x00048a10 SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x00048a14 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00048a18 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00048a1c SLTIU
        S.R15 = (S.R14 < 0x1) and 1 or 0
        -- 0x00048a20 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00048a24 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00048a28 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00048a2c SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00048a30 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00048a34 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00048a38 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00048a3c SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00048a40 JAL
        S.R1 = 0x48a44
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x489d4] = 28

EsoDoom.AotBlocks[0x48a44] = function(S)
        -- 0x00048a44 LW
        S.R15 = S.mem[(S.R3 + (700))] or 0
        -- 0x00048a48 BEQ
        if S.R15 == S.R22 then S.pc = 0x48ed4 else S.pc = 0x48a4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48a44] = 2

EsoDoom.AotBlocks[0x48a4c] = function(S)
        -- 0x00048a4c LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00048a50 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00048a54 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048a58 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00048a5c ADDI
        S.R18 = BitAnd((S.R15 + (10)), 0xFFFFFFFF)
        -- 0x00048a60 BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x48b68 else S.pc = 0x48a64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48a4c] = 6

EsoDoom.AotBlocks[0x48a64] = function(S)
        -- 0x00048a64 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00048a68 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048a6c LUI
        S.R9 = 0x4cc000
        -- 0x00048a70 ADDI
        S.R10 = BitAnd((S.R15 + (64)), 0xFFFFFFFF)
        -- 0x00048a74 LW
        S.R12 = S.mem[(S.R3 + (652))] or 0
        -- 0x00048a78 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00048a7c ADDI
        S.R9 = BitAnd((S.R9 + (-1636)), 0xFFFFFFFF)
        -- 0x00048a80 SUB
        S.R20 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00048a84 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00048a88 JAL
        S.R1 = 0x48a8c
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x48a64] = 10

EsoDoom.AotBlocks[0x48a8c] = function(S)
        -- 0x00048a8c LW
        S.R6 = S.mem[(S.R9 + (0))] or 0
        -- 0x00048a90 BEQ
        if S.R8 == S.R0 then S.pc = 0x48af8 else S.pc = 0x48a94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48a8c] = 2

EsoDoom.AotBlocks[0x48a94] = function(S)
        -- 0x00048a94 LUI
        S.R17 = 0x66666000
        -- 0x00048a98 ADDI
        S.R17 = BitAnd((S.R17 + (1639)), 0xFFFFFFFF)
        -- 0x00048a9c ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00048aa0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048aa4 MULH
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048aa8 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00048aac ADDI
        S.R26 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00048ab0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00048ab4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048ab8 SUB
        S.R13 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00048abc BNE
        if S.R15 ~= S.R12 then S.pc = 0x48aa4 else S.pc = 0x48ac0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48a94] = 11

EsoDoom.AotBlocks[0x48aa4] = function(S)
        -- 0x00048aa4 MULH
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048aa8 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00048aac ADDI
        S.R26 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00048ab0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00048ab4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048ab8 SUB
        S.R13 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00048abc BNE
        if S.R15 ~= S.R12 then S.pc = 0x48aa4 else S.pc = 0x48ac0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48aa4] = 7

EsoDoom.AotBlocks[0x48ac0] = function(S)
        -- 0x00048ac0 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00048ac4 BEQ
        if S.R8 == S.R15 then S.pc = 0x48b68 else S.pc = 0x48ac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48ac0] = 2

EsoDoom.AotBlocks[0x48ac8] = function(S)
        -- 0x00048ac8 MULH
        do local a = S.R8; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048acc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x00048ad0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048ad4 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00048ad8 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048adc ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00048ae0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00048ae4 SUB
        S.R15 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00048ae8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048aec ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00048af0 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048af4 JAL
        S.pc = 0x48b00
        return
end
EsoDoom.AotBlockInsnCounts[0x48ac8] = 12

EsoDoom.AotBlocks[0x48af8] = function(S)
        -- 0x00048af8 ADDI
        S.R12 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00048afc ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048b00 LBU
        do local a = S.R6 + (1); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048b04 LBU
        do local a = S.R6 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048b08 LUI
        S.R19 = 0xccccd000
        -- 0x00048b0c SLLI
        S.R27 = BitAnd((S.R27 * 256), 0xFFFFFFFF)
        -- 0x00048b10 OR
        S.R27 = BitAnd(EsoDoom.BitOr(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x00048b14 SLLI
        S.R27 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00048b18 SRAI
        S.R27 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00048b1c ADDI
        S.R19 = BitAnd((S.R19 + (-819)), 0xFFFFFFFF)
        -- 0x00048b20 JAL
        S.pc = 0x48b54
        return
end
EsoDoom.AotBlockInsnCounts[0x48af8] = 11

EsoDoom.AotBlocks[0x48b00] = function(S)
        -- 0x00048b00 LBU
        do local a = S.R6 + (1); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048b04 LBU
        do local a = S.R6 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048b08 LUI
        S.R19 = 0xccccd000
        -- 0x00048b0c SLLI
        S.R27 = BitAnd((S.R27 * 256), 0xFFFFFFFF)
        -- 0x00048b10 OR
        S.R27 = BitAnd(EsoDoom.BitOr(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x00048b14 SLLI
        S.R27 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00048b18 SRAI
        S.R27 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00048b1c ADDI
        S.R19 = BitAnd((S.R19 + (-819)), 0xFFFFFFFF)
        -- 0x00048b20 JAL
        S.pc = 0x48b54
        return
end
EsoDoom.AotBlockInsnCounts[0x48b00] = 9

EsoDoom.AotBlocks[0x48b24] = function(S)
        -- 0x00048b24 MULHU
        S.R14 = math.floor((S.R8 * S.R19) / 0x100000000)
        -- 0x00048b28 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x00048b2c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x00048b30 MULHU
        S.R13 = math.floor((S.R8 * S.R19) / 0x100000000)
        -- 0x00048b34 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 3), 0xFFFFFFFF)
        -- 0x00048b38 SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00048b3c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00048b40 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00048b44 SUB
        S.R15 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00048b48 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048b4c ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00048b50 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048b54 SUB
        S.R20 = BitAnd((S.R20 - S.R27), 0xFFFFFFFF)
        -- 0x00048b58 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00048b5c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048b60 JAL
        S.R1 = 0x48b64
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x48b24] = 16

EsoDoom.AotBlocks[0x48b54] = function(S)
        -- 0x00048b54 SUB
        S.R20 = BitAnd((S.R20 - S.R27), 0xFFFFFFFF)
        -- 0x00048b58 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00048b5c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048b60 JAL
        S.R1 = 0x48b64
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x48b54] = 4

EsoDoom.AotBlocks[0x48b64] = function(S)
        -- 0x00048b64 BNE
        if S.R26 ~= S.R0 then S.pc = 0x48b24 else S.pc = 0x48b68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48b64] = 1

EsoDoom.AotBlocks[0x48b68] = function(S)
        -- 0x00048b68 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x00048b6c ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00048b70 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048b74 BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x48c7c else S.pc = 0x48b78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48b68] = 4

EsoDoom.AotBlocks[0x48b78] = function(S)
        -- 0x00048b78 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00048b7c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048b80 LUI
        S.R9 = 0x4cc000
        -- 0x00048b84 ADDI
        S.R10 = BitAnd((S.R15 + (128)), 0xFFFFFFFF)
        -- 0x00048b88 LW
        S.R12 = S.mem[(S.R3 + (652))] or 0
        -- 0x00048b8c LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00048b90 ADDI
        S.R9 = BitAnd((S.R9 + (-1636)), 0xFFFFFFFF)
        -- 0x00048b94 SUB
        S.R20 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00048b98 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00048b9c JAL
        S.R1 = 0x48ba0
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x48b78] = 10

EsoDoom.AotBlocks[0x48ba0] = function(S)
        -- 0x00048ba0 LW
        S.R6 = S.mem[(S.R9 + (0))] or 0
        -- 0x00048ba4 BEQ
        if S.R8 == S.R0 then S.pc = 0x48c0c else S.pc = 0x48ba8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48ba0] = 2

EsoDoom.AotBlocks[0x48ba8] = function(S)
        -- 0x00048ba8 LUI
        S.R17 = 0x66666000
        -- 0x00048bac ADDI
        S.R17 = BitAnd((S.R17 + (1639)), 0xFFFFFFFF)
        -- 0x00048bb0 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00048bb4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048bb8 MULH
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048bbc SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00048bc0 ADDI
        S.R26 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00048bc4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00048bc8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048bcc SUB
        S.R13 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00048bd0 BNE
        if S.R15 ~= S.R12 then S.pc = 0x48bb8 else S.pc = 0x48bd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48ba8] = 11

EsoDoom.AotBlocks[0x48bb8] = function(S)
        -- 0x00048bb8 MULH
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048bbc SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00048bc0 ADDI
        S.R26 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00048bc4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00048bc8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048bcc SUB
        S.R13 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00048bd0 BNE
        if S.R15 ~= S.R12 then S.pc = 0x48bb8 else S.pc = 0x48bd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48bb8] = 7

EsoDoom.AotBlocks[0x48bd4] = function(S)
        -- 0x00048bd4 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00048bd8 BEQ
        if S.R8 == S.R15 then S.pc = 0x48c7c else S.pc = 0x48bdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x48bd4] = 2

EsoDoom.AotBlocks[0x48bdc] = function(S)
        -- 0x00048bdc MULH
        do local a = S.R8; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048be0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x00048be4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048be8 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00048bec SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048bf0 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00048bf4 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00048bf8 SUB
        S.R15 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00048bfc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048c00 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00048c04 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048c08 JAL
        S.pc = 0x48c14
        return
end
EsoDoom.AotBlockInsnCounts[0x48bdc] = 12

EsoDoom.AotBlocks[0x48c0c] = function(S)
        -- 0x00048c0c ADDI
        S.R12 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00048c10 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048c14 LBU
        do local a = S.R6 + (1); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048c18 LBU
        do local a = S.R6 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048c1c LUI
        S.R19 = 0xccccd000
        -- 0x00048c20 SLLI
        S.R27 = BitAnd((S.R27 * 256), 0xFFFFFFFF)
        -- 0x00048c24 OR
        S.R27 = BitAnd(EsoDoom.BitOr(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x00048c28 SLLI
        S.R27 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00048c2c SRAI
        S.R27 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00048c30 ADDI
        S.R19 = BitAnd((S.R19 + (-819)), 0xFFFFFFFF)
        -- 0x00048c34 JAL
        S.pc = 0x48c68
        return
end
EsoDoom.AotBlockInsnCounts[0x48c0c] = 11

EsoDoom.AotBlocks[0x48c14] = function(S)
        -- 0x00048c14 LBU
        do local a = S.R6 + (1); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048c18 LBU
        do local a = S.R6 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048c1c LUI
        S.R19 = 0xccccd000
        -- 0x00048c20 SLLI
        S.R27 = BitAnd((S.R27 * 256), 0xFFFFFFFF)
        -- 0x00048c24 OR
        S.R27 = BitAnd(EsoDoom.BitOr(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x00048c28 SLLI
        S.R27 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00048c2c SRAI
        S.R27 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00048c30 ADDI
        S.R19 = BitAnd((S.R19 + (-819)), 0xFFFFFFFF)
        -- 0x00048c34 JAL
        S.pc = 0x48c68
        return
end
EsoDoom.AotBlockInsnCounts[0x48c14] = 9

EsoDoom.AotBlocks[0x48c38] = function(S)
        -- 0x00048c38 MULHU
        S.R14 = math.floor((S.R8 * S.R19) / 0x100000000)
        -- 0x00048c3c ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x00048c40 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x00048c44 MULHU
        S.R13 = math.floor((S.R8 * S.R19) / 0x100000000)
        -- 0x00048c48 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 3), 0xFFFFFFFF)
        -- 0x00048c4c SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00048c50 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00048c54 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00048c58 SUB
        S.R15 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00048c5c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048c60 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00048c64 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048c68 SUB
        S.R20 = BitAnd((S.R20 - S.R27), 0xFFFFFFFF)
        -- 0x00048c6c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00048c70 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048c74 JAL
        S.R1 = 0x48c78
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x48c38] = 16

EsoDoom.AotBlocks[0x48c68] = function(S)
        -- 0x00048c68 SUB
        S.R20 = BitAnd((S.R20 - S.R27), 0xFFFFFFFF)
        -- 0x00048c6c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00048c70 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048c74 JAL
        S.R1 = 0x48c78
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x48c68] = 4

EsoDoom.AotBlocks[0x48c78] = function(S)
        -- 0x00048c78 BNE
        if S.R26 ~= S.R0 then S.pc = 0x48c38 else S.pc = 0x48c7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48c78] = 1

EsoDoom.AotBlocks[0x48c7c] = function(S)
        -- 0x00048c7c LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00048c80 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00048c84 LW
        S.R20 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048c88 BLT
        do local a = S.R20; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x48d90 else S.pc = 0x48c8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48c7c] = 4

EsoDoom.AotBlocks[0x48c8c] = function(S)
        -- 0x00048c8c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00048c90 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048c94 LUI
        S.R9 = 0x4cc000
        -- 0x00048c98 ADDI
        S.R10 = BitAnd((S.R15 + (192)), 0xFFFFFFFF)
        -- 0x00048c9c LW
        S.R12 = S.mem[(S.R3 + (652))] or 0
        -- 0x00048ca0 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00048ca4 ADDI
        S.R9 = BitAnd((S.R9 + (-1636)), 0xFFFFFFFF)
        -- 0x00048ca8 SUB
        S.R8 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00048cac ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00048cb0 JAL
        S.R1 = 0x48cb4
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x48c8c] = 10

EsoDoom.AotBlocks[0x48cb4] = function(S)
        -- 0x00048cb4 LW
        S.R6 = S.mem[(S.R9 + (0))] or 0
        -- 0x00048cb8 BEQ
        if S.R20 == S.R0 then S.pc = 0x48d20 else S.pc = 0x48cbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x48cb4] = 2

EsoDoom.AotBlocks[0x48cbc] = function(S)
        -- 0x00048cbc LUI
        S.R17 = 0x66666000
        -- 0x00048cc0 ADDI
        S.R17 = BitAnd((S.R17 + (1639)), 0xFFFFFFFF)
        -- 0x00048cc4 ADDI
        S.R13 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00048cc8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048ccc MULH
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048cd0 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00048cd4 ADDI
        S.R26 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00048cd8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00048cdc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048ce0 SUB
        S.R13 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00048ce4 BNE
        if S.R15 ~= S.R12 then S.pc = 0x48ccc else S.pc = 0x48ce8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48cbc] = 11

EsoDoom.AotBlocks[0x48ccc] = function(S)
        -- 0x00048ccc MULH
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048cd0 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00048cd4 ADDI
        S.R26 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00048cd8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00048cdc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048ce0 SUB
        S.R13 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00048ce4 BNE
        if S.R15 ~= S.R12 then S.pc = 0x48ccc else S.pc = 0x48ce8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48ccc] = 7

EsoDoom.AotBlocks[0x48ce8] = function(S)
        -- 0x00048ce8 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00048cec BEQ
        if S.R20 == S.R15 then S.pc = 0x48d90 else S.pc = 0x48cf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48ce8] = 2

EsoDoom.AotBlocks[0x48cf0] = function(S)
        -- 0x00048cf0 MULH
        do local a = S.R20; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048cf4 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 31), 0xFFFFFFFF)
        -- 0x00048cf8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048cfc SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00048d00 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048d04 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00048d08 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00048d0c SUB
        S.R15 = BitAnd((S.R20 - S.R15), 0xFFFFFFFF)
        -- 0x00048d10 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048d14 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00048d18 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048d1c JAL
        S.pc = 0x48d28
        return
end
EsoDoom.AotBlockInsnCounts[0x48cf0] = 12

EsoDoom.AotBlocks[0x48d20] = function(S)
        -- 0x00048d20 ADDI
        S.R12 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00048d24 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048d28 LBU
        do local a = S.R6 + (1); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048d2c LBU
        do local a = S.R6 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048d30 LUI
        S.R19 = 0xccccd000
        -- 0x00048d34 SLLI
        S.R27 = BitAnd((S.R27 * 256), 0xFFFFFFFF)
        -- 0x00048d38 OR
        S.R27 = BitAnd(EsoDoom.BitOr(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x00048d3c SLLI
        S.R27 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00048d40 SRAI
        S.R27 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00048d44 ADDI
        S.R19 = BitAnd((S.R19 + (-819)), 0xFFFFFFFF)
        -- 0x00048d48 JAL
        S.pc = 0x48d7c
        return
end
EsoDoom.AotBlockInsnCounts[0x48d20] = 11

EsoDoom.AotBlocks[0x48d28] = function(S)
        -- 0x00048d28 LBU
        do local a = S.R6 + (1); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048d2c LBU
        do local a = S.R6 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048d30 LUI
        S.R19 = 0xccccd000
        -- 0x00048d34 SLLI
        S.R27 = BitAnd((S.R27 * 256), 0xFFFFFFFF)
        -- 0x00048d38 OR
        S.R27 = BitAnd(EsoDoom.BitOr(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x00048d3c SLLI
        S.R27 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00048d40 SRAI
        S.R27 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00048d44 ADDI
        S.R19 = BitAnd((S.R19 + (-819)), 0xFFFFFFFF)
        -- 0x00048d48 JAL
        S.pc = 0x48d7c
        return
end
EsoDoom.AotBlockInsnCounts[0x48d28] = 9

EsoDoom.AotBlocks[0x48d4c] = function(S)
        -- 0x00048d4c MULHU
        S.R14 = math.floor((S.R20 * S.R19) / 0x100000000)
        -- 0x00048d50 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x00048d54 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x00048d58 MULHU
        S.R13 = math.floor((S.R20 * S.R19) / 0x100000000)
        -- 0x00048d5c SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 3), 0xFFFFFFFF)
        -- 0x00048d60 SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00048d64 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00048d68 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00048d6c SUB
        S.R15 = BitAnd((S.R20 - S.R15), 0xFFFFFFFF)
        -- 0x00048d70 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048d74 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00048d78 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048d7c SUB
        S.R8 = BitAnd((S.R8 - S.R27), 0xFFFFFFFF)
        -- 0x00048d80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00048d84 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048d88 JAL
        S.R1 = 0x48d8c
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x48d4c] = 16

EsoDoom.AotBlocks[0x48d7c] = function(S)
        -- 0x00048d7c SUB
        S.R8 = BitAnd((S.R8 - S.R27), 0xFFFFFFFF)
        -- 0x00048d80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00048d84 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048d88 JAL
        S.R1 = 0x48d8c
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x48d7c] = 4

EsoDoom.AotBlocks[0x48d8c] = function(S)
        -- 0x00048d8c BNE
        if S.R26 ~= S.R0 then S.pc = 0x48d4c else S.pc = 0x48d90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48d8c] = 1

EsoDoom.AotBlocks[0x48d90] = function(S)
        -- 0x00048d90 LW
        S.R15 = S.mem[(S.R3 + (564))] or 0
        -- 0x00048d94 BNE
        if S.R15 ~= S.R0 then S.pc = 0x48e04 else S.pc = 0x48d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48d90] = 2

EsoDoom.AotBlocks[0x48d98] = function(S)
        -- 0x00048d98 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00048d9c ADDI
        S.R15 = BitAnd((S.R15 + (33)), 0xFFFFFFFF)
        -- 0x00048da0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00048da4 LW
        S.R14 = S.mem[(S.R2 + (20))] or 0
        -- 0x00048da8 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00048dac ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00048db0 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00048db4 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x00048db8 ADD
        S.R23 = BitAnd((S.R23 + S.R15), 0xFFFFFFFF)
        -- 0x00048dbc ADD
        S.R24 = BitAnd((S.R24 + S.R15), 0xFFFFFFFF)
        -- 0x00048dc0 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00048dc4 BNE
        if S.R22 ~= S.R15 then S.pc = 0x489cc else S.pc = 0x48dc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48d98] = 12

EsoDoom.AotBlocks[0x48da4] = function(S)
        -- 0x00048da4 LW
        S.R14 = S.mem[(S.R2 + (20))] or 0
        -- 0x00048da8 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00048dac ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00048db0 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00048db4 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x00048db8 ADD
        S.R23 = BitAnd((S.R23 + S.R15), 0xFFFFFFFF)
        -- 0x00048dbc ADD
        S.R24 = BitAnd((S.R24 + S.R15), 0xFFFFFFFF)
        -- 0x00048dc0 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00048dc4 BNE
        if S.R22 ~= S.R15 then S.pc = 0x489cc else S.pc = 0x48dc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48da4] = 9

EsoDoom.AotBlocks[0x48dc8] = function(S)
        -- 0x00048dc8 LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x00048dcc LW
        S.R8 = S.mem[(S.R2 + (104))] or 0
        -- 0x00048dd0 LW
        S.R9 = S.mem[(S.R2 + (100))] or 0
        -- 0x00048dd4 LW
        S.R18 = S.mem[(S.R2 + (96))] or 0
        -- 0x00048dd8 LW
        S.R19 = S.mem[(S.R2 + (92))] or 0
        -- 0x00048ddc LW
        S.R20 = S.mem[(S.R2 + (88))] or 0
        -- 0x00048de0 LW
        S.R21 = S.mem[(S.R2 + (84))] or 0
        -- 0x00048de4 LW
        S.R22 = S.mem[(S.R2 + (80))] or 0
        -- 0x00048de8 LW
        S.R23 = S.mem[(S.R2 + (76))] or 0
        -- 0x00048dec LW
        S.R24 = S.mem[(S.R2 + (72))] or 0
        -- 0x00048df0 LW
        S.R25 = S.mem[(S.R2 + (68))] or 0
        -- 0x00048df4 LW
        S.R26 = S.mem[(S.R2 + (64))] or 0
        -- 0x00048df8 LW
        S.R27 = S.mem[(S.R2 + (60))] or 0
        -- 0x00048dfc ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x00048e00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48dc8] = 15

EsoDoom.AotBlocks[0x48e04] = function(S)
        -- 0x00048e04 LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x00048e08 LUI
        S.R9 = 0x4cc000
        -- 0x00048e0c ADDI
        S.R9 = BitAnd((S.R9 + (-1636)), 0xFFFFFFFF)
        -- 0x00048e10 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048e14 LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x00048e18 SW
        S.mem[(S.R2 + (40))] = S.R14
        -- 0x00048e1c BNE
        if S.R14 ~= S.R0 then S.pc = 0x48f08 else S.pc = 0x48e20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48e04] = 7

EsoDoom.AotBlocks[0x48e20] = function(S)
        -- 0x00048e20 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00048e24 ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048e28 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048e2c LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048e30 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048e34 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x00048e38 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00048e3c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00048e40 ADDI
        S.R10 = BitAnd((S.R14 + (256)), 0xFFFFFFFF)
        -- 0x00048e44 SLLI
        S.R20 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00048e48 LUI
        S.R8 = 0xccccd000
        -- 0x00048e4c SW
        S.mem[(S.R2 + (44))] = S.R10
        -- 0x00048e50 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00048e54 ADDI
        S.R8 = BitAnd((S.R8 + (-819)), 0xFFFFFFFF)
        -- 0x00048e58 ADDI
        S.R19 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00048e5c JAL
        S.pc = 0x48e94
        return
end
EsoDoom.AotBlockInsnCounts[0x48e20] = 16

EsoDoom.AotBlocks[0x48e2c] = function(S)
        -- 0x00048e2c LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048e30 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048e34 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x00048e38 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00048e3c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00048e40 ADDI
        S.R10 = BitAnd((S.R14 + (256)), 0xFFFFFFFF)
        -- 0x00048e44 SLLI
        S.R20 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00048e48 LUI
        S.R8 = 0xccccd000
        -- 0x00048e4c SW
        S.mem[(S.R2 + (44))] = S.R10
        -- 0x00048e50 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00048e54 ADDI
        S.R8 = BitAnd((S.R8 + (-819)), 0xFFFFFFFF)
        -- 0x00048e58 ADDI
        S.R19 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00048e5c JAL
        S.pc = 0x48e94
        return
end
EsoDoom.AotBlockInsnCounts[0x48e2c] = 13

EsoDoom.AotBlocks[0x48e60] = function(S)
        -- 0x00048e60 MULHU
        S.R14 = math.floor((S.R27 * S.R8) / 0x100000000)
        -- 0x00048e64 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x00048e68 ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x00048e6c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x00048e70 MULHU
        S.R13 = math.floor((S.R27 * S.R8) / 0x100000000)
        -- 0x00048e74 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 3), 0xFFFFFFFF)
        -- 0x00048e78 SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00048e7c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00048e80 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00048e84 SUB
        S.R15 = BitAnd((S.R27 - S.R15), 0xFFFFFFFF)
        -- 0x00048e88 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048e8c ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00048e90 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048e94 SUB
        S.R10 = BitAnd((S.R10 - S.R20), 0xFFFFFFFF)
        -- 0x00048e98 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048e9c SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x00048ea0 JAL
        S.R1 = 0x48ea4
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x48e60] = 17

EsoDoom.AotBlocks[0x48e94] = function(S)
        -- 0x00048e94 SUB
        S.R10 = BitAnd((S.R10 - S.R20), 0xFFFFFFFF)
        -- 0x00048e98 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048e9c SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x00048ea0 JAL
        S.R1 = 0x48ea4
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x48e94] = 4

EsoDoom.AotBlocks[0x48ea4] = function(S)
        -- 0x00048ea4 BNE
        if S.R19 ~= S.R0 then S.pc = 0x48e60 else S.pc = 0x48ea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48ea4] = 1

EsoDoom.AotBlocks[0x48ea8] = function(S)
        -- 0x00048ea8 LW
        S.R15 = S.mem[(S.R2 + (40))] or 0
        -- 0x00048eac BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x48d98 else S.pc = 0x48eb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48ea8] = 2

EsoDoom.AotBlocks[0x48eb0] = function(S)
        -- 0x00048eb0 MUL
        do local a = S.R20; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R19 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00048eb4 LW
        S.R15 = S.mem[(S.R2 + (44))] or 0
        -- 0x00048eb8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048ebc SUB
        S.R10 = BitAnd((S.R15 - S.R20), 0xFFFFFFFF)
        -- 0x00048ec0 LW
        S.R12 = S.mem[(S.R3 + (644))] or 0
        -- 0x00048ec4 SUB
        S.R10 = BitAnd((S.R10 - S.R19), 0xFFFFFFFF)
        -- 0x00048ec8 ADDI
        S.R10 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x00048ecc JAL
        S.R1 = 0x48ed0
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x48eb0] = 8

EsoDoom.AotBlocks[0x48ed0] = function(S)
        -- 0x00048ed0 JAL
        S.pc = 0x48d98
        return
end
EsoDoom.AotBlockInsnCounts[0x48ed0] = 1

EsoDoom.AotBlocks[0x48ed4] = function(S)
        -- 0x00048ed4 LW
        S.R15 = S.mem[(S.R24 + (0))] or 0
        -- 0x00048ed8 LW
        S.R12 = S.mem[(S.R3 + (588))] or 0
        -- 0x00048edc LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048ee0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048ee4 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00048ee8 SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x00048eec OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00048ef0 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00048ef4 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00048ef8 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00048efc SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00048f00 JAL
        S.R1 = 0x48f04
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x48ed4] = 12

EsoDoom.AotBlocks[0x48f04] = function(S)
        -- 0x00048f04 JAL
        S.pc = 0x48a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x48f04] = 1

EsoDoom.AotBlocks[0x48f08] = function(S)
        -- 0x00048f08 LUI
        S.R11 = 0x66666000
        -- 0x00048f0c ADDI
        S.R11 = BitAnd((S.R11 + (1639)), 0xFFFFFFFF)
        -- 0x00048f10 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048f14 MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048f18 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00048f1c ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00048f20 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00048f24 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048f28 SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00048f2c BNE
        if S.R15 ~= S.R13 then S.pc = 0x48f14 else S.pc = 0x48f30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48f08] = 10

EsoDoom.AotBlocks[0x48f14] = function(S)
        -- 0x00048f14 MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048f18 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00048f1c ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00048f20 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00048f24 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048f28 SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00048f2c BNE
        if S.R15 ~= S.R13 then S.pc = 0x48f14 else S.pc = 0x48f30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48f14] = 7

EsoDoom.AotBlocks[0x48f30] = function(S)
        -- 0x00048f30 LW
        S.R15 = S.mem[(S.R2 + (40))] or 0
        -- 0x00048f34 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00048f38 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x48f40 else S.pc = 0x48f3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48f30] = 3

EsoDoom.AotBlocks[0x48f3c] = function(S)
        -- 0x00048f3c SUB
        S.R14 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00048f40 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00048f44 ADDI
        S.R27 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00048f48 BEQ
        if S.R14 == S.R15 then S.pc = 0x48d98 else S.pc = 0x48f4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48f3c] = 4

EsoDoom.AotBlocks[0x48f40] = function(S)
        -- 0x00048f40 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00048f44 ADDI
        S.R27 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00048f48 BEQ
        if S.R14 == S.R15 then S.pc = 0x48d98 else S.pc = 0x48f4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48f40] = 3

EsoDoom.AotBlocks[0x48f4c] = function(S)
        -- 0x00048f4c LUI
        S.R13 = 0xccccd000
        -- 0x00048f50 ADDI
        S.R13 = BitAnd((S.R13 + (-819)), 0xFFFFFFFF)
        -- 0x00048f54 MULHU
        S.R13 = math.floor((S.R14 * S.R13) / 0x100000000)
        -- 0x00048f58 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 3), 0xFFFFFFFF)
        -- 0x00048f5c SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00048f60 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00048f64 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00048f68 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00048f6c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048f70 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00048f74 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048f78 JAL
        S.pc = 0x48e2c
        return
end
EsoDoom.AotBlockInsnCounts[0x48f4c] = 12

EsoDoom.AotBlocks[0x48f7c] = function(S)
        -- 0x00048f7c LW
        S.R14 = S.mem[(S.R3 + (588))] or 0
        -- 0x00048f80 LW
        S.R12 = S.mem[(S.R3 + (616))] or 0
        -- 0x00048f84 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048f88 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048f8c LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048f90 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00048f94 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00048f98 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00048f9c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048fa0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00048fa4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00048fa8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00048fac SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00048fb0 SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x00048fb4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00048fb8 ADDI
        S.R15 = BitAnd((S.R15 + (288)), 0xFFFFFFFF)
        -- 0x00048fbc SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00048fc0 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00048fc4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00048fc8 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00048fcc ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x00048fd0 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00048fd4 JAL
        S.R1 = 0x48fd8
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x48f7c] = 23

EsoDoom.AotBlocks[0x48fd8] = function(S)
        -- 0x00048fd8 JAL
        S.pc = 0x48960
        return
end
EsoDoom.AotBlockInsnCounts[0x48fd8] = 1

EsoDoom.AotBlocks[0x48fdc] = function(S)
        -- 0x00048fdc LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00048fe0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00048fe4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00048fe8 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00048fec BEQ
        if S.R14 == S.R15 then S.pc = 0x49000 else S.pc = 0x48ff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48fdc] = 5

EsoDoom.AotBlocks[0x48ff0] = function(S)
        -- 0x00048ff0 LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00048ff4 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00048ff8 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x49000 else S.pc = 0x48ffc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48ff0] = 3

EsoDoom.AotBlocks[0x48ffc] = function(S)
        -- 0x00048ffc JAL
        S.R1 = 0x49000
        S.pc = 0x445a8
        return
end
EsoDoom.AotBlockInsnCounts[0x48ffc] = 1

EsoDoom.AotBlocks[0x49000] = function(S)
        -- 0x00049000 LW
        S.R11 = S.mem[(S.R3 + (704))] or 0
        -- 0x00049004 LW
        S.R15 = S.mem[(S.R3 + (556))] or 0
        -- 0x00049008 BEQ
        if S.R11 == S.R0 then S.pc = 0x490d0 else S.pc = 0x4900c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49000] = 3

EsoDoom.AotBlocks[0x4900c] = function(S)
        -- 0x0004900c ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00049010 BEQ
        if S.R15 == S.R11 then S.pc = 0x4911c else S.pc = 0x49014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4900c] = 2

EsoDoom.AotBlocks[0x49014] = function(S)
        -- 0x00049014 SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x00049018 LW
        S.R13 = S.mem[(S.R3 + (700))] or 0
        -- 0x0004901c SW
        S.mem[(S.R3 + (556))] = S.R11
        -- 0x00049020 LW
        S.R15 = S.mem[(S.R3 + (688))] or 0
        -- 0x00049024 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00049028 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0004902c SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00049030 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00049034 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x00049038 ADDI
        S.R16 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x0004903c MUL
        do local a = S.R14; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00049040 LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x00049044 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x00049048 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0004904c LW
        S.R5 = S.mem[(S.R11 + (20))] or 0
        -- 0x00049050 LW
        S.R7 = S.mem[(S.R11 + (16))] or 0
        -- 0x00049054 LW
        S.R30 = S.mem[(S.R11 + (24))] or 0
        -- 0x00049058 LW
        S.R10 = S.mem[(S.R15 + (16))] or 0
        -- 0x0004905c LW
        S.R11 = S.mem[(S.R11 + (32))] or 0
        -- 0x00049060 LUI
        S.R15 = 0xea0ea000
        -- 0x00049064 DIV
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
        -- 0x00049068 ADDI
        S.R15 = BitAnd((S.R15 + (235)), 0xFFFFFFFF)
        -- 0x0004906c LUI
        S.R29 = 0x4cc000
        -- 0x00049070 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00049074 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00049078 LUI
        S.R31 = 0x4cc000
        -- 0x0004907c MUL
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00049080 SW
        S.mem[(S.R29 + (-1568))] = S.R14
        -- 0x00049084 MUL
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00049088 LUI
        S.R16 = 0x4cc000
        -- 0x0004908c DIV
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
        -- 0x00049090 DIV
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
        -- 0x00049094 SW
        S.mem[(S.R31 + (-1552))] = S.R12
        -- 0x00049098 MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x0004909c SW
        S.mem[(S.R16 + (-1584))] = S.R13
        -- 0x000490a0 MULH
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000490a4 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000490a8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x000490ac SUB
        S.R14 = BitAnd((S.R14 - S.R28), 0xFFFFFFFF)
        -- 0x000490b0 SW
        S.mem[(S.R3 + (676))] = S.R14
        -- 0x000490b4 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000490b8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 5), 0xFFFFFFFF)
        -- 0x000490bc SUB
        S.R15 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x000490c0 SW
        S.mem[(S.R3 + (672))] = S.R15
        -- 0x000490c4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000490c8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000490cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49014] = 47

EsoDoom.AotBlocks[0x490c4] = function(S)
        -- 0x000490c4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000490c8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000490cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x490c4] = 3

EsoDoom.AotBlocks[0x490d0] = function(S)
        -- 0x000490d0 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000490d4 BLTU
        if S.R13 < S.R15 then S.pc = 0x490f0 else S.pc = 0x490d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x490d0] = 2

EsoDoom.AotBlocks[0x490d8] = function(S)
        -- 0x000490d8 LUI
        S.R12 = 0x7c000
        -- 0x000490dc ADDI
        S.R12 = BitAnd((S.R12 + (-1248)), 0xFFFFFFFF)
        -- 0x000490e0 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000490e4 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x000490e8 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x000490ec JALR
        do local t = S.R13 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x490d8] = 6

EsoDoom.AotBlocks[0x490f0] = function(S)
        -- 0x000490f0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000490f4 BEQ
        if S.R13 == S.R0 then S.pc = 0x490c4 else S.pc = 0x490f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x490f0] = 2

EsoDoom.AotBlocks[0x490f8] = function(S)
        -- 0x000490f8 LW
        S.R13 = S.mem[(S.R3 + (668))] or 0
        -- 0x000490fc ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00049100 SW
        S.mem[(S.R3 + (668))] = S.R13
        -- 0x00049104 BNE
        if S.R13 ~= S.R0 then S.pc = 0x490c4 else S.pc = 0x49108 end
        return
end
EsoDoom.AotBlockInsnCounts[0x490f8] = 4

EsoDoom.AotBlocks[0x49108] = function(S)
        -- 0x00049108 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004910c ADDI
        S.R13 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00049110 SW
        S.mem[(S.R3 + (556))] = S.R15
        -- 0x00049114 SW
        S.mem[(S.R3 + (668))] = S.R13
        -- 0x00049118 JAL
        S.pc = 0x490c4
        return
end
EsoDoom.AotBlockInsnCounts[0x49108] = 5

EsoDoom.AotBlocks[0x4911c] = function(S)
        -- 0x0004911c LW
        S.R12 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00049120 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049124 BNE
        if S.R12 ~= S.R14 then S.pc = 0x492f4 else S.pc = 0x49128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4911c] = 3

EsoDoom.AotBlocks[0x49128] = function(S)
        -- 0x00049128 SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x0004912c ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00049130 SW
        S.mem[(S.R3 + (696))] = S.R12
        -- 0x00049134 SW
        S.mem[(S.R3 + (684))] = S.R15
        -- 0x00049138 JAL
        S.pc = 0x490c4
        return
end
EsoDoom.AotBlockInsnCounts[0x49128] = 5

EsoDoom.AotBlocks[0x4913c] = function(S)
        -- 0x0004913c LW
        S.R12 = S.mem[(S.R3 + (700))] or 0
        -- 0x00049140 LW
        S.R13 = S.mem[(S.R3 + (688))] or 0
        -- 0x00049144 SLLI
        S.R15 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00049148 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004914c SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00049150 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00049154 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00049158 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x0004915c MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00049160 LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x00049164 LUI
        S.R12 = 0x4cc000
        -- 0x00049168 LW
        S.R13 = S.mem[(S.R12 + (-1552))] or 0
        -- 0x0004916c LW
        S.R11 = S.mem[(S.R11 + (16))] or 0
        -- 0x00049170 ADDI
        S.R13 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x00049174 SW
        S.mem[(S.R12 + (-1552))] = S.R13
        -- 0x00049178 DIV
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
        -- 0x0004917c BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x490c4 else S.pc = 0x49180 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4913c] = 17

EsoDoom.AotBlocks[0x49180] = function(S)
        -- 0x00049180 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00049184 SW
        S.mem[(S.R12 + (-1552))] = S.R15
        -- 0x00049188 SW
        S.mem[(S.R3 + (556))] = S.R13
        -- 0x0004918c JAL
        S.pc = 0x490c4
        return
end
EsoDoom.AotBlockInsnCounts[0x49180] = 4

EsoDoom.AotBlocks[0x49190] = function(S)
        -- 0x00049190 LW
        S.R12 = S.mem[(S.R3 + (700))] or 0
        -- 0x00049194 LW
        S.R13 = S.mem[(S.R3 + (688))] or 0
        -- 0x00049198 SLLI
        S.R15 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0004919c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000491a0 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x000491a4 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000491a8 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x000491ac LUI
        S.R15 = 0xea0ea000
        -- 0x000491b0 ADDI
        S.R15 = BitAnd((S.R15 + (235)), 0xFFFFFFFF)
        -- 0x000491b4 MULH
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R13 = math.floor(p / 0x100000000) end
        -- 0x000491b8 LW
        S.R12 = S.mem[(S.R3 + (676))] or 0
        -- 0x000491bc SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x000491c0 ADDI
        S.R12 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x000491c4 SW
        S.mem[(S.R3 + (676))] = S.R12
        -- 0x000491c8 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x000491cc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 5), 0xFFFFFFFF)
        -- 0x000491d0 SUB
        S.R13 = BitAnd((S.R13 - S.R16), 0xFFFFFFFF)
        -- 0x000491d4 BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x492c0 else S.pc = 0x491d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49190] = 18

EsoDoom.AotBlocks[0x491a4] = function(S)
        -- 0x000491a4 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000491a8 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x000491ac LUI
        S.R15 = 0xea0ea000
        -- 0x000491b0 ADDI
        S.R15 = BitAnd((S.R15 + (235)), 0xFFFFFFFF)
        -- 0x000491b4 MULH
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R13 = math.floor(p / 0x100000000) end
        -- 0x000491b8 LW
        S.R12 = S.mem[(S.R3 + (676))] or 0
        -- 0x000491bc SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x000491c0 ADDI
        S.R12 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x000491c4 SW
        S.mem[(S.R3 + (676))] = S.R12
        -- 0x000491c8 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x000491cc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 5), 0xFFFFFFFF)
        -- 0x000491d0 SUB
        S.R13 = BitAnd((S.R13 - S.R16), 0xFFFFFFFF)
        -- 0x000491d4 BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x492c0 else S.pc = 0x491d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x491a4] = 13

EsoDoom.AotBlocks[0x491d8] = function(S)
        -- 0x000491d8 LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x000491dc LW
        S.R12 = S.mem[(S.R3 + (672))] or 0
        -- 0x000491e0 LW
        S.R11 = S.mem[(S.R11 + (32))] or 0
        -- 0x000491e4 SW
        S.mem[(S.R3 + (676))] = S.R13
        -- 0x000491e8 ADDI
        S.R13 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x000491ec MULH
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000491f0 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x000491f4 SW
        S.mem[(S.R3 + (672))] = S.R13
        -- 0x000491f8 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000491fc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 5), 0xFFFFFFFF)
        -- 0x00049200 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00049204 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x490c4 else S.pc = 0x49208 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x491d8] = 12

EsoDoom.AotBlocks[0x49208] = function(S)
        -- 0x00049208 ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004920c SW
        S.mem[(S.R3 + (672))] = S.R15
        -- 0x00049210 SW
        S.mem[(S.R3 + (556))] = S.R13
        -- 0x00049214 JAL
        S.pc = 0x490c4
        return
end
EsoDoom.AotBlockInsnCounts[0x49208] = 4

EsoDoom.AotBlocks[0x49218] = function(S)
        -- 0x00049218 LW
        S.R12 = S.mem[(S.R3 + (700))] or 0
        -- 0x0004921c LW
        S.R13 = S.mem[(S.R3 + (688))] or 0
        -- 0x00049220 SLLI
        S.R15 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00049224 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00049228 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0004922c ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00049230 LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x00049234 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00049238 MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004923c LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x00049240 LUI
        S.R12 = 0x4cc000
        -- 0x00049244 LW
        S.R13 = S.mem[(S.R12 + (-1568))] or 0
        -- 0x00049248 LW
        S.R11 = S.mem[(S.R11 + (20))] or 0
        -- 0x0004924c ADDI
        S.R13 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x00049250 SW
        S.mem[(S.R12 + (-1568))] = S.R13
        -- 0x00049254 DIV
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
        -- 0x00049258 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x490c4 else S.pc = 0x4925c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49218] = 17

EsoDoom.AotBlocks[0x4925c] = function(S)
        -- 0x0004925c ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00049260 SW
        S.mem[(S.R12 + (-1568))] = S.R15
        -- 0x00049264 SW
        S.mem[(S.R3 + (556))] = S.R13
        -- 0x00049268 JAL
        S.pc = 0x490c4
        return
end
EsoDoom.AotBlockInsnCounts[0x4925c] = 4

EsoDoom.AotBlocks[0x4926c] = function(S)
        -- 0x0004926c LW
        S.R12 = S.mem[(S.R3 + (700))] or 0
        -- 0x00049270 LW
        S.R13 = S.mem[(S.R3 + (688))] or 0
        -- 0x00049274 SLLI
        S.R15 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00049278 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004927c SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00049280 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00049284 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x00049288 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x0004928c MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00049290 LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x00049294 LUI
        S.R12 = 0x4cc000
        -- 0x00049298 LW
        S.R13 = S.mem[(S.R12 + (-1584))] or 0
        -- 0x0004929c LW
        S.R11 = S.mem[(S.R11 + (24))] or 0
        -- 0x000492a0 ADDI
        S.R13 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x000492a4 SW
        S.mem[(S.R12 + (-1584))] = S.R13
        -- 0x000492a8 DIV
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
        -- 0x000492ac BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x490c4 else S.pc = 0x492b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4926c] = 17

EsoDoom.AotBlocks[0x492b0] = function(S)
        -- 0x000492b0 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000492b4 SW
        S.mem[(S.R12 + (-1584))] = S.R15
        -- 0x000492b8 SW
        S.mem[(S.R3 + (556))] = S.R13
        -- 0x000492bc JAL
        S.pc = 0x490c4
        return
end
EsoDoom.AotBlockInsnCounts[0x492b0] = 4

EsoDoom.AotBlocks[0x492c0] = function(S)
        -- 0x000492c0 LW
        S.R13 = S.mem[(S.R3 + (692))] or 0
        -- 0x000492c4 LW
        S.R14 = S.mem[(S.R3 + (672))] or 0
        -- 0x000492c8 LW
        S.R13 = S.mem[(S.R13 + (32))] or 0
        -- 0x000492cc ADDI
        S.R14 = BitAnd((S.R14 + (3)), 0xFFFFFFFF)
        -- 0x000492d0 MULH
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000492d4 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x000492d8 SW
        S.mem[(S.R3 + (672))] = S.R14
        -- 0x000492dc ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000492e0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 5), 0xFFFFFFFF)
        -- 0x000492e4 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x000492e8 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x490c4 else S.pc = 0x492ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x492c0] = 11

EsoDoom.AotBlocks[0x492ec] = function(S)
        -- 0x000492ec SW
        S.mem[(S.R3 + (672))] = S.R15
        -- 0x000492f0 JAL
        S.pc = 0x490c4
        return
end
EsoDoom.AotBlockInsnCounts[0x492ec] = 2

EsoDoom.AotBlocks[0x492f4] = function(S)
        -- 0x000492f4 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x000492f8 SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x000492fc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00049300 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049304 ADDI
        S.R12 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x00049308 SW
        S.mem[(S.R3 + (696))] = S.R10
        -- 0x0004930c SW
        S.mem[(S.R3 + (684))] = S.R12
        -- 0x00049310 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x490c4 else S.pc = 0x49314 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x492f4] = 8

EsoDoom.AotBlocks[0x49314] = function(S)
        -- 0x00049314 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00049318 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004931c JAL
        S.pc = 0x44474
        return
end
EsoDoom.AotBlockInsnCounts[0x49314] = 3

EsoDoom.AotBlocks[0x49320] = function(S)
        -- 0x00049320 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00049324 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00049328 LUI
        S.R8 = 0x4cc000
        -- 0x0004932c ADDI
        S.R8 = BitAnd((S.R8 + (-1636)), 0xFFFFFFFF)
        -- 0x00049330 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x00049334 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00049338 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0004933c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00049340 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00049344 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00049348 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0004934c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00049350 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00049354 LW
        S.R12 = S.mem[(S.R3 + (576))] or 0
        -- 0x00049358 LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004935c LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049360 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049364 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00049368 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0004936c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00049370 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00049374 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00049378 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004937c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00049380 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049384 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00049388 JAL
        S.R1 = 0x4938c
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x49320] = 27

EsoDoom.AotBlocks[0x49380] = function(S)
        -- 0x00049380 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049384 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00049388 JAL
        S.R1 = 0x4938c
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x49380] = 3

EsoDoom.AotBlocks[0x4938c] = function(S)
        -- 0x0004938c LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00049390 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049394 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 1), 0xFFFFFFFF)
        -- 0x00049398 BEQ
        if S.R14 == S.R15 then S.pc = 0x4944c else S.pc = 0x4939c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4938c] = 4

EsoDoom.AotBlocks[0x4939c] = function(S)
        -- 0x0004939c LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x000493a0 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x000493a4 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4944c else S.pc = 0x493a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4939c] = 3

EsoDoom.AotBlocks[0x493a8] = function(S)
        -- 0x000493a8 LUI
        S.R20 = 0x7c000
        -- 0x000493ac SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000493b0 ADDI
        S.R20 = BitAnd((S.R20 + (-1188)), 0xFFFFFFFF)
        -- 0x000493b4 ADD
        S.R15 = BitAnd((S.R20 + S.R13), 0xFFFFFFFF)
        -- 0x000493b8 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000493bc BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4944c else S.pc = 0x493c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x493a8] = 6

EsoDoom.AotBlocks[0x493c0] = function(S)
        -- 0x000493c0 LUI
        S.R22 = 0x7c000
        -- 0x000493c4 ADDI
        S.R22 = BitAnd((S.R22 + (-1204)), 0xFFFFFFFF)
        -- 0x000493c8 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000493cc ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000493d0 ADD
        S.R15 = BitAnd((S.R22 + S.R13), 0xFFFFFFFF)
        -- 0x000493d4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000493d8 ADD
        S.R15 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x000493dc LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x000493e0 ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000493e4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000493e8 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000493ec BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4941c else S.pc = 0x493f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x493c0] = 12

EsoDoom.AotBlocks[0x493d0] = function(S)
        -- 0x000493d0 ADD
        S.R15 = BitAnd((S.R22 + S.R13), 0xFFFFFFFF)
        -- 0x000493d4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000493d8 ADD
        S.R15 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x000493dc LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x000493e0 ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000493e4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000493e8 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000493ec BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4941c else S.pc = 0x493f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x493d0] = 8

EsoDoom.AotBlocks[0x493f0] = function(S)
        -- 0x000493f0 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x000493f4 BGE
        do local a = S.R19; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4944c else S.pc = 0x493f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x493f0] = 2

EsoDoom.AotBlocks[0x493f8] = function(S)
        -- 0x000493f8 ADD
        S.R15 = BitAnd((S.R22 + S.R13), 0xFFFFFFFF)
        -- 0x000493fc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00049400 ADDI
        S.R21 = BitAnd((S.R21 + (56)), 0xFFFFFFFF)
        -- 0x00049404 ADD
        S.R15 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x00049408 LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x0004940c ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00049410 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00049414 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00049418 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x493f0 else S.pc = 0x4941c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x493f8] = 9

EsoDoom.AotBlocks[0x4941c] = function(S)
        -- 0x0004941c LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00049420 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00049424 LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x00049428 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x0004942c ADDI
        S.R21 = BitAnd((S.R21 + (56)), 0xFFFFFFFF)
        -- 0x00049430 JAL
        S.R1 = 0x49434
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x4941c] = 6

EsoDoom.AotBlocks[0x49434] = function(S)
        -- 0x00049434 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00049438 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004943c SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00049440 ADD
        S.R15 = BitAnd((S.R20 + S.R13), 0xFFFFFFFF)
        -- 0x00049444 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00049448 BLT
        do local a = S.R19; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x493d0 else S.pc = 0x4944c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49434] = 6

EsoDoom.AotBlocks[0x4944c] = function(S)
        -- 0x0004944c JAL
        S.R1 = 0x49450
        S.pc = 0x45448
        return
end
EsoDoom.AotBlockInsnCounts[0x4944c] = 1

EsoDoom.AotBlocks[0x49450] = function(S)
        -- 0x00049450 LW
        S.R12 = S.mem[(S.R3 + (628))] or 0
        -- 0x00049454 ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x00049458 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004945c JAL
        S.R1 = 0x49460
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x49450] = 4

EsoDoom.AotBlocks[0x49460] = function(S)
        -- 0x00049460 LUI
        S.R15 = 0x4cc000
        -- 0x00049464 LW
        S.R19 = S.mem[(S.R15 + (-1552))] or 0
        -- 0x00049468 BLT
        do local a = S.R19; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x494f8 else S.pc = 0x4946c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49460] = 3

EsoDoom.AotBlocks[0x4946c] = function(S)
        -- 0x0004946c LW
        S.R12 = S.mem[(S.R3 + (652))] or 0
        -- 0x00049470 ADDI
        S.R10 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x00049474 ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x00049478 JAL
        S.R1 = 0x4947c
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x4946c] = 4

EsoDoom.AotBlocks[0x4947c] = function(S)
        -- 0x0004947c LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00049480 BNE
        if S.R19 ~= S.R0 then S.pc = 0x49780 else S.pc = 0x49484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4947c] = 2

EsoDoom.AotBlocks[0x49484] = function(S)
        -- 0x00049484 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00049488 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004948c LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R21 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049490 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049494 LUI
        S.R20 = 0xccccd000
        -- 0x00049498 SLLI
        S.R21 = BitAnd((S.R21 * 256), 0xFFFFFFFF)
        -- 0x0004949c OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R15), 0xFFFFFFFF)
        -- 0x000494a0 SLLI
        S.R21 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x000494a4 SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x000494a8 ADDI
        S.R20 = BitAnd((S.R20 + (-819)), 0xFFFFFFFF)
        -- 0x000494ac ADDI
        S.R23 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x000494b0 JAL
        S.pc = 0x494e4
        return
end
EsoDoom.AotBlockInsnCounts[0x49484] = 12

EsoDoom.AotBlocks[0x4948c] = function(S)
        -- 0x0004948c LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R21 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049490 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049494 LUI
        S.R20 = 0xccccd000
        -- 0x00049498 SLLI
        S.R21 = BitAnd((S.R21 * 256), 0xFFFFFFFF)
        -- 0x0004949c OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R15), 0xFFFFFFFF)
        -- 0x000494a0 SLLI
        S.R21 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x000494a4 SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x000494a8 ADDI
        S.R20 = BitAnd((S.R20 + (-819)), 0xFFFFFFFF)
        -- 0x000494ac ADDI
        S.R23 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x000494b0 JAL
        S.pc = 0x494e4
        return
end
EsoDoom.AotBlockInsnCounts[0x4948c] = 10

EsoDoom.AotBlocks[0x494b4] = function(S)
        -- 0x000494b4 MULHU
        S.R19 = math.floor((S.R19 * S.R20) / 0x100000000)
        -- 0x000494b8 ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x000494bc SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 3), 0xFFFFFFFF)
        -- 0x000494c0 MULHU
        S.R14 = math.floor((S.R19 * S.R20) / 0x100000000)
        -- 0x000494c4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x000494c8 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000494cc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000494d0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000494d4 SUB
        S.R15 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x000494d8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000494dc ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000494e0 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x000494e4 SUB
        S.R23 = BitAnd((S.R23 - S.R21), 0xFFFFFFFF)
        -- 0x000494e8 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000494ec ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x000494f0 JAL
        S.R1 = 0x494f4
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x494b4] = 16

EsoDoom.AotBlocks[0x494e4] = function(S)
        -- 0x000494e4 SUB
        S.R23 = BitAnd((S.R23 - S.R21), 0xFFFFFFFF)
        -- 0x000494e8 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000494ec ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x000494f0 JAL
        S.R1 = 0x494f4
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x494e4] = 4

EsoDoom.AotBlocks[0x494f4] = function(S)
        -- 0x000494f4 BNE
        if S.R22 ~= S.R0 then S.pc = 0x494b4 else S.pc = 0x494f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x494f4] = 1

EsoDoom.AotBlocks[0x494f8] = function(S)
        -- 0x000494f8 LW
        S.R12 = S.mem[(S.R3 + (620))] or 0
        -- 0x000494fc ADDI
        S.R21 = BitAnd((S.R18 + (50)), 0xFFFFFFFF)
        -- 0x00049500 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00049504 ADDI
        S.R10 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x00049508 JAL
        S.R1 = 0x4950c
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x494f8] = 5

EsoDoom.AotBlocks[0x4950c] = function(S)
        -- 0x0004950c LUI
        S.R15 = 0x4cc000
        -- 0x00049510 LW
        S.R22 = S.mem[(S.R15 + (-1568))] or 0
        -- 0x00049514 BLT
        do local a = S.R22; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x495ac else S.pc = 0x49518 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4950c] = 3

EsoDoom.AotBlocks[0x49518] = function(S)
        -- 0x00049518 LW
        S.R12 = S.mem[(S.R3 + (652))] or 0
        -- 0x0004951c ADDI
        S.R10 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x00049520 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00049524 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00049528 JAL
        S.R1 = 0x4952c
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x49518] = 5

EsoDoom.AotBlocks[0x4952c] = function(S)
        -- 0x0004952c LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00049530 BNE
        if S.R22 ~= S.R0 then S.pc = 0x4971c else S.pc = 0x49534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4952c] = 2

EsoDoom.AotBlocks[0x49534] = function(S)
        -- 0x00049534 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00049538 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004953c LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049540 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049544 LUI
        S.R19 = 0xccccd000
        -- 0x00049548 SLLI
        S.R20 = BitAnd((S.R20 * 256), 0xFFFFFFFF)
        -- 0x0004954c OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x00049550 SLLI
        S.R20 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00049554 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00049558 ADDI
        S.R19 = BitAnd((S.R19 + (-819)), 0xFFFFFFFF)
        -- 0x0004955c ADDI
        S.R23 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x00049560 JAL
        S.pc = 0x49594
        return
end
EsoDoom.AotBlockInsnCounts[0x49534] = 12

EsoDoom.AotBlocks[0x4953c] = function(S)
        -- 0x0004953c LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049540 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049544 LUI
        S.R19 = 0xccccd000
        -- 0x00049548 SLLI
        S.R20 = BitAnd((S.R20 * 256), 0xFFFFFFFF)
        -- 0x0004954c OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x00049550 SLLI
        S.R20 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00049554 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00049558 ADDI
        S.R19 = BitAnd((S.R19 + (-819)), 0xFFFFFFFF)
        -- 0x0004955c ADDI
        S.R23 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x00049560 JAL
        S.pc = 0x49594
        return
end
EsoDoom.AotBlockInsnCounts[0x4953c] = 10

EsoDoom.AotBlocks[0x49564] = function(S)
        -- 0x00049564 MULHU
        S.R22 = math.floor((S.R22 * S.R19) / 0x100000000)
        -- 0x00049568 ADDI
        S.R24 = BitAnd((S.R24 + (-1)), 0xFFFFFFFF)
        -- 0x0004956c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R22, 3), 0xFFFFFFFF)
        -- 0x00049570 MULHU
        S.R14 = math.floor((S.R22 * S.R19) / 0x100000000)
        -- 0x00049574 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x00049578 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0004957c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00049580 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00049584 SUB
        S.R15 = BitAnd((S.R22 - S.R15), 0xFFFFFFFF)
        -- 0x00049588 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004958c ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00049590 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00049594 SUB
        S.R23 = BitAnd((S.R23 - S.R20), 0xFFFFFFFF)
        -- 0x00049598 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004959c ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000495a0 JAL
        S.R1 = 0x495a4
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x49564] = 16

EsoDoom.AotBlocks[0x49594] = function(S)
        -- 0x00049594 SUB
        S.R23 = BitAnd((S.R23 - S.R20), 0xFFFFFFFF)
        -- 0x00049598 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004959c ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000495a0 JAL
        S.R1 = 0x495a4
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x49594] = 4

EsoDoom.AotBlocks[0x495a4] = function(S)
        -- 0x000495a4 BNE
        if S.R24 ~= S.R0 then S.pc = 0x49564 else S.pc = 0x495a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x495a4] = 1

EsoDoom.AotBlocks[0x495a8] = function(S)
        -- 0x000495a8 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x000495ac LW
        S.R12 = S.mem[(S.R3 + (632))] or 0
        -- 0x000495b0 ADDI
        S.R18 = BitAnd((S.R18 + (25)), 0xFFFFFFFF)
        -- 0x000495b4 SLLI
        S.R19 = BitAnd((S.R18 * 2), 0xFFFFFFFF)
        -- 0x000495b8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000495bc ADDI
        S.R10 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x000495c0 JAL
        S.R1 = 0x495c4
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x495a8] = 7

EsoDoom.AotBlocks[0x495ac] = function(S)
        -- 0x000495ac LW
        S.R12 = S.mem[(S.R3 + (632))] or 0
        -- 0x000495b0 ADDI
        S.R18 = BitAnd((S.R18 + (25)), 0xFFFFFFFF)
        -- 0x000495b4 SLLI
        S.R19 = BitAnd((S.R18 * 2), 0xFFFFFFFF)
        -- 0x000495b8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000495bc ADDI
        S.R10 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x000495c0 JAL
        S.R1 = 0x495c4
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x495ac] = 6

EsoDoom.AotBlocks[0x495c4] = function(S)
        -- 0x000495c4 LUI
        S.R15 = 0x4cc000
        -- 0x000495c8 LW
        S.R18 = S.mem[(S.R15 + (-1584))] or 0
        -- 0x000495cc BLT
        do local a = S.R18; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4965c else S.pc = 0x495d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x495c4] = 3

EsoDoom.AotBlocks[0x495d0] = function(S)
        -- 0x000495d0 LW
        S.R12 = S.mem[(S.R3 + (652))] or 0
        -- 0x000495d4 ADDI
        S.R10 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x000495d8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000495dc JAL
        S.R1 = 0x495e0
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x495d0] = 4

EsoDoom.AotBlocks[0x495e0] = function(S)
        -- 0x000495e0 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x000495e4 BNE
        if S.R18 ~= S.R0 then S.pc = 0x496b8 else S.pc = 0x495e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x495e0] = 2

EsoDoom.AotBlocks[0x495e8] = function(S)
        -- 0x000495e8 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000495ec ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000495f0 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R21 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000495f4 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000495f8 LUI
        S.R20 = 0xccccd000
        -- 0x000495fc SLLI
        S.R21 = BitAnd((S.R21 * 256), 0xFFFFFFFF)
        -- 0x00049600 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R15), 0xFFFFFFFF)
        -- 0x00049604 SLLI
        S.R21 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00049608 SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x0004960c ADDI
        S.R20 = BitAnd((S.R20 + (-819)), 0xFFFFFFFF)
        -- 0x00049610 ADDI
        S.R22 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x00049614 JAL
        S.pc = 0x49648
        return
end
EsoDoom.AotBlockInsnCounts[0x495e8] = 12

EsoDoom.AotBlocks[0x495f0] = function(S)
        -- 0x000495f0 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R21 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000495f4 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000495f8 LUI
        S.R20 = 0xccccd000
        -- 0x000495fc SLLI
        S.R21 = BitAnd((S.R21 * 256), 0xFFFFFFFF)
        -- 0x00049600 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R15), 0xFFFFFFFF)
        -- 0x00049604 SLLI
        S.R21 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00049608 SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x0004960c ADDI
        S.R20 = BitAnd((S.R20 + (-819)), 0xFFFFFFFF)
        -- 0x00049610 ADDI
        S.R22 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x00049614 JAL
        S.pc = 0x49648
        return
end
EsoDoom.AotBlockInsnCounts[0x495f0] = 10

EsoDoom.AotBlocks[0x49618] = function(S)
        -- 0x00049618 MULHU
        S.R18 = math.floor((S.R18 * S.R20) / 0x100000000)
        -- 0x0004961c ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x00049620 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R18, 3), 0xFFFFFFFF)
        -- 0x00049624 MULHU
        S.R14 = math.floor((S.R18 * S.R20) / 0x100000000)
        -- 0x00049628 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x0004962c SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00049630 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00049634 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00049638 SUB
        S.R15 = BitAnd((S.R18 - S.R15), 0xFFFFFFFF)
        -- 0x0004963c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00049640 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00049644 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00049648 SUB
        S.R22 = BitAnd((S.R22 - S.R21), 0xFFFFFFFF)
        -- 0x0004964c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00049650 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00049654 JAL
        S.R1 = 0x49658
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x49618] = 16

EsoDoom.AotBlocks[0x49648] = function(S)
        -- 0x00049648 SUB
        S.R22 = BitAnd((S.R22 - S.R21), 0xFFFFFFFF)
        -- 0x0004964c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00049650 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00049654 JAL
        S.R1 = 0x49658
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x49648] = 4

EsoDoom.AotBlocks[0x49658] = function(S)
        -- 0x00049658 BNE
        if S.R23 ~= S.R0 then S.pc = 0x49618 else S.pc = 0x4965c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49658] = 1

EsoDoom.AotBlocks[0x4965c] = function(S)
        -- 0x0004965c LW
        S.R12 = S.mem[(S.R3 + (612))] or 0
        -- 0x00049660 ADDI
        S.R11 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x00049664 ADDI
        S.R10 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00049668 JAL
        S.R1 = 0x4966c
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x4965c] = 4

EsoDoom.AotBlocks[0x4966c] = function(S)
        -- 0x0004966c LW
        S.R12 = S.mem[(S.R3 + (676))] or 0
        -- 0x00049670 ADDI
        S.R11 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x00049674 ADDI
        S.R10 = BitAnd((S.R0 + (144)), 0xFFFFFFFF)
        -- 0x00049678 JAL
        S.R1 = 0x4967c
        S.pc = 0x45730
        return
end
EsoDoom.AotBlockInsnCounts[0x4966c] = 4

EsoDoom.AotBlocks[0x4967c] = function(S)
        -- 0x0004967c LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00049680 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049684 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00049688 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x497e4 else S.pc = 0x4968c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4967c] = 4

EsoDoom.AotBlocks[0x4968c] = function(S)
        -- 0x0004968c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00049690 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00049694 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00049698 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004969c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000496a0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000496a4 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000496a8 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000496ac LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x000496b0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000496b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4968c] = 11

EsoDoom.AotBlocks[0x496b8] = function(S)
        -- 0x000496b8 LUI
        S.R11 = 0x66666000
        -- 0x000496bc ADDI
        S.R11 = BitAnd((S.R11 + (1639)), 0xFFFFFFFF)
        -- 0x000496c0 ADDI
        S.R14 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000496c4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000496c8 MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000496cc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000496d0 ADDI
        S.R23 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000496d4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000496d8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000496dc SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000496e0 BNE
        if S.R15 ~= S.R13 then S.pc = 0x496c8 else S.pc = 0x496e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x496b8] = 11

EsoDoom.AotBlocks[0x496c8] = function(S)
        -- 0x000496c8 MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000496cc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000496d0 ADDI
        S.R23 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000496d4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000496d8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000496dc SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000496e0 BNE
        if S.R15 ~= S.R13 then S.pc = 0x496c8 else S.pc = 0x496e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x496c8] = 7

EsoDoom.AotBlocks[0x496e4] = function(S)
        -- 0x000496e4 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x000496e8 BEQ
        if S.R18 == S.R15 then S.pc = 0x4965c else S.pc = 0x496ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x496e4] = 2

EsoDoom.AotBlocks[0x496ec] = function(S)
        -- 0x000496ec MULH
        do local a = S.R18; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000496f0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 31), 0xFFFFFFFF)
        -- 0x000496f4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000496f8 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000496fc SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00049700 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00049704 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00049708 SUB
        S.R15 = BitAnd((S.R18 - S.R15), 0xFFFFFFFF)
        -- 0x0004970c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00049710 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00049714 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00049718 JAL
        S.pc = 0x495f0
        return
end
EsoDoom.AotBlockInsnCounts[0x496ec] = 12

EsoDoom.AotBlocks[0x4971c] = function(S)
        -- 0x0004971c LUI
        S.R11 = 0x66666000
        -- 0x00049720 ADDI
        S.R11 = BitAnd((S.R11 + (1639)), 0xFFFFFFFF)
        -- 0x00049724 ADDI
        S.R14 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00049728 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004972c MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00049730 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00049734 ADDI
        S.R24 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00049738 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004973c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00049740 SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00049744 BNE
        if S.R15 ~= S.R13 then S.pc = 0x4972c else S.pc = 0x49748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4971c] = 11

EsoDoom.AotBlocks[0x4972c] = function(S)
        -- 0x0004972c MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00049730 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00049734 ADDI
        S.R24 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00049738 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004973c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00049740 SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00049744 BNE
        if S.R15 ~= S.R13 then S.pc = 0x4972c else S.pc = 0x49748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4972c] = 7

EsoDoom.AotBlocks[0x49748] = function(S)
        -- 0x00049748 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x0004974c BEQ
        if S.R22 == S.R15 then S.pc = 0x495a8 else S.pc = 0x49750 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49748] = 2

EsoDoom.AotBlocks[0x49750] = function(S)
        -- 0x00049750 MULH
        do local a = S.R22; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00049754 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 31), 0xFFFFFFFF)
        -- 0x00049758 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x0004975c SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00049760 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00049764 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00049768 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004976c SUB
        S.R15 = BitAnd((S.R22 - S.R15), 0xFFFFFFFF)
        -- 0x00049770 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00049774 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00049778 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004977c JAL
        S.pc = 0x4953c
        return
end
EsoDoom.AotBlockInsnCounts[0x49750] = 12

EsoDoom.AotBlocks[0x49780] = function(S)
        -- 0x00049780 LUI
        S.R11 = 0x66666000
        -- 0x00049784 ADDI
        S.R11 = BitAnd((S.R11 + (1639)), 0xFFFFFFFF)
        -- 0x00049788 ADDI
        S.R14 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004978c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049790 MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00049794 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00049798 ADDI
        S.R22 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004979c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000497a0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000497a4 SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000497a8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x49790 else S.pc = 0x497ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x49780] = 11

EsoDoom.AotBlocks[0x49790] = function(S)
        -- 0x00049790 MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00049794 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00049798 ADDI
        S.R22 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004979c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000497a0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000497a4 SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000497a8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x49790 else S.pc = 0x497ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x49790] = 7

EsoDoom.AotBlocks[0x497ac] = function(S)
        -- 0x000497ac ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x000497b0 BEQ
        if S.R19 == S.R15 then S.pc = 0x494f8 else S.pc = 0x497b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x497ac] = 2

EsoDoom.AotBlocks[0x497b4] = function(S)
        -- 0x000497b4 MULH
        do local a = S.R19; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000497b8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 31), 0xFFFFFFFF)
        -- 0x000497bc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000497c0 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000497c4 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000497c8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000497cc SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000497d0 SUB
        S.R15 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x000497d4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000497d8 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000497dc LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x000497e0 JAL
        S.pc = 0x4948c
        return
end
EsoDoom.AotBlockInsnCounts[0x497b4] = 12

EsoDoom.AotBlocks[0x497e4] = function(S)
        -- 0x000497e4 LW
        S.R12 = S.mem[(S.R3 + (608))] or 0
        -- 0x000497e8 ADDI
        S.R11 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x000497ec ADDI
        S.R10 = BitAnd((S.R0 + (176)), 0xFFFFFFFF)
        -- 0x000497f0 JAL
        S.R1 = 0x497f4
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x497e4] = 4

EsoDoom.AotBlocks[0x497f4] = function(S)
        -- 0x000497f4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000497f8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000497fc LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00049800 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00049804 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00049808 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004980c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00049810 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00049814 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00049818 LW
        S.R12 = S.mem[(S.R3 + (672))] or 0
        -- 0x0004981c ADDI
        S.R11 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x00049820 ADDI
        S.R10 = BitAnd((S.R0 + (304)), 0xFFFFFFFF)
        -- 0x00049824 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00049828 JAL
        S.pc = 0x45730
        return
end
EsoDoom.AotBlockInsnCounts[0x497f4] = 14

EsoDoom.AotBlocks[0x4982c] = function(S)
        -- 0x0004982c LW
        S.R15 = S.mem[(S.R3 + (680))] or 0
        -- 0x00049830 LUI
        S.R14 = 0x498000
        -- 0x00049834 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x00049838 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x0004983c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00049840 SW
        S.mem[(S.R3 + (680))] = S.R15
        -- 0x00049844 BEQ
        if S.R12 == S.R0 then S.pc = 0x49894 else S.pc = 0x49848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4982c] = 7

EsoDoom.AotBlocks[0x49848] = function(S)
        -- 0x00049848 LUI
        S.R15 = 0x498000
        -- 0x0004984c ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00049850 LBU
        do local a = S.R15 + (13); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049854 ANDI
        S.R13 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00049858 BEQ
        if S.R13 == S.R0 then S.pc = 0x49870 else S.pc = 0x4985c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49848] = 5

EsoDoom.AotBlocks[0x4985c] = function(S)
        -- 0x0004985c LW
        S.R13 = S.mem[(S.R15 + (196))] or 0
        -- 0x00049860 BNE
        if S.R13 ~= S.R0 then S.pc = 0x4986c else S.pc = 0x49864 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4985c] = 2

EsoDoom.AotBlocks[0x49864] = function(S)
        -- 0x00049864 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049868 SW
        S.mem[(S.R3 + (704))] = S.R11
        -- 0x0004986c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049870 SW
        S.mem[(S.R15 + (196))] = S.R13
        -- 0x00049874 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x00049878 BEQ
        if S.R12 == S.R0 then S.pc = 0x49a24 else S.pc = 0x4987c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49864] = 6

EsoDoom.AotBlocks[0x4986c] = function(S)
        -- 0x0004986c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049870 SW
        S.mem[(S.R15 + (196))] = S.R13
        -- 0x00049874 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x00049878 BEQ
        if S.R12 == S.R0 then S.pc = 0x49a24 else S.pc = 0x4987c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4986c] = 4

EsoDoom.AotBlocks[0x49870] = function(S)
        -- 0x00049870 SW
        S.mem[(S.R15 + (196))] = S.R13
        -- 0x00049874 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x00049878 BEQ
        if S.R12 == S.R0 then S.pc = 0x49a24 else S.pc = 0x4987c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49870] = 3

EsoDoom.AotBlocks[0x4987c] = function(S)
        -- 0x0004987c LW
        S.R13 = S.mem[(S.R15 + (200))] or 0
        -- 0x00049880 BNE
        if S.R13 ~= S.R0 then S.pc = 0x4988c else S.pc = 0x49884 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4987c] = 2

EsoDoom.AotBlocks[0x49884] = function(S)
        -- 0x00049884 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049888 SW
        S.mem[(S.R3 + (704))] = S.R12
        -- 0x0004988c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049890 SW
        S.mem[(S.R15 + (200))] = S.R13
        -- 0x00049894 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x00049898 BEQ
        if S.R15 == S.R0 then S.pc = 0x498e8 else S.pc = 0x4989c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49884] = 6

EsoDoom.AotBlocks[0x4988c] = function(S)
        -- 0x0004988c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049890 SW
        S.mem[(S.R15 + (200))] = S.R13
        -- 0x00049894 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x00049898 BEQ
        if S.R15 == S.R0 then S.pc = 0x498e8 else S.pc = 0x4989c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4988c] = 4

EsoDoom.AotBlocks[0x49894] = function(S)
        -- 0x00049894 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x00049898 BEQ
        if S.R15 == S.R0 then S.pc = 0x498e8 else S.pc = 0x4989c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49894] = 2

EsoDoom.AotBlocks[0x4989c] = function(S)
        -- 0x0004989c LUI
        S.R15 = 0x498000
        -- 0x000498a0 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x000498a4 LBU
        do local a = S.R15 + (301); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000498a8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x000498ac BEQ
        if S.R13 == S.R0 then S.pc = 0x498c4 else S.pc = 0x498b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4989c] = 5

EsoDoom.AotBlocks[0x498b0] = function(S)
        -- 0x000498b0 LW
        S.R13 = S.mem[(S.R15 + (484))] or 0
        -- 0x000498b4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x498c0 else S.pc = 0x498b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x498b0] = 2

EsoDoom.AotBlocks[0x498b8] = function(S)
        -- 0x000498b8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000498bc SW
        S.mem[(S.R3 + (704))] = S.R11
        -- 0x000498c0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000498c4 SW
        S.mem[(S.R15 + (484))] = S.R13
        -- 0x000498c8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x000498cc BEQ
        if S.R12 == S.R0 then S.pc = 0x49a1c else S.pc = 0x498d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x498b8] = 6

EsoDoom.AotBlocks[0x498c0] = function(S)
        -- 0x000498c0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000498c4 SW
        S.mem[(S.R15 + (484))] = S.R13
        -- 0x000498c8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x000498cc BEQ
        if S.R12 == S.R0 then S.pc = 0x49a1c else S.pc = 0x498d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x498c0] = 4

EsoDoom.AotBlocks[0x498c4] = function(S)
        -- 0x000498c4 SW
        S.mem[(S.R15 + (484))] = S.R13
        -- 0x000498c8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x000498cc BEQ
        if S.R12 == S.R0 then S.pc = 0x49a1c else S.pc = 0x498d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x498c4] = 3

EsoDoom.AotBlocks[0x498d0] = function(S)
        -- 0x000498d0 LW
        S.R13 = S.mem[(S.R15 + (488))] or 0
        -- 0x000498d4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x498e0 else S.pc = 0x498d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x498d0] = 2

EsoDoom.AotBlocks[0x498d8] = function(S)
        -- 0x000498d8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000498dc SW
        S.mem[(S.R3 + (704))] = S.R12
        -- 0x000498e0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000498e4 SW
        S.mem[(S.R15 + (488))] = S.R13
        -- 0x000498e8 LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x000498ec BEQ
        if S.R15 == S.R0 then S.pc = 0x4993c else S.pc = 0x498f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x498d8] = 6

EsoDoom.AotBlocks[0x498e0] = function(S)
        -- 0x000498e0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000498e4 SW
        S.mem[(S.R15 + (488))] = S.R13
        -- 0x000498e8 LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x000498ec BEQ
        if S.R15 == S.R0 then S.pc = 0x4993c else S.pc = 0x498f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x498e0] = 4

EsoDoom.AotBlocks[0x498e8] = function(S)
        -- 0x000498e8 LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x000498ec BEQ
        if S.R15 == S.R0 then S.pc = 0x4993c else S.pc = 0x498f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x498e8] = 2

EsoDoom.AotBlocks[0x498f0] = function(S)
        -- 0x000498f0 LUI
        S.R15 = 0x498000
        -- 0x000498f4 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x000498f8 LBU
        do local a = S.R15 + (589); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000498fc ANDI
        S.R13 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00049900 BEQ
        if S.R13 == S.R0 then S.pc = 0x49918 else S.pc = 0x49904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x498f0] = 5

EsoDoom.AotBlocks[0x49904] = function(S)
        -- 0x00049904 LW
        S.R13 = S.mem[(S.R15 + (772))] or 0
        -- 0x00049908 BNE
        if S.R13 ~= S.R0 then S.pc = 0x49914 else S.pc = 0x4990c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49904] = 2

EsoDoom.AotBlocks[0x4990c] = function(S)
        -- 0x0004990c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049910 SW
        S.mem[(S.R3 + (704))] = S.R11
        -- 0x00049914 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049918 SW
        S.mem[(S.R15 + (772))] = S.R13
        -- 0x0004991c ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x00049920 BEQ
        if S.R12 == S.R0 then S.pc = 0x49a14 else S.pc = 0x49924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4990c] = 6

EsoDoom.AotBlocks[0x49914] = function(S)
        -- 0x00049914 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049918 SW
        S.mem[(S.R15 + (772))] = S.R13
        -- 0x0004991c ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x00049920 BEQ
        if S.R12 == S.R0 then S.pc = 0x49a14 else S.pc = 0x49924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49914] = 4

EsoDoom.AotBlocks[0x49918] = function(S)
        -- 0x00049918 SW
        S.mem[(S.R15 + (772))] = S.R13
        -- 0x0004991c ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x00049920 BEQ
        if S.R12 == S.R0 then S.pc = 0x49a14 else S.pc = 0x49924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49918] = 3

EsoDoom.AotBlocks[0x49924] = function(S)
        -- 0x00049924 LW
        S.R13 = S.mem[(S.R15 + (776))] or 0
        -- 0x00049928 BNE
        if S.R13 ~= S.R0 then S.pc = 0x49934 else S.pc = 0x4992c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49924] = 2

EsoDoom.AotBlocks[0x4992c] = function(S)
        -- 0x0004992c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049930 SW
        S.mem[(S.R3 + (704))] = S.R12
        -- 0x00049934 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049938 SW
        S.mem[(S.R15 + (776))] = S.R13
        -- 0x0004993c LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x00049940 BEQ
        if S.R15 == S.R0 then S.pc = 0x49990 else S.pc = 0x49944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4992c] = 6

EsoDoom.AotBlocks[0x49934] = function(S)
        -- 0x00049934 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049938 SW
        S.mem[(S.R15 + (776))] = S.R13
        -- 0x0004993c LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x00049940 BEQ
        if S.R15 == S.R0 then S.pc = 0x49990 else S.pc = 0x49944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49934] = 4

EsoDoom.AotBlocks[0x4993c] = function(S)
        -- 0x0004993c LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x00049940 BEQ
        if S.R15 == S.R0 then S.pc = 0x49990 else S.pc = 0x49944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4993c] = 2

EsoDoom.AotBlocks[0x49944] = function(S)
        -- 0x00049944 LUI
        S.R15 = 0x498000
        -- 0x00049948 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0004994c LBU
        do local a = S.R15 + (877); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049950 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00049954 BEQ
        if S.R13 == S.R0 then S.pc = 0x4996c else S.pc = 0x49958 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49944] = 5

EsoDoom.AotBlocks[0x49958] = function(S)
        -- 0x00049958 LW
        S.R13 = S.mem[(S.R15 + (1060))] or 0
        -- 0x0004995c BNE
        if S.R13 ~= S.R0 then S.pc = 0x49968 else S.pc = 0x49960 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49958] = 2

EsoDoom.AotBlocks[0x49960] = function(S)
        -- 0x00049960 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049964 SW
        S.mem[(S.R3 + (704))] = S.R12
        -- 0x00049968 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004996c SW
        S.mem[(S.R15 + (1060))] = S.R13
        -- 0x00049970 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x00049974 BEQ
        if S.R14 == S.R0 then S.pc = 0x499f4 else S.pc = 0x49978 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49960] = 6

EsoDoom.AotBlocks[0x49968] = function(S)
        -- 0x00049968 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004996c SW
        S.mem[(S.R15 + (1060))] = S.R13
        -- 0x00049970 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x00049974 BEQ
        if S.R14 == S.R0 then S.pc = 0x499f4 else S.pc = 0x49978 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49968] = 4

EsoDoom.AotBlocks[0x4996c] = function(S)
        -- 0x0004996c SW
        S.mem[(S.R15 + (1060))] = S.R13
        -- 0x00049970 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x00049974 BEQ
        if S.R14 == S.R0 then S.pc = 0x499f4 else S.pc = 0x49978 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4996c] = 3

EsoDoom.AotBlocks[0x49978] = function(S)
        -- 0x00049978 LW
        S.R14 = S.mem[(S.R15 + (1064))] or 0
        -- 0x0004997c BNE
        if S.R14 ~= S.R0 then S.pc = 0x49988 else S.pc = 0x49980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49978] = 2

EsoDoom.AotBlocks[0x49980] = function(S)
        -- 0x00049980 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049984 SW
        S.mem[(S.R3 + (704))] = S.R14
        -- 0x00049988 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004998c SW
        S.mem[(S.R15 + (1064))] = S.R14
        -- 0x00049990 LW
        S.R15 = S.mem[(S.R3 + (696))] or 0
        -- 0x00049994 BEQ
        if S.R15 == S.R0 then S.pc = 0x49a00 else S.pc = 0x49998 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49980] = 6

EsoDoom.AotBlocks[0x49988] = function(S)
        -- 0x00049988 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004998c SW
        S.mem[(S.R15 + (1064))] = S.R14
        -- 0x00049990 LW
        S.R15 = S.mem[(S.R3 + (696))] or 0
        -- 0x00049994 BEQ
        if S.R15 == S.R0 then S.pc = 0x49a00 else S.pc = 0x49998 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49988] = 4

EsoDoom.AotBlocks[0x49990] = function(S)
        -- 0x00049990 LW
        S.R15 = S.mem[(S.R3 + (696))] or 0
        -- 0x00049994 BEQ
        if S.R15 == S.R0 then S.pc = 0x49a00 else S.pc = 0x49998 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49990] = 2

EsoDoom.AotBlocks[0x49998] = function(S)
        -- 0x00049998 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004999c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000499a0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000499a4 BEQ
        if S.R15 == S.R13 then S.pc = 0x49a2c else S.pc = 0x499a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49998] = 4

EsoDoom.AotBlocks[0x499a8] = function(S)
        -- 0x000499a8 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000499ac BEQ
        if S.R15 == S.R14 then S.pc = 0x499bc else S.pc = 0x499b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x499a8] = 2

EsoDoom.AotBlocks[0x499b0] = function(S)
        -- 0x000499b0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000499b4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000499b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x499b0] = 3

EsoDoom.AotBlocks[0x499bc] = function(S)
        -- 0x000499bc LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000499c0 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000499c4 BEQ
        if S.R14 == S.R15 then S.pc = 0x499d8 else S.pc = 0x499c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x499bc] = 3

EsoDoom.AotBlocks[0x499c8] = function(S)
        -- 0x000499c8 LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x000499cc LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x000499d0 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x499d8 else S.pc = 0x499d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x499c8] = 3

EsoDoom.AotBlocks[0x499d4] = function(S)
        -- 0x000499d4 JAL
        S.R1 = 0x499d8
        S.pc = 0x445a8
        return
end
EsoDoom.AotBlockInsnCounts[0x499d4] = 1

EsoDoom.AotBlocks[0x499d8] = function(S)
        -- 0x000499d8 LW
        S.R15 = S.mem[(S.R3 + (684))] or 0
        -- 0x000499dc ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000499e0 SW
        S.mem[(S.R3 + (684))] = S.R15
        -- 0x000499e4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x499b0 else S.pc = 0x499e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x499d8] = 4

EsoDoom.AotBlocks[0x499e8] = function(S)
        -- 0x000499e8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000499ec ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000499f0 JAL
        S.pc = 0x18630
        return
end
EsoDoom.AotBlockInsnCounts[0x499e8] = 3

EsoDoom.AotBlocks[0x499f4] = function(S)
        -- 0x000499f4 SW
        S.mem[(S.R15 + (1064))] = S.R0
        -- 0x000499f8 LW
        S.R15 = S.mem[(S.R3 + (696))] or 0
        -- 0x000499fc BNE
        if S.R15 ~= S.R0 then S.pc = 0x49998 else S.pc = 0x49a00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x499f4] = 3

EsoDoom.AotBlocks[0x49a00] = function(S)
        -- 0x00049a00 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00049a04 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49a90 else S.pc = 0x49a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a00] = 2

EsoDoom.AotBlocks[0x49a08] = function(S)
        -- 0x00049a08 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00049a0c BEQ
        if S.R15 == S.R0 then S.pc = 0x49a94 else S.pc = 0x49a10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a08] = 2

EsoDoom.AotBlocks[0x49a10] = function(S)
        -- 0x00049a10 JAL
        S.pc = 0x47968
        return
end
EsoDoom.AotBlockInsnCounts[0x49a10] = 1

EsoDoom.AotBlocks[0x49a14] = function(S)
        -- 0x00049a14 SW
        S.mem[(S.R15 + (776))] = S.R0
        -- 0x00049a18 JAL
        S.pc = 0x4993c
        return
end
EsoDoom.AotBlockInsnCounts[0x49a14] = 2

EsoDoom.AotBlocks[0x49a1c] = function(S)
        -- 0x00049a1c SW
        S.mem[(S.R15 + (488))] = S.R0
        -- 0x00049a20 JAL
        S.pc = 0x498e8
        return
end
EsoDoom.AotBlockInsnCounts[0x49a1c] = 2

EsoDoom.AotBlocks[0x49a24] = function(S)
        -- 0x00049a24 SW
        S.mem[(S.R15 + (200))] = S.R0
        -- 0x00049a28 JAL
        S.pc = 0x49894
        return
end
EsoDoom.AotBlockInsnCounts[0x49a24] = 2

EsoDoom.AotBlocks[0x49a2c] = function(S)
        -- 0x00049a2c LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00049a30 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049a34 BEQ
        if S.R13 == S.R15 then S.pc = 0x49a48 else S.pc = 0x49a38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a2c] = 3

EsoDoom.AotBlocks[0x49a38] = function(S)
        -- 0x00049a38 LW
        S.R13 = S.mem[(S.R3 + (692))] or 0
        -- 0x00049a3c LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00049a40 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x49a48 else S.pc = 0x49a44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a38] = 3

EsoDoom.AotBlocks[0x49a44] = function(S)
        -- 0x00049a44 JAL
        S.R1 = 0x49a48
        S.pc = 0x445a8
        return
end
EsoDoom.AotBlockInsnCounts[0x49a44] = 1

EsoDoom.AotBlocks[0x49a48] = function(S)
        -- 0x00049a48 LW
        S.R15 = S.mem[(S.R3 + (684))] or 0
        -- 0x00049a4c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00049a50 SW
        S.mem[(S.R3 + (684))] = S.R15
        -- 0x00049a54 BEQ
        if S.R15 == S.R0 then S.pc = 0x49a70 else S.pc = 0x49a58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a48] = 4

EsoDoom.AotBlocks[0x49a58] = function(S)
        -- 0x00049a58 LW
        S.R11 = S.mem[(S.R3 + (704))] or 0
        -- 0x00049a5c BNE
        if S.R11 ~= S.R0 then S.pc = 0x49a70 else S.pc = 0x49a60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a58] = 2

EsoDoom.AotBlocks[0x49a60] = function(S)
        -- 0x00049a60 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x00049a64 SLTI
        do local a = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (20)) and 1 or 0 end
        -- 0x00049a68 SW
        S.mem[(S.R3 + (572))] = S.R15
        -- 0x00049a6c JAL
        S.pc = 0x499b0
        return
end
EsoDoom.AotBlockInsnCounts[0x49a60] = 4

EsoDoom.AotBlocks[0x49a70] = function(S)
        -- 0x00049a70 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00049a74 ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00049a78 ADDI
        S.R15 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00049a7c SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x00049a80 SW
        S.mem[(S.R3 + (696))] = S.R11
        -- 0x00049a84 SW
        S.mem[(S.R3 + (684))] = S.R15
        -- 0x00049a88 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00049a8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a70] = 8

EsoDoom.AotBlocks[0x49a90] = function(S)
        -- 0x00049a90 JAL
        S.pc = 0x45e78
        return
end
EsoDoom.AotBlockInsnCounts[0x49a90] = 1

EsoDoom.AotBlocks[0x49a94] = function(S)
        -- 0x00049a94 JAL
        S.pc = 0x48fdc
        return
end
EsoDoom.AotBlockInsnCounts[0x49a94] = 1

EsoDoom.AotBlocks[0x49a98] = function(S)
        -- 0x00049a98 LW
        S.R15 = S.mem[(S.R3 + (696))] or 0
        -- 0x00049a9c BEQ
        if S.R15 == S.R0 then S.pc = 0x49abc else S.pc = 0x49aa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a98] = 2

EsoDoom.AotBlocks[0x49aa0] = function(S)
        -- 0x00049aa0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049aa4 BEQ
        if S.R15 == S.R14 then S.pc = 0x49ab8 else S.pc = 0x49aa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49aa0] = 2

EsoDoom.AotBlocks[0x49aa8] = function(S)
        -- 0x00049aa8 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00049aac BEQ
        if S.R15 == S.R13 then S.pc = 0x49ab4 else S.pc = 0x49ab0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49aa8] = 2

EsoDoom.AotBlocks[0x49ab0] = function(S)
        -- 0x00049ab0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ab0] = 1

EsoDoom.AotBlocks[0x49ab4] = function(S)
        -- 0x00049ab4 SW
        S.mem[(S.R3 + (572))] = S.R14
        -- 0x00049ab8 JAL
        S.pc = 0x4596c
        return
end
EsoDoom.AotBlockInsnCounts[0x49ab4] = 2

EsoDoom.AotBlocks[0x49ab8] = function(S)
        -- 0x00049ab8 JAL
        S.pc = 0x4596c
        return
end
EsoDoom.AotBlockInsnCounts[0x49ab8] = 1

EsoDoom.AotBlocks[0x49abc] = function(S)
        -- 0x00049abc LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00049ac0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49ad0 else S.pc = 0x49ac4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49abc] = 2

EsoDoom.AotBlocks[0x49ac4] = function(S)
        -- 0x00049ac4 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00049ac8 BEQ
        if S.R15 == S.R0 then S.pc = 0x49ad4 else S.pc = 0x49acc end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ac4] = 2

EsoDoom.AotBlocks[0x49acc] = function(S)
        -- 0x00049acc JAL
        S.pc = 0x486e0
        return
end
EsoDoom.AotBlockInsnCounts[0x49acc] = 1

EsoDoom.AotBlocks[0x49ad0] = function(S)
        -- 0x00049ad0 JAL
        S.pc = 0x46cf8
        return
end
EsoDoom.AotBlockInsnCounts[0x49ad0] = 1

EsoDoom.AotBlocks[0x49ad4] = function(S)
        -- 0x00049ad4 JAL
        S.pc = 0x49320
        return
end
EsoDoom.AotBlockInsnCounts[0x49ad4] = 1

EsoDoom.AotBlocks[0x49ad8] = function(S)
        -- 0x00049ad8 LW
        S.R13 = S.mem[(S.R10 + (36))] or 0
        -- 0x00049adc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00049ae0 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x00049ae4 SW
        S.mem[(S.R3 + (700))] = S.R13
        -- 0x00049ae8 ADDI
        S.R13 = BitAnd((S.R10 + (40)), 0xFFFFFFFF)
        -- 0x00049aec SW
        S.mem[(S.R3 + (688))] = S.R13
        -- 0x00049af0 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00049af4 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00049af8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00049afc SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00049b00 SW
        S.mem[(S.R3 + (692))] = S.R10
        -- 0x00049b04 SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x00049b08 SW
        S.mem[(S.R3 + (680))] = S.R0
        -- 0x00049b0c SW
        S.mem[(S.R3 + (684))] = S.R0
        -- 0x00049b10 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49b1c else S.pc = 0x49b14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ad8] = 15

EsoDoom.AotBlocks[0x49b14] = function(S)
        -- 0x00049b14 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049b18 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00049b1c LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x00049b20 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49b2c else S.pc = 0x49b24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b14] = 4

EsoDoom.AotBlocks[0x49b1c] = function(S)
        -- 0x00049b1c LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x00049b20 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49b2c else S.pc = 0x49b24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b1c] = 2

EsoDoom.AotBlocks[0x49b24] = function(S)
        -- 0x00049b24 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049b28 SW
        S.mem[(S.R10 + (20))] = S.R15
        -- 0x00049b2c LW
        S.R15 = S.mem[(S.R10 + (24))] or 0
        -- 0x00049b30 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49b3c else S.pc = 0x49b34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b24] = 4

EsoDoom.AotBlocks[0x49b2c] = function(S)
        -- 0x00049b2c LW
        S.R15 = S.mem[(S.R10 + (24))] or 0
        -- 0x00049b30 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49b3c else S.pc = 0x49b34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b2c] = 2

EsoDoom.AotBlocks[0x49b34] = function(S)
        -- 0x00049b34 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049b38 SW
        S.mem[(S.R10 + (24))] = S.R15
        -- 0x00049b3c LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00049b40 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00049b44 BEQ
        if S.R15 == S.R14 then S.pc = 0x49b80 else S.pc = 0x49b48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b34] = 5

EsoDoom.AotBlocks[0x49b3c] = function(S)
        -- 0x00049b3c LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00049b40 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00049b44 BEQ
        if S.R15 == S.R14 then S.pc = 0x49b80 else S.pc = 0x49b48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b3c] = 3

EsoDoom.AotBlocks[0x49b48] = function(S)
        -- 0x00049b48 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00049b4c ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049b50 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x49b5c else S.pc = 0x49b54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b48] = 3

EsoDoom.AotBlocks[0x49b54] = function(S)
        -- 0x00049b54 ADDI
        S.R14 = BitAnd((S.R14 + (-3)), 0xFFFFFFFF)
        -- 0x00049b58 SW
        S.mem[(S.R10 + (0))] = S.R14
        -- 0x00049b5c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049b60 BNE
        if S.R15 ~= S.R14 then S.pc = 0x49b80 else S.pc = 0x49b64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b54] = 4

EsoDoom.AotBlocks[0x49b5c] = function(S)
        -- 0x00049b5c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049b60 BNE
        if S.R15 ~= S.R14 then S.pc = 0x49b80 else S.pc = 0x49b64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b5c] = 2

EsoDoom.AotBlocks[0x49b64] = function(S)
        -- 0x00049b64 ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00049b68 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049b6c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049b70 ADDI
        S.R10 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x00049b74 SW
        S.mem[(S.R3 + (664))] = S.R14
        -- 0x00049b78 JAL
        S.R1 = 0x49b7c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x49b64] = 6

EsoDoom.AotBlocks[0x49b7c] = function(S)
        -- 0x00049b7c JAL
        S.pc = 0x49b90
        return
end
EsoDoom.AotBlockInsnCounts[0x49b7c] = 1

EsoDoom.AotBlocks[0x49b80] = function(S)
        -- 0x00049b80 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049b84 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049b88 ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x00049b8c JAL
        S.R1 = 0x49b90
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x49b80] = 4

EsoDoom.AotBlocks[0x49b90] = function(S)
        -- 0x00049b90 SW
        S.mem[(S.R3 + (580))] = S.R10
        -- 0x00049b94 JAL
        S.R1 = 0x49b98
        S.pc = 0x44d98
        return
end
EsoDoom.AotBlockInsnCounts[0x49b90] = 2

EsoDoom.AotBlocks[0x49b98] = function(S)
        -- 0x00049b98 LUI
        S.R10 = 0x6a000
        -- 0x00049b9c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049ba0 ADDI
        S.R10 = BitAnd((S.R10 + (524)), 0xFFFFFFFF)
        -- 0x00049ba4 JAL
        S.R1 = 0x49ba8
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x49b98] = 4

EsoDoom.AotBlocks[0x49ba8] = function(S)
        -- 0x00049ba8 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00049bac LUI
        S.R10 = 0x6a000
        -- 0x00049bb0 ADDI
        S.R10 = BitAnd((S.R10 + (-212)), 0xFFFFFFFF)
        -- 0x00049bb4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049bb8 SW
        S.mem[(S.R3 + (588))] = S.R14
        -- 0x00049bbc JAL
        S.R1 = 0x49bc0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x49ba8] = 6

EsoDoom.AotBlocks[0x49bc0] = function(S)
        -- 0x00049bc0 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00049bc4 SW
        S.mem[(S.R3 + (584))] = S.R10
        -- 0x00049bc8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49c58 else S.pc = 0x49bcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x49bc0] = 3

EsoDoom.AotBlocks[0x49bcc] = function(S)
        -- 0x00049bcc LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00049bd0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49c40 else S.pc = 0x49bd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49bcc] = 2

EsoDoom.AotBlocks[0x49bd4] = function(S)
        -- 0x00049bd4 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00049bd8 SW
        S.mem[(S.R3 + (696))] = S.R0
        -- 0x00049bdc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00049be0 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049be4 LUI
        S.R6 = 0x4cc000
        -- 0x00049be8 LUI
        S.R17 = 0x4cc000
        -- 0x00049bec LUI
        S.R16 = 0x4cc000
        -- 0x00049bf0 ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00049bf4 SW
        S.mem[(S.R6 + (-1584))] = S.R15
        -- 0x00049bf8 SW
        S.mem[(S.R17 + (-1568))] = S.R15
        -- 0x00049bfc SW
        S.mem[(S.R16 + (-1552))] = S.R15
        -- 0x00049c00 SW
        S.mem[(S.R3 + (672))] = S.R15
        -- 0x00049c04 SW
        S.mem[(S.R3 + (676))] = S.R15
        -- 0x00049c08 SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x00049c0c SW
        S.mem[(S.R3 + (556))] = S.R29
        -- 0x00049c10 SW
        S.mem[(S.R3 + (668))] = S.R12
        -- 0x00049c14 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049c18 BEQ
        if S.R14 == S.R15 then S.pc = 0x49c70 else S.pc = 0x49c1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49bd4] = 18

EsoDoom.AotBlocks[0x49c1c] = function(S)
        -- 0x00049c1c LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00049c20 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00049c24 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x49c70 else S.pc = 0x49c28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49c1c] = 3

EsoDoom.AotBlocks[0x49c28] = function(S)
        -- 0x00049c28 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00049c2c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00049c30 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00049c34 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00049c38 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00049c3c JAL
        S.pc = 0x44474
        return
end
EsoDoom.AotBlockInsnCounts[0x49c28] = 6

EsoDoom.AotBlocks[0x49c40] = function(S)
        -- 0x00049c40 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00049c44 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00049c48 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00049c4c LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00049c50 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00049c54 JAL
        S.pc = 0x474f4
        return
end
EsoDoom.AotBlockInsnCounts[0x49c40] = 6

EsoDoom.AotBlocks[0x49c58] = function(S)
        -- 0x00049c58 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00049c5c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00049c60 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00049c64 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00049c68 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00049c6c JAL
        S.pc = 0x45bf8
        return
end
EsoDoom.AotBlockInsnCounts[0x49c58] = 6

EsoDoom.AotBlocks[0x49c70] = function(S)
        -- 0x00049c70 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00049c74 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00049c78 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00049c7c LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00049c80 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00049c84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49c70] = 6

EsoDoom.AotBlocks[0x49c88] = function(S)
        -- 0x00049c88 ADDI
        S.R2 = BitAnd((S.R2 + (-176)), 0xFFFFFFFF)
        -- 0x00049c8c SW
        S.mem[(S.R2 + (124))] = S.R27
        -- 0x00049c90 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00049c94 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00049c98 SW
        S.mem[(S.R2 + (152))] = S.R20
        -- 0x00049c9c SW
        S.mem[(S.R2 + (144))] = S.R22
        -- 0x00049ca0 SW
        S.mem[(S.R2 + (172))] = S.R1
        -- 0x00049ca4 JAL
        S.R1 = 0x49ca8
        S.pc = 0x41314
        return
end
EsoDoom.AotBlockInsnCounts[0x49c88] = 8

EsoDoom.AotBlocks[0x49ca8] = function(S)
        -- 0x00049ca8 LW
        S.R15 = S.mem[(S.R3 + (720))] or 0
        -- 0x00049cac SW
        S.mem[(S.R3 + (708))] = S.R0
        -- 0x00049cb0 BEQ
        if S.R15 == S.R0 then S.pc = 0x49d8c else S.pc = 0x49cb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ca8] = 3

EsoDoom.AotBlocks[0x49cb4] = function(S)
        -- 0x00049cb4 SW
        S.mem[(S.R2 + (160))] = S.R18
        -- 0x00049cb8 SW
        S.mem[(S.R2 + (156))] = S.R19
        -- 0x00049cbc SW
        S.mem[(S.R2 + (148))] = S.R21
        -- 0x00049cc0 SW
        S.mem[(S.R2 + (140))] = S.R23
        -- 0x00049cc4 SW
        S.mem[(S.R2 + (168))] = S.R8
        -- 0x00049cc8 SW
        S.mem[(S.R2 + (164))] = S.R9
        -- 0x00049ccc SW
        S.mem[(S.R2 + (136))] = S.R24
        -- 0x00049cd0 SW
        S.mem[(S.R2 + (132))] = S.R25
        -- 0x00049cd4 SW
        S.mem[(S.R2 + (128))] = S.R26
        -- 0x00049cd8 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049cdc ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049ce0 LW
        S.R9 = S.mem[(S.R3 + (724))] or 0
        -- 0x00049ce4 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00049ce8 ADDI
        S.R10 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x00049cec ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00049cf0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00049cf4 JAL
        S.R1 = 0x49cf8
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x49cb4] = 17

EsoDoom.AotBlocks[0x49ce0] = function(S)
        -- 0x00049ce0 LW
        S.R9 = S.mem[(S.R3 + (724))] or 0
        -- 0x00049ce4 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00049ce8 ADDI
        S.R10 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x00049cec ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00049cf0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00049cf4 JAL
        S.R1 = 0x49cf8
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x49ce0] = 6

EsoDoom.AotBlocks[0x49cf8] = function(S)
        -- 0x00049cf8 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00049cfc ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x00049d00 JAL
        S.R1 = 0x49d04
        S.pc = 0x41964
        return
end
EsoDoom.AotBlockInsnCounts[0x49cf8] = 3

EsoDoom.AotBlocks[0x49d04] = function(S)
        -- 0x00049d04 LW
        S.R8 = S.mem[(S.R3 + (708))] or 0
        -- 0x00049d08 LW
        S.R24 = S.mem[(S.R9 + (8))] or 0
        -- 0x00049d0c LW
        S.R10 = S.mem[(S.R3 + (712))] or 0
        -- 0x00049d10 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x49db0 else S.pc = 0x49d14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49d04] = 4

EsoDoom.AotBlocks[0x49d14] = function(S)
        -- 0x00049d14 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00049d18 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049d1c JAL
        S.pc = 0x49d28
        return
end
EsoDoom.AotBlockInsnCounts[0x49d14] = 3

EsoDoom.AotBlocks[0x49d20] = function(S)
        -- 0x00049d20 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00049d24 BEQ
        if S.R14 == S.R8 then S.pc = 0x49db0 else S.pc = 0x49d28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49d20] = 2

EsoDoom.AotBlocks[0x49d28] = function(S)
        -- 0x00049d28 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00049d2c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00049d30 BNE
        if S.R24 ~= S.R13 then S.pc = 0x49d20 else S.pc = 0x49d34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49d28] = 3

EsoDoom.AotBlocks[0x49d34] = function(S)
        -- 0x00049d34 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00049d38 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00049d3c JAL
        S.R1 = 0x49d40
        S.pc = 0x417a0
        return
end
EsoDoom.AotBlockInsnCounts[0x49d34] = 3

EsoDoom.AotBlocks[0x49d38] = function(S)
        -- 0x00049d38 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00049d3c JAL
        S.R1 = 0x49d40
        S.pc = 0x417a0
        return
end
EsoDoom.AotBlockInsnCounts[0x49d38] = 2

EsoDoom.AotBlocks[0x49d40] = function(S)
        -- 0x00049d40 LW
        S.R11 = S.mem[(S.R9 + (12))] or 0
        -- 0x00049d44 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00049d48 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00049d4c JAL
        S.R1 = 0x49d50
        S.pc = 0x417a0
        return
end
EsoDoom.AotBlockInsnCounts[0x49d40] = 4

EsoDoom.AotBlocks[0x49d50] = function(S)
        -- 0x00049d50 LW
        S.R11 = S.mem[(S.R9 + (16))] or 0
        -- 0x00049d54 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00049d58 ADDI
        S.R19 = BitAnd((S.R19 + (28)), 0xFFFFFFFF)
        -- 0x00049d5c JAL
        S.R1 = 0x49d60
        S.pc = 0x417a0
        return
end
EsoDoom.AotBlockInsnCounts[0x49d50] = 4

EsoDoom.AotBlocks[0x49d60] = function(S)
        -- 0x00049d60 LW
        S.R15 = S.mem[(S.R3 + (720))] or 0
        -- 0x00049d64 BLTU
        if S.R18 < S.R15 then S.pc = 0x49ce0 else S.pc = 0x49d68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49d60] = 2

EsoDoom.AotBlocks[0x49d68] = function(S)
        -- 0x00049d68 LW
        S.R8 = S.mem[(S.R2 + (168))] or 0
        -- 0x00049d6c LW
        S.R9 = S.mem[(S.R2 + (164))] or 0
        -- 0x00049d70 LW
        S.R18 = S.mem[(S.R2 + (160))] or 0
        -- 0x00049d74 LW
        S.R19 = S.mem[(S.R2 + (156))] or 0
        -- 0x00049d78 LW
        S.R21 = S.mem[(S.R2 + (148))] or 0
        -- 0x00049d7c LW
        S.R23 = S.mem[(S.R2 + (140))] or 0
        -- 0x00049d80 LW
        S.R24 = S.mem[(S.R2 + (136))] or 0
        -- 0x00049d84 LW
        S.R25 = S.mem[(S.R2 + (132))] or 0
        -- 0x00049d88 LW
        S.R26 = S.mem[(S.R2 + (128))] or 0
        -- 0x00049d8c ADDI
        S.R11 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00049d90 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00049d94 JAL
        S.R1 = 0x49d98
        S.pc = 0x414fc
        return
end
EsoDoom.AotBlockInsnCounts[0x49d68] = 12

EsoDoom.AotBlocks[0x49d8c] = function(S)
        -- 0x00049d8c ADDI
        S.R11 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00049d90 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00049d94 JAL
        S.R1 = 0x49d98
        S.pc = 0x414fc
        return
end
EsoDoom.AotBlockInsnCounts[0x49d8c] = 3

EsoDoom.AotBlocks[0x49d98] = function(S)
        -- 0x00049d98 LW
        S.R1 = S.mem[(S.R2 + (172))] or 0
        -- 0x00049d9c LW
        S.R20 = S.mem[(S.R2 + (152))] or 0
        -- 0x00049da0 LW
        S.R22 = S.mem[(S.R2 + (144))] or 0
        -- 0x00049da4 LW
        S.R27 = S.mem[(S.R2 + (124))] or 0
        -- 0x00049da8 ADDI
        S.R2 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00049dac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49d98] = 6

EsoDoom.AotBlocks[0x49db0] = function(S)
        -- 0x00049db0 ADDI
        S.R26 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00049db4 SLLI
        S.R25 = BitAnd((S.R26 * 4), 0xFFFFFFFF)
        -- 0x00049db8 ADDI
        S.R11 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00049dbc JAL
        S.R1 = 0x49dc0
        S.pc = 0x4c4c8
        return
end
EsoDoom.AotBlockInsnCounts[0x49db0] = 4

EsoDoom.AotBlocks[0x49dc0] = function(S)
        -- 0x00049dc0 ADD
        S.R25 = BitAnd((S.R10 + S.R25), 0xFFFFFFFF)
        -- 0x00049dc4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00049dc8 SW
        S.mem[(S.R3 + (708))] = S.R26
        -- 0x00049dcc SW
        S.mem[(S.R25 + (-4))] = S.R24
        -- 0x00049dd0 SW
        S.mem[(S.R3 + (712))] = S.R10
        -- 0x00049dd4 JAL
        S.pc = 0x49d38
        return
end
EsoDoom.AotBlockInsnCounts[0x49dc0] = 6

EsoDoom.AotBlocks[0x49dd8] = function(S)
        -- 0x00049dd8 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049ddc BEQ
        if S.R15 == S.R0 then S.pc = 0x49f70 else S.pc = 0x49de0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49dd8] = 2

EsoDoom.AotBlocks[0x49de0] = function(S)
        -- 0x00049de0 LUI
        S.R14 = 0x47c000
        -- 0x00049de4 ADDI
        S.R14 = BitAnd((S.R14 + (1409)), 0xFFFFFFFF)
        -- 0x00049de8 ADD
        S.R13 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00049dec LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049df0 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049df4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x00049df8 BNE
        if S.R13 ~= S.R12 then S.pc = 0x49e00 else S.pc = 0x49dfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x49de0] = 7

EsoDoom.AotBlocks[0x49dfc] = function(S)
        -- 0x00049dfc ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x00049e00 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049e04 LUI
        S.R12 = 0x2b000
        -- 0x00049e08 ADDI
        S.R12 = BitAnd((S.R12 + (1445)), 0xFFFFFFFF)
        -- 0x00049e0c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00049e10 BEQ
        if S.R13 == S.R0 then S.pc = 0x49f48 else S.pc = 0x49e14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49dfc] = 6

EsoDoom.AotBlocks[0x49e00] = function(S)
        -- 0x00049e00 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049e04 LUI
        S.R12 = 0x2b000
        -- 0x00049e08 ADDI
        S.R12 = BitAnd((S.R12 + (1445)), 0xFFFFFFFF)
        -- 0x00049e0c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00049e10 BEQ
        if S.R13 == S.R0 then S.pc = 0x49f48 else S.pc = 0x49e14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49e00] = 5

EsoDoom.AotBlocks[0x49e14] = function(S)
        -- 0x00049e14 ADD
        S.R12 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00049e18 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049e1c ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049e20 SLLI
        S.R12 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00049e24 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x3)
        -- 0x00049e28 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00049e2c BNE
        if S.R11 ~= S.R16 then S.pc = 0x49e34 else S.pc = 0x49e30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49e14] = 7

EsoDoom.AotBlocks[0x49e30] = function(S)
        -- 0x00049e30 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x00049e34 LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049e38 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049e3c BEQ
        if S.R12 == S.R0 then S.pc = 0x49f48 else S.pc = 0x49e40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49e30] = 4

EsoDoom.AotBlocks[0x49e34] = function(S)
        -- 0x00049e34 LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049e38 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049e3c BEQ
        if S.R12 == S.R0 then S.pc = 0x49f48 else S.pc = 0x49e40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49e34] = 3

EsoDoom.AotBlocks[0x49e40] = function(S)
        -- 0x00049e40 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00049e44 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00049e48 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049e4c ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049e50 SLLI
        S.R12 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00049e54 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x3)
        -- 0x00049e58 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00049e5c BNE
        if S.R11 ~= S.R16 then S.pc = 0x49e64 else S.pc = 0x49e60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49e40] = 8

EsoDoom.AotBlocks[0x49e60] = function(S)
        -- 0x00049e60 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x00049e64 LBU
        do local a = S.R10 + (3); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049e68 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049e6c BEQ
        if S.R12 == S.R0 then S.pc = 0x49f48 else S.pc = 0x49e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49e60] = 4

EsoDoom.AotBlocks[0x49e64] = function(S)
        -- 0x00049e64 LBU
        do local a = S.R10 + (3); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049e68 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049e6c BEQ
        if S.R12 == S.R0 then S.pc = 0x49f48 else S.pc = 0x49e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49e64] = 3

EsoDoom.AotBlocks[0x49e70] = function(S)
        -- 0x00049e70 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00049e74 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00049e78 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049e7c ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049e80 SLLI
        S.R12 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00049e84 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x3)
        -- 0x00049e88 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00049e8c BNE
        if S.R11 ~= S.R16 then S.pc = 0x49e94 else S.pc = 0x49e90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49e70] = 8

EsoDoom.AotBlocks[0x49e90] = function(S)
        -- 0x00049e90 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x00049e94 LBU
        do local a = S.R10 + (4); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049e98 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049e9c BEQ
        if S.R12 == S.R0 then S.pc = 0x49f48 else S.pc = 0x49ea0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49e90] = 4

EsoDoom.AotBlocks[0x49e94] = function(S)
        -- 0x00049e94 LBU
        do local a = S.R10 + (4); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049e98 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049e9c BEQ
        if S.R12 == S.R0 then S.pc = 0x49f48 else S.pc = 0x49ea0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49e94] = 3

EsoDoom.AotBlocks[0x49ea0] = function(S)
        -- 0x00049ea0 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00049ea4 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00049ea8 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049eac ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049eb0 SLLI
        S.R12 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00049eb4 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x3)
        -- 0x00049eb8 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00049ebc BEQ
        if S.R11 == S.R16 then S.pc = 0x49f50 else S.pc = 0x49ec0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ea0] = 8

EsoDoom.AotBlocks[0x49ec0] = function(S)
        -- 0x00049ec0 LBU
        do local a = S.R10 + (5); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049ec4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049ec8 BEQ
        if S.R12 == S.R0 then S.pc = 0x49f48 else S.pc = 0x49ecc end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ec0] = 3

EsoDoom.AotBlocks[0x49ecc] = function(S)
        -- 0x00049ecc ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00049ed0 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00049ed4 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049ed8 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049edc SLLI
        S.R12 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00049ee0 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x3)
        -- 0x00049ee4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00049ee8 BEQ
        if S.R11 == S.R16 then S.pc = 0x49f58 else S.pc = 0x49eec end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ecc] = 8

EsoDoom.AotBlocks[0x49eec] = function(S)
        -- 0x00049eec LBU
        do local a = S.R10 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049ef0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049ef4 BEQ
        if S.R12 == S.R0 then S.pc = 0x49f48 else S.pc = 0x49ef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49eec] = 3

EsoDoom.AotBlocks[0x49ef8] = function(S)
        -- 0x00049ef8 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00049efc ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00049f00 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049f04 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049f08 SLLI
        S.R12 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00049f0c ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x3)
        -- 0x00049f10 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00049f14 BEQ
        if S.R11 == S.R16 then S.pc = 0x49f60 else S.pc = 0x49f18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ef8] = 8

EsoDoom.AotBlocks[0x49f18] = function(S)
        -- 0x00049f18 LBU
        do local a = S.R10 + (7); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049f1c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049f20 BEQ
        if S.R12 == S.R0 then S.pc = 0x49f48 else S.pc = 0x49f24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49f18] = 3

EsoDoom.AotBlocks[0x49f24] = function(S)
        -- 0x00049f24 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00049f28 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00049f2c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049f30 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049f34 SLLI
        S.R14 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00049f38 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x3)
        -- 0x00049f3c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00049f40 BEQ
        if S.R12 == S.R11 then S.pc = 0x49f68 else S.pc = 0x49f44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49f24] = 8

EsoDoom.AotBlocks[0x49f44] = function(S)
        -- 0x00049f44 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049f48 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00049f4c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49f44] = 3

EsoDoom.AotBlocks[0x49f48] = function(S)
        -- 0x00049f48 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00049f4c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49f48] = 2

EsoDoom.AotBlocks[0x49f50] = function(S)
        -- 0x00049f50 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x00049f54 JAL
        S.pc = 0x49ec0
        return
end
EsoDoom.AotBlockInsnCounts[0x49f50] = 2

EsoDoom.AotBlocks[0x49f58] = function(S)
        -- 0x00049f58 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x00049f5c JAL
        S.pc = 0x49eec
        return
end
EsoDoom.AotBlockInsnCounts[0x49f58] = 2

EsoDoom.AotBlocks[0x49f60] = function(S)
        -- 0x00049f60 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x00049f64 JAL
        S.pc = 0x49f18
        return
end
EsoDoom.AotBlockInsnCounts[0x49f60] = 2

EsoDoom.AotBlocks[0x49f68] = function(S)
        -- 0x00049f68 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x00049f6c JAL
        S.pc = 0x49f44
        return
end
EsoDoom.AotBlockInsnCounts[0x49f68] = 2

EsoDoom.AotBlocks[0x49f70] = function(S)
        -- 0x00049f70 LUI
        S.R15 = 0x1000
        -- 0x00049f74 ADDI
        S.R15 = BitAnd((S.R15 + (1285)), 0xFFFFFFFF)
        -- 0x00049f78 JAL
        S.pc = 0x49f48
        return
end
EsoDoom.AotBlockInsnCounts[0x49f70] = 3

EsoDoom.AotBlocks[0x49f7c] = function(S)
        -- 0x00049f7c ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00049f80 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00049f84 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00049f88 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00049f8c ADDI
        S.R12 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00049f90 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00049f94 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00049f98 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00049f9c SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00049fa0 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00049fa4 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00049fa8 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00049fac SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x00049fb0 LW
        S.R18 = S.mem[(S.R3 + (720))] or 0
        -- 0x00049fb4 JAL
        S.R1 = 0x49fb8
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x49f7c] = 15

EsoDoom.AotBlocks[0x49fb8] = function(S)
        -- 0x00049fb8 LUI
        S.R11 = 0x6a000
        -- 0x00049fbc ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00049fc0 ADDI
        S.R11 = BitAnd((S.R11 + (532)), 0xFFFFFFFF)
        -- 0x00049fc4 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00049fc8 JAL
        S.R1 = 0x49fcc
        S.pc = 0x5414c
        return
end
EsoDoom.AotBlockInsnCounts[0x49fb8] = 5

EsoDoom.AotBlocks[0x49fcc] = function(S)
        -- 0x00049fcc BEQ
        if S.R10 == S.R0 then S.pc = 0x49fe8 else S.pc = 0x49fd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49fcc] = 1

EsoDoom.AotBlocks[0x49fd0] = function(S)
        -- 0x00049fd0 LUI
        S.R11 = 0x6a000
        -- 0x00049fd4 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00049fd8 ADDI
        S.R11 = BitAnd((S.R11 + (540)), 0xFFFFFFFF)
        -- 0x00049fdc ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00049fe0 JAL
        S.R1 = 0x49fe4
        S.pc = 0x5414c
        return
end
EsoDoom.AotBlockInsnCounts[0x49fd0] = 5

EsoDoom.AotBlocks[0x49fe4] = function(S)
        -- 0x00049fe4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4a1d0 else S.pc = 0x49fe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49fe4] = 1

EsoDoom.AotBlocks[0x49fe8] = function(S)
        -- 0x00049fe8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00049fec ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049ff0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049ff4 SLLI
        S.R8 = BitAnd((S.R8 * 16), 0xFFFFFFFF)
        -- 0x00049ff8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00049ffc JAL
        S.R1 = 0x4a000
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x49fe8] = 6

EsoDoom.AotBlocks[0x4a000] = function(S)
        -- 0x0004a000 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a004 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a008 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a00c ADD
        S.R11 = BitAnd((S.R9 + S.R11), 0xFFFFFFFF)
        -- 0x0004a010 JAL
        S.R1 = 0x4a014
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x4a000] = 5

EsoDoom.AotBlocks[0x4a014] = function(S)
        -- 0x0004a014 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004a018 LW
        S.R9 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a01c ADDI
        S.R11 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x0004a020 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0004a024 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004a028 JAL
        S.R1 = 0x4a02c
        S.pc = 0x4ba70
        return
end
EsoDoom.AotBlockInsnCounts[0x4a014] = 6

EsoDoom.AotBlocks[0x4a02c] = function(S)
        -- 0x0004a02c ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a030 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a034 BEQ
        if S.R10 == S.R0 then S.pc = 0x4a1e8 else S.pc = 0x4a038 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a02c] = 3

EsoDoom.AotBlocks[0x4a038] = function(S)
        -- 0x0004a038 LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a03c BEQ
        if S.R14 == S.R0 then S.pc = 0x4a0d0 else S.pc = 0x4a040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a038] = 2

EsoDoom.AotBlocks[0x4a040] = function(S)
        -- 0x0004a040 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0004a044 ADDI
        S.R24 = BitAnd((S.R0 + (-20)), 0xFFFFFFFF)
        -- 0x0004a048 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0004a04c SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0004a050 SUB
        S.R24 = BitAnd((S.R24 - S.R22), 0xFFFFFFFF)
        -- 0x0004a054 ADDI
        S.R8 = BitAnd((S.R22 + (20)), 0xFFFFFFFF)
        -- 0x0004a058 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004a05c ADD
        S.R20 = BitAnd((S.R24 + S.R8), 0xFFFFFFFF)
        -- 0x0004a060 ADDI
        S.R12 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x0004a064 ADD
        S.R11 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0004a068 ADDI
        S.R10 = BitAnd((S.R8 + (-20)), 0xFFFFFFFF)
        -- 0x0004a06c BEQ
        if S.R18 == S.R21 then S.pc = 0x4a0c4 else S.pc = 0x4a070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a040] = 12

EsoDoom.AotBlocks[0x4a05c] = function(S)
        -- 0x0004a05c ADD
        S.R20 = BitAnd((S.R24 + S.R8), 0xFFFFFFFF)
        -- 0x0004a060 ADDI
        S.R12 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x0004a064 ADD
        S.R11 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0004a068 ADDI
        S.R10 = BitAnd((S.R8 + (-20)), 0xFFFFFFFF)
        -- 0x0004a06c BEQ
        if S.R18 == S.R21 then S.pc = 0x4a0c4 else S.pc = 0x4a070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a05c] = 5

EsoDoom.AotBlocks[0x4a070] = function(S)
        -- 0x0004a070 JAL
        S.R1 = 0x4a074
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x4a070] = 1

EsoDoom.AotBlocks[0x4a074] = function(S)
        -- 0x0004a074 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004a078 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a07c BEQ
        if S.R10 == S.R0 then S.pc = 0x4a084 else S.pc = 0x4a080 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a074] = 3

EsoDoom.AotBlocks[0x4a080] = function(S)
        -- 0x0004a080 JAL
        S.R1 = 0x4a084
        S.pc = 0x4b2d8
        return
end
EsoDoom.AotBlockInsnCounts[0x4a080] = 1

EsoDoom.AotBlocks[0x4a084] = function(S)
        -- 0x0004a084 LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a088 ADD
        S.R20 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0004a08c LW
        S.R13 = S.mem[(S.R20 + (24))] or 0
        -- 0x0004a090 SUB
        S.R14 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0004a094 ADD
        S.R14 = BitAnd((S.R22 + S.R14), 0xFFFFFFFF)
        -- 0x0004a098 BEQ
        if S.R13 == S.R0 then S.pc = 0x4a1bc else S.pc = 0x4a09c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a084] = 6

EsoDoom.AotBlocks[0x4a090] = function(S)
        -- 0x0004a090 SUB
        S.R14 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0004a094 ADD
        S.R14 = BitAnd((S.R22 + S.R14), 0xFFFFFFFF)
        -- 0x0004a098 BEQ
        if S.R13 == S.R0 then S.pc = 0x4a1bc else S.pc = 0x4a09c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a090] = 3

EsoDoom.AotBlocks[0x4a09c] = function(S)
        -- 0x0004a09c LW
        S.R13 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a0a0 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004a0a4 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0004a0a8 BGEU
        if S.R21 >= S.R13 then S.pc = 0x4a0c4 else S.pc = 0x4a0ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a09c] = 4

EsoDoom.AotBlocks[0x4a0ac] = function(S)
        -- 0x0004a0ac ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x0004a0b0 ADD
        S.R20 = BitAnd((S.R24 + S.R8), 0xFFFFFFFF)
        -- 0x0004a0b4 ADDI
        S.R12 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x0004a0b8 ADD
        S.R11 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0004a0bc ADDI
        S.R10 = BitAnd((S.R8 + (-20)), 0xFFFFFFFF)
        -- 0x0004a0c0 BNE
        if S.R18 ~= S.R21 then S.pc = 0x4a070 else S.pc = 0x4a0c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a0ac] = 6

EsoDoom.AotBlocks[0x4a0c4] = function(S)
        -- 0x0004a0c4 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004a0c8 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004a0cc LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a0d0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004a0d4 JAL
        S.R1 = 0x4a0d8
        S.pc = 0x4bc24
        return
end
EsoDoom.AotBlockInsnCounts[0x4a0c4] = 5

EsoDoom.AotBlocks[0x4a0d0] = function(S)
        -- 0x0004a0d0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004a0d4 JAL
        S.R1 = 0x4a0d8
        S.pc = 0x4bc24
        return
end
EsoDoom.AotBlockInsnCounts[0x4a0d0] = 2

EsoDoom.AotBlocks[0x4a0d8] = function(S)
        -- 0x0004a0d8 SW
        S.mem[(S.R3 + (724))] = S.R22
        -- 0x0004a0dc SW
        S.mem[(S.R3 + (720))] = S.R18
        -- 0x0004a0e0 BGEU
        if S.R9 >= S.R18 then S.pc = 0x4a178 else S.pc = 0x4a0e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a0d8] = 3

EsoDoom.AotBlocks[0x4a0e4] = function(S)
        -- 0x0004a0e4 SLLI
        S.R15 = BitAnd((S.R9 * 8), 0xFFFFFFFF)
        -- 0x0004a0e8 SUB
        S.R15 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x0004a0ec SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004a0f0 ADD
        S.R15 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x0004a0f4 ADDI
        S.R8 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004a0f8 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x0004a0fc LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a100 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a104 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a108 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a10c SLLI
        S.R12 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0004a110 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x0004a114 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0004a118 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0004a11c SLLI
        S.R14 = BitAnd((S.R14 * 16777216), 0xFFFFFFFF)
        -- 0x0004a120 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0004a124 SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x0004a128 LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a12c LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a130 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a134 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a138 SLLI
        S.R12 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0004a13c OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x0004a140 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0004a144 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0004a148 SLLI
        S.R14 = BitAnd((S.R14 * 16777216), 0xFFFFFFFF)
        -- 0x0004a14c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0004a150 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004a154 SW
        S.mem[(S.R15 + (16))] = S.R14
        -- 0x0004a158 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x0004a15c ADD
        S.R11 = BitAnd((S.R8 + S.R12), 0xFFFFFFFF)
        -- 0x0004a160 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004a164 JAL
        S.R1 = 0x4a168
        S.pc = 0x541f0
        return
end
EsoDoom.AotBlockInsnCounts[0x4a0e4] = 33

EsoDoom.AotBlocks[0x4a0f8] = function(S)
        -- 0x0004a0f8 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x0004a0fc LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a100 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a104 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a108 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a10c SLLI
        S.R12 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0004a110 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x0004a114 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0004a118 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0004a11c SLLI
        S.R14 = BitAnd((S.R14 * 16777216), 0xFFFFFFFF)
        -- 0x0004a120 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0004a124 SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x0004a128 LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a12c LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a130 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a134 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a138 SLLI
        S.R12 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0004a13c OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x0004a140 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0004a144 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0004a148 SLLI
        S.R14 = BitAnd((S.R14 * 16777216), 0xFFFFFFFF)
        -- 0x0004a14c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0004a150 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004a154 SW
        S.mem[(S.R15 + (16))] = S.R14
        -- 0x0004a158 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x0004a15c ADD
        S.R11 = BitAnd((S.R8 + S.R12), 0xFFFFFFFF)
        -- 0x0004a160 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004a164 JAL
        S.R1 = 0x4a168
        S.pc = 0x541f0
        return
end
EsoDoom.AotBlockInsnCounts[0x4a0f8] = 28

EsoDoom.AotBlocks[0x4a168] = function(S)
        -- 0x0004a168 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0004a16c ADDI
        S.R15 = BitAnd((S.R10 + (28)), 0xFFFFFFFF)
        -- 0x0004a170 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0004a174 BNE
        if S.R9 ~= S.R18 then S.pc = 0x4a0f8 else S.pc = 0x4a178 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a168] = 4

EsoDoom.AotBlocks[0x4a178] = function(S)
        -- 0x0004a178 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004a17c JAL
        S.R1 = 0x4a180
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x4a178] = 2

EsoDoom.AotBlocks[0x4a180] = function(S)
        -- 0x0004a180 LW
        S.R10 = S.mem[(S.R3 + (716))] or 0
        -- 0x0004a184 BEQ
        if S.R10 == S.R0 then S.pc = 0x4a190 else S.pc = 0x4a188 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a180] = 2

EsoDoom.AotBlocks[0x4a188] = function(S)
        -- 0x0004a188 JAL
        S.R1 = 0x4a18c
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x4a188] = 1

EsoDoom.AotBlocks[0x4a18c] = function(S)
        -- 0x0004a18c SW
        S.mem[(S.R3 + (716))] = S.R0
        -- 0x0004a190 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004a194 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004a198 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004a19c LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004a1a0 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004a1a4 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004a1a8 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a1ac LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004a1b0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004a1b4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004a1b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a18c] = 12

EsoDoom.AotBlocks[0x4a190] = function(S)
        -- 0x0004a190 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004a194 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004a198 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004a19c LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004a1a0 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004a1a4 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004a1a8 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a1ac LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004a1b0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004a1b4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004a1b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a190] = 11

EsoDoom.AotBlocks[0x4a1bc] = function(S)
        -- 0x0004a1bc LW
        S.R14 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a1c0 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0004a1c4 ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x0004a1c8 BLTU
        if S.R21 < S.R14 then S.pc = 0x4a05c else S.pc = 0x4a1cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a1bc] = 4

EsoDoom.AotBlocks[0x4a1cc] = function(S)
        -- 0x0004a1cc JAL
        S.pc = 0x4a0c4
        return
end
EsoDoom.AotBlockInsnCounts[0x4a1cc] = 1

EsoDoom.AotBlocks[0x4a1d0] = function(S)
        -- 0x0004a1d0 LUI
        S.R11 = 0x64000
        -- 0x0004a1d4 LUI
        S.R10 = 0x6a000
        -- 0x0004a1d8 ADDI
        S.R11 = BitAnd((S.R11 + (-600)), 0xFFFFFFFF)
        -- 0x0004a1dc ADDI
        S.R10 = BitAnd((S.R10 + (548)), 0xFFFFFFFF)
        -- 0x0004a1e0 JAL
        S.R1 = 0x4a1e4
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4a1d0] = 5

EsoDoom.AotBlocks[0x4a1e4] = function(S)
        -- 0x0004a1e4 JAL
        S.pc = 0x49fe8
        return
end
EsoDoom.AotBlockInsnCounts[0x4a1e4] = 1

EsoDoom.AotBlocks[0x4a1e8] = function(S)
        -- 0x0004a1e8 LUI
        S.R10 = 0x6a000
        -- 0x0004a1ec ADDI
        S.R10 = BitAnd((S.R10 + (592)), 0xFFFFFFFF)
        -- 0x0004a1f0 JAL
        S.R1 = 0x4a1f4
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4a1e8] = 3

EsoDoom.AotBlocks[0x4a1f4] = function(S)
        -- 0x0004a1f4 LW
        S.R14 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a1f8 JAL
        S.pc = 0x4a038
        return
end
EsoDoom.AotBlockInsnCounts[0x4a1f4] = 2

EsoDoom.AotBlocks[0x4a1fc] = function(S)
        -- 0x0004a1fc LW
        S.R12 = S.mem[(S.R3 + (716))] or 0
        -- 0x0004a200 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004a204 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004a208 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004a20c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004a210 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a214 LW
        S.R10 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a218 BEQ
        if S.R12 == S.R0 then S.pc = 0x4a41c else S.pc = 0x4a21c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a1fc] = 8

EsoDoom.AotBlocks[0x4a21c] = function(S)
        -- 0x0004a21c LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a220 BEQ
        if S.R15 == S.R0 then S.pc = 0x4a4b4 else S.pc = 0x4a224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a21c] = 2

EsoDoom.AotBlocks[0x4a224] = function(S)
        -- 0x0004a224 LUI
        S.R14 = 0x47c000
        -- 0x0004a228 ADDI
        S.R14 = BitAnd((S.R14 + (1409)), 0xFFFFFFFF)
        -- 0x0004a22c ADD
        S.R13 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004a230 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a234 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004a238 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x0004a23c BEQ
        if S.R13 == S.R11 then S.pc = 0x4a3e8 else S.pc = 0x4a240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a224] = 7

EsoDoom.AotBlocks[0x4a240] = function(S)
        -- 0x0004a240 LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a244 LUI
        S.R11 = 0x2b000
        -- 0x0004a248 ADDI
        S.R11 = BitAnd((S.R11 + (1445)), 0xFFFFFFFF)
        -- 0x0004a24c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004a250 BEQ
        if S.R13 == S.R0 then S.pc = 0x4a384 else S.pc = 0x4a254 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a240] = 5

EsoDoom.AotBlocks[0x4a254] = function(S)
        -- 0x0004a254 ADD
        S.R11 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0004a258 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a25c ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004a260 SLLI
        S.R11 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004a264 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x3)
        -- 0x0004a268 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0004a26c BEQ
        if S.R16 == S.R17 then S.pc = 0x4a3f0 else S.pc = 0x4a270 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a254] = 7

EsoDoom.AotBlocks[0x4a270] = function(S)
        -- 0x0004a270 LBU
        do local a = S.R9 + (2); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a274 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a278 BEQ
        if S.R11 == S.R0 then S.pc = 0x4a384 else S.pc = 0x4a27c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a270] = 3

EsoDoom.AotBlocks[0x4a27c] = function(S)
        -- 0x0004a27c ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a280 ADD
        S.R11 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0004a284 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a288 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004a28c SLLI
        S.R11 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004a290 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x3)
        -- 0x0004a294 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0004a298 BEQ
        if S.R16 == S.R17 then S.pc = 0x4a3f8 else S.pc = 0x4a29c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a27c] = 8

EsoDoom.AotBlocks[0x4a29c] = function(S)
        -- 0x0004a29c LBU
        do local a = S.R9 + (3); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a2a0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a2a4 BEQ
        if S.R11 == S.R0 then S.pc = 0x4a384 else S.pc = 0x4a2a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a29c] = 3

EsoDoom.AotBlocks[0x4a2a8] = function(S)
        -- 0x0004a2a8 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a2ac ADD
        S.R11 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0004a2b0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a2b4 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004a2b8 SLLI
        S.R11 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004a2bc ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x3)
        -- 0x0004a2c0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0004a2c4 BEQ
        if S.R16 == S.R17 then S.pc = 0x4a48c else S.pc = 0x4a2c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a2a8] = 8

EsoDoom.AotBlocks[0x4a2c8] = function(S)
        -- 0x0004a2c8 LBU
        do local a = S.R9 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a2cc XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a2d0 BEQ
        if S.R11 == S.R0 then S.pc = 0x4a384 else S.pc = 0x4a2d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a2c8] = 3

EsoDoom.AotBlocks[0x4a2d4] = function(S)
        -- 0x0004a2d4 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a2d8 ADD
        S.R11 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0004a2dc LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a2e0 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004a2e4 SLLI
        S.R11 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004a2e8 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x3)
        -- 0x0004a2ec XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0004a2f0 BEQ
        if S.R16 == S.R17 then S.pc = 0x4a494 else S.pc = 0x4a2f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a2d4] = 8

EsoDoom.AotBlocks[0x4a2f4] = function(S)
        -- 0x0004a2f4 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a2f8 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a2fc BEQ
        if S.R11 == S.R0 then S.pc = 0x4a384 else S.pc = 0x4a300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a2f4] = 3

EsoDoom.AotBlocks[0x4a300] = function(S)
        -- 0x0004a300 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a304 ADD
        S.R11 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0004a308 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a30c ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004a310 SLLI
        S.R11 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004a314 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x3)
        -- 0x0004a318 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0004a31c BNE
        if S.R16 ~= S.R17 then S.pc = 0x4a324 else S.pc = 0x4a320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a300] = 8

EsoDoom.AotBlocks[0x4a320] = function(S)
        -- 0x0004a320 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a324 LBU
        do local a = S.R9 + (6); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a328 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a32c BEQ
        if S.R11 == S.R0 then S.pc = 0x4a384 else S.pc = 0x4a330 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a320] = 4

EsoDoom.AotBlocks[0x4a324] = function(S)
        -- 0x0004a324 LBU
        do local a = S.R9 + (6); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a328 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a32c BEQ
        if S.R11 == S.R0 then S.pc = 0x4a384 else S.pc = 0x4a330 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a324] = 3

EsoDoom.AotBlocks[0x4a330] = function(S)
        -- 0x0004a330 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a334 ADD
        S.R11 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0004a338 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a33c ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004a340 SLLI
        S.R11 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004a344 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x3)
        -- 0x0004a348 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0004a34c BNE
        if S.R16 ~= S.R17 then S.pc = 0x4a354 else S.pc = 0x4a350 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a330] = 8

EsoDoom.AotBlocks[0x4a350] = function(S)
        -- 0x0004a350 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a354 LBU
        do local a = S.R9 + (7); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a358 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a35c BEQ
        if S.R11 == S.R0 then S.pc = 0x4a384 else S.pc = 0x4a360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a350] = 4

EsoDoom.AotBlocks[0x4a354] = function(S)
        -- 0x0004a354 LBU
        do local a = S.R9 + (7); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a358 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a35c BEQ
        if S.R11 == S.R0 then S.pc = 0x4a384 else S.pc = 0x4a360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a354] = 3

EsoDoom.AotBlocks[0x4a360] = function(S)
        -- 0x0004a360 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0004a364 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a368 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a36c ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004a370 SLLI
        S.R14 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004a374 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x3)
        -- 0x0004a378 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004a37c BEQ
        if S.R11 == S.R16 then S.pc = 0x4a4a8 else S.pc = 0x4a380 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a360] = 8

EsoDoom.AotBlocks[0x4a380] = function(S)
        -- 0x0004a380 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a384 REMU
        do local a = S.R15; local b = S.R10; local r
          if b == 0 then r = a else r = a % b end
          S.R15 = r end
        -- 0x0004a388 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004a38c ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0004a390 LW
        S.R8 = S.mem[(S.R12 + (0))] or 0
        -- 0x0004a394 BNE
        if S.R8 ~= S.R0 then S.pc = 0x4a3a4 else S.pc = 0x4a398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a380] = 6

EsoDoom.AotBlocks[0x4a384] = function(S)
        -- 0x0004a384 REMU
        do local a = S.R15; local b = S.R10; local r
          if b == 0 then r = a else r = a % b end
          S.R15 = r end
        -- 0x0004a388 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004a38c ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0004a390 LW
        S.R8 = S.mem[(S.R12 + (0))] or 0
        -- 0x0004a394 BNE
        if S.R8 ~= S.R0 then S.pc = 0x4a3a4 else S.pc = 0x4a398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a384] = 5

EsoDoom.AotBlocks[0x4a398] = function(S)
        -- 0x0004a398 JAL
        S.pc = 0x4a400
        return
end
EsoDoom.AotBlockInsnCounts[0x4a398] = 1

EsoDoom.AotBlocks[0x4a39c] = function(S)
        -- 0x0004a39c LW
        S.R8 = S.mem[(S.R8 + (24))] or 0
        -- 0x0004a3a0 BEQ
        if S.R8 == S.R0 then S.pc = 0x4a400 else S.pc = 0x4a3a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a39c] = 2

EsoDoom.AotBlocks[0x4a3a4] = function(S)
        -- 0x0004a3a4 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004a3a8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a3ac ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a3b0 JAL
        S.R1 = 0x4a3b4
        S.pc = 0x540d0
        return
end
EsoDoom.AotBlockInsnCounts[0x4a3a4] = 4

EsoDoom.AotBlocks[0x4a3b4] = function(S)
        -- 0x0004a3b4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4a39c else S.pc = 0x4a3b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a3b4] = 1

EsoDoom.AotBlocks[0x4a3b8] = function(S)
        -- 0x0004a3b8 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a3bc LUI
        S.R15 = 0xb6db7000
        -- 0x0004a3c0 ADDI
        S.R15 = BitAnd((S.R15 + (-585)), 0xFFFFFFFF)
        -- 0x0004a3c4 SUB
        S.R8 = BitAnd((S.R8 - S.R14), 0xFFFFFFFF)
        -- 0x0004a3c8 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x0004a3cc MUL
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R8 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004a3d0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a3d4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004a3d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a3dc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a3e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004a3e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a3b8] = 12

EsoDoom.AotBlocks[0x4a3e8] = function(S)
        -- 0x0004a3e8 ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0004a3ec JAL
        S.pc = 0x4a240
        return
end
EsoDoom.AotBlockInsnCounts[0x4a3e8] = 2

EsoDoom.AotBlocks[0x4a3f0] = function(S)
        -- 0x0004a3f0 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a3f4 JAL
        S.pc = 0x4a270
        return
end
EsoDoom.AotBlockInsnCounts[0x4a3f0] = 2

EsoDoom.AotBlocks[0x4a3f8] = function(S)
        -- 0x0004a3f8 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a3fc JAL
        S.pc = 0x4a29c
        return
end
EsoDoom.AotBlockInsnCounts[0x4a3f8] = 2

EsoDoom.AotBlocks[0x4a400] = function(S)
        -- 0x0004a400 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004a404 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a408 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a40c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a410 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004a414 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004a418 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a400] = 7

EsoDoom.AotBlocks[0x4a41c] = function(S)
        -- 0x0004a41c ADDI
        S.R8 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0004a420 BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4a400 else S.pc = 0x4a424 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a41c] = 2

EsoDoom.AotBlocks[0x4a424] = function(S)
        -- 0x0004a424 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0004a428 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004a42c LW
        S.R18 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a430 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0004a434 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004a438 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0004a43c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0004a440 ADDI
        S.R18 = BitAnd((S.R18 + (-28)), 0xFFFFFFFF)
        -- 0x0004a444 ADDI
        S.R19 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004a448 JAL
        S.pc = 0x4a458
        return
end
EsoDoom.AotBlockInsnCounts[0x4a424] = 10

EsoDoom.AotBlocks[0x4a44c] = function(S)
        -- 0x0004a44c ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0004a450 ADDI
        S.R18 = BitAnd((S.R18 + (-28)), 0xFFFFFFFF)
        -- 0x0004a454 BEQ
        if S.R8 == S.R19 then S.pc = 0x4a46c else S.pc = 0x4a458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a44c] = 3

EsoDoom.AotBlocks[0x4a458] = function(S)
        -- 0x0004a458 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004a45c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a460 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004a464 JAL
        S.R1 = 0x4a468
        S.pc = 0x540d0
        return
end
EsoDoom.AotBlockInsnCounts[0x4a458] = 4

EsoDoom.AotBlocks[0x4a468] = function(S)
        -- 0x0004a468 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4a44c else S.pc = 0x4a46c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a468] = 1

EsoDoom.AotBlocks[0x4a46c] = function(S)
        -- 0x0004a46c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a470 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a474 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a478 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004a47c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a480 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004a484 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004a488 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a46c] = 8

EsoDoom.AotBlocks[0x4a48c] = function(S)
        -- 0x0004a48c ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a490 JAL
        S.pc = 0x4a2c8
        return
end
EsoDoom.AotBlockInsnCounts[0x4a48c] = 2

EsoDoom.AotBlocks[0x4a494] = function(S)
        -- 0x0004a494 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a498 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a49c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a4a0 BNE
        if S.R11 ~= S.R0 then S.pc = 0x4a300 else S.pc = 0x4a4a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a494] = 4

EsoDoom.AotBlocks[0x4a4a4] = function(S)
        -- 0x0004a4a4 JAL
        S.pc = 0x4a384
        return
end
EsoDoom.AotBlockInsnCounts[0x4a4a4] = 1

EsoDoom.AotBlocks[0x4a4a8] = function(S)
        -- 0x0004a4a8 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a4ac XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a4b0 JAL
        S.pc = 0x4a384
        return
end
EsoDoom.AotBlockInsnCounts[0x4a4a8] = 3

EsoDoom.AotBlocks[0x4a4b4] = function(S)
        -- 0x0004a4b4 LUI
        S.R15 = 0x1000
        -- 0x0004a4b8 ADDI
        S.R15 = BitAnd((S.R15 + (1285)), 0xFFFFFFFF)
        -- 0x0004a4bc JAL
        S.pc = 0x4a384
        return
end
EsoDoom.AotBlockInsnCounts[0x4a4b4] = 3

EsoDoom.AotBlocks[0x4a4c0] = function(S)
        -- 0x0004a4c0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004a4c4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004a4c8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004a4cc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a4d0 JAL
        S.R1 = 0x4a4d4
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4a4c0] = 5

EsoDoom.AotBlocks[0x4a4d4] = function(S)
        -- 0x0004a4d4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a4d8 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4a4f0 else S.pc = 0x4a4dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a4d4] = 2

EsoDoom.AotBlocks[0x4a4dc] = function(S)
        -- 0x0004a4dc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a4e0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a4e4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004a4e8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004a4ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a4dc] = 5

EsoDoom.AotBlocks[0x4a4f0] = function(S)
        -- 0x0004a4f0 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004a4f4 LUI
        S.R10 = 0x6a000
        -- 0x0004a4f8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a4fc ADDI
        S.R10 = BitAnd((S.R10 + (620)), 0xFFFFFFFF)
        -- 0x0004a500 JAL
        S.R1 = 0x4a504
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4a4f0] = 5

EsoDoom.AotBlocks[0x4a504] = function(S)
        -- 0x0004a504 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a508 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a50c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a510 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004a514 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004a518 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a504] = 6

EsoDoom.AotBlocks[0x4a51c] = function(S)
        -- 0x0004a51c LW
        S.R15 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a520 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a524 BGEU
        if S.R10 >= S.R15 then S.pc = 0x4a544 else S.pc = 0x4a528 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a51c] = 3

EsoDoom.AotBlocks[0x4a528] = function(S)
        -- 0x0004a528 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a52c SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004a530 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0004a534 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004a538 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004a53c LW
        S.R10 = S.mem[(S.R14 + (16))] or 0
        -- 0x0004a540 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a528] = 7

EsoDoom.AotBlocks[0x4a544] = function(S)
        -- 0x0004a544 LUI
        S.R10 = 0x6a000
        -- 0x0004a548 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004a54c ADDI
        S.R10 = BitAnd((S.R10 + (652)), 0xFFFFFFFF)
        -- 0x0004a550 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004a554 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004a558 JAL
        S.R1 = 0x4a55c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4a544] = 6

EsoDoom.AotBlocks[0x4a55c] = function(S)
        -- 0x0004a55c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a560 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a564 SLLI
        S.R15 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0004a568 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a56c SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x0004a570 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004a574 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004a578 LW
        S.R10 = S.mem[(S.R14 + (16))] or 0
        -- 0x0004a57c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004a580 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a55c] = 10

EsoDoom.AotBlocks[0x4a584] = function(S)
        -- 0x0004a584 LW
        S.R14 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a588 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004a58c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004a590 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004a594 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004a598 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a59c ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a5a0 BGEU
        if S.R10 >= S.R14 then S.pc = 0x4a5ec else S.pc = 0x4a5a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a584] = 8

EsoDoom.AotBlocks[0x4a5a4] = function(S)
        -- 0x0004a5a4 LW
        S.R8 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a5a8 SLLI
        S.R10 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0004a5ac SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0004a5b0 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0004a5b4 ADD
        S.R8 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0004a5b8 JAL
        S.R1 = 0x4a5bc
        S.pc = 0x4b724
        return
end
EsoDoom.AotBlockInsnCounts[0x4a5a4] = 6

EsoDoom.AotBlocks[0x4a5bc] = function(S)
        -- 0x0004a5bc LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004a5c0 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004a5c4 LUI
        S.R15 = 0x7c000
        -- 0x0004a5c8 ADDI
        S.R15 = BitAnd((S.R15 + (-596)), 0xFFFFFFFF)
        -- 0x0004a5cc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a5d0 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004a5d4 JAL
        S.R1 = 0x4a5d8
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x4a5bc] = 7

EsoDoom.AotBlocks[0x4a5d8] = function(S)
        -- 0x0004a5d8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a5dc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a5e0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004a5e4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004a5e8 JAL
        S.pc = 0x4b728
        return
end
EsoDoom.AotBlockInsnCounts[0x4a5d8] = 5

EsoDoom.AotBlocks[0x4a5ec] = function(S)
        -- 0x0004a5ec LUI
        S.R10 = 0x6a000
        -- 0x0004a5f0 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004a5f4 ADDI
        S.R10 = BitAnd((S.R10 + (684)), 0xFFFFFFFF)
        -- 0x0004a5f8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004a5fc JAL
        S.R1 = 0x4a600
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4a5ec] = 5

EsoDoom.AotBlocks[0x4a600] = function(S)
        -- 0x0004a600 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a604 JAL
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4a600] = 2

EsoDoom.AotBlocks[0x4a608] = function(S)
        -- 0x0004a608 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0004a60c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0004a610 LW
        S.R15 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a614 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0004a618 SLLI
        S.R8 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004a61c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0004a620 SUB
        S.R8 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x0004a624 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0004a628 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0004a62c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a630 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a634 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0004a638 BGEU
        if S.R10 >= S.R15 then S.pc = 0x4a704 else S.pc = 0x4a63c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a608] = 13

EsoDoom.AotBlocks[0x4a63c] = function(S)
        -- 0x0004a63c LW
        S.R9 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a640 ADD
        S.R9 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x0004a644 LW
        S.R10 = S.mem[(S.R9 + (20))] or 0
        -- 0x0004a648 BEQ
        if S.R10 == S.R0 then S.pc = 0x4a684 else S.pc = 0x4a64c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a63c] = 4

EsoDoom.AotBlocks[0x4a64c] = function(S)
        -- 0x0004a64c LUI
        S.R12 = 0x6a000
        -- 0x0004a650 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004a654 ADDI
        S.R12 = BitAnd((S.R12 + (744)), 0xFFFFFFFF)
        -- 0x0004a658 ADDI
        S.R13 = BitAnd((S.R0 + (374)), 0xFFFFFFFF)
        -- 0x0004a65c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004a660 JAL
        S.R1 = 0x4a664
        S.pc = 0x4b240
        return
end
EsoDoom.AotBlockInsnCounts[0x4a64c] = 6

EsoDoom.AotBlocks[0x4a664] = function(S)
        -- 0x0004a664 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004a668 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004a66c LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004a670 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004a674 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004a678 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a67c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004a680 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a664] = 8

EsoDoom.AotBlocks[0x4a684] = function(S)
        -- 0x0004a684 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0004a688 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a68c LW
        S.R10 = S.mem[(S.R13 + (16))] or 0
        -- 0x0004a690 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004a694 ADDI
        S.R12 = BitAnd((S.R9 + (20)), 0xFFFFFFFF)
        -- 0x0004a698 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0004a69c JAL
        S.R1 = 0x4a6a0
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x4a684] = 7

EsoDoom.AotBlocks[0x4a68c] = function(S)
        -- 0x0004a68c LW
        S.R10 = S.mem[(S.R13 + (16))] or 0
        -- 0x0004a690 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004a694 ADDI
        S.R12 = BitAnd((S.R9 + (20)), 0xFFFFFFFF)
        -- 0x0004a698 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0004a69c JAL
        S.R1 = 0x4a6a0
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x4a68c] = 5

EsoDoom.AotBlocks[0x4a6a0] = function(S)
        -- 0x0004a6a0 LW
        S.R14 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a6a4 SW
        S.mem[(S.R9 + (20))] = S.R10
        -- 0x0004a6a8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004a6ac ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a6b0 BGEU
        if S.R18 >= S.R14 then S.pc = 0x4a764 else S.pc = 0x4a6b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a6a0] = 5

EsoDoom.AotBlocks[0x4a6b4] = function(S)
        -- 0x0004a6b4 LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a6b8 ADD
        S.R8 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0004a6bc JAL
        S.R1 = 0x4a6c0
        S.pc = 0x4b724
        return
end
EsoDoom.AotBlockInsnCounts[0x4a6b4] = 3

EsoDoom.AotBlocks[0x4a6c0] = function(S)
        -- 0x0004a6c0 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004a6c4 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004a6c8 LUI
        S.R15 = 0x7c000
        -- 0x0004a6cc ADDI
        S.R15 = BitAnd((S.R15 + (-596)), 0xFFFFFFFF)
        -- 0x0004a6d0 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004a6d4 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004a6d8 JAL
        S.R1 = 0x4a6dc
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x4a6c0] = 7

EsoDoom.AotBlocks[0x4a6dc] = function(S)
        -- 0x0004a6dc JAL
        S.R1 = 0x4a6e0
        S.pc = 0x4b728
        return
end
EsoDoom.AotBlockInsnCounts[0x4a6dc] = 1

EsoDoom.AotBlocks[0x4a6e0] = function(S)
        -- 0x0004a6e0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004a6e4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004a6e8 LW
        S.R10 = S.mem[(S.R9 + (20))] or 0
        -- 0x0004a6ec LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a6f0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004a6f4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004a6f8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a6fc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004a700 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a6e0] = 9

EsoDoom.AotBlocks[0x4a704] = function(S)
        -- 0x0004a704 LUI
        S.R10 = 0x6a000
        -- 0x0004a708 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0004a70c ADDI
        S.R10 = BitAnd((S.R10 + (712)), 0xFFFFFFFF)
        -- 0x0004a710 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004a714 JAL
        S.R1 = 0x4a718
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4a704] = 5

EsoDoom.AotBlocks[0x4a718] = function(S)
        -- 0x0004a718 LW
        S.R9 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a71c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004a720 ADD
        S.R9 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x0004a724 LW
        S.R10 = S.mem[(S.R9 + (20))] or 0
        -- 0x0004a728 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4a64c else S.pc = 0x4a72c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a718] = 5

EsoDoom.AotBlocks[0x4a72c] = function(S)
        -- 0x0004a72c LW
        S.R13 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a730 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0004a734 BLTU
        if S.R18 < S.R13 then S.pc = 0x4a77c else S.pc = 0x4a738 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a72c] = 3

EsoDoom.AotBlocks[0x4a738] = function(S)
        -- 0x0004a738 LUI
        S.R10 = 0x6a000
        -- 0x0004a73c ADDI
        S.R10 = BitAnd((S.R10 + (652)), 0xFFFFFFFF)
        -- 0x0004a740 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004a744 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004a748 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0004a74c JAL
        S.R1 = 0x4a750
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4a738] = 6

EsoDoom.AotBlocks[0x4a750] = function(S)
        -- 0x0004a750 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004a754 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a758 LW
        S.R13 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a75c ADD
        S.R13 = BitAnd((S.R13 + S.R8), 0xFFFFFFFF)
        -- 0x0004a760 JAL
        S.pc = 0x4a68c
        return
end
EsoDoom.AotBlockInsnCounts[0x4a750] = 5

EsoDoom.AotBlocks[0x4a764] = function(S)
        -- 0x0004a764 LUI
        S.R10 = 0x6a000
        -- 0x0004a768 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004a76c ADDI
        S.R10 = BitAnd((S.R10 + (684)), 0xFFFFFFFF)
        -- 0x0004a770 JAL
        S.R1 = 0x4a774
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4a764] = 4

EsoDoom.AotBlocks[0x4a774] = function(S)
        -- 0x0004a774 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004a778 JAL
        S.pc = 0x4a6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x4a774] = 2

EsoDoom.AotBlocks[0x4a77c] = function(S)
        -- 0x0004a77c ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a780 JAL
        S.pc = 0x4a68c
        return
end
EsoDoom.AotBlockInsnCounts[0x4a77c] = 2

EsoDoom.AotBlocks[0x4a784] = function(S)
        -- 0x0004a784 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0004a788 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0004a78c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0004a790 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0004a794 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0004a798 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0004a79c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0004a7a0 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a7a4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a7a8 JAL
        S.R1 = 0x4a7ac
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4a784] = 10

EsoDoom.AotBlocks[0x4a7ac] = function(S)
        -- 0x0004a7ac ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a7b0 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4a8dc else S.pc = 0x4a7b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a7ac] = 2

EsoDoom.AotBlocks[0x4a7b4] = function(S)
        -- 0x0004a7b4 LW
        S.R15 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a7b8 SLLI
        S.R8 = BitAnd((S.R9 * 8), 0xFFFFFFFF)
        -- 0x0004a7bc SUB
        S.R8 = BitAnd((S.R8 - S.R9), 0xFFFFFFFF)
        -- 0x0004a7c0 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0004a7c4 BGEU
        if S.R9 >= S.R15 then S.pc = 0x4a890 else S.pc = 0x4a7c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a7b4] = 5

EsoDoom.AotBlocks[0x4a7c8] = function(S)
        -- 0x0004a7c8 LW
        S.R18 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a7cc ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0004a7d0 LW
        S.R10 = S.mem[(S.R18 + (20))] or 0
        -- 0x0004a7d4 BEQ
        if S.R10 == S.R0 then S.pc = 0x4a814 else S.pc = 0x4a7d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a7c8] = 4

EsoDoom.AotBlocks[0x4a7d8] = function(S)
        -- 0x0004a7d8 LUI
        S.R12 = 0x6a000
        -- 0x0004a7dc ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004a7e0 ADDI
        S.R12 = BitAnd((S.R12 + (744)), 0xFFFFFFFF)
        -- 0x0004a7e4 ADDI
        S.R13 = BitAnd((S.R0 + (374)), 0xFFFFFFFF)
        -- 0x0004a7e8 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004a7ec JAL
        S.R1 = 0x4a7f0
        S.pc = 0x4b240
        return
end
EsoDoom.AotBlockInsnCounts[0x4a7d8] = 6

EsoDoom.AotBlocks[0x4a7f0] = function(S)
        -- 0x0004a7f0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004a7f4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004a7f8 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a7fc LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004a800 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004a804 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a808 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a80c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004a810 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a7f0] = 9

EsoDoom.AotBlocks[0x4a814] = function(S)
        -- 0x0004a814 ADDI
        S.R14 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004a818 LW
        S.R10 = S.mem[(S.R14 + (16))] or 0
        -- 0x0004a81c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004a820 ADDI
        S.R12 = BitAnd((S.R18 + (20)), 0xFFFFFFFF)
        -- 0x0004a824 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004a828 JAL
        S.R1 = 0x4a82c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x4a814] = 6

EsoDoom.AotBlocks[0x4a818] = function(S)
        -- 0x0004a818 LW
        S.R10 = S.mem[(S.R14 + (16))] or 0
        -- 0x0004a81c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004a820 ADDI
        S.R12 = BitAnd((S.R18 + (20)), 0xFFFFFFFF)
        -- 0x0004a824 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004a828 JAL
        S.R1 = 0x4a82c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x4a818] = 5

EsoDoom.AotBlocks[0x4a82c] = function(S)
        -- 0x0004a82c LW
        S.R14 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a830 SW
        S.mem[(S.R18 + (20))] = S.R10
        -- 0x0004a834 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a838 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a83c BGEU
        if S.R9 >= S.R14 then S.pc = 0x4a8f0 else S.pc = 0x4a840 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a82c] = 5

EsoDoom.AotBlocks[0x4a840] = function(S)
        -- 0x0004a840 LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a844 ADD
        S.R8 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0004a848 JAL
        S.R1 = 0x4a84c
        S.pc = 0x4b724
        return
end
EsoDoom.AotBlockInsnCounts[0x4a840] = 3

EsoDoom.AotBlocks[0x4a84c] = function(S)
        -- 0x0004a84c LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004a850 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004a854 LUI
        S.R15 = 0x7c000
        -- 0x0004a858 ADDI
        S.R15 = BitAnd((S.R15 + (-596)), 0xFFFFFFFF)
        -- 0x0004a85c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004a860 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004a864 JAL
        S.R1 = 0x4a868
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x4a84c] = 7

EsoDoom.AotBlocks[0x4a868] = function(S)
        -- 0x0004a868 JAL
        S.R1 = 0x4a86c
        S.pc = 0x4b728
        return
end
EsoDoom.AotBlockInsnCounts[0x4a868] = 1

EsoDoom.AotBlocks[0x4a86c] = function(S)
        -- 0x0004a86c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004a870 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004a874 LW
        S.R10 = S.mem[(S.R18 + (20))] or 0
        -- 0x0004a878 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004a87c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004a880 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a884 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a888 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004a88c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a86c] = 9

EsoDoom.AotBlocks[0x4a890] = function(S)
        -- 0x0004a890 LUI
        S.R10 = 0x6a000
        -- 0x0004a894 ADDI
        S.R10 = BitAnd((S.R10 + (712)), 0xFFFFFFFF)
        -- 0x0004a898 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a89c JAL
        S.R1 = 0x4a8a0
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4a890] = 4

EsoDoom.AotBlocks[0x4a8a0] = function(S)
        -- 0x0004a8a0 LW
        S.R18 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a8a4 ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0004a8a8 LW
        S.R10 = S.mem[(S.R18 + (20))] or 0
        -- 0x0004a8ac BNE
        if S.R10 ~= S.R0 then S.pc = 0x4a7d8 else S.pc = 0x4a8b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a8a0] = 4

EsoDoom.AotBlocks[0x4a8b0] = function(S)
        -- 0x0004a8b0 LW
        S.R14 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a8b4 BLTU
        if S.R9 < S.R14 then S.pc = 0x4a814 else S.pc = 0x4a8b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a8b0] = 2

EsoDoom.AotBlocks[0x4a8b8] = function(S)
        -- 0x0004a8b8 LUI
        S.R10 = 0x6a000
        -- 0x0004a8bc ADDI
        S.R10 = BitAnd((S.R10 + (652)), 0xFFFFFFFF)
        -- 0x0004a8c0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a8c4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004a8c8 JAL
        S.R1 = 0x4a8cc
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4a8b8] = 5

EsoDoom.AotBlocks[0x4a8cc] = function(S)
        -- 0x0004a8cc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a8d0 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a8d4 ADD
        S.R14 = BitAnd((S.R14 + S.R8), 0xFFFFFFFF)
        -- 0x0004a8d8 JAL
        S.pc = 0x4a818
        return
end
EsoDoom.AotBlockInsnCounts[0x4a8cc] = 4

EsoDoom.AotBlocks[0x4a8dc] = function(S)
        -- 0x0004a8dc LUI
        S.R10 = 0x6a000
        -- 0x0004a8e0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a8e4 ADDI
        S.R10 = BitAnd((S.R10 + (620)), 0xFFFFFFFF)
        -- 0x0004a8e8 JAL
        S.R1 = 0x4a8ec
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4a8dc] = 4

EsoDoom.AotBlocks[0x4a8ec] = function(S)
        -- 0x0004a8ec JAL
        S.pc = 0x4a7b4
        return
end
EsoDoom.AotBlockInsnCounts[0x4a8ec] = 1

EsoDoom.AotBlocks[0x4a8f0] = function(S)
        -- 0x0004a8f0 LUI
        S.R10 = 0x6a000
        -- 0x0004a8f4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a8f8 ADDI
        S.R10 = BitAnd((S.R10 + (684)), 0xFFFFFFFF)
        -- 0x0004a8fc JAL
        S.R1 = 0x4a900
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4a8f0] = 4

EsoDoom.AotBlocks[0x4a900] = function(S)
        -- 0x0004a900 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a904 JAL
        S.pc = 0x4a840
        return
end
EsoDoom.AotBlockInsnCounts[0x4a900] = 2

EsoDoom.AotBlocks[0x4a908] = function(S)
        -- 0x0004a908 LW
        S.R15 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a90c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004a910 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004a914 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a918 BGEU
        if S.R10 >= S.R15 then S.pc = 0x4a950 else S.pc = 0x4a91c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a908] = 5

EsoDoom.AotBlocks[0x4a91c] = function(S)
        -- 0x0004a91c LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a920 SLLI
        S.R15 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0004a924 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x0004a928 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004a92c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004a930 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a934 LW
        S.R10 = S.mem[(S.R15 + (20))] or 0
        -- 0x0004a938 LUI
        S.R12 = 0x6a000
        -- 0x0004a93c ADDI
        S.R12 = BitAnd((S.R12 + (744)), 0xFFFFFFFF)
        -- 0x0004a940 ADDI
        S.R13 = BitAnd((S.R0 + (420)), 0xFFFFFFFF)
        -- 0x0004a944 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004a948 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004a94c JAL
        S.pc = 0x4b240
        return
end
EsoDoom.AotBlockInsnCounts[0x4a91c] = 13

EsoDoom.AotBlocks[0x4a950] = function(S)
        -- 0x0004a950 LUI
        S.R10 = 0x6a000
        -- 0x0004a954 ADDI
        S.R10 = BitAnd((S.R10 + (820)), 0xFFFFFFFF)
        -- 0x0004a958 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004a95c JAL
        S.R1 = 0x4a960
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4a950] = 4

EsoDoom.AotBlocks[0x4a960] = function(S)
        -- 0x0004a960 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a964 JAL
        S.pc = 0x4a91c
        return
end
EsoDoom.AotBlockInsnCounts[0x4a960] = 2

EsoDoom.AotBlocks[0x4a968] = function(S)
        -- 0x0004a968 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004a96c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004a970 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004a974 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a978 JAL
        S.R1 = 0x4a97c
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4a968] = 5

EsoDoom.AotBlocks[0x4a97c] = function(S)
        -- 0x0004a97c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a980 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4a9e0 else S.pc = 0x4a984 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a97c] = 2

EsoDoom.AotBlocks[0x4a984] = function(S)
        -- 0x0004a984 LW
        S.R14 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a988 BGEU
        if S.R15 >= S.R14 then S.pc = 0x4a9c4 else S.pc = 0x4a98c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a984] = 2

EsoDoom.AotBlocks[0x4a98c] = function(S)
        -- 0x0004a98c SLLI
        S.R10 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0004a990 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0004a994 LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a998 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0004a99c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a9a0 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0004a9a4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a9a8 LW
        S.R10 = S.mem[(S.R15 + (20))] or 0
        -- 0x0004a9ac LUI
        S.R12 = 0x6a000
        -- 0x0004a9b0 ADDI
        S.R12 = BitAnd((S.R12 + (744)), 0xFFFFFFFF)
        -- 0x0004a9b4 ADDI
        S.R13 = BitAnd((S.R0 + (420)), 0xFFFFFFFF)
        -- 0x0004a9b8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004a9bc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004a9c0 JAL
        S.pc = 0x4b240
        return
end
EsoDoom.AotBlockInsnCounts[0x4a98c] = 14

EsoDoom.AotBlocks[0x4a9c4] = function(S)
        -- 0x0004a9c4 LUI
        S.R10 = 0x6a000
        -- 0x0004a9c8 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004a9cc ADDI
        S.R10 = BitAnd((S.R10 + (820)), 0xFFFFFFFF)
        -- 0x0004a9d0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004a9d4 JAL
        S.R1 = 0x4a9d8
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4a9c4] = 5

EsoDoom.AotBlocks[0x4a9d8] = function(S)
        -- 0x0004a9d8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a9dc JAL
        S.pc = 0x4a98c
        return
end
EsoDoom.AotBlockInsnCounts[0x4a9d8] = 2

EsoDoom.AotBlocks[0x4a9e0] = function(S)
        -- 0x0004a9e0 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004a9e4 LUI
        S.R10 = 0x6a000
        -- 0x0004a9e8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a9ec ADDI
        S.R10 = BitAnd((S.R10 + (620)), 0xFFFFFFFF)
        -- 0x0004a9f0 JAL
        S.R1 = 0x4a9f4
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4a9e0] = 5

EsoDoom.AotBlocks[0x4a9f4] = function(S)
        -- 0x0004a9f4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a9f8 JAL
        S.pc = 0x4a984
        return
end
EsoDoom.AotBlockInsnCounts[0x4a9f4] = 2

EsoDoom.AotBlocks[0x4a9fc] = function(S)
        -- 0x0004a9fc LW
        S.R10 = S.mem[(S.R3 + (716))] or 0
        -- 0x0004aa00 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004aa04 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0004aa08 BEQ
        if S.R10 == S.R0 then S.pc = 0x4aa10 else S.pc = 0x4aa0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a9fc] = 4

EsoDoom.AotBlocks[0x4aa0c] = function(S)
        -- 0x0004aa0c JAL
        S.R1 = 0x4aa10
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x4aa0c] = 1

EsoDoom.AotBlocks[0x4aa10] = function(S)
        -- 0x0004aa10 LW
        S.R10 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004aa14 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4aa24 else S.pc = 0x4aa18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aa10] = 2

EsoDoom.AotBlocks[0x4aa18] = function(S)
        -- 0x0004aa18 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004aa1c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004aa20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aa18] = 3

EsoDoom.AotBlocks[0x4aa24] = function(S)
        -- 0x0004aa24 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004aa28 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004aa2c SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0004aa30 JAL
        S.R1 = 0x4aa34
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x4aa24] = 4

EsoDoom.AotBlocks[0x4aa34] = function(S)
        -- 0x0004aa34 LW
        S.R12 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004aa38 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004aa3c SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0004aa40 SW
        S.mem[(S.R3 + (716))] = S.R10
        -- 0x0004aa44 JAL
        S.R1 = 0x4aa48
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4aa34] = 5

EsoDoom.AotBlocks[0x4aa48] = function(S)
        -- 0x0004aa48 LW
        S.R28 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004aa4c ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004aa50 BEQ
        if S.R28 == S.R0 then S.pc = 0x4aa18 else S.pc = 0x4aa54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aa48] = 3

EsoDoom.AotBlocks[0x4aa54] = function(S)
        -- 0x0004aa54 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004aa58 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004aa5c LUI
        S.R13 = 0x47c000
        -- 0x0004aa60 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x0004aa64 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004aa68 LUI
        S.R29 = 0x2b000
        -- 0x0004aa6c ADDI
        S.R13 = BitAnd((S.R13 + (1409)), 0xFFFFFFFF)
        -- 0x0004aa70 ADDI
        S.R29 = BitAnd((S.R29 + (1445)), 0xFFFFFFFF)
        -- 0x0004aa74 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004aa78 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004aa7c BEQ
        if S.R15 == S.R0 then S.pc = 0x4abf8 else S.pc = 0x4aa80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aa54] = 11

EsoDoom.AotBlocks[0x4aa80] = function(S)
        -- 0x0004aa80 ADD
        S.R11 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0004aa84 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004aa88 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x3)
        -- 0x0004aa8c BNE
        if S.R11 ~= S.R12 then S.pc = 0x4aa94 else S.pc = 0x4aa90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aa80] = 4

EsoDoom.AotBlocks[0x4aa90] = function(S)
        -- 0x0004aa90 ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0004aa94 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004aa98 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R29), 0xFFFFFFFF)
        -- 0x0004aa9c BEQ
        if S.R11 == S.R0 then S.pc = 0x4abc4 else S.pc = 0x4aaa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aa90] = 4

EsoDoom.AotBlocks[0x4aa94] = function(S)
        -- 0x0004aa94 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004aa98 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R29), 0xFFFFFFFF)
        -- 0x0004aa9c BEQ
        if S.R11 == S.R0 then S.pc = 0x4abc4 else S.pc = 0x4aaa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aa94] = 3

EsoDoom.AotBlocks[0x4aaa0] = function(S)
        -- 0x0004aaa0 ADD
        S.R10 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0004aaa4 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004aaa8 SLLI
        S.R10 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004aaac XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0004aab0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R31, 0x3)
        -- 0x0004aab4 BNE
        if S.R10 ~= S.R12 then S.pc = 0x4aabc else S.pc = 0x4aab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aaa0] = 6

EsoDoom.AotBlocks[0x4aab8] = function(S)
        -- 0x0004aab8 ADDI
        S.R11 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0004aabc LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004aac0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004aac4 BEQ
        if S.R10 == S.R0 then S.pc = 0x4abc4 else S.pc = 0x4aac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aab8] = 4

EsoDoom.AotBlocks[0x4aabc] = function(S)
        -- 0x0004aabc LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004aac0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004aac4 BEQ
        if S.R10 == S.R0 then S.pc = 0x4abc4 else S.pc = 0x4aac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aabc] = 3

EsoDoom.AotBlocks[0x4aac8] = function(S)
        -- 0x0004aac8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004aacc ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0004aad0 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004aad4 SLLI
        S.R10 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004aad8 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0004aadc ANDI
        S.R10 = EsoDoom.BitAnd(S.R31, 0x3)
        -- 0x0004aae0 BNE
        if S.R10 ~= S.R12 then S.pc = 0x4aae8 else S.pc = 0x4aae4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aac8] = 7

EsoDoom.AotBlocks[0x4aae4] = function(S)
        -- 0x0004aae4 ADDI
        S.R11 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0004aae8 LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004aaec XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004aaf0 BEQ
        if S.R10 == S.R0 then S.pc = 0x4abc4 else S.pc = 0x4aaf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aae4] = 4

EsoDoom.AotBlocks[0x4aae8] = function(S)
        -- 0x0004aae8 LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004aaec XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004aaf0 BEQ
        if S.R10 == S.R0 then S.pc = 0x4abc4 else S.pc = 0x4aaf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aae8] = 3

EsoDoom.AotBlocks[0x4aaf4] = function(S)
        -- 0x0004aaf4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004aaf8 ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0004aafc LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ab00 SLLI
        S.R10 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004ab04 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0004ab08 ANDI
        S.R10 = EsoDoom.BitAnd(S.R31, 0x3)
        -- 0x0004ab0c BNE
        if S.R10 ~= S.R12 then S.pc = 0x4ab14 else S.pc = 0x4ab10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aaf4] = 7

EsoDoom.AotBlocks[0x4ab10] = function(S)
        -- 0x0004ab10 ADDI
        S.R11 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0004ab14 LBU
        do local a = S.R14 + (4); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ab18 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004ab1c BEQ
        if S.R10 == S.R0 then S.pc = 0x4abc4 else S.pc = 0x4ab20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab10] = 4

EsoDoom.AotBlocks[0x4ab14] = function(S)
        -- 0x0004ab14 LBU
        do local a = S.R14 + (4); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ab18 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004ab1c BEQ
        if S.R10 == S.R0 then S.pc = 0x4abc4 else S.pc = 0x4ab20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab14] = 3

EsoDoom.AotBlocks[0x4ab20] = function(S)
        -- 0x0004ab20 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ab24 ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0004ab28 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ab2c SLLI
        S.R10 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004ab30 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0004ab34 ANDI
        S.R10 = EsoDoom.BitAnd(S.R31, 0x3)
        -- 0x0004ab38 BNE
        if S.R10 ~= S.R12 then S.pc = 0x4ab40 else S.pc = 0x4ab3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab20] = 7

EsoDoom.AotBlocks[0x4ab3c] = function(S)
        -- 0x0004ab3c ADDI
        S.R11 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0004ab40 LBU
        do local a = S.R14 + (5); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ab44 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004ab48 BEQ
        if S.R10 == S.R0 then S.pc = 0x4abc4 else S.pc = 0x4ab4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab3c] = 4

EsoDoom.AotBlocks[0x4ab40] = function(S)
        -- 0x0004ab40 LBU
        do local a = S.R14 + (5); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ab44 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004ab48 BEQ
        if S.R10 == S.R0 then S.pc = 0x4abc4 else S.pc = 0x4ab4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab40] = 3

EsoDoom.AotBlocks[0x4ab4c] = function(S)
        -- 0x0004ab4c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ab50 ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0004ab54 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ab58 SLLI
        S.R10 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004ab5c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0004ab60 ANDI
        S.R10 = EsoDoom.BitAnd(S.R31, 0x3)
        -- 0x0004ab64 BNE
        if S.R10 ~= S.R12 then S.pc = 0x4ab6c else S.pc = 0x4ab68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab4c] = 7

EsoDoom.AotBlocks[0x4ab68] = function(S)
        -- 0x0004ab68 ADDI
        S.R11 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0004ab6c LBU
        do local a = S.R14 + (6); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ab70 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004ab74 BEQ
        if S.R10 == S.R0 then S.pc = 0x4abc4 else S.pc = 0x4ab78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab68] = 4

EsoDoom.AotBlocks[0x4ab6c] = function(S)
        -- 0x0004ab6c LBU
        do local a = S.R14 + (6); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ab70 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004ab74 BEQ
        if S.R10 == S.R0 then S.pc = 0x4abc4 else S.pc = 0x4ab78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab6c] = 3

EsoDoom.AotBlocks[0x4ab78] = function(S)
        -- 0x0004ab78 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ab7c ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0004ab80 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ab84 SLLI
        S.R10 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004ab88 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0004ab8c ANDI
        S.R10 = EsoDoom.BitAnd(S.R31, 0x3)
        -- 0x0004ab90 BNE
        if S.R10 ~= S.R12 then S.pc = 0x4ab98 else S.pc = 0x4ab94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab78] = 7

EsoDoom.AotBlocks[0x4ab94] = function(S)
        -- 0x0004ab94 ADDI
        S.R11 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0004ab98 LBU
        do local a = S.R14 + (7); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ab9c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004aba0 BEQ
        if S.R10 == S.R0 then S.pc = 0x4abc4 else S.pc = 0x4aba4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab94] = 4

EsoDoom.AotBlocks[0x4ab98] = function(S)
        -- 0x0004ab98 LBU
        do local a = S.R14 + (7); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ab9c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004aba0 BEQ
        if S.R10 == S.R0 then S.pc = 0x4abc4 else S.pc = 0x4aba4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab98] = 3

EsoDoom.AotBlocks[0x4aba4] = function(S)
        -- 0x0004aba4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004aba8 ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0004abac LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004abb0 SLLI
        S.R10 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004abb4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0004abb8 ANDI
        S.R10 = EsoDoom.BitAnd(S.R31, 0x3)
        -- 0x0004abbc BEQ
        if S.R10 == S.R12 then S.pc = 0x4ac04 else S.pc = 0x4abc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aba4] = 7

EsoDoom.AotBlocks[0x4abc0] = function(S)
        -- 0x0004abc0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004abc4 REMU
        do local a = S.R15; local b = S.R28; local r
          if b == 0 then r = a else r = a % b end
          S.R15 = r end
        -- 0x0004abc8 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0004abcc ADDI
        S.R17 = BitAnd((S.R17 + (28)), 0xFFFFFFFF)
        -- 0x0004abd0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004abd4 ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x0004abd8 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004abdc SW
        S.mem[(S.R14 + (24))] = S.R11
        -- 0x0004abe0 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0004abe4 BEQ
        if S.R16 == S.R28 then S.pc = 0x4aa18 else S.pc = 0x4abe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4abc0] = 10

EsoDoom.AotBlocks[0x4abc4] = function(S)
        -- 0x0004abc4 REMU
        do local a = S.R15; local b = S.R28; local r
          if b == 0 then r = a else r = a % b end
          S.R15 = r end
        -- 0x0004abc8 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0004abcc ADDI
        S.R17 = BitAnd((S.R17 + (28)), 0xFFFFFFFF)
        -- 0x0004abd0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004abd4 ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x0004abd8 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004abdc SW
        S.mem[(S.R14 + (24))] = S.R11
        -- 0x0004abe0 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0004abe4 BEQ
        if S.R16 == S.R28 then S.pc = 0x4aa18 else S.pc = 0x4abe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4abc4] = 9

EsoDoom.AotBlocks[0x4abe8] = function(S)
        -- 0x0004abe8 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004abec ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x0004abf0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004abf4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4aa80 else S.pc = 0x4abf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4abe8] = 4

EsoDoom.AotBlocks[0x4abf8] = function(S)
        -- 0x0004abf8 LUI
        S.R15 = 0x1000
        -- 0x0004abfc ADDI
        S.R15 = BitAnd((S.R15 + (1285)), 0xFFFFFFFF)
        -- 0x0004ac00 JAL
        S.pc = 0x4abc4
        return
end
EsoDoom.AotBlockInsnCounts[0x4abf8] = 3

EsoDoom.AotBlocks[0x4ac04] = function(S)
        -- 0x0004ac04 ADDI
        S.R11 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0004ac08 JAL
        S.pc = 0x4abc0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac04] = 2

EsoDoom.AotBlocks[0x4ac0c] = function(S)
        -- 0x0004ac0c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004ac10 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004ac14 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004ac18 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ac1c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4ac60 else S.pc = 0x4ac20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac0c] = 5

EsoDoom.AotBlocks[0x4ac20] = function(S)
        -- 0x0004ac20 LUI
        S.R10 = 0x6a000
        -- 0x0004ac24 ADDI
        S.R10 = BitAnd((S.R10 + (1012)), 0xFFFFFFFF)
        -- 0x0004ac28 JAL
        S.R1 = 0x4ac2c
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac20] = 3

EsoDoom.AotBlocks[0x4ac2c] = function(S)
        -- 0x0004ac2c BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4acd0 else S.pc = 0x4ac30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac2c] = 1

EsoDoom.AotBlocks[0x4ac30] = function(S)
        -- 0x0004ac30 LUI
        S.R10 = 0x6a000
        -- 0x0004ac34 ADDI
        S.R10 = BitAnd((S.R10 + (1004)), 0xFFFFFFFF)
        -- 0x0004ac38 JAL
        S.R1 = 0x4ac3c
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac30] = 3

EsoDoom.AotBlocks[0x4ac3c] = function(S)
        -- 0x0004ac3c BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ad30 else S.pc = 0x4ac40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac3c] = 1

EsoDoom.AotBlocks[0x4ac40] = function(S)
        -- 0x0004ac40 LUI
        S.R10 = 0x6a000
        -- 0x0004ac44 ADDI
        S.R10 = BitAnd((S.R10 + (1020)), 0xFFFFFFFF)
        -- 0x0004ac48 JAL
        S.R1 = 0x4ac4c
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac40] = 3

EsoDoom.AotBlocks[0x4ac4c] = function(S)
        -- 0x0004ac4c BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ad90 else S.pc = 0x4ac50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac4c] = 1

EsoDoom.AotBlocks[0x4ac50] = function(S)
        -- 0x0004ac50 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004ac54 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004ac58 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004ac5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac50] = 4

EsoDoom.AotBlocks[0x4ac60] = function(S)
        -- 0x0004ac60 LUI
        S.R10 = 0x6a000
        -- 0x0004ac64 ADDI
        S.R10 = BitAnd((S.R10 + (856)), 0xFFFFFFFF)
        -- 0x0004ac68 JAL
        S.R1 = 0x4ac6c
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac60] = 3

EsoDoom.AotBlocks[0x4ac6c] = function(S)
        -- 0x0004ac6c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4acb8 else S.pc = 0x4ac70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac6c] = 1

EsoDoom.AotBlocks[0x4ac70] = function(S)
        -- 0x0004ac70 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004ac74 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ac78 JAL
        S.R1 = 0x4ac7c
        S.pc = 0x127f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac70] = 3

EsoDoom.AotBlocks[0x4ac7c] = function(S)
        -- 0x0004ac7c SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004ac80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ac84 JAL
        S.R1 = 0x4ac88
        S.pc = 0x14a74
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac7c] = 3

EsoDoom.AotBlocks[0x4ac88] = function(S)
        -- 0x0004ac88 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004ac8c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ac90 JAL
        S.R1 = 0x4ac94
        S.pc = 0x14a74
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac88] = 3

EsoDoom.AotBlocks[0x4ac94] = function(S)
        -- 0x0004ac94 LUI
        S.R14 = 0x6a000
        -- 0x0004ac98 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ac9c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004aca0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004aca4 ADDI
        S.R14 = BitAnd((S.R14 + (864)), 0xFFFFFFFF)
        -- 0x0004aca8 LUI
        S.R10 = 0x6a000
        -- 0x0004acac ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004acb0 ADDI
        S.R10 = BitAnd((S.R10 + (876)), 0xFFFFFFFF)
        -- 0x0004acb4 JAL
        S.R1 = 0x4acb8
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac94] = 9

EsoDoom.AotBlocks[0x4acb8] = function(S)
        -- 0x0004acb8 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004acbc BEQ
        if S.R8 == S.R15 then S.pc = 0x4ac30 else S.pc = 0x4acc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4acb8] = 2

EsoDoom.AotBlocks[0x4acc0] = function(S)
        -- 0x0004acc0 LUI
        S.R10 = 0x6a000
        -- 0x0004acc4 ADDI
        S.R10 = BitAnd((S.R10 + (1012)), 0xFFFFFFFF)
        -- 0x0004acc8 JAL
        S.R1 = 0x4accc
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4acc0] = 3

EsoDoom.AotBlocks[0x4accc] = function(S)
        -- 0x0004accc BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ad18 else S.pc = 0x4acd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4accc] = 1

EsoDoom.AotBlocks[0x4acd0] = function(S)
        -- 0x0004acd0 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004acd4 ADDI
        S.R10 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004acd8 JAL
        S.R1 = 0x4acdc
        S.pc = 0x127f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4acd0] = 3

EsoDoom.AotBlocks[0x4acdc] = function(S)
        -- 0x0004acdc SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004ace0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ace4 JAL
        S.R1 = 0x4ace8
        S.pc = 0x14a74
        return
end
EsoDoom.AotBlockInsnCounts[0x4acdc] = 3

EsoDoom.AotBlocks[0x4ace8] = function(S)
        -- 0x0004ace8 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004acec ADDI
        S.R10 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004acf0 JAL
        S.R1 = 0x4acf4
        S.pc = 0x14a74
        return
end
EsoDoom.AotBlockInsnCounts[0x4ace8] = 3

EsoDoom.AotBlocks[0x4acf4] = function(S)
        -- 0x0004acf4 LUI
        S.R14 = 0x6a000
        -- 0x0004acf8 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004acfc LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004ad00 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ad04 ADDI
        S.R14 = BitAnd((S.R14 + (864)), 0xFFFFFFFF)
        -- 0x0004ad08 LUI
        S.R10 = 0x6a000
        -- 0x0004ad0c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004ad10 ADDI
        S.R10 = BitAnd((S.R10 + (876)), 0xFFFFFFFF)
        -- 0x0004ad14 JAL
        S.R1 = 0x4ad18
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4acf4] = 9

EsoDoom.AotBlocks[0x4ad18] = function(S)
        -- 0x0004ad18 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ad1c BEQ
        if S.R8 == S.R15 then S.pc = 0x4ac40 else S.pc = 0x4ad20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad18] = 2

EsoDoom.AotBlocks[0x4ad20] = function(S)
        -- 0x0004ad20 LUI
        S.R10 = 0x6a000
        -- 0x0004ad24 ADDI
        S.R10 = BitAnd((S.R10 + (1004)), 0xFFFFFFFF)
        -- 0x0004ad28 JAL
        S.R1 = 0x4ad2c
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad20] = 3

EsoDoom.AotBlocks[0x4ad2c] = function(S)
        -- 0x0004ad2c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ad78 else S.pc = 0x4ad30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad2c] = 1

EsoDoom.AotBlocks[0x4ad30] = function(S)
        -- 0x0004ad30 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004ad34 ADDI
        S.R10 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ad38 JAL
        S.R1 = 0x4ad3c
        S.pc = 0x127f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad30] = 3

EsoDoom.AotBlocks[0x4ad3c] = function(S)
        -- 0x0004ad3c SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004ad40 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ad44 JAL
        S.R1 = 0x4ad48
        S.pc = 0x14a74
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad3c] = 3

EsoDoom.AotBlocks[0x4ad48] = function(S)
        -- 0x0004ad48 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004ad4c ADDI
        S.R10 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ad50 JAL
        S.R1 = 0x4ad54
        S.pc = 0x14a74
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad48] = 3

EsoDoom.AotBlocks[0x4ad54] = function(S)
        -- 0x0004ad54 LUI
        S.R14 = 0x6a000
        -- 0x0004ad58 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ad5c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004ad60 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ad64 ADDI
        S.R14 = BitAnd((S.R14 + (864)), 0xFFFFFFFF)
        -- 0x0004ad68 LUI
        S.R10 = 0x6a000
        -- 0x0004ad6c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004ad70 ADDI
        S.R10 = BitAnd((S.R10 + (876)), 0xFFFFFFFF)
        -- 0x0004ad74 JAL
        S.R1 = 0x4ad78
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad54] = 9

EsoDoom.AotBlocks[0x4ad78] = function(S)
        -- 0x0004ad78 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004ad7c BNE
        if S.R8 ~= S.R15 then S.pc = 0x4ac40 else S.pc = 0x4ad80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad78] = 2

EsoDoom.AotBlocks[0x4ad80] = function(S)
        -- 0x0004ad80 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004ad84 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004ad88 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004ad8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad80] = 4

EsoDoom.AotBlocks[0x4ad90] = function(S)
        -- 0x0004ad90 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004ad94 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004ad98 JAL
        S.R1 = 0x4ad9c
        S.pc = 0x127f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad90] = 3

EsoDoom.AotBlocks[0x4ad9c] = function(S)
        -- 0x0004ad9c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004ada0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ada4 JAL
        S.R1 = 0x4ada8
        S.pc = 0x14a74
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad9c] = 3

EsoDoom.AotBlocks[0x4ada8] = function(S)
        -- 0x0004ada8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004adac ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004adb0 JAL
        S.R1 = 0x4adb4
        S.pc = 0x14a74
        return
end
EsoDoom.AotBlockInsnCounts[0x4ada8] = 3

EsoDoom.AotBlocks[0x4adb4] = function(S)
        -- 0x0004adb4 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004adb8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004adbc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004adc0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004adc4 LUI
        S.R14 = 0x6a000
        -- 0x0004adc8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004adcc ADDI
        S.R14 = BitAnd((S.R14 + (864)), 0xFFFFFFFF)
        -- 0x0004add0 LUI
        S.R10 = 0x6a000
        -- 0x0004add4 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004add8 ADDI
        S.R10 = BitAnd((S.R10 + (876)), 0xFFFFFFFF)
        -- 0x0004addc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004ade0 JAL
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4adb4] = 12

EsoDoom.AotBlocks[0x4ade4] = function(S)
        -- 0x0004ade4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004ade8 ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x0004adec SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004adf0 JAL
        S.R1 = 0x4adf4
        S.pc = 0x1bc9c
        return
end
EsoDoom.AotBlockInsnCounts[0x4ade4] = 4

EsoDoom.AotBlocks[0x4ade8] = function(S)
        -- 0x0004ade8 ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x0004adec SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004adf0 JAL
        S.R1 = 0x4adf4
        S.pc = 0x1bc9c
        return
end
EsoDoom.AotBlockInsnCounts[0x4ade8] = 3

EsoDoom.AotBlocks[0x4adf4] = function(S)
        -- 0x0004adf4 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004adf8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004adfc ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004ae00 SW
        S.mem[(S.R3 + (728))] = S.R10
        -- 0x0004ae04 ADD
        S.R14 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0004ae08 ADDI
        S.R15 = BitAnd((S.R10 + (32)), 0xFFFFFFFF)
        -- 0x0004ae0c ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004ae10 ADDI
        S.R12 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004ae14 SW
        S.mem[(S.R10 + (8))] = S.R10
        -- 0x0004ae18 SW
        S.mem[(S.R10 + (12))] = S.R16
        -- 0x0004ae1c SW
        S.mem[(S.R10 + (40))] = S.R11
        -- 0x0004ae20 SW
        S.mem[(S.R10 + (0))] = S.R13
        -- 0x0004ae24 SW
        S.mem[(S.R10 + (32))] = S.R12
        -- 0x0004ae28 SW
        S.mem[(S.R10 + (24))] = S.R15
        -- 0x0004ae2c SW
        S.mem[(S.R10 + (20))] = S.R15
        -- 0x0004ae30 SW
        S.mem[(S.R10 + (28))] = S.R15
        -- 0x0004ae34 SW
        S.mem[(S.R10 + (48))] = S.R14
        -- 0x0004ae38 SW
        S.mem[(S.R10 + (52))] = S.R14
        -- 0x0004ae3c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004ae40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4adf4] = 20

EsoDoom.AotBlocks[0x4ae44] = function(S)
        -- 0x0004ae44 LW
        S.R13 = S.mem[(S.R10 + (-12))] or 0
        -- 0x0004ae48 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004ae4c LUI
        S.R14 = 0x1d5000
        -- 0x0004ae50 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004ae54 ADDI
        S.R14 = BitAnd((S.R14 + (-1519)), 0xFFFFFFFF)
        -- 0x0004ae58 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ae5c ADDI
        S.R12 = BitAnd((S.R10 + (-24)), 0xFFFFFFFF)
        -- 0x0004ae60 BEQ
        if S.R13 == S.R14 then S.pc = 0x4ae80 else S.pc = 0x4ae64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae44] = 8

EsoDoom.AotBlocks[0x4ae64] = function(S)
        -- 0x0004ae64 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004ae68 LUI
        S.R10 = 0x6a000
        -- 0x0004ae6c ADDI
        S.R10 = BitAnd((S.R10 + (1028)), 0xFFFFFFFF)
        -- 0x0004ae70 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0004ae74 JAL
        S.R1 = 0x4ae78
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae64] = 5

EsoDoom.AotBlocks[0x4ae78] = function(S)
        -- 0x0004ae78 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004ae7c LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ae80 LW
        S.R13 = S.mem[(S.R15 + (-16))] or 0
        -- 0x0004ae84 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004ae88 BEQ
        if S.R13 == S.R14 then S.pc = 0x4ae98 else S.pc = 0x4ae8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae78] = 5

EsoDoom.AotBlocks[0x4ae80] = function(S)
        -- 0x0004ae80 LW
        S.R13 = S.mem[(S.R15 + (-16))] or 0
        -- 0x0004ae84 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004ae88 BEQ
        if S.R13 == S.R14 then S.pc = 0x4ae98 else S.pc = 0x4ae8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae80] = 3

EsoDoom.AotBlocks[0x4ae8c] = function(S)
        -- 0x0004ae8c LW
        S.R14 = S.mem[(S.R15 + (-20))] or 0
        -- 0x0004ae90 BEQ
        if S.R14 == S.R0 then S.pc = 0x4ae98 else S.pc = 0x4ae94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae8c] = 2

EsoDoom.AotBlocks[0x4ae94] = function(S)
        -- 0x0004ae94 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x0004ae98 LW
        S.R14 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0004ae9c ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004aea0 SW
        S.mem[(S.R15 + (-16))] = S.R13
        -- 0x0004aea4 LW
        S.R11 = S.mem[(S.R14 + (8))] or 0
        -- 0x0004aea8 SW
        S.mem[(S.R15 + (-20))] = S.R0
        -- 0x0004aeac SW
        S.mem[(S.R15 + (-12))] = S.R0
        -- 0x0004aeb0 BEQ
        if S.R11 == S.R13 then S.pc = 0x4af08 else S.pc = 0x4aeb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae94] = 8

EsoDoom.AotBlocks[0x4ae98] = function(S)
        -- 0x0004ae98 LW
        S.R14 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0004ae9c ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004aea0 SW
        S.mem[(S.R15 + (-16))] = S.R13
        -- 0x0004aea4 LW
        S.R11 = S.mem[(S.R14 + (8))] or 0
        -- 0x0004aea8 SW
        S.mem[(S.R15 + (-20))] = S.R0
        -- 0x0004aeac SW
        S.mem[(S.R15 + (-12))] = S.R0
        -- 0x0004aeb0 BEQ
        if S.R11 == S.R13 then S.pc = 0x4af08 else S.pc = 0x4aeb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae98] = 7

EsoDoom.AotBlocks[0x4aeb4] = function(S)
        -- 0x0004aeb4 LW
        S.R15 = S.mem[(S.R15 + (-8))] or 0
        -- 0x0004aeb8 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004aebc ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004aec0 BEQ
        if S.R13 == S.R14 then S.pc = 0x4aed0 else S.pc = 0x4aec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aeb4] = 4

EsoDoom.AotBlocks[0x4aeb8] = function(S)
        -- 0x0004aeb8 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004aebc ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004aec0 BEQ
        if S.R13 == S.R14 then S.pc = 0x4aed0 else S.pc = 0x4aec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aeb8] = 3

EsoDoom.AotBlocks[0x4aec4] = function(S)
        -- 0x0004aec4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004aec8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004aecc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aec4] = 3

EsoDoom.AotBlocks[0x4aed0] = function(S)
        -- 0x0004aed0 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004aed4 LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x0004aed8 LW
        S.R11 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004aedc LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0004aee0 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0004aee4 LW
        S.R10 = S.mem[(S.R11 + (28))] or 0
        -- 0x0004aee8 SW
        S.mem[(S.R12 + (0))] = S.R14
        -- 0x0004aeec SW
        S.mem[(S.R12 + (16))] = S.R13
        -- 0x0004aef0 SW
        S.mem[(S.R13 + (20))] = S.R12
        -- 0x0004aef4 BNE
        if S.R10 ~= S.R15 then S.pc = 0x4aec4 else S.pc = 0x4aef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aed0] = 10

EsoDoom.AotBlocks[0x4aef8] = function(S)
        -- 0x0004aef8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004aefc SW
        S.mem[(S.R11 + (28))] = S.R12
        -- 0x0004af00 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004af04 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aef8] = 4

EsoDoom.AotBlocks[0x4af08] = function(S)
        -- 0x0004af08 LW
        S.R10 = S.mem[(S.R15 + (-24))] or 0
        -- 0x0004af0c LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0004af10 LW
        S.R11 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004af14 LW
        S.R15 = S.mem[(S.R15 + (-8))] or 0
        -- 0x0004af18 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0004af1c LW
        S.R10 = S.mem[(S.R11 + (28))] or 0
        -- 0x0004af20 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x0004af24 SW
        S.mem[(S.R14 + (16))] = S.R15
        -- 0x0004af28 SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x0004af2c BEQ
        if S.R10 == S.R12 then S.pc = 0x4af38 else S.pc = 0x4af30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4af08] = 10

EsoDoom.AotBlocks[0x4af30] = function(S)
        -- 0x0004af30 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004af34 JAL
        S.pc = 0x4aeb8
        return
end
EsoDoom.AotBlockInsnCounts[0x4af30] = 2

EsoDoom.AotBlocks[0x4af38] = function(S)
        -- 0x0004af38 SW
        S.mem[(S.R11 + (28))] = S.R14
        -- 0x0004af3c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004af40 JAL
        S.pc = 0x4aeb8
        return
end
EsoDoom.AotBlockInsnCounts[0x4af38] = 3

EsoDoom.AotBlocks[0x4af44] = function(S)
        -- 0x0004af44 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0004af48 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0004af4c LW
        S.R15 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004af50 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0004af54 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0004af58 LW
        S.R8 = S.mem[(S.R15 + (28))] or 0
        -- 0x0004af5c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0004af60 ADDI
        S.R20 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x0004af64 LW
        S.R19 = S.mem[(S.R8 + (20))] or 0
        -- 0x0004af68 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0004af6c SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x0004af70 LW
        S.R14 = S.mem[(S.R19 + (8))] or 0
        -- 0x0004af74 ANDI
        S.R20 = EsoDoom.BitAnd(S.R20, 0xfffffffc)
        -- 0x0004af78 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0004af7c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0004af80 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0004af84 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0004af88 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0004af8c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004af90 ADDI
        S.R20 = BitAnd((S.R20 + (24)), 0xFFFFFFFF)
        -- 0x0004af94 ADDI
        S.R25 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004af98 ADDI
        S.R23 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004af9c BNE
        if S.R14 ~= S.R15 then S.pc = 0x4afa8 else S.pc = 0x4afa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4af44] = 23

EsoDoom.AotBlocks[0x4afa0] = function(S)
        -- 0x0004afa0 ADDI
        S.R8 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004afa4 LW
        S.R19 = S.mem[(S.R19 + (20))] or 0
        -- 0x0004afa8 LUI
        S.R22 = 0x6a000
        -- 0x0004afac ADDI
        S.R22 = BitAnd((S.R22 + (1068)), 0xFFFFFFFF)
        -- 0x0004afb0 ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004afb4 ADDI
        S.R18 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004afb8 ADDI
        S.R21 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004afbc BEQ
        if S.R8 == S.R19 then S.pc = 0x4b09c else S.pc = 0x4afc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4afa0] = 8

EsoDoom.AotBlocks[0x4afa8] = function(S)
        -- 0x0004afa8 LUI
        S.R22 = 0x6a000
        -- 0x0004afac ADDI
        S.R22 = BitAnd((S.R22 + (1068)), 0xFFFFFFFF)
        -- 0x0004afb0 ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004afb4 ADDI
        S.R18 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004afb8 ADDI
        S.R21 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004afbc BEQ
        if S.R8 == S.R19 then S.pc = 0x4b09c else S.pc = 0x4afc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4afa8] = 6

EsoDoom.AotBlocks[0x4afbc] = function(S)
        -- 0x0004afbc BEQ
        if S.R8 == S.R19 then S.pc = 0x4b09c else S.pc = 0x4afc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4afbc] = 1

EsoDoom.AotBlocks[0x4afc0] = function(S)
        -- 0x0004afc0 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004afc4 BEQ
        if S.R15 == S.R18 then S.pc = 0x4b07c else S.pc = 0x4afc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4afc0] = 2

EsoDoom.AotBlocks[0x4afc8] = function(S)
        -- 0x0004afc8 BLT
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4b084 else S.pc = 0x4afcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4afc8] = 1

EsoDoom.AotBlocks[0x4afcc] = function(S)
        -- 0x0004afcc LW
        S.R8 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004afd0 ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004afd4 LW
        S.R15 = S.mem[(S.R9 + (8))] or 0
        -- 0x0004afd8 BNE
        if S.R15 ~= S.R18 then S.pc = 0x4afbc else S.pc = 0x4afdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4afcc] = 4

EsoDoom.AotBlocks[0x4afd4] = function(S)
        -- 0x0004afd4 LW
        S.R15 = S.mem[(S.R9 + (8))] or 0
        -- 0x0004afd8 BNE
        if S.R15 ~= S.R18 then S.pc = 0x4afbc else S.pc = 0x4afdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4afd4] = 2

EsoDoom.AotBlocks[0x4afdc] = function(S)
        -- 0x0004afdc LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0004afe0 BLT
        do local a = S.R15; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4afbc else S.pc = 0x4afe4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4afdc] = 2

EsoDoom.AotBlocks[0x4afe4] = function(S)
        -- 0x0004afe4 SUB
        S.R15 = BitAnd((S.R15 - S.R20), 0xFFFFFFFF)
        -- 0x0004afe8 ADDI
        S.R14 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0004afec BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b018 else S.pc = 0x4aff0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4afe4] = 3

EsoDoom.AotBlocks[0x4aff0] = function(S)
        -- 0x0004aff0 LW
        S.R13 = S.mem[(S.R9 + (16))] or 0
        -- 0x0004aff4 ADD
        S.R14 = BitAnd((S.R9 + S.R20), 0xFFFFFFFF)
        -- 0x0004aff8 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0004affc SW
        S.mem[(S.R14 + (16))] = S.R13
        -- 0x0004b000 SW
        S.mem[(S.R14 + (8))] = S.R18
        -- 0x0004b004 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x0004b008 SW
        S.mem[(S.R14 + (20))] = S.R9
        -- 0x0004b00c SW
        S.mem[(S.R13 + (20))] = S.R14
        -- 0x0004b010 SW
        S.mem[(S.R9 + (16))] = S.R14
        -- 0x0004b014 SW
        S.mem[(S.R9 + (0))] = S.R20
        -- 0x0004b018 ADDI
        S.R8 = BitAnd((S.R9 + (24)), 0xFFFFFFFF)
        -- 0x0004b01c BEQ
        if S.R23 == S.R0 then S.pc = 0x4b0ac else S.pc = 0x4b020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aff0] = 12

EsoDoom.AotBlocks[0x4b018] = function(S)
        -- 0x0004b018 ADDI
        S.R8 = BitAnd((S.R9 + (24)), 0xFFFFFFFF)
        -- 0x0004b01c BEQ
        if S.R23 == S.R0 then S.pc = 0x4b0ac else S.pc = 0x4b020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b018] = 2

EsoDoom.AotBlocks[0x4b020] = function(S)
        -- 0x0004b020 SW
        S.mem[(S.R9 + (4))] = S.R23
        -- 0x0004b024 SW
        S.mem[(S.R9 + (8))] = S.R25
        -- 0x0004b028 SW
        S.mem[(S.R23 + (0))] = S.R8
        -- 0x0004b02c LW
        S.R14 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004b030 LW
        S.R13 = S.mem[(S.R9 + (16))] or 0
        -- 0x0004b034 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004b038 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004b03c LUI
        S.R15 = 0x1d5000
        -- 0x0004b040 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004b044 SW
        S.mem[(S.R14 + (28))] = S.R13
        -- 0x0004b048 ADDI
        S.R15 = BitAnd((S.R15 + (-1519)), 0xFFFFFFFF)
        -- 0x0004b04c SW
        S.mem[(S.R9 + (12))] = S.R15
        -- 0x0004b050 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004b054 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004b058 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b05c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004b060 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004b064 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004b068 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b06c LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004b070 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004b074 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004b078 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b020] = 23

EsoDoom.AotBlocks[0x4b02c] = function(S)
        -- 0x0004b02c LW
        S.R14 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004b030 LW
        S.R13 = S.mem[(S.R9 + (16))] or 0
        -- 0x0004b034 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004b038 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004b03c LUI
        S.R15 = 0x1d5000
        -- 0x0004b040 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004b044 SW
        S.mem[(S.R14 + (28))] = S.R13
        -- 0x0004b048 ADDI
        S.R15 = BitAnd((S.R15 + (-1519)), 0xFFFFFFFF)
        -- 0x0004b04c SW
        S.mem[(S.R9 + (12))] = S.R15
        -- 0x0004b050 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004b054 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004b058 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b05c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004b060 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004b064 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004b068 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b06c LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004b070 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004b074 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004b078 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b02c] = 20

EsoDoom.AotBlocks[0x4b07c] = function(S)
        -- 0x0004b07c LW
        S.R8 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004b080 JAL
        S.pc = 0x4afd4
        return
end
EsoDoom.AotBlockInsnCounts[0x4b07c] = 2

EsoDoom.AotBlocks[0x4b084] = function(S)
        -- 0x0004b084 ADDI
        S.R10 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0004b088 LW
        S.R8 = S.mem[(S.R9 + (20))] or 0
        -- 0x0004b08c JAL
        S.R1 = 0x4b090
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x4b084] = 3

EsoDoom.AotBlocks[0x4b090] = function(S)
        -- 0x0004b090 LW
        S.R9 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004b094 LW
        S.R8 = S.mem[(S.R9 + (16))] or 0
        -- 0x0004b098 JAL
        S.pc = 0x4afd4
        return
end
EsoDoom.AotBlockInsnCounts[0x4b090] = 3

EsoDoom.AotBlocks[0x4b09c] = function(S)
        -- 0x0004b09c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004b0a0 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004b0a4 JAL
        S.R1 = 0x4b0a8
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4b09c] = 3

EsoDoom.AotBlocks[0x4b0a8] = function(S)
        -- 0x0004b0a8 JAL
        S.pc = 0x4afc0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b0a8] = 1

EsoDoom.AotBlocks[0x4b0ac] = function(S)
        -- 0x0004b0ac ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004b0b0 BLT
        do local a = S.R15; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4b0c0 else S.pc = 0x4b0b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b0ac] = 2

EsoDoom.AotBlocks[0x4b0b4] = function(S)
        -- 0x0004b0b4 SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x0004b0b8 SW
        S.mem[(S.R9 + (8))] = S.R25
        -- 0x0004b0bc JAL
        S.pc = 0x4b02c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b0b4] = 3

EsoDoom.AotBlocks[0x4b0c0] = function(S)
        -- 0x0004b0c0 LUI
        S.R10 = 0x6a000
        -- 0x0004b0c4 ADDI
        S.R10 = BitAnd((S.R10 + (1112)), 0xFFFFFFFF)
        -- 0x0004b0c8 JAL
        S.R1 = 0x4b0cc
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4b0c0] = 3

EsoDoom.AotBlocks[0x4b0cc] = function(S)
        -- 0x0004b0cc SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x0004b0d0 SW
        S.mem[(S.R9 + (8))] = S.R25
        -- 0x0004b0d4 JAL
        S.pc = 0x4b02c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b0cc] = 3

EsoDoom.AotBlocks[0x4b0d8] = function(S)
        -- 0x0004b0d8 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0004b0dc SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0004b0e0 LW
        S.R14 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004b0e4 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0004b0e8 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0004b0ec LW
        S.R8 = S.mem[(S.R14 + (20))] or 0
        -- 0x0004b0f0 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0004b0f4 BEQ
        if S.R8 == S.R14 then S.pc = 0x4b12c else S.pc = 0x4b0f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b0d8] = 8

EsoDoom.AotBlocks[0x4b0f8] = function(S)
        -- 0x0004b0f8 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0004b0fc SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0004b100 ADDI
        S.R9 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004b104 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b108 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004b10c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004b110 LW
        S.R8 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004b114 BEQ
        if S.R15 == S.R9 then S.pc = 0x4b120 else S.pc = 0x4b118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b0f8] = 8

EsoDoom.AotBlocks[0x4b108] = function(S)
        -- 0x0004b108 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004b10c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004b110 LW
        S.R8 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004b114 BEQ
        if S.R15 == S.R9 then S.pc = 0x4b120 else S.pc = 0x4b118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b108] = 4

EsoDoom.AotBlocks[0x4b118] = function(S)
        -- 0x0004b118 BLT
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4b120 else S.pc = 0x4b11c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b118] = 1

EsoDoom.AotBlocks[0x4b11c] = function(S)
        -- 0x0004b11c BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b140 else S.pc = 0x4b120 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b11c] = 1

EsoDoom.AotBlocks[0x4b120] = function(S)
        -- 0x0004b120 BNE
        if S.R8 ~= S.R14 then S.pc = 0x4b108 else S.pc = 0x4b124 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b120] = 1

EsoDoom.AotBlocks[0x4b124] = function(S)
        -- 0x0004b124 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004b128 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004b12c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004b130 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004b134 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b138 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004b13c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b124] = 7

EsoDoom.AotBlocks[0x4b12c] = function(S)
        -- 0x0004b12c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004b130 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004b134 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b138 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004b13c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b12c] = 5

EsoDoom.AotBlocks[0x4b140] = function(S)
        -- 0x0004b140 ADDI
        S.R10 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x0004b144 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004b148 JAL
        S.R1 = 0x4b14c
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x4b140] = 3

EsoDoom.AotBlocks[0x4b14c] = function(S)
        -- 0x0004b14c LW
        S.R14 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004b150 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b154 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0004b158 BNE
        if S.R8 ~= S.R14 then S.pc = 0x4b108 else S.pc = 0x4b15c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b14c] = 4

EsoDoom.AotBlocks[0x4b15c] = function(S)
        -- 0x0004b15c JAL
        S.pc = 0x4b124
        return
end
EsoDoom.AotBlockInsnCounts[0x4b15c] = 1

EsoDoom.AotBlocks[0x4b160] = function(S)
        -- 0x0004b160 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004b164 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0004b168 LW
        S.R15 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004b16c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004b170 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004b174 LW
        S.R8 = S.mem[(S.R15 + (20))] or 0
        -- 0x0004b178 ADDI
        S.R14 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0004b17c LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004b180 BEQ
        if S.R15 == S.R14 then S.pc = 0x4b22c else S.pc = 0x4b184 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b160] = 9

EsoDoom.AotBlocks[0x4b184] = function(S)
        -- 0x0004b184 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0004b188 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0004b18c LUI
        S.R18 = 0x6a000
        -- 0x0004b190 LUI
        S.R19 = 0x6a000
        -- 0x0004b194 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004b198 ADDI
        S.R19 = BitAnd((S.R19 + (1164)), 0xFFFFFFFF)
        -- 0x0004b19c ADDI
        S.R18 = BitAnd((S.R18 + (1220)), 0xFFFFFFFF)
        -- 0x0004b1a0 ADDI
        S.R9 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004b1a4 JAL
        S.pc = 0x4b1bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4b184] = 9

EsoDoom.AotBlocks[0x4b1a8] = function(S)
        -- 0x0004b1a8 LW
        S.R14 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004b1ac LW
        S.R15 = S.mem[(S.R13 + (16))] or 0
        -- 0x0004b1b0 ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b1b4 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0004b1b8 BEQ
        if S.R15 == S.R14 then S.pc = 0x4b220 else S.pc = 0x4b1bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b1a8] = 5

EsoDoom.AotBlocks[0x4b1bc] = function(S)
        -- 0x0004b1bc LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004b1c0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004b1c4 ADD
        S.R14 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x0004b1c8 BEQ
        if S.R15 == S.R14 then S.pc = 0x4b1d4 else S.pc = 0x4b1cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b1bc] = 4

EsoDoom.AotBlocks[0x4b1cc] = function(S)
        -- 0x0004b1cc JAL
        S.R1 = 0x4b1d0
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4b1cc] = 1

EsoDoom.AotBlocks[0x4b1d0] = function(S)
        -- 0x0004b1d0 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004b1d4 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x0004b1d8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004b1dc ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b1e0 BEQ
        if S.R14 == S.R8 then S.pc = 0x4b1ec else S.pc = 0x4b1e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b1d0] = 5

EsoDoom.AotBlocks[0x4b1d4] = function(S)
        -- 0x0004b1d4 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x0004b1d8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004b1dc ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b1e0 BEQ
        if S.R14 == S.R8 then S.pc = 0x4b1ec else S.pc = 0x4b1e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b1d4] = 4

EsoDoom.AotBlocks[0x4b1e4] = function(S)
        -- 0x0004b1e4 JAL
        S.R1 = 0x4b1e8
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4b1e4] = 1

EsoDoom.AotBlocks[0x4b1e8] = function(S)
        -- 0x0004b1e8 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004b1ec LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004b1f0 BNE
        if S.R15 ~= S.R9 then S.pc = 0x4b1a8 else S.pc = 0x4b1f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b1e8] = 3

EsoDoom.AotBlocks[0x4b1ec] = function(S)
        -- 0x0004b1ec LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004b1f0 BNE
        if S.R15 ~= S.R9 then S.pc = 0x4b1a8 else S.pc = 0x4b1f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b1ec] = 2

EsoDoom.AotBlocks[0x4b1f4] = function(S)
        -- 0x0004b1f4 LW
        S.R15 = S.mem[(S.R13 + (8))] or 0
        -- 0x0004b1f8 BNE
        if S.R15 ~= S.R9 then S.pc = 0x4b1a8 else S.pc = 0x4b1fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b1f4] = 2

EsoDoom.AotBlocks[0x4b1fc] = function(S)
        -- 0x0004b1fc LUI
        S.R10 = 0x6a000
        -- 0x0004b200 ADDI
        S.R10 = BitAnd((S.R10 + (1276)), 0xFFFFFFFF)
        -- 0x0004b204 JAL
        S.R1 = 0x4b208
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4b1fc] = 3

EsoDoom.AotBlocks[0x4b208] = function(S)
        -- 0x0004b208 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004b20c LW
        S.R14 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004b210 LW
        S.R15 = S.mem[(S.R13 + (16))] or 0
        -- 0x0004b214 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0004b218 ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b21c BNE
        if S.R15 ~= S.R14 then S.pc = 0x4b1bc else S.pc = 0x4b220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b208] = 6

EsoDoom.AotBlocks[0x4b220] = function(S)
        -- 0x0004b220 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004b224 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004b228 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b22c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b230 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004b234 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004b238 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004b23c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b220] = 8

EsoDoom.AotBlocks[0x4b22c] = function(S)
        -- 0x0004b22c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b230 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004b234 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004b238 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004b23c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b22c] = 5

EsoDoom.AotBlocks[0x4b240] = function(S)
        -- 0x0004b240 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b244 LW
        S.R10 = S.mem[(S.R10 + (-12))] or 0
        -- 0x0004b248 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004b24c LUI
        S.R15 = 0x1d5000
        -- 0x0004b250 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004b254 ADDI
        S.R15 = BitAnd((S.R15 + (-1519)), 0xFFFFFFFF)
        -- 0x0004b258 ADDI
        S.R16 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004b25c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004b260 BEQ
        if S.R10 == S.R15 then S.pc = 0x4b294 else S.pc = 0x4b264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b240] = 9

EsoDoom.AotBlocks[0x4b264] = function(S)
        -- 0x0004b264 LUI
        S.R10 = 0x6a000
        -- 0x0004b268 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b26c ADDI
        S.R10 = BitAnd((S.R10 + (1320)), 0xFFFFFFFF)
        -- 0x0004b270 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0004b274 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0004b278 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x0004b27c SW
        S.mem[(S.R2 + (0))] = S.R11
        -- 0x0004b280 JAL
        S.R1 = 0x4b284
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4b264] = 8

EsoDoom.AotBlocks[0x4b284] = function(S)
        -- 0x0004b284 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b288 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004b28c LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004b290 LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004b294 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004b298 BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b2a4 else S.pc = 0x4b29c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b284] = 6

EsoDoom.AotBlocks[0x4b294] = function(S)
        -- 0x0004b294 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004b298 BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b2a4 else S.pc = 0x4b29c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b294] = 2

EsoDoom.AotBlocks[0x4b29c] = function(S)
        -- 0x0004b29c LW
        S.R15 = S.mem[(S.R14 + (-20))] or 0
        -- 0x0004b2a0 BEQ
        if S.R15 == S.R0 then S.pc = 0x4b2b4 else S.pc = 0x4b2a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b29c] = 2

EsoDoom.AotBlocks[0x4b2a4] = function(S)
        -- 0x0004b2a4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b2a8 SW
        S.mem[(S.R14 + (-16))] = S.R16
        -- 0x0004b2ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004b2b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b2a4] = 4

EsoDoom.AotBlocks[0x4b2b4] = function(S)
        -- 0x0004b2b4 LUI
        S.R10 = 0x6a000
        -- 0x0004b2b8 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b2bc ADDI
        S.R10 = BitAnd((S.R10 + (1364)), 0xFFFFFFFF)
        -- 0x0004b2c0 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x0004b2c4 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x0004b2c8 JAL
        S.R1 = 0x4b2cc
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4b2b4] = 6

EsoDoom.AotBlocks[0x4b2cc] = function(S)
        -- 0x0004b2cc LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004b2d0 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004b2d4 JAL
        S.pc = 0x4b2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4b2cc] = 3

EsoDoom.AotBlocks[0x4b2d8] = function(S)
        -- 0x0004b2d8 LW
        S.R13 = S.mem[(S.R10 + (-12))] or 0
        -- 0x0004b2dc LUI
        S.R14 = 0x1d5000
        -- 0x0004b2e0 ADDI
        S.R14 = BitAnd((S.R14 + (-1519)), 0xFFFFFFFF)
        -- 0x0004b2e4 BNE
        if S.R13 ~= S.R14 then S.pc = 0x4b2f4 else S.pc = 0x4b2e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b2d8] = 4

EsoDoom.AotBlocks[0x4b2e8] = function(S)
        -- 0x0004b2e8 SW
        S.mem[(S.R10 + (-20))] = S.R11
        -- 0x0004b2ec SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x0004b2f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b2e8] = 3

EsoDoom.AotBlocks[0x4b2f4] = function(S)
        -- 0x0004b2f4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004b2f8 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004b2fc LUI
        S.R10 = 0x6a000
        -- 0x0004b300 ADDI
        S.R10 = BitAnd((S.R10 + (1428)), 0xFFFFFFFF)
        -- 0x0004b304 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004b308 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004b30c JAL
        S.R1 = 0x4b310
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4b2f4] = 7

EsoDoom.AotBlocks[0x4b310] = function(S)
        -- 0x0004b310 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b314 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004b318 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b31c SW
        S.mem[(S.R15 + (-20))] = S.R11
        -- 0x0004b320 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0004b324 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004b328 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b310] = 7

EsoDoom.AotBlocks[0x4b32c] = function(S)
        -- 0x0004b32c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0004b330 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0004b334 LUI
        S.R18 = 0x7c000
        -- 0x0004b338 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0004b33c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0004b340 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0004b344 ADDI
        S.R18 = BitAnd((S.R18 + (-844)), 0xFFFFFFFF)
        -- 0x0004b348 ADDI
        S.R8 = BitAnd((S.R0 + (182)), 0xFFFFFFFF)
        -- 0x0004b34c ADDI
        S.R11 = BitAnd((S.R2 + (7)), 0xFFFFFFFF)
        -- 0x0004b350 ADDI
        S.R10 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x0004b354 JAL
        S.R1 = 0x4b358
        S.pc = 0x4b7ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4b32c] = 11

EsoDoom.AotBlocks[0x4b34c] = function(S)
        -- 0x0004b34c ADDI
        S.R11 = BitAnd((S.R2 + (7)), 0xFFFFFFFF)
        -- 0x0004b350 ADDI
        S.R10 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x0004b354 JAL
        S.R1 = 0x4b358
        S.pc = 0x4b7ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4b34c] = 3

EsoDoom.AotBlocks[0x4b358] = function(S)
        -- 0x0004b358 BEQ
        if S.R10 == S.R0 then S.pc = 0x4b3a8 else S.pc = 0x4b35c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b358] = 1

EsoDoom.AotBlocks[0x4b35c] = function(S)
        -- 0x0004b35c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004b360 LBU
        do local a = S.R2 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b364 BEQ
        if S.R14 == S.R0 then S.pc = 0x4b3f8 else S.pc = 0x4b368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b35c] = 3

EsoDoom.AotBlocks[0x4b368] = function(S)
        -- 0x0004b368 LW
        S.R14 = S.mem[(S.R3 + (736))] or 0
        -- 0x0004b36c BEQ
        if S.R15 == S.R8 then S.pc = 0x4b418 else S.pc = 0x4b370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b368] = 2

EsoDoom.AotBlocks[0x4b370] = function(S)
        -- 0x0004b370 SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0004b374 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0004b378 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b43c else S.pc = 0x4b37c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b370] = 3

EsoDoom.AotBlocks[0x4b37c] = function(S)
        -- 0x0004b37c SLLI
        S.R14 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0004b380 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 24), 0xFFFFFFFF)
        -- 0x0004b384 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4b474 else S.pc = 0x4b388 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b37c] = 3

EsoDoom.AotBlocks[0x4b388] = function(S)
        -- 0x0004b388 ADD
        S.R14 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0004b38c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b390 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0004b394 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4b430 else S.pc = 0x4b398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b388] = 4

EsoDoom.AotBlocks[0x4b390] = function(S)
        -- 0x0004b390 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0004b394 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4b430 else S.pc = 0x4b398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b390] = 2

EsoDoom.AotBlocks[0x4b398] = function(S)
        -- 0x0004b398 ADDI
        S.R11 = BitAnd((S.R2 + (7)), 0xFFFFFFFF)
        -- 0x0004b39c ADDI
        S.R10 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x0004b3a0 JAL
        S.R1 = 0x4b3a4
        S.pc = 0x4b7ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4b398] = 3

EsoDoom.AotBlocks[0x4b3a4] = function(S)
        -- 0x0004b3a4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4b35c else S.pc = 0x4b3a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b3a4] = 1

EsoDoom.AotBlocks[0x4b3a8] = function(S)
        -- 0x0004b3a8 JAL
        S.R1 = 0x4b3ac
        S.pc = 0x4b834
        return
end
EsoDoom.AotBlockInsnCounts[0x4b3a8] = 1

EsoDoom.AotBlocks[0x4b3ac] = function(S)
        -- 0x0004b3ac JAL
        S.R1 = 0x4b3b0
        S.pc = 0x4b848
        return
end
EsoDoom.AotBlockInsnCounts[0x4b3ac] = 1

EsoDoom.AotBlocks[0x4b3b0] = function(S)
        -- 0x0004b3b0 JAL
        S.R1 = 0x4b3b4
        S.pc = 0x4b85c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b3b0] = 1

EsoDoom.AotBlocks[0x4b3b4] = function(S)
        -- 0x0004b3b4 LW
        S.R15 = S.mem[(S.R3 + (732))] or 0
        -- 0x0004b3b8 ANDI
        S.R8 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x0004b3bc BEQ
        if S.R15 == S.R8 then S.pc = 0x4b3e0 else S.pc = 0x4b3c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b3b4] = 3

EsoDoom.AotBlocks[0x4b3c0] = function(S)
        -- 0x0004b3c0 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004b3c4 ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x0004b3c8 SW
        S.mem[(S.R2 + (16))] = S.R8
        -- 0x0004b3cc SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0004b3d0 SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x0004b3d4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004b3d8 JAL
        S.R1 = 0x4b3dc
        S.pc = 0x12738
        return
end
EsoDoom.AotBlockInsnCounts[0x4b3c0] = 7

EsoDoom.AotBlocks[0x4b3dc] = function(S)
        -- 0x0004b3dc SW
        S.mem[(S.R3 + (732))] = S.R8
        -- 0x0004b3e0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004b3e4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004b3e8 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004b3ec LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004b3f0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004b3f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b3dc] = 7

EsoDoom.AotBlocks[0x4b3e0] = function(S)
        -- 0x0004b3e0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004b3e4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004b3e8 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004b3ec LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004b3f0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004b3f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b3e0] = 6

EsoDoom.AotBlocks[0x4b3f8] = function(S)
        -- 0x0004b3f8 ADDI
        S.R14 = BitAnd((S.R0 + (182)), 0xFFFFFFFF)
        -- 0x0004b3fc BEQ
        if S.R15 == S.R14 then S.pc = 0x4b444 else S.pc = 0x4b400 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b3f8] = 2

EsoDoom.AotBlocks[0x4b400] = function(S)
        -- 0x0004b400 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b404 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0004b408 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0004b40c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004b410 BEQ
        if S.R15 == S.R0 then S.pc = 0x4b3a8 else S.pc = 0x4b414 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b400] = 5

EsoDoom.AotBlocks[0x4b414] = function(S)
        -- 0x0004b414 JAL
        S.pc = 0x4b460
        return
end
EsoDoom.AotBlockInsnCounts[0x4b414] = 1

EsoDoom.AotBlocks[0x4b418] = function(S)
        -- 0x0004b418 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004b41c SW
        S.mem[(S.R3 + (736))] = S.R14
        -- 0x0004b420 SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0004b424 SW
        S.mem[(S.R2 + (16))] = S.R8
        -- 0x0004b428 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b46c else S.pc = 0x4b42c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b418] = 5

EsoDoom.AotBlocks[0x4b42c] = function(S)
        -- 0x0004b42c SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0004b430 ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x0004b434 JAL
        S.R1 = 0x4b438
        S.pc = 0x12738
        return
end
EsoDoom.AotBlockInsnCounts[0x4b42c] = 3

EsoDoom.AotBlocks[0x4b430] = function(S)
        -- 0x0004b430 ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x0004b434 JAL
        S.R1 = 0x4b438
        S.pc = 0x12738
        return
end
EsoDoom.AotBlockInsnCounts[0x4b430] = 2

EsoDoom.AotBlocks[0x4b438] = function(S)
        -- 0x0004b438 JAL
        S.pc = 0x4b34c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b438] = 1

EsoDoom.AotBlocks[0x4b43c] = function(S)
        -- 0x0004b43c ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b440 JAL
        S.pc = 0x4b390
        return
end
EsoDoom.AotBlockInsnCounts[0x4b43c] = 2

EsoDoom.AotBlocks[0x4b444] = function(S)
        -- 0x0004b444 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0004b448 LW
        S.R15 = S.mem[(S.R3 + (736))] or 0
        -- 0x0004b44c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b450 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0004b454 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004b458 SW
        S.mem[(S.R3 + (736))] = S.R15
        -- 0x0004b45c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0004b460 ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x0004b464 JAL
        S.R1 = 0x4b468
        S.pc = 0x12738
        return
end
EsoDoom.AotBlockInsnCounts[0x4b444] = 9

EsoDoom.AotBlocks[0x4b460] = function(S)
        -- 0x0004b460 ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x0004b464 JAL
        S.R1 = 0x4b468
        S.pc = 0x12738
        return
end
EsoDoom.AotBlockInsnCounts[0x4b460] = 2

EsoDoom.AotBlocks[0x4b468] = function(S)
        -- 0x0004b468 JAL
        S.pc = 0x4b3a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4b468] = 1

EsoDoom.AotBlocks[0x4b46c] = function(S)
        -- 0x0004b46c SW
        S.mem[(S.R2 + (20))] = S.R8
        -- 0x0004b470 JAL
        S.pc = 0x4b430
        return
end
EsoDoom.AotBlockInsnCounts[0x4b46c] = 2

EsoDoom.AotBlocks[0x4b474] = function(S)
        -- 0x0004b474 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b478 JAL
        S.pc = 0x4b390
        return
end
EsoDoom.AotBlockInsnCounts[0x4b474] = 2

EsoDoom.AotBlocks[0x4b47c] = function(S)
        -- 0x0004b47c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b47c] = 1

EsoDoom.AotBlocks[0x4b480] = function(S)
        -- 0x0004b480 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004b484 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004b488 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004b48c SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0004b490 ADDI
        S.R9 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0004b494 ADDI
        S.R18 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x0004b498 LUI
        S.R16 = 0x4cc000
        -- 0x0004b49c LUI
        S.R8 = 0x4cc000
        -- 0x0004b4a0 LUI
        S.R10 = 0x6a000
        -- 0x0004b4a4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004b4a8 ADDI
        S.R8 = BitAnd((S.R8 + (-512)), 0xFFFFFFFF)
        -- 0x0004b4ac ADDI
        S.R16 = BitAnd((S.R16 + (-492)), 0xFFFFFFFF)
        -- 0x0004b4b0 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004b4b4 ADDI
        S.R14 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004b4b8 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004b4bc ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004b4c0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004b4c4 ADDI
        S.R10 = BitAnd((S.R10 + (1484)), 0xFFFFFFFF)
        -- 0x0004b4c8 SW
        S.mem[(S.R8 + (16))] = S.R15
        -- 0x0004b4cc SW
        S.mem[(S.R16 + (0))] = S.R0
        -- 0x0004b4d0 SW
        S.mem[(S.R16 + (4))] = S.R0
        -- 0x0004b4d4 SW
        S.mem[(S.R16 + (8))] = S.R0
        -- 0x0004b4d8 SW
        S.mem[(S.R16 + (12))] = S.R0
        -- 0x0004b4dc SW
        S.mem[(S.R16 + (16))] = S.R0
        -- 0x0004b4e0 SW
        S.mem[(S.R16 + (20))] = S.R0
        -- 0x0004b4e4 SW
        S.mem[(S.R16 + (24))] = S.R0
        -- 0x0004b4e8 SW
        S.mem[(S.R16 + (28))] = S.R0
        -- 0x0004b4ec SW
        S.mem[(S.R8 + (0))] = S.R9
        -- 0x0004b4f0 SW
        S.mem[(S.R8 + (8))] = S.R9
        -- 0x0004b4f4 SW
        S.mem[(S.R8 + (4))] = S.R18
        -- 0x0004b4f8 SW
        S.mem[(S.R8 + (12))] = S.R18
        -- 0x0004b4fc JAL
        S.R1 = 0x4b500
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x4b480] = 32

EsoDoom.AotBlocks[0x4b500] = function(S)
        -- 0x0004b500 LW
        S.R15 = S.mem[(S.R8 + (44))] or 0
        -- 0x0004b504 LW
        S.R17 = S.mem[(S.R8 + (36))] or 0
        -- 0x0004b508 LW
        S.R16 = S.mem[(S.R8 + (28))] or 0
        -- 0x0004b50c SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0004b510 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x0004b514 LW
        S.R14 = S.mem[(S.R8 + (48))] or 0
        -- 0x0004b518 LW
        S.R13 = S.mem[(S.R8 + (40))] or 0
        -- 0x0004b51c LW
        S.R12 = S.mem[(S.R8 + (32))] or 0
        -- 0x0004b520 LW
        S.R11 = S.mem[(S.R8 + (24))] or 0
        -- 0x0004b524 LUI
        S.R10 = 0x6a000
        -- 0x0004b528 ADDI
        S.R10 = BitAnd((S.R10 + (1576)), 0xFFFFFFFF)
        -- 0x0004b52c JAL
        S.R1 = 0x4b530
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x4b500] = 12

EsoDoom.AotBlocks[0x4b530] = function(S)
        -- 0x0004b530 LUI
        S.R10 = 0x6a000
        -- 0x0004b534 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004b538 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004b53c ADDI
        S.R10 = BitAnd((S.R10 + (1680)), 0xFFFFFFFF)
        -- 0x0004b540 JAL
        S.R1 = 0x4b544
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x4b530] = 5

EsoDoom.AotBlocks[0x4b544] = function(S)
        -- 0x0004b544 LUI
        S.R10 = 0x6a000
        -- 0x0004b548 ADDI
        S.R10 = BitAnd((S.R10 + (1732)), 0xFFFFFFFF)
        -- 0x0004b54c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b550 JAL
        S.R1 = 0x4b554
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x4b544] = 4

EsoDoom.AotBlocks[0x4b554] = function(S)
        -- 0x0004b554 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4b5dc else S.pc = 0x4b558 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b554] = 1

EsoDoom.AotBlocks[0x4b558] = function(S)
        -- 0x0004b558 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004b55c LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004b560 LUI
        S.R13 = 0xccccd000
        -- 0x0004b564 ADDI
        S.R13 = BitAnd((S.R13 + (-819)), 0xFFFFFFFF)
        -- 0x0004b568 LUI
        S.R14 = 0x51eb8000
        -- 0x0004b56c MULHU
        S.R11 = math.floor((S.R11 * S.R13) / 0x100000000)
        -- 0x0004b570 ADDI
        S.R14 = BitAnd((S.R14 + (1311)), 0xFFFFFFFF)
        -- 0x0004b574 MULHU
        S.R15 = math.floor((S.R15 * S.R14) / 0x100000000)
        -- 0x0004b578 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 8), 0xFFFFFFFF)
        -- 0x0004b57c SW
        S.mem[(S.R3 + (-1344))] = S.R11
        -- 0x0004b580 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x0004b584 BLTU
        if S.R15 < S.R11 then S.pc = 0x4b5d0 else S.pc = 0x4b588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b558] = 12

EsoDoom.AotBlocks[0x4b588] = function(S)
        -- 0x0004b588 LUI
        S.R10 = 0x6a000
        -- 0x0004b58c ADDI
        S.R10 = BitAnd((S.R10 + (1780)), 0xFFFFFFFF)
        -- 0x0004b590 JAL
        S.R1 = 0x4b594
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x4b588] = 3

EsoDoom.AotBlocks[0x4b594] = function(S)
        -- 0x0004b594 LUI
        S.R10 = 0x10000
        -- 0x0004b598 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b59c ADDI
        S.R10 = BitAnd((S.R10 + (-1536)), 0xFFFFFFFF)
        -- 0x0004b5a0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b5a4 JAL
        S.R1 = 0x4b5a8
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x4b594] = 5

EsoDoom.AotBlocks[0x4b5a8] = function(S)
        -- 0x0004b5a8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004b5ac LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b5b0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004b5b4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004b5b8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b5bc SW
        S.mem[(S.R3 + (752))] = S.R10
        -- 0x0004b5c0 SW
        S.mem[(S.R3 + (764))] = S.R10
        -- 0x0004b5c4 SW
        S.mem[(S.R3 + (744))] = S.R14
        -- 0x0004b5c8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004b5cc JAL
        S.pc = 0x4b47c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b5a8] = 10

EsoDoom.AotBlocks[0x4b5d0] = function(S)
        -- 0x0004b5d0 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b5d4 SW
        S.mem[(S.R3 + (-1344))] = S.R15
        -- 0x0004b5d8 JAL
        S.pc = 0x4b588
        return
end
EsoDoom.AotBlockInsnCounts[0x4b5d0] = 3

EsoDoom.AotBlocks[0x4b5dc] = function(S)
        -- 0x0004b5dc LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0004b5e0 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0004b5e4 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0004b5e8 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004b5ec JAL
        S.R1 = 0x4b5f0
        S.pc = 0x4ba64
        return
end
EsoDoom.AotBlockInsnCounts[0x4b5dc] = 5

EsoDoom.AotBlocks[0x4b5f0] = function(S)
        -- 0x0004b5f0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b5f4 LUI
        S.R10 = 0x6a000
        -- 0x0004b5f8 ADDI
        S.R10 = BitAnd((S.R10 + (1744)), 0xFFFFFFFF)
        -- 0x0004b5fc SW
        S.mem[(S.R3 + (-1344))] = S.R11
        -- 0x0004b600 JAL
        S.R1 = 0x4b604
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x4b5f0] = 5

EsoDoom.AotBlocks[0x4b604] = function(S)
        -- 0x0004b604 JAL
        S.pc = 0x4b594
        return
end
EsoDoom.AotBlockInsnCounts[0x4b604] = 1

EsoDoom.AotBlocks[0x4b608] = function(S)
        -- 0x0004b608 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b608] = 1

EsoDoom.AotBlocks[0x4b60c] = function(S)
        -- 0x0004b60c JAL
        S.pc = 0x4b32c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b60c] = 1

EsoDoom.AotBlocks[0x4b610] = function(S)
        -- 0x0004b610 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b610] = 1

EsoDoom.AotBlocks[0x4b614] = function(S)
        -- 0x0004b614 JAL
        S.pc = 0x4b778
        return
end
EsoDoom.AotBlockInsnCounts[0x4b614] = 1

EsoDoom.AotBlocks[0x4b618] = function(S)
        -- 0x0004b618 LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x0004b61c LUI
        S.R12 = 0x10000
        -- 0x0004b620 ADDI
        S.R12 = BitAnd((S.R12 + (-1536)), 0xFFFFFFFF)
        -- 0x0004b624 JAL
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x4b618] = 4

EsoDoom.AotBlocks[0x4b628] = function(S)
        -- 0x0004b628 LW
        S.R14 = S.mem[(S.R3 + (740))] or 0
        -- 0x0004b62c LUI
        S.R15 = 0x6b000
        -- 0x0004b630 ADDI
        S.R15 = BitAnd((S.R15 + (1520)), 0xFFFFFFFF)
        -- 0x0004b634 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0004b638 LUI
        S.R11 = 0x4cc000
        -- 0x0004b63c ADD
        S.R12 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004b640 ADDI
        S.R11 = BitAnd((S.R11 + (-1536)), 0xFFFFFFFF)
        -- 0x0004b644 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b648 ADDI
        S.R16 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x0004b64c SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0004b650 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004b654 SB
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
        -- 0x0004b658 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b65c ADDI
        S.R10 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x0004b660 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004b664 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b668 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b66c SB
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
        -- 0x0004b670 LBU
        do local a = S.R10 + (-2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b674 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b678 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b67c SB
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
        -- 0x0004b680 LBU
        do local a = S.R10 + (-1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b684 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b688 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b68c SB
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
        -- 0x0004b690 BNE
        if S.R14 ~= S.R16 then S.pc = 0x4b64c else S.pc = 0x4b694 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b628] = 27

EsoDoom.AotBlocks[0x4b64c] = function(S)
        -- 0x0004b64c SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0004b650 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004b654 SB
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
        -- 0x0004b658 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b65c ADDI
        S.R10 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x0004b660 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004b664 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b668 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b66c SB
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
        -- 0x0004b670 LBU
        do local a = S.R10 + (-2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b674 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b678 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b67c SB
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
        -- 0x0004b680 LBU
        do local a = S.R10 + (-1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b684 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b688 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b68c SB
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
        -- 0x0004b690 BNE
        if S.R14 ~= S.R16 then S.pc = 0x4b64c else S.pc = 0x4b694 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b64c] = 18

EsoDoom.AotBlocks[0x4b694] = function(S)
        -- 0x0004b694 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b698 SW
        S.mem[(S.R3 + (756))] = S.R14
        -- 0x0004b69c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b694] = 3

EsoDoom.AotBlocks[0x4b6a0] = function(S)
        -- 0x0004b6a0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004b6a4 LUI
        S.R15 = 0x6a000
        -- 0x0004b6a8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004b6ac ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b6b0 ADDI
        S.R10 = BitAnd((S.R15 + (1824)), 0xFFFFFFFF)
        -- 0x0004b6b4 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004b6b8 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0004b6bc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004b6c0 JAL
        S.R1 = 0x4b6c4
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6a0] = 9

EsoDoom.AotBlocks[0x4b6c4] = function(S)
        -- 0x0004b6c4 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b6c8 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004b6cc MUL
        do local a = S.R8; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R8 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004b6d0 MUL
        do local a = S.R11; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004b6d4 MUL
        do local a = S.R12; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004b6d8 ADD
        S.R8 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x0004b6dc ADD
        S.R14 = BitAnd((S.R8 + S.R12), 0xFFFFFFFF)
        -- 0x0004b6e0 BEQ
        if S.R14 == S.R0 then S.pc = 0x4b71c else S.pc = 0x4b6e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6c4] = 8

EsoDoom.AotBlocks[0x4b6e4] = function(S)
        -- 0x0004b6e4 LUI
        S.R13 = 0x80000000
        -- 0x0004b6e8 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0004b6ec ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b6f0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b6f4 ADDI
        S.R12 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x0004b6f8 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b704 else S.pc = 0x4b6fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6e4] = 6

EsoDoom.AotBlocks[0x4b6f8] = function(S)
        -- 0x0004b6f8 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b704 else S.pc = 0x4b6fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6f8] = 1

EsoDoom.AotBlocks[0x4b6fc] = function(S)
        -- 0x0004b6fc ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004b700 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b704 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004b708 BNE
        if S.R15 ~= S.R12 then S.pc = 0x4b6f8 else S.pc = 0x4b70c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6fc] = 4

EsoDoom.AotBlocks[0x4b704] = function(S)
        -- 0x0004b704 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004b708 BNE
        if S.R15 ~= S.R12 then S.pc = 0x4b6f8 else S.pc = 0x4b70c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b704] = 2

EsoDoom.AotBlocks[0x4b70c] = function(S)
        -- 0x0004b70c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b710 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004b714 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004b718 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b70c] = 4

EsoDoom.AotBlocks[0x4b71c] = function(S)
        -- 0x0004b71c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b720 JAL
        S.pc = 0x4b70c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b71c] = 2

EsoDoom.AotBlocks[0x4b724] = function(S)
        -- 0x0004b724 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b724] = 1

EsoDoom.AotBlocks[0x4b728] = function(S)
        -- 0x0004b728 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b728] = 1

EsoDoom.AotBlocks[0x4b72c] = function(S)
        -- 0x0004b72c JAL
        S.pc = 0x4b870
        return
end
EsoDoom.AotBlockInsnCounts[0x4b72c] = 1

EsoDoom.AotBlocks[0x4b730] = function(S)
        -- 0x0004b730 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b730] = 1

EsoDoom.AotBlocks[0x4b734] = function(S)
        -- 0x0004b734 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b734] = 1

EsoDoom.AotBlocks[0x4b738] = function(S)
        -- 0x0004b738 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b738] = 1

EsoDoom.AotBlocks[0x4b73c] = function(S)
        -- 0x0004b73c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b73c] = 1

EsoDoom.AotBlocks[0x4b740] = function(S)
        -- 0x0004b740 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b740] = 1

EsoDoom.AotBlocks[0x4b744] = function(S)
        -- 0x0004b744 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b744] = 1

EsoDoom.AotBlocks[0x4b748] = function(S)
        -- 0x0004b748 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004b74c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0004b750 SW
        S.mem[(S.R3 + (-612))] = S.R10
        -- 0x0004b754 SW
        S.mem[(S.R3 + (-616))] = S.R11
        -- 0x0004b758 JAL
        S.R1 = 0x4b75c
        S.pc = 0x1c1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4b748] = 5

EsoDoom.AotBlocks[0x4b75c] = function(S)
        -- 0x0004b75c JAL
        S.R1 = 0x4b760
        S.pc = 0x4b76c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b75c] = 1

EsoDoom.AotBlocks[0x4b760] = function(S)
        -- 0x0004b760 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b764 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004b768 JAL
        S.pc = 0x13ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x4b760] = 3

EsoDoom.AotBlocks[0x4b76c] = function(S)
        -- 0x0004b76c ADDI
        S.R17 = BitAnd((S.R0 + (101)), 0xFFFFFFFF)
        -- 0x0004b770 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b774
        return
end
EsoDoom.AotBlockInsnCounts[0x4b76c] = 2

EsoDoom.AotBlocks[0x4b774] = function(S)
        -- 0x0004b774 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b774] = 1

EsoDoom.AotBlocks[0x4b778] = function(S)
        -- 0x0004b778 LW
        S.R15 = S.mem[(S.R3 + (764))] or 0
        -- 0x0004b77c ADDI
        S.R17 = BitAnd((S.R0 + (102)), 0xFFFFFFFF)
        -- 0x0004b780 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b784 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b788
        return
end
EsoDoom.AotBlockInsnCounts[0x4b778] = 4

EsoDoom.AotBlocks[0x4b788] = function(S)
        -- 0x0004b788 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b788] = 1

EsoDoom.AotBlocks[0x4b78c] = function(S)
        -- 0x0004b78c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b790 ADDI
        S.R17 = BitAnd((S.R0 + (104)), 0xFFFFFFFF)
        -- 0x0004b794 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b798 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b79c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b78c] = 4

EsoDoom.AotBlocks[0x4b79c] = function(S)
        -- 0x0004b79c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b79c] = 1

EsoDoom.AotBlocks[0x4b7a0] = function(S)
        -- 0x0004b7a0 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0004b7a4 ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x0004b7a8 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004b7ac SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0004b7b0 JAL
        S.R1 = 0x4b7b4
        S.pc = 0x546bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4b7a0] = 5

EsoDoom.AotBlocks[0x4b7b4] = function(S)
        -- 0x0004b7b4 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004b7b8 LUI
        S.R15 = 0x10625000
        -- 0x0004b7bc LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004b7c0 ADDI
        S.R15 = BitAnd((S.R15 + (-557)), 0xFFFFFFFF)
        -- 0x0004b7c4 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0004b7c8 ADDI
        S.R13 = BitAnd((S.R0 + (1000)), 0xFFFFFFFF)
        -- 0x0004b7cc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004b7d0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0004b7d4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004b7d8 MUL
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004b7dc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x0004b7e0 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004b7e4 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0004b7e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b7b4] = 14

EsoDoom.AotBlocks[0x4b7ec] = function(S)
        -- 0x0004b7ec LW
        S.R15 = S.mem[(S.R3 + (768))] or 0
        -- 0x0004b7f0 LW
        S.R14 = S.mem[(S.R3 + (772))] or 0
        -- 0x0004b7f4 BEQ
        if S.R15 == S.R14 then S.pc = 0x4b82c else S.pc = 0x4b7f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b7ec] = 3

EsoDoom.AotBlocks[0x4b7f8] = function(S)
        -- 0x0004b7f8 LUI
        S.R14 = 0x4cc000
        -- 0x0004b7fc SLLI
        S.R12 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004b800 ADDI
        S.R14 = BitAnd((S.R14 + (-428)), 0xFFFFFFFF)
        -- 0x0004b804 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004b808 LHU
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
        -- 0x0004b80c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004b810 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x0004b814 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 8), 0xFFFFFFFF)
        -- 0x0004b818 SW
        S.mem[(S.R10 + (0))] = S.R12
        -- 0x0004b81c SW
        S.mem[(S.R3 + (768))] = S.R15
        -- 0x0004b820 SB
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
        -- 0x0004b824 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b828 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b7f8] = 13

EsoDoom.AotBlocks[0x4b82c] = function(S)
        -- 0x0004b82c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b830 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b82c] = 2

EsoDoom.AotBlocks[0x4b834] = function(S)
        -- 0x0004b834 ADDI
        S.R17 = BitAnd((S.R0 + (112)), 0xFFFFFFFF)
        -- 0x0004b838 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b83c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b834] = 2

EsoDoom.AotBlocks[0x4b83c] = function(S)
        -- 0x0004b83c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b840 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b844 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b83c] = 3

EsoDoom.AotBlocks[0x4b848] = function(S)
        -- 0x0004b848 ADDI
        S.R17 = BitAnd((S.R0 + (113)), 0xFFFFFFFF)
        -- 0x0004b84c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b850
        return
end
EsoDoom.AotBlockInsnCounts[0x4b848] = 2

EsoDoom.AotBlocks[0x4b850] = function(S)
        -- 0x0004b850 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b854 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b858 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b850] = 3

EsoDoom.AotBlocks[0x4b85c] = function(S)
        -- 0x0004b85c ADDI
        S.R17 = BitAnd((S.R0 + (114)), 0xFFFFFFFF)
        -- 0x0004b860 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b864
        return
end
EsoDoom.AotBlockInsnCounts[0x4b85c] = 2

EsoDoom.AotBlocks[0x4b864] = function(S)
        -- 0x0004b864 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b868 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b86c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b864] = 3

EsoDoom.AotBlocks[0x4b870] = function(S)
        -- 0x0004b870 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b870] = 1

EsoDoom.AotBlocks[0x4b874] = function(S)
        -- 0x0004b874 LW
        S.R7 = S.mem[(S.R3 + (764))] or 0
        -- 0x0004b878 ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b87c ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004b880 ADDI
        S.R29 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004b884 ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b888 ADDI
        S.R31 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004b88c ADDI
        S.R5 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b890 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004b894 ADDI
        S.R11 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004b898 ADDI
        S.R12 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004b89c ADDI
        S.R13 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004b8a0 ADDI
        S.R14 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0004b8a4 ADDI
        S.R15 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x0004b8a8 ADDI
        S.R16 = BitAnd((S.R7 + (0)), 0xFFFFFFFF)
        -- 0x0004b8ac ADDI
        S.R17 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0004b8b0 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b8b4
        return
end
EsoDoom.AotBlockInsnCounts[0x4b874] = 16

EsoDoom.AotBlocks[0x4b8b4] = function(S)
        -- 0x0004b8b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b8b4] = 1

EsoDoom.AotBlocks[0x4b8b8] = function(S)
        -- 0x0004b8b8 LW
        S.R7 = S.mem[(S.R3 + (764))] or 0
        -- 0x0004b8bc ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b8c0 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004b8c4 ADDI
        S.R29 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004b8c8 ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b8cc ADDI
        S.R31 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004b8d0 ADDI
        S.R5 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b8d4 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004b8d8 ADDI
        S.R11 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004b8dc ADDI
        S.R12 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004b8e0 ADDI
        S.R13 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004b8e4 ADDI
        S.R14 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0004b8e8 ADDI
        S.R15 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x0004b8ec ADDI
        S.R16 = BitAnd((S.R7 + (0)), 0xFFFFFFFF)
        -- 0x0004b8f0 ADDI
        S.R17 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x0004b8f4 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b8f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4b8b8] = 16

EsoDoom.AotBlocks[0x4b8f8] = function(S)
        -- 0x0004b8f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b8f8] = 1

EsoDoom.AotBlocks[0x4b8fc] = function(S)
        -- 0x0004b8fc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004b900 SW
        S.mem[(S.R2 + (12))] = S.R8
        -- 0x0004b904 ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b908 LW
        S.R8 = S.mem[(S.R3 + (764))] or 0
        -- 0x0004b90c ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004b910 ADDI
        S.R29 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004b914 ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b918 ADDI
        S.R31 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004b91c ADDI
        S.R5 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b920 ADDI
        S.R7 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004b924 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004b928 ADDI
        S.R11 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004b92c ADDI
        S.R12 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004b930 ADDI
        S.R13 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004b934 ADDI
        S.R14 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0004b938 ADDI
        S.R15 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x0004b93c ADDI
        S.R16 = BitAnd((S.R7 + (0)), 0xFFFFFFFF)
        -- 0x0004b940 ADDI
        S.R31 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004b944 ADDI
        S.R17 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x0004b948 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b94c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b8fc] = 20

EsoDoom.AotBlocks[0x4b94c] = function(S)
        -- 0x0004b94c LW
        S.R8 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b950 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004b954 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b94c] = 3

EsoDoom.AotBlocks[0x4b958] = function(S)
        -- 0x0004b958 ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b95c ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004b960 ADDI
        S.R29 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004b964 ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b968 ADDI
        S.R31 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004b96c ADDI
        S.R5 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b970 ADDI
        S.R7 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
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
        S.R17 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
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
        -- 0x0004b99c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b9a0 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004b9a4 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004b9a8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b9ac ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004b9b0 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b9b4 ADDI
        S.R17 = BitAnd((S.R0 + (109)), 0xFFFFFFFF)
        -- 0x0004b9b8 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b9bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4b99c] = 8

EsoDoom.AotBlocks[0x4b9bc] = function(S)
        -- 0x0004b9bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b9bc] = 1

