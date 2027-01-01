-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x54a3c] = function(S)
        -- 0x00054a3c LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054a40 LW
        S.R5 = S.mem[(S.R11 + (4))] or 0
        -- 0x00054a44 LW
        S.R31 = S.mem[(S.R11 + (8))] or 0
        -- 0x00054a48 LW
        S.R30 = S.mem[(S.R11 + (12))] or 0
        -- 0x00054a4c LW
        S.R29 = S.mem[(S.R11 + (16))] or 0
        -- 0x00054a50 LW
        S.R28 = S.mem[(S.R11 + (20))] or 0
        -- 0x00054a54 LW
        S.R6 = S.mem[(S.R11 + (24))] or 0
        -- 0x00054a58 LW
        S.R16 = S.mem[(S.R11 + (28))] or 0
        -- 0x00054a5c SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x00054a60 LW
        S.R13 = S.mem[(S.R11 + (32))] or 0
        -- 0x00054a64 ADDI
        S.R14 = BitAnd((S.R14 + (36)), 0xFFFFFFFF)
        -- 0x00054a68 SW
        S.mem[(S.R14 + (-32))] = S.R5
        -- 0x00054a6c SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x00054a70 SW
        S.mem[(S.R14 + (-28))] = S.R31
        -- 0x00054a74 SUB
        S.R13 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00054a78 SW
        S.mem[(S.R14 + (-24))] = S.R30
        -- 0x00054a7c SW
        S.mem[(S.R14 + (-20))] = S.R29
        -- 0x00054a80 SW
        S.mem[(S.R14 + (-16))] = S.R28
        -- 0x00054a84 SW
        S.mem[(S.R14 + (-12))] = S.R6
        -- 0x00054a88 SW
        S.mem[(S.R14 + (-8))] = S.R16
        -- 0x00054a8c ADDI
        S.R11 = BitAnd((S.R11 + (36)), 0xFFFFFFFF)
        -- 0x00054a90 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x54a3c else S.pc = 0x54a94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a3c] = 22

EsoDoom.AotBlocks[0x54a94] = function(S)
        -- 0x00054a94 JAL
        S.pc = 0x549d8
        return
end
EsoDoom.AotBlockInsnCounts[0x54a94] = 1

EsoDoom.AotBlocks[0x54a98] = function(S)
        -- 0x00054a98 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054a9c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00054aa0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054aa4 SB
        do local a = S.R14 + (-1)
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
        -- 0x00054aa8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00054aac BEQ
        if S.R15 == S.R0 then S.pc = 0x549c8 else S.pc = 0x54ab0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a98] = 6

EsoDoom.AotBlocks[0x54ab0] = function(S)
        -- 0x00054ab0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054ab4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00054ab8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054abc SB
        do local a = S.R14 + (-1)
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
        -- 0x00054ac0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00054ac4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54a98 else S.pc = 0x54ac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ab0] = 6

EsoDoom.AotBlocks[0x54ac0] = function(S)
        -- 0x00054ac0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00054ac4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54a98 else S.pc = 0x54ac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ac0] = 2

EsoDoom.AotBlocks[0x54ac8] = function(S)
        -- 0x00054ac8 JAL
        S.pc = 0x549c8
        return
end
EsoDoom.AotBlockInsnCounts[0x54ac8] = 1

EsoDoom.AotBlocks[0x54acc] = function(S)
        -- 0x00054acc ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00054ad0 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054ad4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54b2c else S.pc = 0x54ad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54acc] = 3

EsoDoom.AotBlocks[0x54ad8] = function(S)
        -- 0x00054ad8 LUI
        S.R13 = 0x7f7f8000
        -- 0x00054adc ADDI
        S.R13 = BitAnd((S.R13 + (-129)), 0xFFFFFFFF)
        -- 0x00054ae0 ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054ae4 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00054ae8 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00054aec AND
        S.R15 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00054af0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00054af4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00054af8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00054afc BEQ
        if S.R15 == S.R11 then S.pc = 0x54ae4 else S.pc = 0x54b00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ad8] = 10

EsoDoom.AotBlocks[0x54ae4] = function(S)
        -- 0x00054ae4 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00054ae8 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00054aec AND
        S.R15 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00054af0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00054af4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00054af8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00054afc BEQ
        if S.R15 == S.R11 then S.pc = 0x54ae4 else S.pc = 0x54b00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ae4] = 7

EsoDoom.AotBlocks[0x54b00] = function(S)
        -- 0x00054b00 LBU
        do local a = S.R14 + (-4); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054b04 SUB
        S.R15 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00054b08 BEQ
        if S.R13 == S.R0 then S.pc = 0x54b50 else S.pc = 0x54b0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b00] = 3

EsoDoom.AotBlocks[0x54b0c] = function(S)
        -- 0x00054b0c LBU
        do local a = S.R14 + (-3); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054b10 BEQ
        if S.R13 == S.R0 then S.pc = 0x54b48 else S.pc = 0x54b14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b0c] = 2

EsoDoom.AotBlocks[0x54b14] = function(S)
        -- 0x00054b14 LBU
        do local a = S.R14 + (-2); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054b18 SLTU
        S.R10 = (S.R0 < S.R10) and 1 or 0
        -- 0x00054b1c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00054b20 ADDI
        S.R10 = BitAnd((S.R10 + (-2)), 0xFFFFFFFF)
        -- 0x00054b24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b14] = 5

EsoDoom.AotBlocks[0x54b28] = function(S)
        -- 0x00054b28 BEQ
        if S.R13 == S.R0 then S.pc = 0x54ad8 else S.pc = 0x54b2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b28] = 1

EsoDoom.AotBlocks[0x54b2c] = function(S)
        -- 0x00054b2c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054b30 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00054b34 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054b38 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54b28 else S.pc = 0x54b3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b2c] = 4

EsoDoom.AotBlocks[0x54b3c] = function(S)
        -- 0x00054b3c SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00054b40 ADDI
        S.R10 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00054b44 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b3c] = 3

EsoDoom.AotBlocks[0x54b48] = function(S)
        -- 0x00054b48 ADDI
        S.R10 = BitAnd((S.R15 + (-3)), 0xFFFFFFFF)
        -- 0x00054b4c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b48] = 2

EsoDoom.AotBlocks[0x54b50] = function(S)
        -- 0x00054b50 ADDI
        S.R10 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00054b54 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b50] = 2

EsoDoom.AotBlocks[0x54b58] = function(S)
        -- 0x00054b58 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x00054b5c ADDI
        S.R7 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054b60 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054b64 BNE
        if S.R14 ~= S.R0 then S.pc = 0x54c64 else S.pc = 0x54b68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b58] = 4

EsoDoom.AotBlocks[0x54b68] = function(S)
        -- 0x00054b68 LUI
        S.R15 = 0x7f7f8000
        -- 0x00054b6c ADDI
        S.R15 = BitAnd((S.R15 + (-129)), 0xFFFFFFFF)
        -- 0x00054b70 LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x00054b74 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054b78 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054b7c OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054b80 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054b84 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054b88 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54c8c else S.pc = 0x54b8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b68] = 9

EsoDoom.AotBlocks[0x54b70] = function(S)
        -- 0x00054b70 LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x00054b74 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054b78 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054b7c OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054b80 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054b84 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054b88 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54c8c else S.pc = 0x54b8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b70] = 7

EsoDoom.AotBlocks[0x54b8c] = function(S)
        -- 0x00054b8c BNE
        if S.R12 ~= S.R13 then S.pc = 0x54c18 else S.pc = 0x54b90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b8c] = 1

EsoDoom.AotBlocks[0x54b90] = function(S)
        -- 0x00054b90 LW
        S.R12 = S.mem[(S.R10 + (4))] or 0
        -- 0x00054b94 LW
        S.R13 = S.mem[(S.R11 + (4))] or 0
        -- 0x00054b98 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054b9c OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054ba0 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054ba4 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054ba8 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54c84 else S.pc = 0x54bac end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b90] = 7

EsoDoom.AotBlocks[0x54bac] = function(S)
        -- 0x00054bac BNE
        if S.R12 ~= S.R13 then S.pc = 0x54c18 else S.pc = 0x54bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bac] = 1

EsoDoom.AotBlocks[0x54bb0] = function(S)
        -- 0x00054bb0 LW
        S.R12 = S.mem[(S.R10 + (8))] or 0
        -- 0x00054bb4 LW
        S.R13 = S.mem[(S.R11 + (8))] or 0
        -- 0x00054bb8 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054bbc OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054bc0 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054bc4 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054bc8 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54c98 else S.pc = 0x54bcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bb0] = 7

EsoDoom.AotBlocks[0x54bcc] = function(S)
        -- 0x00054bcc BNE
        if S.R12 ~= S.R13 then S.pc = 0x54c18 else S.pc = 0x54bd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bcc] = 1

EsoDoom.AotBlocks[0x54bd0] = function(S)
        -- 0x00054bd0 LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x00054bd4 LW
        S.R13 = S.mem[(S.R11 + (12))] or 0
        -- 0x00054bd8 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054bdc OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054be0 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054be4 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054be8 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54cac else S.pc = 0x54bec end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bd0] = 7

EsoDoom.AotBlocks[0x54bec] = function(S)
        -- 0x00054bec BNE
        if S.R12 ~= S.R13 then S.pc = 0x54c18 else S.pc = 0x54bf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bec] = 1

EsoDoom.AotBlocks[0x54bf0] = function(S)
        -- 0x00054bf0 LW
        S.R12 = S.mem[(S.R10 + (16))] or 0
        -- 0x00054bf4 LW
        S.R13 = S.mem[(S.R11 + (16))] or 0
        -- 0x00054bf8 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054bfc OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054c00 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054c04 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054c08 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54cc0 else S.pc = 0x54c0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bf0] = 7

EsoDoom.AotBlocks[0x54c0c] = function(S)
        -- 0x00054c0c ADDI
        S.R10 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x00054c10 ADDI
        S.R11 = BitAnd((S.R11 + (20)), 0xFFFFFFFF)
        -- 0x00054c14 BEQ
        if S.R12 == S.R13 then S.pc = 0x54b70 else S.pc = 0x54c18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c0c] = 3

EsoDoom.AotBlocks[0x54c18] = function(S)
        -- 0x00054c18 SLLI
        S.R14 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x00054c1c SLLI
        S.R15 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00054c20 BNE
        if S.R14 ~= S.R15 then S.pc = 0x54c3c else S.pc = 0x54c24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c18] = 3

EsoDoom.AotBlocks[0x54c24] = function(S)
        -- 0x00054c24 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00054c28 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00054c2c SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00054c30 ANDI
        S.R11 = EsoDoom.BitAnd(S.R10, 0xff)
        -- 0x00054c34 BNE
        if S.R11 ~= S.R0 then S.pc = 0x54c54 else S.pc = 0x54c38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c24] = 5

EsoDoom.AotBlocks[0x54c38] = function(S)
        -- 0x00054c38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c38] = 1

EsoDoom.AotBlocks[0x54c3c] = function(S)
        -- 0x00054c3c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00054c40 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00054c44 SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00054c48 ANDI
        S.R11 = EsoDoom.BitAnd(S.R10, 0xff)
        -- 0x00054c4c BNE
        if S.R11 ~= S.R0 then S.pc = 0x54c54 else S.pc = 0x54c50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c3c] = 5

EsoDoom.AotBlocks[0x54c50] = function(S)
        -- 0x00054c50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c50] = 1

EsoDoom.AotBlocks[0x54c54] = function(S)
        -- 0x00054c54 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x00054c58 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00054c5c SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00054c60 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c54] = 4

EsoDoom.AotBlocks[0x54c64] = function(S)
        -- 0x00054c64 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054c68 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054c6c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00054c70 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00054c74 BNE
        if S.R12 ~= S.R13 then S.pc = 0x54c7c else S.pc = 0x54c78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c64] = 5

EsoDoom.AotBlocks[0x54c78] = function(S)
        -- 0x00054c78 BNE
        if S.R12 ~= S.R0 then S.pc = 0x54c64 else S.pc = 0x54c7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c78] = 1

EsoDoom.AotBlocks[0x54c7c] = function(S)
        -- 0x00054c7c SUB
        S.R10 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x00054c80 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c7c] = 2

EsoDoom.AotBlocks[0x54c84] = function(S)
        -- 0x00054c84 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00054c88 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00054c8c BNE
        if S.R12 ~= S.R13 then S.pc = 0x54c64 else S.pc = 0x54c90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c84] = 3

EsoDoom.AotBlocks[0x54c8c] = function(S)
        -- 0x00054c8c BNE
        if S.R12 ~= S.R13 then S.pc = 0x54c64 else S.pc = 0x54c90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c8c] = 1

EsoDoom.AotBlocks[0x54c90] = function(S)
        -- 0x00054c90 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054c94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c90] = 2

EsoDoom.AotBlocks[0x54c98] = function(S)
        -- 0x00054c98 ADDI
        S.R10 = BitAnd((S.R10 + (8)), 0xFFFFFFFF)
        -- 0x00054c9c ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00054ca0 BNE
        if S.R12 ~= S.R13 then S.pc = 0x54c64 else S.pc = 0x54ca4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c98] = 3

EsoDoom.AotBlocks[0x54ca4] = function(S)
        -- 0x00054ca4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054ca8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ca4] = 2

EsoDoom.AotBlocks[0x54cac] = function(S)
        -- 0x00054cac ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x00054cb0 ADDI
        S.R11 = BitAnd((S.R11 + (12)), 0xFFFFFFFF)
        -- 0x00054cb4 BNE
        if S.R12 ~= S.R13 then S.pc = 0x54c64 else S.pc = 0x54cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54cac] = 3

EsoDoom.AotBlocks[0x54cb8] = function(S)
        -- 0x00054cb8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054cbc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54cb8] = 2

EsoDoom.AotBlocks[0x54cc0] = function(S)
        -- 0x00054cc0 ADDI
        S.R10 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x00054cc4 ADDI
        S.R11 = BitAnd((S.R11 + (16)), 0xFFFFFFFF)
        -- 0x00054cc8 BNE
        if S.R12 ~= S.R13 then S.pc = 0x54c64 else S.pc = 0x54ccc end
        return
end
EsoDoom.AotBlockInsnCounts[0x54cc0] = 3

EsoDoom.AotBlocks[0x54ccc] = function(S)
        -- 0x00054ccc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054cd0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ccc] = 2

EsoDoom.AotBlocks[0x54cd4] = function(S)
        -- 0x00054cd4 AUIPC
        S.R15 = 0x491cd4
        -- 0x00054cd8 FLD
        S.fpu.fld(10, S.R15 + (-2004))
        -- 0x00054cdc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54cd4] = 3

EsoDoom.AotBlocks[0x54ce0] = function(S)
        -- 0x00054ce0 AUIPC
        S.R15 = 0x491ce0
        -- 0x00054ce4 FLW
        S.fpu.flw(10, S.R15 + (-1904))
        -- 0x00054ce8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ce0] = 3

EsoDoom.AotBlocks[0x54cec] = function(S)
        -- 0x00054cec ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00054cf0 FSD
        S.fpu.fsd(10, S.R2 + (8))
        -- 0x00054cf4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054cf8 LUI
        S.R12 = 0x80000000
        -- 0x00054cfc ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00054d00 SW
        S.mem[(S.R10 + (0))] = S.R0
        -- 0x00054d04 AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054d08 LUI
        S.R16 = 0x7ff00000
        -- 0x00054d0c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054d10 BGEU
        if S.R13 >= S.R16 then S.pc = 0x54d78 else S.pc = 0x54d14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54cec] = 10

EsoDoom.AotBlocks[0x54d14] = function(S)
        -- 0x00054d14 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00054d18 BEQ
        if S.R16 == S.R0 then S.pc = 0x54d78 else S.pc = 0x54d1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54d14] = 2

EsoDoom.AotBlocks[0x54d1c] = function(S)
        -- 0x00054d1c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R15, 20), 0xFFFFFFFF)
        -- 0x00054d20 ANDI
        S.R17 = EsoDoom.BitAnd(S.R17, 0x7ff)
        -- 0x00054d24 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00054d28 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054d2c BNE
        if S.R17 ~= S.R0 then S.pc = 0x54d54 else S.pc = 0x54d30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54d1c] = 5

EsoDoom.AotBlocks[0x54d30] = function(S)
        -- 0x00054d30 AUIPC
        S.R13 = 0x490d30
        -- 0x00054d34 FLD
        S.fpu.fld(15, S.R13 + (2008))
        -- 0x00054d38 ADDI
        S.R16 = BitAnd((S.R0 + (-54)), 0xFFFFFFFF)
        -- 0x00054d3c OP_FP
        S.fpu.op_fp(15, 7, 10, 15, 9)
        -- 0x00054d40 FSD
        S.fpu.fsd(15, S.R2 + (8))
        -- 0x00054d44 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054d48 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054d4c AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054d50 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00054d54 LUI
        S.R12 = 0x80100000
        -- 0x00054d58 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 20), 0xFFFFFFFF)
        -- 0x00054d5c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00054d60 ADDI
        S.R13 = BitAnd((S.R13 + (-1022)), 0xFFFFFFFF)
        -- 0x00054d64 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R12)
        -- 0x00054d68 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x00054d6c LUI
        S.R12 = 0x3fe00000
        -- 0x00054d70 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R12), 0xFFFFFFFF)
        -- 0x00054d74 SW
        S.mem[(S.R10 + (0))] = S.R13
        -- 0x00054d78 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00054d7c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00054d80 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00054d84 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054d88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54d30] = 23

EsoDoom.AotBlocks[0x54d54] = function(S)
        -- 0x00054d54 LUI
        S.R12 = 0x80100000
        -- 0x00054d58 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 20), 0xFFFFFFFF)
        -- 0x00054d5c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00054d60 ADDI
        S.R13 = BitAnd((S.R13 + (-1022)), 0xFFFFFFFF)
        -- 0x00054d64 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R12)
        -- 0x00054d68 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x00054d6c LUI
        S.R12 = 0x3fe00000
        -- 0x00054d70 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R12), 0xFFFFFFFF)
        -- 0x00054d74 SW
        S.mem[(S.R10 + (0))] = S.R13
        -- 0x00054d78 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00054d7c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00054d80 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00054d84 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054d88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54d54] = 14

EsoDoom.AotBlocks[0x54d78] = function(S)
        -- 0x00054d78 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00054d7c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00054d80 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00054d84 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054d88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54d78] = 5

EsoDoom.AotBlocks[0x54d8c] = function(S)
        -- 0x00054d8c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00054d90 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00054d94 ADDI
        S.R8 = BitAnd((S.R3 + (-1328)), 0xFFFFFFFF)
        -- 0x00054d98 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00054d9c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054da0 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00054da4 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00054da8 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00054dac SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00054db0 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00054db4 ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00054db8 ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00054dbc JAL
        S.R1 = 0x54dc0
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x54d8c] = 13

EsoDoom.AotBlocks[0x54dc0] = function(S)
        -- 0x00054dc0 LW
        S.R15 = S.mem[(S.R3 + (808))] or 0
        -- 0x00054dc4 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054dc8 BEQ
        if S.R15 == S.R0 then S.pc = 0x54e50 else S.pc = 0x54dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x54dc0] = 3

EsoDoom.AotBlocks[0x54dcc] = function(S)
        -- 0x00054dcc LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00054dd0 ADDI
        S.R13 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x00054dd4 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00054dd8 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x54e60 else S.pc = 0x54ddc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x54dcc] = 4

EsoDoom.AotBlocks[0x54ddc] = function(S)
        -- 0x00054ddc SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00054de0 BNE
        if S.R9 ~= S.R0 then S.pc = 0x54e18 else S.pc = 0x54de4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ddc] = 2

EsoDoom.AotBlocks[0x54de4] = function(S)
        -- 0x00054de4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00054de8 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00054dec ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00054df0 SW
        S.mem[(S.R15 + (8))] = S.R11
        -- 0x00054df4 JAL
        S.R1 = 0x54df8
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x54de4] = 5

EsoDoom.AotBlocks[0x54df8] = function(S)
        -- 0x00054df8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054dfc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00054e00 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00054e04 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00054e08 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00054e0c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00054e10 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00054e14 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54df8] = 8

EsoDoom.AotBlocks[0x54dfc] = function(S)
        -- 0x00054dfc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00054e00 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00054e04 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00054e08 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00054e0c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00054e10 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00054e14 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54dfc] = 7

EsoDoom.AotBlocks[0x54e18] = function(S)
        -- 0x00054e18 ADD
        S.R17 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00054e1c SW
        S.mem[(S.R17 + (136))] = S.R18
        -- 0x00054e20 LW
        S.R16 = S.mem[(S.R15 + (392))] or 0
        -- 0x00054e24 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00054e28 SLL
        S.R12 = BitAnd((S.R12 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00054e2c OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R12), 0xFFFFFFFF)
        -- 0x00054e30 SW
        S.mem[(S.R15 + (392))] = S.R16
        -- 0x00054e34 SW
        S.mem[(S.R17 + (264))] = S.R19
        -- 0x00054e38 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00054e3c BNE
        if S.R9 ~= S.R16 then S.pc = 0x54de4 else S.pc = 0x54e40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54e18] = 10

EsoDoom.AotBlocks[0x54e40] = function(S)
        -- 0x00054e40 LW
        S.R16 = S.mem[(S.R15 + (396))] or 0
        -- 0x00054e44 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R16, S.R12), 0xFFFFFFFF)
        -- 0x00054e48 SW
        S.mem[(S.R15 + (396))] = S.R12
        -- 0x00054e4c JAL
        S.pc = 0x54de4
        return
end
EsoDoom.AotBlockInsnCounts[0x54e40] = 4

EsoDoom.AotBlocks[0x54e50] = function(S)
        -- 0x00054e50 AUIPC
        S.R15 = 0x4cbe50
        -- 0x00054e54 ADDI
        S.R15 = BitAnd((S.R15 + (388)), 0xFFFFFFFF)
        -- 0x00054e58 SW
        S.mem[(S.R3 + (808))] = S.R15
        -- 0x00054e5c JAL
        S.pc = 0x54dcc
        return
end
EsoDoom.AotBlockInsnCounts[0x54e50] = 4

EsoDoom.AotBlocks[0x54e60] = function(S)
        -- 0x00054e60 JAL
        S.R1 = 0x54e64
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x54e60] = 1

EsoDoom.AotBlocks[0x54e64] = function(S)
        -- 0x00054e64 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054e68 JAL
        S.pc = 0x54dfc
        return
end
EsoDoom.AotBlockInsnCounts[0x54e64] = 2

EsoDoom.AotBlocks[0x54e6c] = function(S)
        -- 0x00054e6c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00054e70 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00054e74 ADDI
        S.R23 = BitAnd((S.R3 + (-1328)), 0xFFFFFFFF)
        -- 0x00054e78 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00054e7c ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054e80 LW
        S.R10 = S.mem[(S.R23 + (0))] or 0
        -- 0x00054e84 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00054e88 ADDI
        S.R20 = BitAnd((S.R3 + (808)), 0xFFFFFFFF)
        -- 0x00054e8c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00054e90 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00054e94 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00054e98 ADDI
        S.R24 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054e9c JAL
        S.R1 = 0x54ea0
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x54e6c] = 13

EsoDoom.AotBlocks[0x54ea0] = function(S)
        -- 0x00054ea0 LW
        S.R18 = S.mem[(S.R20 + (0))] or 0
        -- 0x00054ea4 BEQ
        if S.R18 == S.R0 then S.pc = 0x54f3c else S.pc = 0x54ea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ea0] = 2

EsoDoom.AotBlocks[0x54ea8] = function(S)
        -- 0x00054ea8 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00054eac SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00054eb0 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00054eb4 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00054eb8 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00054ebc ADDI
        S.R19 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054ec0 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00054ec4 LW
        S.R9 = S.mem[(S.R18 + (4))] or 0
        -- 0x00054ec8 ADDI
        S.R8 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00054ecc BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x54f28 else S.pc = 0x54ed0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ea8] = 10

EsoDoom.AotBlocks[0x54ed0] = function(S)
        -- 0x00054ed0 SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00054ed4 ADD
        S.R9 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x00054ed8 BNE
        if S.R24 ~= S.R0 then S.pc = 0x54f60 else S.pc = 0x54edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ed0] = 3

EsoDoom.AotBlocks[0x54ed8] = function(S)
        -- 0x00054ed8 BNE
        if S.R24 ~= S.R0 then S.pc = 0x54f60 else S.pc = 0x54edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ed8] = 1

EsoDoom.AotBlocks[0x54edc] = function(S)
        -- 0x00054edc LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x00054ee0 LW
        S.R13 = S.mem[(S.R9 + (4))] or 0
        -- 0x00054ee4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00054ee8 BEQ
        if S.R15 == S.R8 then S.pc = 0x54fb8 else S.pc = 0x54eec end
        return
end
EsoDoom.AotBlockInsnCounts[0x54edc] = 4

EsoDoom.AotBlocks[0x54eec] = function(S)
        -- 0x00054eec SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x00054ef0 BEQ
        if S.R13 == S.R0 then S.pc = 0x54f1c else S.pc = 0x54ef4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54eec] = 2

EsoDoom.AotBlocks[0x54ef0] = function(S)
        -- 0x00054ef0 BEQ
        if S.R13 == S.R0 then S.pc = 0x54f1c else S.pc = 0x54ef4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ef0] = 1

EsoDoom.AotBlocks[0x54ef4] = function(S)
        -- 0x00054ef4 LW
        S.R15 = S.mem[(S.R18 + (392))] or 0
        -- 0x00054ef8 SLL
        S.R14 = BitAnd((S.R21 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00054efc LW
        S.R25 = S.mem[(S.R18 + (4))] or 0
        -- 0x00054f00 AND
        S.R15 = EsoDoom.BitAnd(S.R14, S.R15)
        -- 0x00054f04 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54f88 else S.pc = 0x54f08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ef4] = 5

EsoDoom.AotBlocks[0x54f08] = function(S)
        -- 0x00054f08 JALR
        do local t = S.R13 + (0); S.R1 = 0x54f0c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54f08] = 1

EsoDoom.AotBlocks[0x54f1c] = function(S)
        -- 0x00054f1c ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00054f20 ADDI
        S.R9 = BitAnd((S.R9 + (-4)), 0xFFFFFFFF)
        -- 0x00054f24 BNE
        if S.R8 ~= S.R19 then S.pc = 0x54ed8 else S.pc = 0x54f28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54f1c] = 3

EsoDoom.AotBlocks[0x54f28] = function(S)
        -- 0x00054f28 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00054f2c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00054f30 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00054f34 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00054f38 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00054f3c LW
        S.R10 = S.mem[(S.R23 + (0))] or 0
        -- 0x00054f40 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00054f44 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00054f48 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00054f4c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00054f50 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054f54 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054f58 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00054f5c JAL
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x54f28] = 14

EsoDoom.AotBlocks[0x54f3c] = function(S)
        -- 0x00054f3c LW
        S.R10 = S.mem[(S.R23 + (0))] or 0
        -- 0x00054f40 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00054f44 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00054f48 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00054f4c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00054f50 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054f54 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054f58 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00054f5c JAL
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x54f3c] = 9

EsoDoom.AotBlocks[0x54f60] = function(S)
        -- 0x00054f60 LW
        S.R15 = S.mem[(S.R9 + (260))] or 0
        -- 0x00054f64 ADDI
        S.R14 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00054f68 BEQ
        if S.R24 == S.R15 then S.pc = 0x54edc else S.pc = 0x54f6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54f60] = 3

EsoDoom.AotBlocks[0x54f6c] = function(S)
        -- 0x00054f6c ADDI
        S.R8 = BitAnd((S.R8 + (-2)), 0xFFFFFFFF)
        -- 0x00054f70 BEQ
        if S.R14 == S.R19 then S.pc = 0x54f28 else S.pc = 0x54f74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54f6c] = 2

EsoDoom.AotBlocks[0x54f74] = function(S)
        -- 0x00054f74 LW
        S.R15 = S.mem[(S.R9 + (256))] or 0
        -- 0x00054f78 BEQ
        if S.R15 == S.R24 then S.pc = 0x54fc0 else S.pc = 0x54f7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54f74] = 2

EsoDoom.AotBlocks[0x54f7c] = function(S)
        -- 0x00054f7c ADDI
        S.R9 = BitAnd((S.R9 + (-8)), 0xFFFFFFFF)
        -- 0x00054f80 BNE
        if S.R8 ~= S.R19 then S.pc = 0x54f60 else S.pc = 0x54f84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54f7c] = 2

EsoDoom.AotBlocks[0x54f84] = function(S)
        -- 0x00054f84 JAL
        S.pc = 0x54f28
        return
end
EsoDoom.AotBlockInsnCounts[0x54f84] = 1

EsoDoom.AotBlocks[0x54f88] = function(S)
        -- 0x00054f88 LW
        S.R15 = S.mem[(S.R18 + (396))] or 0
        -- 0x00054f8c LW
        S.R11 = S.mem[(S.R9 + (132))] or 0
        -- 0x00054f90 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R15)
        -- 0x00054f94 BNE
        if S.R14 ~= S.R0 then S.pc = 0x54fcc else S.pc = 0x54f98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54f88] = 4

EsoDoom.AotBlocks[0x54f98] = function(S)
        -- 0x00054f98 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00054f9c JALR
        do local t = S.R13 + (0); S.R1 = 0x54fa0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54f98] = 2

EsoDoom.AotBlocks[0x54fb8] = function(S)
        -- 0x00054fb8 SW
        S.mem[(S.R18 + (4))] = S.R8
        -- 0x00054fbc JAL
        S.pc = 0x54ef0
        return
end
EsoDoom.AotBlockInsnCounts[0x54fb8] = 2

EsoDoom.AotBlocks[0x54fc0] = function(S)
        -- 0x00054fc0 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00054fc4 ADDI
        S.R9 = BitAnd((S.R9 + (-4)), 0xFFFFFFFF)
        -- 0x00054fc8 JAL
        S.pc = 0x54edc
        return
end
EsoDoom.AotBlockInsnCounts[0x54fc0] = 3

EsoDoom.AotBlocks[0x54fcc] = function(S)
        -- 0x00054fcc ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054fd0 JALR
        do local t = S.R13 + (0); S.R1 = 0x54fd4; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54fcc] = 2

EsoDoom.AotBlocks[0x54fd8] = function(S)
        -- 0x00054fd8 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00054fdc SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00054fe0 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x00054fe4 LW
        S.R9 = S.mem[(S.R11 + (16))] or 0
        -- 0x00054fe8 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00054fec BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55208 else S.pc = 0x54ff0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x54fd8] = 6

EsoDoom.AotBlocks[0x54ff0] = function(S)
        -- 0x00054ff0 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00054ff4 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00054ff8 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00054ffc SLLI
        S.R22 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00055000 ADDI
        S.R23 = BitAnd((S.R11 + (20)), 0xFFFFFFFF)
        -- 0x00055004 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00055008 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0005500c ADD
        S.R18 = BitAnd((S.R23 + S.R22), 0xFFFFFFFF)
        -- 0x00055010 ADDI
        S.R19 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x00055014 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00055018 ADD
        S.R22 = BitAnd((S.R19 + S.R22), 0xFFFFFFFF)
        -- 0x0005501c LW
        S.R21 = S.mem[(S.R18 + (0))] or 0
        -- 0x00055020 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00055024 LW
        S.R24 = S.mem[(S.R22 + (0))] or 0
        -- 0x00055028 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0005502c SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00055030 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00055034 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055038 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005503c ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00055040 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00055044 JAL
        S.R1 = 0x55048
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x54ff0] = 22

EsoDoom.AotBlocks[0x55048] = function(S)
        -- 0x00055048 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005504c BLTU
        if S.R24 < S.R21 then S.pc = 0x5512c else S.pc = 0x55050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55048] = 2

EsoDoom.AotBlocks[0x55050] = function(S)
        -- 0x00055050 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00055054 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00055058 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0005505c ADDI
        S.R26 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00055060 ADDI
        S.R25 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00055064 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055068 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005506c LW
        S.R27 = S.mem[(S.R26 + (0))] or 0
        -- 0x00055070 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055074 ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x00055078 SLLI
        S.R10 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x0005507c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00055080 JAL
        S.R1 = 0x55084
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x55050] = 13

EsoDoom.AotBlocks[0x5506c] = function(S)
        -- 0x0005506c LW
        S.R27 = S.mem[(S.R26 + (0))] or 0
        -- 0x00055070 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055074 ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x00055078 SLLI
        S.R10 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x0005507c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00055080 JAL
        S.R1 = 0x55084
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x5506c] = 6

EsoDoom.AotBlocks[0x55078] = function(S)
        -- 0x00055078 SLLI
        S.R10 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x0005507c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00055080 JAL
        S.R1 = 0x55084
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x55078] = 3

EsoDoom.AotBlocks[0x55084] = function(S)
        -- 0x00055084 ADD
        S.R24 = BitAnd((S.R10 + S.R24), 0xFFFFFFFF)
        -- 0x00055088 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005508c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00055090 JAL
        S.R1 = 0x55094
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x55084] = 4

EsoDoom.AotBlocks[0x55094] = function(S)
        -- 0x00055094 LW
        S.R13 = S.mem[(S.R25 + (-4))] or 0
        -- 0x00055098 SLLI
        S.R15 = BitAnd((S.R24 * 65536), 0xFFFFFFFF)
        -- 0x0005509c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000550a0 SLLI
        S.R14 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x000550a4 SRLI
        S.R24 = BitAnd(EsoDoom.BitRShift(S.R24, 16), 0xFFFFFFFF)
        -- 0x000550a8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000550ac ADD
        S.R10 = BitAnd((S.R10 + S.R24), 0xFFFFFFFF)
        -- 0x000550b0 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000550b4 ADD
        S.R14 = BitAnd((S.R14 + S.R21), 0xFFFFFFFF)
        -- 0x000550b8 SLLI
        S.R12 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000550bc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000550c0 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x000550c4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000550c8 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x000550cc ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000550d0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000550d4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000550d8 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000550dc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x000550e0 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x000550e4 SW
        S.mem[(S.R25 + (-4))] = S.R14
        -- 0x000550e8 SRLI
        S.R24 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x000550ec SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000550f0 BGEU
        if S.R18 >= S.R26 then S.pc = 0x5506c else S.pc = 0x550f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55094] = 24

EsoDoom.AotBlocks[0x550f4] = function(S)
        -- 0x000550f4 LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x000550f8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5521c else S.pc = 0x550fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x550f4] = 2

EsoDoom.AotBlocks[0x550fc] = function(S)
        -- 0x000550fc ADDI
        S.R22 = BitAnd((S.R22 + (-4)), 0xFFFFFFFF)
        -- 0x00055100 BLTU
        if S.R19 < S.R22 then S.pc = 0x55110 else S.pc = 0x55104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x550fc] = 2

EsoDoom.AotBlocks[0x55104] = function(S)
        -- 0x00055104 JAL
        S.pc = 0x5511c
        return
end
EsoDoom.AotBlockInsnCounts[0x55104] = 1

EsoDoom.AotBlocks[0x55108] = function(S)
        -- 0x00055108 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005510c BGEU
        if S.R19 >= S.R22 then S.pc = 0x5511c else S.pc = 0x55110 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55108] = 2

EsoDoom.AotBlocks[0x55110] = function(S)
        -- 0x00055110 LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x00055114 ADDI
        S.R22 = BitAnd((S.R22 + (-4)), 0xFFFFFFFF)
        -- 0x00055118 BEQ
        if S.R15 == S.R0 then S.pc = 0x55108 else S.pc = 0x5511c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55110] = 3

EsoDoom.AotBlocks[0x5511c] = function(S)
        -- 0x0005511c LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00055120 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00055124 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055128 SW
        S.mem[(S.R20 + (16))] = S.R9
        -- 0x0005512c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00055130 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055134 JAL
        S.R1 = 0x55138
        S.pc = 0x581c4
        return
end
EsoDoom.AotBlockInsnCounts[0x5511c] = 7

EsoDoom.AotBlocks[0x5512c] = function(S)
        -- 0x0005512c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00055130 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055134 JAL
        S.R1 = 0x55138
        S.pc = 0x581c4
        return
end
EsoDoom.AotBlockInsnCounts[0x5512c] = 3

EsoDoom.AotBlocks[0x55138] = function(S)
        -- 0x00055138 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x551d4 else S.pc = 0x5513c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55138] = 1

EsoDoom.AotBlocks[0x5513c] = function(S)
        -- 0x0005513c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00055140 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00055144 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055148 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005514c LW
        S.R12 = S.mem[(S.R23 + (0))] or 0
        -- 0x00055150 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00055154 SLLI
        S.R14 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00055158 SLLI
        S.R10 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0005515c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00055160 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00055164 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00055168 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0005516c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00055170 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00055174 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00055178 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0005517c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00055180 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00055184 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00055188 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0005518c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00055190 ADDI
        S.R23 = BitAnd((S.R23 + (4)), 0xFFFFFFFF)
        -- 0x00055194 SW
        S.mem[(S.R11 + (-4))] = S.R14
        -- 0x00055198 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0005519c BGEU
        if S.R18 >= S.R23 then S.pc = 0x55148 else S.pc = 0x551a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5513c] = 25

EsoDoom.AotBlocks[0x55148] = function(S)
        -- 0x00055148 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005514c LW
        S.R12 = S.mem[(S.R23 + (0))] or 0
        -- 0x00055150 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00055154 SLLI
        S.R14 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00055158 SLLI
        S.R10 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0005515c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00055160 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00055164 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00055168 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0005516c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00055170 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00055174 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00055178 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0005517c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00055180 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00055184 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00055188 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0005518c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00055190 ADDI
        S.R23 = BitAnd((S.R23 + (4)), 0xFFFFFFFF)
        -- 0x00055194 SW
        S.mem[(S.R11 + (-4))] = S.R14
        -- 0x00055198 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0005519c BGEU
        if S.R18 >= S.R23 then S.pc = 0x55148 else S.pc = 0x551a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55148] = 22

EsoDoom.AotBlocks[0x551a0] = function(S)
        -- 0x000551a0 SLLI
        S.R15 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x000551a4 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x000551a8 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000551ac BNE
        if S.R14 ~= S.R0 then S.pc = 0x551d4 else S.pc = 0x551b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x551a0] = 4

EsoDoom.AotBlocks[0x551b0] = function(S)
        -- 0x000551b0 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x000551b4 BLTU
        if S.R19 < S.R15 then S.pc = 0x551c4 else S.pc = 0x551b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x551b0] = 2

EsoDoom.AotBlocks[0x551b8] = function(S)
        -- 0x000551b8 JAL
        S.pc = 0x551d0
        return
end
EsoDoom.AotBlockInsnCounts[0x551b8] = 1

EsoDoom.AotBlocks[0x551bc] = function(S)
        -- 0x000551bc ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x000551c0 BGEU
        if S.R19 >= S.R15 then S.pc = 0x551d0 else S.pc = 0x551c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x551bc] = 2

EsoDoom.AotBlocks[0x551c4] = function(S)
        -- 0x000551c4 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000551c8 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x000551cc BEQ
        if S.R14 == S.R0 then S.pc = 0x551bc else S.pc = 0x551d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x551c4] = 3

EsoDoom.AotBlocks[0x551d0] = function(S)
        -- 0x000551d0 SW
        S.mem[(S.R20 + (16))] = S.R9
        -- 0x000551d4 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x000551d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000551dc LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x000551e0 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x000551e4 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x000551e8 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x000551ec LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x000551f0 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x000551f4 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x000551f8 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x000551fc LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00055200 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00055204 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x551d0] = 14

EsoDoom.AotBlocks[0x551d4] = function(S)
        -- 0x000551d4 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x000551d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000551dc LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x000551e0 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x000551e4 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x000551e8 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x000551ec LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x000551f0 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x000551f4 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x000551f8 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x000551fc LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00055200 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00055204 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x551d4] = 13

EsoDoom.AotBlocks[0x55208] = function(S)
        -- 0x00055208 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005520c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00055210 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055214 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00055218 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55208] = 5

EsoDoom.AotBlocks[0x5521c] = function(S)
        -- 0x0005521c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00055220 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055224 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00055228 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005522c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055230 JAL
        S.R1 = 0x55234
        S.pc = 0x581c4
        return
end
EsoDoom.AotBlockInsnCounts[0x5521c] = 6

EsoDoom.AotBlocks[0x55234] = function(S)
        -- 0x00055234 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5513c else S.pc = 0x55238 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55234] = 1

EsoDoom.AotBlocks[0x55238] = function(S)
        -- 0x00055238 JAL
        S.pc = 0x551d4
        return
end
EsoDoom.AotBlockInsnCounts[0x55238] = 1

EsoDoom.AotBlocks[0x5523c] = function(S)
        -- 0x0005523c ADDI
        S.R2 = BitAnd((S.R2 + (-128)), 0xFFFFFFFF)
        -- 0x00055240 FSD
        S.fpu.fsd(10, S.R2 + (0))
        -- 0x00055244 SW
        S.mem[(S.R2 + (104))] = S.R20
        -- 0x00055248 SW
        S.mem[(S.R2 + (100))] = S.R21
        -- 0x0005524c LW
        S.R20 = S.mem[(S.R2 + (0))] or 0
        -- 0x00055250 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00055254 LW
        S.R16 = S.mem[(S.R10 + (56))] or 0
        -- 0x00055258 SW
        S.mem[(S.R2 + (120))] = S.R8
        -- 0x0005525c SW
        S.mem[(S.R2 + (116))] = S.R9
        -- 0x00055260 SW
        S.mem[(S.R2 + (112))] = S.R18
        -- 0x00055264 SW
        S.mem[(S.R2 + (92))] = S.R23
        -- 0x00055268 SW
        S.mem[(S.R2 + (88))] = S.R24
        -- 0x0005526c SW
        S.mem[(S.R2 + (124))] = S.R1
        -- 0x00055270 SW
        S.mem[(S.R2 + (108))] = S.R19
        -- 0x00055274 SW
        S.mem[(S.R2 + (24))] = S.R13
        -- 0x00055278 SW
        S.mem[(S.R2 + (0))] = S.R20
        -- 0x0005527c SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00055280 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055284 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00055288 ADDI
        S.R23 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005528c ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00055290 ADDI
        S.R24 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00055294 BEQ
        if S.R16 == S.R0 then S.pc = 0x552b8 else S.pc = 0x55298 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5523c] = 23

EsoDoom.AotBlocks[0x55298] = function(S)
        -- 0x00055298 LW
        S.R14 = S.mem[(S.R10 + (60))] or 0
        -- 0x0005529c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000552a0 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000552a4 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x000552a8 SW
        S.mem[(S.R16 + (4))] = S.R14
        -- 0x000552ac SW
        S.mem[(S.R16 + (8))] = S.R15
        -- 0x000552b0 JAL
        S.R1 = 0x552b4
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x55298] = 7

EsoDoom.AotBlocks[0x552b4] = function(S)
        -- 0x000552b4 SW
        S.mem[(S.R8 + (56))] = S.R0
        -- 0x000552b8 ADDI
        S.R19 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000552bc ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000552c0 BGE
        do local a = S.R21; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x552d4 else S.pc = 0x552c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x552b4] = 4

EsoDoom.AotBlocks[0x552b8] = function(S)
        -- 0x000552b8 ADDI
        S.R19 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000552bc ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000552c0 BGE
        do local a = S.R21; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x552d4 else S.pc = 0x552c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x552b8] = 3

EsoDoom.AotBlocks[0x552c4] = function(S)
        -- 0x000552c4 SLLI
        S.R19 = BitAnd((S.R21 * 2), 0xFFFFFFFF)
        -- 0x000552c8 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 1), 0xFFFFFFFF)
        -- 0x000552cc SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x000552d0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000552d4 LUI
        S.R15 = 0x7ff00000
        -- 0x000552d8 SW
        S.mem[(S.R9 + (0))] = S.R13
        -- 0x000552dc AND
        S.R14 = EsoDoom.BitAnd(S.R19, S.R15)
        -- 0x000552e0 BEQ
        if S.R14 == S.R15 then S.pc = 0x5559c else S.pc = 0x552e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x552c4] = 8

EsoDoom.AotBlocks[0x552d4] = function(S)
        -- 0x000552d4 LUI
        S.R15 = 0x7ff00000
        -- 0x000552d8 SW
        S.mem[(S.R9 + (0))] = S.R13
        -- 0x000552dc AND
        S.R14 = EsoDoom.BitAnd(S.R19, S.R15)
        -- 0x000552e0 BEQ
        if S.R14 == S.R15 then S.pc = 0x5559c else S.pc = 0x552e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x552d4] = 4

EsoDoom.AotBlocks[0x552e4] = function(S)
        -- 0x000552e4 FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x000552e8 FSD
        S.fpu.fsd(15, S.R2 + (8))
        -- 0x000552ec FLD
        S.fpu.fld(14, S.R2 + (8))
        -- 0x000552f0 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x000552f4 OP_FP
        S.fpu.op_fp(15, 2, 14, 15, 81)
        -- 0x000552f8 BEQ
        if S.R15 == S.R0 then S.pc = 0x55350 else S.pc = 0x552fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x552e4] = 6

EsoDoom.AotBlocks[0x552f0] = function(S)
        -- 0x000552f0 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x000552f4 OP_FP
        S.fpu.op_fp(15, 2, 14, 15, 81)
        -- 0x000552f8 BEQ
        if S.R15 == S.R0 then S.pc = 0x55350 else S.pc = 0x552fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x552f0] = 3

EsoDoom.AotBlocks[0x552fc] = function(S)
        -- 0x000552fc LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x00055300 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055304 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00055308 BEQ
        if S.R24 == S.R0 then S.pc = 0x55318 else S.pc = 0x5530c end
        return
end
EsoDoom.AotBlockInsnCounts[0x552fc] = 4

EsoDoom.AotBlocks[0x5530c] = function(S)
        -- 0x0005530c AUIPC
        S.R15 = 0x6830c
        -- 0x00055310 ADDI
        S.R15 = BitAnd((S.R15 + (13)), 0xFFFFFFFF)
        -- 0x00055314 SW
        S.mem[(S.R24 + (0))] = S.R15
        -- 0x00055318 AUIPC
        S.R20 = 0x68318
        -- 0x0005531c ADDI
        S.R20 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055320 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x00055324 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00055328 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005532c LW
        S.R18 = S.mem[(S.R2 + (112))] or 0
        -- 0x00055330 LW
        S.R19 = S.mem[(S.R2 + (108))] or 0
        -- 0x00055334 LW
        S.R21 = S.mem[(S.R2 + (100))] or 0
        -- 0x00055338 LW
        S.R23 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005533c LW
        S.R24 = S.mem[(S.R2 + (88))] or 0
        -- 0x00055340 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055344 LW
        S.R20 = S.mem[(S.R2 + (104))] or 0
        -- 0x00055348 ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005534c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5530c] = 17

EsoDoom.AotBlocks[0x55318] = function(S)
        -- 0x00055318 AUIPC
        S.R20 = 0x68318
        -- 0x0005531c ADDI
        S.R20 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055320 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x00055324 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00055328 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005532c LW
        S.R18 = S.mem[(S.R2 + (112))] or 0
        -- 0x00055330 LW
        S.R19 = S.mem[(S.R2 + (108))] or 0
        -- 0x00055334 LW
        S.R21 = S.mem[(S.R2 + (100))] or 0
        -- 0x00055338 LW
        S.R23 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005533c LW
        S.R24 = S.mem[(S.R2 + (88))] or 0
        -- 0x00055340 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055344 LW
        S.R20 = S.mem[(S.R2 + (104))] or 0
        -- 0x00055348 ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005534c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55318] = 14

EsoDoom.AotBlocks[0x55320] = function(S)
        -- 0x00055320 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x00055324 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00055328 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005532c LW
        S.R18 = S.mem[(S.R2 + (112))] or 0
        -- 0x00055330 LW
        S.R19 = S.mem[(S.R2 + (108))] or 0
        -- 0x00055334 LW
        S.R21 = S.mem[(S.R2 + (100))] or 0
        -- 0x00055338 LW
        S.R23 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005533c LW
        S.R24 = S.mem[(S.R2 + (88))] or 0
        -- 0x00055340 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055344 LW
        S.R20 = S.mem[(S.R2 + (104))] or 0
        -- 0x00055348 ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005534c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55320] = 12

EsoDoom.AotBlocks[0x55350] = function(S)
        -- 0x00055350 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x00055354 ADDI
        S.R12 = BitAnd((S.R2 + (56)), 0xFFFFFFFF)
        -- 0x00055358 ADDI
        S.R11 = BitAnd((S.R2 + (60)), 0xFFFFFFFF)
        -- 0x0005535c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055360 SW
        S.mem[(S.R2 + (96))] = S.R22
        -- 0x00055364 SW
        S.mem[(S.R2 + (84))] = S.R25
        -- 0x00055368 SW
        S.mem[(S.R2 + (80))] = S.R26
        -- 0x0005536c JAL
        S.R1 = 0x55370
        S.pc = 0x58608
        return
end
EsoDoom.AotBlockInsnCounts[0x55350] = 8

EsoDoom.AotBlocks[0x55370] = function(S)
        -- 0x00055370 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R19, 20), 0xFFFFFFFF)
        -- 0x00055374 LW
        S.R12 = S.mem[(S.R2 + (56))] or 0
        -- 0x00055378 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005537c BNE
        if S.R13 ~= S.R0 then S.pc = 0x555d8 else S.pc = 0x55380 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55370] = 4

EsoDoom.AotBlocks[0x55380] = function(S)
        -- 0x00055380 LW
        S.R13 = S.mem[(S.R2 + (60))] or 0
        -- 0x00055384 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00055388 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0005538c ADDI
        S.R14 = BitAnd((S.R13 + (1074)), 0xFFFFFFFF)
        -- 0x00055390 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x558d0 else S.pc = 0x55394 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55380] = 5

EsoDoom.AotBlocks[0x55394] = function(S)
        -- 0x00055394 ADDI
        S.R15 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x00055398 SUB
        S.R14 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0005539c ADDI
        S.R15 = BitAnd((S.R13 + (1042)), 0xFFFFFFFF)
        -- 0x000553a0 SLL
        S.R19 = BitAnd((S.R19 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x000553a4 SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R20, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x000553a8 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R19, S.R15), 0xFFFFFFFF)
        -- 0x000553ac OP_FP
        S.fpu.op_fp(15, 0, 20, 1, 105)
        -- 0x000553b0 LUI
        S.R11 = 0xfe100000
        -- 0x000553b4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000553b8 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x000553bc LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x000553c0 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x000553c4 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000553c8 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000553cc SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x000553d0 SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x000553d4 AUIPC
        S.R10 = 0x4913d4
        -- 0x000553d8 FLD
        S.fpu.fld(15, S.R10 + (316))
        -- 0x000553dc FLD
        S.fpu.fld(14, S.R2 + (16))
        -- 0x000553e0 AUIPC
        S.R15 = 0x4913e0
        -- 0x000553e4 FLD
        S.fpu.fld(10, S.R15 + (312))
        -- 0x000553e8 AUIPC
        S.R15 = 0x4913e8
        -- 0x000553ec FLD
        S.fpu.fld(11, S.R15 + (312))
        -- 0x000553f0 OP_FP
        S.fpu.op_fp(14, 7, 14, 15, 5)
        -- 0x000553f4 AUIPC
        S.R15 = 0x4913f4
        -- 0x000553f8 FLD
        S.fpu.fld(12, S.R15 + (308))
        -- 0x000553fc OP_FP
        S.fpu.op_fp(15, 0, 13, 0, 105)
        -- 0x00055400 OP_FP
        S.fpu.op_fp(13, 0, 0, 0, 105)
        -- 0x00055404 FMADD
        S.fpu.fmadd(14, 7, 14, 10, 1, 11)
        -- 0x00055408 FMADD
        S.fpu.fmadd(15, 7, 15, 12, 1, 14)
        -- 0x0005540c OP_FP
        S.fpu.op_fp(15, 1, 15, 13, 81)
        -- 0x00055410 OP_FP
        S.fpu.op_fp(22, 1, 15, 0, 97)
        -- 0x00055414 BEQ
        if S.R15 == S.R0 then S.pc = 0x55428 else S.pc = 0x55418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55394] = 33

EsoDoom.AotBlocks[0x553ac] = function(S)
        -- 0x000553ac OP_FP
        S.fpu.op_fp(15, 0, 20, 1, 105)
        -- 0x000553b0 LUI
        S.R11 = 0xfe100000
        -- 0x000553b4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000553b8 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x000553bc LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x000553c0 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x000553c4 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000553c8 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000553cc SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x000553d0 SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x000553d4 AUIPC
        S.R10 = 0x4913d4
        -- 0x000553d8 FLD
        S.fpu.fld(15, S.R10 + (316))
        -- 0x000553dc FLD
        S.fpu.fld(14, S.R2 + (16))
        -- 0x000553e0 AUIPC
        S.R15 = 0x4913e0
        -- 0x000553e4 FLD
        S.fpu.fld(10, S.R15 + (312))
        -- 0x000553e8 AUIPC
        S.R15 = 0x4913e8
        -- 0x000553ec FLD
        S.fpu.fld(11, S.R15 + (312))
        -- 0x000553f0 OP_FP
        S.fpu.op_fp(14, 7, 14, 15, 5)
        -- 0x000553f4 AUIPC
        S.R15 = 0x4913f4
        -- 0x000553f8 FLD
        S.fpu.fld(12, S.R15 + (308))
        -- 0x000553fc OP_FP
        S.fpu.op_fp(15, 0, 13, 0, 105)
        -- 0x00055400 OP_FP
        S.fpu.op_fp(13, 0, 0, 0, 105)
        -- 0x00055404 FMADD
        S.fpu.fmadd(14, 7, 14, 10, 1, 11)
        -- 0x00055408 FMADD
        S.fpu.fmadd(15, 7, 15, 12, 1, 14)
        -- 0x0005540c OP_FP
        S.fpu.op_fp(15, 1, 15, 13, 81)
        -- 0x00055410 OP_FP
        S.fpu.op_fp(22, 1, 15, 0, 97)
        -- 0x00055414 BEQ
        if S.R15 == S.R0 then S.pc = 0x55428 else S.pc = 0x55418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x553ac] = 27

EsoDoom.AotBlocks[0x553cc] = function(S)
        -- 0x000553cc SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x000553d0 SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x000553d4 AUIPC
        S.R10 = 0x4913d4
        -- 0x000553d8 FLD
        S.fpu.fld(15, S.R10 + (316))
        -- 0x000553dc FLD
        S.fpu.fld(14, S.R2 + (16))
        -- 0x000553e0 AUIPC
        S.R15 = 0x4913e0
        -- 0x000553e4 FLD
        S.fpu.fld(10, S.R15 + (312))
        -- 0x000553e8 AUIPC
        S.R15 = 0x4913e8
        -- 0x000553ec FLD
        S.fpu.fld(11, S.R15 + (312))
        -- 0x000553f0 OP_FP
        S.fpu.op_fp(14, 7, 14, 15, 5)
        -- 0x000553f4 AUIPC
        S.R15 = 0x4913f4
        -- 0x000553f8 FLD
        S.fpu.fld(12, S.R15 + (308))
        -- 0x000553fc OP_FP
        S.fpu.op_fp(15, 0, 13, 0, 105)
        -- 0x00055400 OP_FP
        S.fpu.op_fp(13, 0, 0, 0, 105)
        -- 0x00055404 FMADD
        S.fpu.fmadd(14, 7, 14, 10, 1, 11)
        -- 0x00055408 FMADD
        S.fpu.fmadd(15, 7, 15, 12, 1, 14)
        -- 0x0005540c OP_FP
        S.fpu.op_fp(15, 1, 15, 13, 81)
        -- 0x00055410 OP_FP
        S.fpu.op_fp(22, 1, 15, 0, 97)
        -- 0x00055414 BEQ
        if S.R15 == S.R0 then S.pc = 0x55428 else S.pc = 0x55418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x553cc] = 19

EsoDoom.AotBlocks[0x55418] = function(S)
        -- 0x00055418 OP_FP
        S.fpu.op_fp(14, 0, 22, 0, 105)
        -- 0x0005541c OP_FP
        S.fpu.op_fp(15, 2, 14, 15, 81)
        -- 0x00055420 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x00055424 SUB
        S.R22 = BitAnd((S.R22 - S.R15), 0xFFFFFFFF)
        -- 0x00055428 SUB
        S.R15 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x0005542c ADDI
        S.R14 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00055430 ADDI
        S.R16 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00055434 BLTU
        if S.R14 < S.R22 then S.pc = 0x55618 else S.pc = 0x55438 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55418] = 8

EsoDoom.AotBlocks[0x55428] = function(S)
        -- 0x00055428 SUB
        S.R15 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x0005542c ADDI
        S.R14 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00055430 ADDI
        S.R16 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00055434 BLTU
        if S.R14 < S.R22 then S.pc = 0x55618 else S.pc = 0x55438 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55428] = 4

EsoDoom.AotBlocks[0x55438] = function(S)
        -- 0x00055438 AUIPC
        S.R12 = 0x47c438
        -- 0x0005543c ADDI
        S.R12 = BitAnd((S.R12 + (1544)), 0xFFFFFFFF)
        -- 0x00055440 SLLI
        S.R14 = BitAnd((S.R22 * 8), 0xFFFFFFFF)
        -- 0x00055444 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00055448 FLD
        S.fpu.fld(15, S.R14 + (0))
        -- 0x0005544c FLD
        S.fpu.fld(14, S.R2 + (8))
        -- 0x00055450 OP_FP
        S.fpu.op_fp(14, 1, 14, 15, 81)
        -- 0x00055454 BNE
        if S.R14 ~= S.R0 then S.pc = 0x558dc else S.pc = 0x55458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55438] = 8

EsoDoom.AotBlocks[0x55458] = function(S)
        -- 0x00055458 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5625c else S.pc = 0x5545c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55458] = 1

EsoDoom.AotBlocks[0x5545c] = function(S)
        -- 0x0005545c ADD
        S.R16 = BitAnd((S.R16 + S.R22), 0xFFFFFFFF)
        -- 0x00055460 SW
        S.mem[(S.R2 + (28))] = S.R22
        -- 0x00055464 SW
        S.mem[(S.R2 + (32))] = S.R0
        -- 0x00055468 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005546c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00055470 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00055474 BLTU
        if S.R15 < S.R18 then S.pc = 0x55644 else S.pc = 0x55478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5545c] = 7

EsoDoom.AotBlocks[0x5546c] = function(S)
        -- 0x0005546c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00055470 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00055474 BLTU
        if S.R15 < S.R18 then S.pc = 0x55644 else S.pc = 0x55478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5546c] = 3

EsoDoom.AotBlocks[0x55478] = function(S)
        -- 0x00055478 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0005547c BGE
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x558a8 else S.pc = 0x55480 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55478] = 2

EsoDoom.AotBlocks[0x55480] = function(S)
        -- 0x00055480 ADDI
        S.R18 = BitAnd((S.R18 + (-4)), 0xFFFFFFFF)
        -- 0x00055484 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00055488 BEQ
        if S.R18 == S.R14 then S.pc = 0x5635c else S.pc = 0x5548c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55480] = 3

EsoDoom.AotBlocks[0x5548c] = function(S)
        -- 0x0005548c BEQ
        if S.R18 == S.R15 then S.pc = 0x55b10 else S.pc = 0x55490 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5548c] = 1

EsoDoom.AotBlocks[0x55490] = function(S)
        -- 0x00055490 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00055494 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055498 BEQ
        if S.R18 == S.R15 then S.pc = 0x56044 else S.pc = 0x5549c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55490] = 3

EsoDoom.AotBlocks[0x5549c] = function(S)
        -- 0x0005549c ADDI
        S.R18 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000554a0 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000554a4 ADD
        S.R15 = BitAnd((S.R23 + S.R22), 0xFFFFFFFF)
        -- 0x000554a8 ADDI
        S.R19 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000554ac SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x000554b0 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000554b4 BLT
        do local a = S.R0; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x554bc else S.pc = 0x554b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5549c] = 7

EsoDoom.AotBlocks[0x554a4] = function(S)
        -- 0x000554a4 ADD
        S.R15 = BitAnd((S.R23 + S.R22), 0xFFFFFFFF)
        -- 0x000554a8 ADDI
        S.R19 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000554ac SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x000554b0 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000554b4 BLT
        do local a = S.R0; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x554bc else S.pc = 0x554b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x554a4] = 5

EsoDoom.AotBlocks[0x554b8] = function(S)
        -- 0x000554b8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000554bc ADDI
        S.R13 = BitAnd((S.R0 + (23)), 0xFFFFFFFF)
        -- 0x000554c0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000554c4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000554c8 BLT
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x554d0 else S.pc = 0x554cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x554b8] = 5

EsoDoom.AotBlocks[0x554bc] = function(S)
        -- 0x000554bc ADDI
        S.R13 = BitAnd((S.R0 + (23)), 0xFFFFFFFF)
        -- 0x000554c0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000554c4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000554c8 BLT
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x554d0 else S.pc = 0x554cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x554bc] = 4

EsoDoom.AotBlocks[0x554cc] = function(S)
        -- 0x000554cc JAL
        S.pc = 0x56500
        return
end
EsoDoom.AotBlockInsnCounts[0x554cc] = 1

EsoDoom.AotBlocks[0x554d0] = function(S)
        -- 0x000554d0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000554d4 ADDI
        S.R13 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x000554d8 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000554dc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000554e0 BGEU
        if S.R12 >= S.R13 then S.pc = 0x554d0 else S.pc = 0x554e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x554d0] = 5

EsoDoom.AotBlocks[0x554e4] = function(S)
        -- 0x000554e4 SW
        S.mem[(S.R8 + (60))] = S.R11
        -- 0x000554e8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000554ec SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x000554f0 JAL
        S.R1 = 0x554f4
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x554e4] = 4

EsoDoom.AotBlocks[0x554e8] = function(S)
        -- 0x000554e8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000554ec SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x000554f0 JAL
        S.R1 = 0x554f4
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x554e8] = 3

EsoDoom.AotBlocks[0x554f4] = function(S)
        -- 0x000554f4 LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x000554f8 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000554fc BEQ
        if S.R10 == S.R0 then S.pc = 0x56410 else S.pc = 0x55500 end
        return
end
EsoDoom.AotBlockInsnCounts[0x554f4] = 3

EsoDoom.AotBlocks[0x55500] = function(S)
        -- 0x00055500 SW
        S.mem[(S.R8 + (56))] = S.R10
        -- 0x00055504 SLTIU
        S.R15 = (S.R19 < 0xf) and 1 or 0
        -- 0x00055508 BEQ
        if S.R15 == S.R0 then S.pc = 0x55cc8 else S.pc = 0x5550c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55500] = 3

EsoDoom.AotBlocks[0x5550c] = function(S)
        -- 0x0005550c BEQ
        if S.R21 == S.R0 then S.pc = 0x55cc8 else S.pc = 0x55510 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5550c] = 1

EsoDoom.AotBlocks[0x55510] = function(S)
        -- 0x00055510 BGE
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55eac else S.pc = 0x55514 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55510] = 1

EsoDoom.AotBlocks[0x55514] = function(S)
        -- 0x00055514 ANDI
        S.R15 = EsoDoom.BitAnd(S.R22, 0xf)
        -- 0x00055518 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0005551c AUIPC
        S.R12 = 0x47c51c
        -- 0x00055520 ADDI
        S.R12 = BitAnd((S.R12 + (1316)), 0xFFFFFFFF)
        -- 0x00055524 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00055528 FLD
        S.fpu.fld(14, S.R15 + (0))
        -- 0x0005552c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 4), 0xFFFFFFFF)
        -- 0x00055530 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x00055534 BEQ
        if S.R14 == S.R0 then S.pc = 0x55f4c else S.pc = 0x55538 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55514] = 9

EsoDoom.AotBlocks[0x55538] = function(S)
        -- 0x00055538 AUIPC
        S.R14 = 0x47c538
        -- 0x0005553c FLD
        S.fpu.fld(15, S.R14 + (1280))
        -- 0x00055540 FLD
        S.fpu.fld(13, S.R2 + (8))
        -- 0x00055544 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00055548 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005554c OP_FP
        S.fpu.op_fp(15, 7, 13, 15, 13)
        -- 0x00055550 BEQ
        if S.R15 == S.R0 then S.pc = 0x55b50 else S.pc = 0x55554 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55538] = 7

EsoDoom.AotBlocks[0x55550] = function(S)
        -- 0x00055550 BEQ
        if S.R15 == S.R0 then S.pc = 0x55b50 else S.pc = 0x55554 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55550] = 1

EsoDoom.AotBlocks[0x55554] = function(S)
        -- 0x00055554 AUIPC
        S.R14 = 0x47c554
        -- 0x00055558 ADDI
        S.R14 = BitAnd((S.R14 + (1220)), 0xFFFFFFFF)
        -- 0x0005555c JAL
        S.pc = 0x55568
        return
end
EsoDoom.AotBlockInsnCounts[0x55554] = 3

EsoDoom.AotBlocks[0x55560] = function(S)
        -- 0x00055560 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00055564 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00055568 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005556c BNE
        if S.R12 ~= S.R0 then S.pc = 0x55580 else S.pc = 0x55570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55560] = 4

EsoDoom.AotBlocks[0x55568] = function(S)
        -- 0x00055568 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005556c BNE
        if S.R12 ~= S.R0 then S.pc = 0x55580 else S.pc = 0x55570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55568] = 2

EsoDoom.AotBlocks[0x55570] = function(S)
        -- 0x00055570 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00055574 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00055578 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005557c BEQ
        if S.R12 == S.R0 then S.pc = 0x55560 else S.pc = 0x55580 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55570] = 4

EsoDoom.AotBlocks[0x55578] = function(S)
        -- 0x00055578 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005557c BEQ
        if S.R12 == S.R0 then S.pc = 0x55560 else S.pc = 0x55580 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55578] = 2

EsoDoom.AotBlocks[0x55580] = function(S)
        -- 0x00055580 FLD
        S.fpu.fld(13, S.R14 + (0))
        -- 0x00055584 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00055588 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005558c OP_FP
        S.fpu.op_fp(14, 7, 14, 13, 9)
        -- 0x00055590 BEQ
        if S.R15 == S.R0 then S.pc = 0x55b50 else S.pc = 0x55594 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55580] = 5

EsoDoom.AotBlocks[0x55594] = function(S)
        -- 0x00055594 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00055598 JAL
        S.pc = 0x55578
        return
end
EsoDoom.AotBlockInsnCounts[0x55594] = 2

EsoDoom.AotBlocks[0x5559c] = function(S)
        -- 0x0005559c LW
        S.R13 = S.mem[(S.R2 + (24))] or 0
        -- 0x000555a0 SLLI
        S.R15 = BitAnd((S.R19 * 4096), 0xFFFFFFFF)
        -- 0x000555a4 LUI
        S.R14 = 0x2000
        -- 0x000555a8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x000555ac ADDI
        S.R14 = BitAnd((S.R14 + (1807)), 0xFFFFFFFF)
        -- 0x000555b0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x000555b4 SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x000555b8 BEQ
        if S.R15 == S.R0 then S.pc = 0x555fc else S.pc = 0x555bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5559c] = 8

EsoDoom.AotBlocks[0x555bc] = function(S)
        -- 0x000555bc AUIPC
        S.R20 = 0x6a5bc
        -- 0x000555c0 ADDI
        S.R20 = BitAnd((S.R20 + (784)), 0xFFFFFFFF)
        -- 0x000555c4 BEQ
        if S.R24 == S.R0 then S.pc = 0x55320 else S.pc = 0x555c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x555bc] = 3

EsoDoom.AotBlocks[0x555c8] = function(S)
        -- 0x000555c8 AUIPC
        S.R15 = 0x6a5c8
        -- 0x000555cc ADDI
        S.R15 = BitAnd((S.R15 + (775)), 0xFFFFFFFF)
        -- 0x000555d0 SW
        S.mem[(S.R24 + (0))] = S.R15
        -- 0x000555d4 JAL
        S.pc = 0x55320
        return
end
EsoDoom.AotBlockInsnCounts[0x555c8] = 4

EsoDoom.AotBlocks[0x555d8] = function(S)
        -- 0x000555d8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000555dc LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x000555e0 ADDI
        S.R13 = BitAnd((S.R13 + (-1023)), 0xFFFFFFFF)
        -- 0x000555e4 SLLI
        S.R11 = BitAnd((S.R15 * 4096), 0xFFFFFFFF)
        -- 0x000555e8 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 12), 0xFFFFFFFF)
        -- 0x000555ec LUI
        S.R15 = 0x3ff00000
        -- 0x000555f0 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x000555f4 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000555f8 JAL
        S.pc = 0x553cc
        return
end
EsoDoom.AotBlockInsnCounts[0x555d8] = 9

EsoDoom.AotBlocks[0x555fc] = function(S)
        -- 0x000555fc AUIPC
        S.R20 = 0x6a5fc
        -- 0x00055600 ADDI
        S.R20 = BitAnd((S.R20 + (708)), 0xFFFFFFFF)
        -- 0x00055604 AUIPC
        S.R15 = 0x6a604
        -- 0x00055608 ADDI
        S.R15 = BitAnd((S.R15 + (708)), 0xFFFFFFFF)
        -- 0x0005560c BEQ
        if S.R24 == S.R0 then S.pc = 0x55320 else S.pc = 0x55610 end
        return
end
EsoDoom.AotBlockInsnCounts[0x555fc] = 5

EsoDoom.AotBlocks[0x55610] = function(S)
        -- 0x00055610 SW
        S.mem[(S.R24 + (0))] = S.R15
        -- 0x00055614 JAL
        S.pc = 0x55320
        return
end
EsoDoom.AotBlockInsnCounts[0x55610] = 2

EsoDoom.AotBlocks[0x55618] = function(S)
        -- 0x00055618 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005561c SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x00055620 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055624 BLT
        do local a = S.R16; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5588c else S.pc = 0x55628 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55618] = 4

EsoDoom.AotBlocks[0x55620] = function(S)
        -- 0x00055620 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055624 BLT
        do local a = S.R16; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5588c else S.pc = 0x55628 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55620] = 2

EsoDoom.AotBlocks[0x55628] = function(S)
        -- 0x00055628 BGE
        do local a = S.R22; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5589c else S.pc = 0x5562c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55628] = 1

EsoDoom.AotBlocks[0x5562c] = function(S)
        -- 0x0005562c SUB
        S.R15 = BitAnd((S.R0 - S.R22), 0xFFFFFFFF)
        -- 0x00055630 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00055634 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x00055638 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005563c SUB
        S.R25 = BitAnd((S.R25 - S.R22), 0xFFFFFFFF)
        -- 0x00055640 BGEU
        if S.R15 >= S.R18 then S.pc = 0x55478 else S.pc = 0x55644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5562c] = 6

EsoDoom.AotBlocks[0x5563c] = function(S)
        -- 0x0005563c SUB
        S.R25 = BitAnd((S.R25 - S.R22), 0xFFFFFFFF)
        -- 0x00055640 BGEU
        if S.R15 >= S.R18 then S.pc = 0x55478 else S.pc = 0x55644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5563c] = 2

EsoDoom.AotBlocks[0x55644] = function(S)
        -- 0x00055644 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055648 SW
        S.mem[(S.R8 + (60))] = S.R0
        -- 0x0005564c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055650 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055654 SW
        S.mem[(S.R2 + (36))] = S.R16
        -- 0x00055658 JAL
        S.R1 = 0x5565c
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x55644] = 6

EsoDoom.AotBlocks[0x55648] = function(S)
        -- 0x00055648 SW
        S.mem[(S.R8 + (60))] = S.R0
        -- 0x0005564c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055650 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055654 SW
        S.mem[(S.R2 + (36))] = S.R16
        -- 0x00055658 JAL
        S.R1 = 0x5565c
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x55648] = 5

EsoDoom.AotBlocks[0x5565c] = function(S)
        -- 0x0005565c LW
        S.R16 = S.mem[(S.R2 + (36))] or 0
        -- 0x00055660 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055664 BEQ
        if S.R10 == S.R0 then S.pc = 0x56410 else S.pc = 0x55668 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5565c] = 3

EsoDoom.AotBlocks[0x55668] = function(S)
        -- 0x00055668 SW
        S.mem[(S.R8 + (56))] = S.R20
        -- 0x0005566c SLTI
        do local a = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (15)) and 1 or 0 end
        -- 0x00055670 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x00055674 BEQ
        if S.R15 == S.R0 then S.pc = 0x5567c else S.pc = 0x55678 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55668] = 4

EsoDoom.AotBlocks[0x55678] = function(S)
        -- 0x00055678 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x558e8 else S.pc = 0x5567c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55678] = 1

EsoDoom.AotBlocks[0x5567c] = function(S)
        -- 0x0005567c BNE
        if S.R19 ~= S.R0 then S.pc = 0x5597c else S.pc = 0x55680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5567c] = 1

EsoDoom.AotBlocks[0x55680] = function(S)
        -- 0x00055680 LW
        S.R15 = S.mem[(S.R2 + (56))] or 0
        -- 0x00055684 ADDI
        S.R14 = BitAnd((S.R0 + (54)), 0xFFFFFFFF)
        -- 0x00055688 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005568c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00055690 ADDI
        S.R19 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00055694 ADD
        S.R16 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x00055698 SW
        S.mem[(S.R2 + (36))] = S.R19
        -- 0x0005569c ADD
        S.R14 = BitAnd((S.R25 + S.R14), 0xFFFFFFFF)
        -- 0x000556a0 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000556a4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000556a8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000556ac SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x000556b0 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000556b4 JAL
        S.R1 = 0x556b8
        S.pc = 0x57b24
        return
end
EsoDoom.AotBlockInsnCounts[0x55680] = 14

EsoDoom.AotBlocks[0x556a4] = function(S)
        -- 0x000556a4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000556a8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000556ac SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x000556b0 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000556b4 JAL
        S.R1 = 0x556b8
        S.pc = 0x57b24
        return
end
EsoDoom.AotBlockInsnCounts[0x556a4] = 5

EsoDoom.AotBlocks[0x556b8] = function(S)
        -- 0x000556b8 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x000556bc LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x000556c0 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000556c4 BEQ
        if S.R25 == S.R0 then S.pc = 0x562c0 else S.pc = 0x556c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x556b8] = 4

EsoDoom.AotBlocks[0x556c8] = function(S)
        -- 0x000556c8 BGE
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x562c0 else S.pc = 0x556cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x556c8] = 1

EsoDoom.AotBlocks[0x556cc] = function(S)
        -- 0x000556cc ADDI
        S.R15 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000556d0 BGE
        do local a = S.R16; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x556d8 else S.pc = 0x556d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x556cc] = 2

EsoDoom.AotBlocks[0x556d4] = function(S)
        -- 0x000556d4 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000556d8 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000556dc SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x000556e0 SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x000556e4 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x000556e8 BEQ
        if S.R15 == S.R0 then S.pc = 0x55740 else S.pc = 0x556ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x556d4] = 6

EsoDoom.AotBlocks[0x556d8] = function(S)
        -- 0x000556d8 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000556dc SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x000556e0 SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x000556e4 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x000556e8 BEQ
        if S.R15 == S.R0 then S.pc = 0x55740 else S.pc = 0x556ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x556d8] = 5

EsoDoom.AotBlocks[0x556ec] = function(S)
        -- 0x000556ec BEQ
        if S.R26 == S.R0 then S.pc = 0x56384 else S.pc = 0x556f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x556ec] = 1

EsoDoom.AotBlocks[0x556f0] = function(S)
        -- 0x000556f0 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000556f4 ADDI
        S.R12 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000556f8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000556fc SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055700 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055704 JAL
        S.R1 = 0x55708
        S.pc = 0x57ed0
        return
end
EsoDoom.AotBlockInsnCounts[0x556f0] = 6

EsoDoom.AotBlocks[0x55708] = function(S)
        -- 0x00055708 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005570c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055710 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055714 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055718 JAL
        S.R1 = 0x5571c
        S.pc = 0x57bf4
        return
end
EsoDoom.AotBlockInsnCounts[0x55708] = 5

EsoDoom.AotBlocks[0x5571c] = function(S)
        -- 0x0005571c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055720 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055724 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055728 JAL
        S.R1 = 0x5572c
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x5571c] = 4

EsoDoom.AotBlocks[0x5572c] = function(S)
        -- 0x0005572c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055730 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055734 LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055738 SUB
        S.R12 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x0005573c BNE
        if S.R15 ~= S.R26 then S.pc = 0x55e70 else S.pc = 0x55740 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5572c] = 5

EsoDoom.AotBlocks[0x55740] = function(S)
        -- 0x00055740 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055744 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055748 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x0005574c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055750 JAL
        S.R1 = 0x55754
        S.pc = 0x57b24
        return
end
EsoDoom.AotBlockInsnCounts[0x55740] = 5

EsoDoom.AotBlocks[0x55754] = function(S)
        -- 0x00055754 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055758 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005575c LW
        S.R16 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055760 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055764 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55d40 else S.pc = 0x55768 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55754] = 5

EsoDoom.AotBlocks[0x55768] = function(S)
        -- 0x00055768 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005576c BLT
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55f58 else S.pc = 0x55770 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55768] = 2

EsoDoom.AotBlocks[0x55770] = function(S)
        -- 0x00055770 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00055774 BNE
        if S.R13 ~= S.R0 then S.pc = 0x55f58 else S.pc = 0x55778 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55770] = 2

EsoDoom.AotBlocks[0x55778] = function(S)
        -- 0x00055778 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005577c SLLI
        S.R13 = BitAnd((S.R13 * 4096), 0xFFFFFFFF)
        -- 0x00055780 BNE
        if S.R13 ~= S.R0 then S.pc = 0x55f58 else S.pc = 0x55784 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55778] = 3

EsoDoom.AotBlocks[0x55784] = function(S)
        -- 0x00055784 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00055788 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 20), 0xFFFFFFFF)
        -- 0x0005578c ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x7ff)
        -- 0x00055790 BEQ
        if S.R13 == S.R0 then S.pc = 0x55f58 else S.pc = 0x55794 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55784] = 4

EsoDoom.AotBlocks[0x55794] = function(S)
        -- 0x00055794 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x00055798 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005579c ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x000557a0 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x000557a4 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000557a8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x000557ac BEQ
        if S.R15 == S.R0 then S.pc = 0x55e94 else S.pc = 0x557b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55794] = 7

EsoDoom.AotBlocks[0x557a4] = function(S)
        -- 0x000557a4 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000557a8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x000557ac BEQ
        if S.R15 == S.R0 then S.pc = 0x55e94 else S.pc = 0x557b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x557a4] = 3

EsoDoom.AotBlocks[0x557b0] = function(S)
        -- 0x000557b0 ADDI
        S.R13 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x000557b4 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5602c else S.pc = 0x557b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x557b0] = 2

EsoDoom.AotBlocks[0x557b8] = function(S)
        -- 0x000557b8 ADDI
        S.R13 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x000557bc SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x000557c0 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000557c4 ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x000557c8 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x000557cc BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5599c else S.pc = 0x557d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x557b8] = 6

EsoDoom.AotBlocks[0x557cc] = function(S)
        -- 0x000557cc BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5599c else S.pc = 0x557d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x557cc] = 1

EsoDoom.AotBlocks[0x557d0] = function(S)
        -- 0x000557d0 BGE
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x557e8 else S.pc = 0x557d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x557d0] = 1

EsoDoom.AotBlocks[0x557d4] = function(S)
        -- 0x000557d4 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000557d8 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000557dc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000557e0 JAL
        S.R1 = 0x557e4
        S.pc = 0x5803c
        return
end
EsoDoom.AotBlockInsnCounts[0x557d4] = 4

EsoDoom.AotBlocks[0x557e4] = function(S)
        -- 0x000557e4 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000557e8 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x000557ec SLTI
        do local a = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (3)) and 1 or 0 end
        -- 0x000557f0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000557f4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x559bc else S.pc = 0x557f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x557e4] = 5

EsoDoom.AotBlocks[0x557e8] = function(S)
        -- 0x000557e8 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x000557ec SLTI
        do local a = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (3)) and 1 or 0 end
        -- 0x000557f0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000557f4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x559bc else S.pc = 0x557f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x557e8] = 4

EsoDoom.AotBlocks[0x557f8] = function(S)
        -- 0x000557f8 BLT
        do local a = S.R0; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55af4 else S.pc = 0x557fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x557f8] = 1

EsoDoom.AotBlocks[0x557fc] = function(S)
        -- 0x000557fc BEQ
        if S.R15 == S.R0 then S.pc = 0x55af4 else S.pc = 0x55800 end
        return
end
EsoDoom.AotBlockInsnCounts[0x557fc] = 1

EsoDoom.AotBlocks[0x55800] = function(S)
        -- 0x00055800 BNE
        if S.R19 ~= S.R0 then S.pc = 0x55f28 else S.pc = 0x55804 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55800] = 1

EsoDoom.AotBlocks[0x55804] = function(S)
        -- 0x00055804 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055808 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005580c ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00055810 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055814 JAL
        S.R1 = 0x55818
        S.pc = 0x576e0
        return
end
EsoDoom.AotBlockInsnCounts[0x55804] = 5

EsoDoom.AotBlocks[0x55818] = function(S)
        -- 0x00055818 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005581c ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055820 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055824 JAL
        S.R1 = 0x55828
        S.pc = 0x581c4
        return
end
EsoDoom.AotBlockInsnCounts[0x55818] = 4

EsoDoom.AotBlocks[0x55828] = function(S)
        -- 0x00055828 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55f28 else S.pc = 0x5582c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55828] = 1

EsoDoom.AotBlocks[0x5582c] = function(S)
        -- 0x0005582c ADDI
        S.R15 = BitAnd((S.R0 + (49)), 0xFFFFFFFF)
        -- 0x00055830 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00055834 SB
        do local a = S.R20 + (0)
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
        -- 0x00055838 ADDI
        S.R19 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0005583c ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055840 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055844 JAL
        S.R1 = 0x55848
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x5582c] = 7

EsoDoom.AotBlocks[0x5583c] = function(S)
        -- 0x0005583c ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055840 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055844 JAL
        S.R1 = 0x55848
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x5583c] = 3

EsoDoom.AotBlocks[0x55848] = function(S)
        -- 0x00055848 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0005584c BEQ
        if S.R21 == S.R0 then S.pc = 0x5585c else S.pc = 0x55850 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55848] = 2

EsoDoom.AotBlocks[0x55850] = function(S)
        -- 0x00055850 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00055854 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055858 JAL
        S.R1 = 0x5585c
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x55850] = 3

EsoDoom.AotBlocks[0x5585c] = function(S)
        -- 0x0005585c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055860 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055864 JAL
        S.R1 = 0x55868
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x5585c] = 3

EsoDoom.AotBlocks[0x55868] = function(S)
        -- 0x00055868 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005586c SB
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
        -- 0x00055870 SW
        S.mem[(S.R15 + (0))] = S.R18
        -- 0x00055874 BEQ
        if S.R24 == S.R0 then S.pc = 0x55b40 else S.pc = 0x55878 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55868] = 4

EsoDoom.AotBlocks[0x55878] = function(S)
        -- 0x00055878 LW
        S.R22 = S.mem[(S.R2 + (96))] or 0
        -- 0x0005587c LW
        S.R25 = S.mem[(S.R2 + (84))] or 0
        -- 0x00055880 LW
        S.R26 = S.mem[(S.R2 + (80))] or 0
        -- 0x00055884 SW
        S.mem[(S.R24 + (0))] = S.R19
        -- 0x00055888 JAL
        S.pc = 0x55320
        return
end
EsoDoom.AotBlockInsnCounts[0x55878] = 5

EsoDoom.AotBlocks[0x5588c] = function(S)
        -- 0x0005588c ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055890 SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00055894 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055898 BLT
        do local a = S.R22; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5562c else S.pc = 0x5589c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5588c] = 4

EsoDoom.AotBlocks[0x5589c] = function(S)
        -- 0x0005589c ADD
        S.R16 = BitAnd((S.R16 + S.R22), 0xFFFFFFFF)
        -- 0x000558a0 SW
        S.mem[(S.R2 + (28))] = S.R22
        -- 0x000558a4 JAL
        S.pc = 0x5546c
        return
end
EsoDoom.AotBlockInsnCounts[0x5589c] = 3

EsoDoom.AotBlocks[0x558a8] = function(S)
        -- 0x000558a8 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000558ac BEQ
        if S.R18 == S.R14 then S.pc = 0x56368 else S.pc = 0x558b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x558a8] = 2

EsoDoom.AotBlocks[0x558b0] = function(S)
        -- 0x000558b0 BEQ
        if S.R18 == S.R15 then S.pc = 0x55b04 else S.pc = 0x558b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x558b0] = 1

EsoDoom.AotBlocks[0x558b4] = function(S)
        -- 0x000558b4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000558b8 BEQ
        if S.R18 == S.R15 then S.pc = 0x56040 else S.pc = 0x558bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x558b4] = 2

EsoDoom.AotBlocks[0x558bc] = function(S)
        -- 0x000558bc ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000558c0 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000558c4 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000558c8 BEQ
        if S.R18 == S.R15 then S.pc = 0x554a4 else S.pc = 0x558cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x558bc] = 4

EsoDoom.AotBlocks[0x558cc] = function(S)
        -- 0x000558cc JAL
        S.pc = 0x55648
        return
end
EsoDoom.AotBlockInsnCounts[0x558cc] = 1

EsoDoom.AotBlocks[0x558d0] = function(S)
        -- 0x000558d0 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000558d4 SLL
        S.R20 = BitAnd((S.R20 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x000558d8 JAL
        S.pc = 0x553ac
        return
end
EsoDoom.AotBlockInsnCounts[0x558d0] = 3

EsoDoom.AotBlocks[0x558dc] = function(S)
        -- 0x000558dc ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x000558e0 SW
        S.mem[(S.R2 + (32))] = S.R0
        -- 0x000558e4 JAL
        S.pc = 0x55620
        return
end
EsoDoom.AotBlockInsnCounts[0x558dc] = 3

EsoDoom.AotBlocks[0x558e8] = function(S)
        -- 0x000558e8 AUIPC
        S.R15 = 0x47c8e8
        -- 0x000558ec ADDI
        S.R15 = BitAnd((S.R15 + (344)), 0xFFFFFFFF)
        -- 0x000558f0 SLLI
        S.R14 = BitAnd((S.R22 * 8), 0xFFFFFFFF)
        -- 0x000558f4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000558f8 FLD
        S.fpu.fld(14, S.R15 + (0))
        -- 0x000558fc ADDI
        S.R19 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00055900 ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00055904 FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x00055908 FLD
        S.fpu.fld(13, S.R2 + (8))
        -- 0x0005590c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055910 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 13)
        -- 0x00055914 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055918 OP_FP
        S.fpu.op_fp(15, 0, 14, 0, 105)
        -- 0x0005591c ADDI
        S.R13 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055920 SB
        do local a = S.R20 + (0)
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
        -- 0x00055924 FNMSUB
        S.fpu.fnmsub(15, 7, 15, 14, 1, 13)
        -- 0x00055928 BEQ
        if S.R19 == S.R11 then S.pc = 0x563e4 else S.pc = 0x5592c end
        return
end
EsoDoom.AotBlockInsnCounts[0x558e8] = 17

EsoDoom.AotBlocks[0x55900] = function(S)
        -- 0x00055900 ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00055904 FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x00055908 FLD
        S.fpu.fld(13, S.R2 + (8))
        -- 0x0005590c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055910 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 13)
        -- 0x00055914 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055918 OP_FP
        S.fpu.op_fp(15, 0, 14, 0, 105)
        -- 0x0005591c ADDI
        S.R13 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055920 SB
        do local a = S.R20 + (0)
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
        -- 0x00055924 FNMSUB
        S.fpu.fnmsub(15, 7, 15, 14, 1, 13)
        -- 0x00055928 BEQ
        if S.R19 == S.R11 then S.pc = 0x563e4 else S.pc = 0x5592c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55900] = 11

EsoDoom.AotBlocks[0x55904] = function(S)
        -- 0x00055904 FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x00055908 FLD
        S.fpu.fld(13, S.R2 + (8))
        -- 0x0005590c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055910 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 13)
        -- 0x00055914 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055918 OP_FP
        S.fpu.op_fp(15, 0, 14, 0, 105)
        -- 0x0005591c ADDI
        S.R13 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055920 SB
        do local a = S.R20 + (0)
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
        -- 0x00055924 FNMSUB
        S.fpu.fnmsub(15, 7, 15, 14, 1, 13)
        -- 0x00055928 BEQ
        if S.R19 == S.R11 then S.pc = 0x563e4 else S.pc = 0x5592c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55904] = 10

EsoDoom.AotBlocks[0x5592c] = function(S)
        -- 0x0005592c AUIPC
        S.R14 = 0x49192c
        -- 0x00055930 FLD
        S.fpu.fld(13, S.R14 + (-1020))
        -- 0x00055934 OP_FP
        S.fpu.op_fp(11, 0, 0, 0, 105)
        -- 0x00055938 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0005593c JAL
        S.pc = 0x55964
        return
end
EsoDoom.AotBlockInsnCounts[0x5592c] = 5

EsoDoom.AotBlocks[0x55940] = function(S)
        -- 0x00055940 OP_FP
        S.fpu.op_fp(12, 7, 15, 14, 13)
        -- 0x00055944 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00055948 ADD
        S.R13 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0005594c OP_FP
        S.fpu.op_fp(14, 1, 12, 0, 97)
        -- 0x00055950 OP_FP
        S.fpu.op_fp(12, 0, 14, 0, 105)
        -- 0x00055954 ADDI
        S.R12 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055958 SB
        do local a = S.R15 + (-1)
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
        -- 0x0005595c FNMSUB
        S.fpu.fnmsub(15, 7, 12, 14, 1, 15)
        -- 0x00055960 BEQ
        if S.R13 == S.R19 then S.pc = 0x563e4 else S.pc = 0x55964 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55940] = 9

EsoDoom.AotBlocks[0x55964] = function(S)
        -- 0x00055964 OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 9)
        -- 0x00055968 OP_FP
        S.fpu.op_fp(14, 2, 15, 11, 81)
        -- 0x0005596c BEQ
        if S.R14 == S.R0 then S.pc = 0x55940 else S.pc = 0x55970 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55964] = 3

EsoDoom.AotBlocks[0x55970] = function(S)
        -- 0x00055970 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00055974 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00055978 JAL
        S.pc = 0x5585c
        return
end
EsoDoom.AotBlockInsnCounts[0x55970] = 3

EsoDoom.AotBlocks[0x5597c] = function(S)
        -- 0x0005597c ADDI
        S.R14 = BitAnd((S.R14 + (1075)), 0xFFFFFFFF)
        -- 0x00055980 ADDI
        S.R19 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00055984 ADD
        S.R16 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x00055988 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005598c ADD
        S.R14 = BitAnd((S.R25 + S.R14), 0xFFFFFFFF)
        -- 0x00055990 SW
        S.mem[(S.R2 + (36))] = S.R19
        -- 0x00055994 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055998 JAL
        S.pc = 0x556a4
        return
end
EsoDoom.AotBlockInsnCounts[0x5597c] = 8

EsoDoom.AotBlocks[0x5599c] = function(S)
        -- 0x0005599c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000559a0 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000559a4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000559a8 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x000559ac JAL
        S.R1 = 0x559b0
        S.pc = 0x5803c
        return
end
EsoDoom.AotBlockInsnCounts[0x5599c] = 5

EsoDoom.AotBlocks[0x559b0] = function(S)
        -- 0x000559b0 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x000559b4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000559b8 JAL
        S.pc = 0x557d0
        return
end
EsoDoom.AotBlockInsnCounts[0x559b0] = 3

EsoDoom.AotBlocks[0x559bc] = function(S)
        -- 0x000559bc ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000559c0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000559c4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000559c8 JAL
        S.R1 = 0x559cc
        S.pc = 0x581c4
        return
end
EsoDoom.AotBlockInsnCounts[0x559bc] = 4

EsoDoom.AotBlocks[0x559cc] = function(S)
        -- 0x000559cc LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000559d0 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x557f8 else S.pc = 0x559d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x559cc] = 2

EsoDoom.AotBlocks[0x559d4] = function(S)
        -- 0x000559d4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000559d8 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000559dc ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000559e0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000559e4 SW
        S.mem[(S.R2 + (76))] = S.R27
        -- 0x000559e8 JAL
        S.R1 = 0x559ec
        S.pc = 0x576e0
        return
end
EsoDoom.AotBlockInsnCounts[0x559d4] = 6

EsoDoom.AotBlocks[0x559ec] = function(S)
        -- 0x000559ec LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x000559f0 ADDI
        S.R27 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x000559f4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000559f8 SLTI
        do local a = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R14 = (a < (1)) and 1 or 0 end
        -- 0x000559fc LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055a00 AND
        S.R19 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00055a04 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055a08 BNE
        if S.R15 ~= S.R0 then S.pc = 0x564c0 else S.pc = 0x55a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x559ec] = 8

EsoDoom.AotBlocks[0x55a0c] = function(S)
        -- 0x00055a0c BNE
        if S.R19 ~= S.R0 then S.pc = 0x564b0 else S.pc = 0x55a10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a0c] = 1

EsoDoom.AotBlocks[0x55a10] = function(S)
        -- 0x00055a10 ADDI
        S.R18 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00055a14 LW
        S.R19 = S.mem[(S.R2 + (36))] or 0
        -- 0x00055a18 ADDI
        S.R22 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00055a1c LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x00055a20 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055a24 JAL
        S.pc = 0x55a44
        return
end
EsoDoom.AotBlockInsnCounts[0x55a10] = 6

EsoDoom.AotBlocks[0x55a20] = function(S)
        -- 0x00055a20 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055a24 JAL
        S.pc = 0x55a44
        return
end
EsoDoom.AotBlockInsnCounts[0x55a20] = 2

EsoDoom.AotBlocks[0x55a28] = function(S)
        -- 0x00055a28 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055a2c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055a30 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00055a34 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055a38 JAL
        S.R1 = 0x55a3c
        S.pc = 0x576e0
        return
end
EsoDoom.AotBlockInsnCounts[0x55a28] = 5

EsoDoom.AotBlocks[0x55a3c] = function(S)
        -- 0x00055a3c ADDI
        S.R25 = BitAnd((S.R25 + (1)), 0xFFFFFFFF)
        -- 0x00055a40 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055a44 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055a48 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055a4c JAL
        S.R1 = 0x55a50
        S.pc = 0x54fd8
        return
end
EsoDoom.AotBlockInsnCounts[0x55a3c] = 5

EsoDoom.AotBlocks[0x55a44] = function(S)
        -- 0x00055a44 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055a48 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055a4c JAL
        S.R1 = 0x55a50
        S.pc = 0x54fd8
        return
end
EsoDoom.AotBlockInsnCounts[0x55a44] = 3

EsoDoom.AotBlocks[0x55a50] = function(S)
        -- 0x00055a50 ADDI
        S.R23 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x00055a54 ADD
        S.R15 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00055a58 SB
        do local a = S.R15 + (-1)
          local v = S.R23; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00055a5c BLT
        do local a = S.R25; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55a28 else S.pc = 0x55a60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a50] = 4

EsoDoom.AotBlocks[0x55a60] = function(S)
        -- 0x00055a60 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055a64 BGE
        do local a = S.R0; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55a6c else S.pc = 0x55a68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a60] = 2

EsoDoom.AotBlocks[0x55a68] = function(S)
        -- 0x00055a68 ADDI
        S.R25 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x00055a6c ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00055a70 ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x00055a74 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055a78 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055a7c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055a80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055a84 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00055a88 JAL
        S.R1 = 0x55a8c
        S.pc = 0x5803c
        return
end
EsoDoom.AotBlockInsnCounts[0x55a68] = 9

EsoDoom.AotBlocks[0x55a6c] = function(S)
        -- 0x00055a6c ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00055a70 ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x00055a74 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055a78 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055a7c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055a80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055a84 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00055a88 JAL
        S.R1 = 0x55a8c
        S.pc = 0x5803c
        return
end
EsoDoom.AotBlockInsnCounts[0x55a6c] = 8

EsoDoom.AotBlocks[0x55a78] = function(S)
        -- 0x00055a78 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055a7c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055a80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055a84 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00055a88 JAL
        S.R1 = 0x55a8c
        S.pc = 0x5803c
        return
end
EsoDoom.AotBlockInsnCounts[0x55a78] = 5

EsoDoom.AotBlocks[0x55a8c] = function(S)
        -- 0x00055a8c ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055a90 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055a94 JAL
        S.R1 = 0x55a98
        S.pc = 0x581c4
        return
end
EsoDoom.AotBlockInsnCounts[0x55a8c] = 3

EsoDoom.AotBlocks[0x55a98] = function(S)
        -- 0x00055a98 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00055a9c BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55b1c else S.pc = 0x55aa0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a98] = 2

EsoDoom.AotBlocks[0x55aa0] = function(S)
        -- 0x00055aa0 ADDI
        S.R14 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x00055aa4 JAL
        S.pc = 0x55aac
        return
end
EsoDoom.AotBlockInsnCounts[0x55aa0] = 2

EsoDoom.AotBlocks[0x55aa8] = function(S)
        -- 0x00055aa8 BEQ
        if S.R20 == S.R25 then S.pc = 0x5634c else S.pc = 0x55aac end
        return
end
EsoDoom.AotBlockInsnCounts[0x55aa8] = 1

EsoDoom.AotBlocks[0x55aac] = function(S)
        -- 0x00055aac LBU
        do local a = S.R25 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00055ab0 ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055ab4 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x00055ab8 BEQ
        if S.R15 == S.R14 then S.pc = 0x55aa8 else S.pc = 0x55abc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55aac] = 4

EsoDoom.AotBlocks[0x55abc] = function(S)
        -- 0x00055abc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00055ac0 SB
        do local a = S.R25 + (0)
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
        -- 0x00055ac4 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055ac8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055acc SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00055ad0 JAL
        S.R1 = 0x55ad4
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x55abc] = 6

EsoDoom.AotBlocks[0x55ac4] = function(S)
        -- 0x00055ac4 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055ac8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055acc SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00055ad0 JAL
        S.R1 = 0x55ad4
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x55ac4] = 4

EsoDoom.AotBlocks[0x55ad4] = function(S)
        -- 0x00055ad4 BEQ
        if S.R21 == S.R0 then S.pc = 0x5585c else S.pc = 0x55ad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ad4] = 1

EsoDoom.AotBlocks[0x55ad8] = function(S)
        -- 0x00055ad8 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00055adc BEQ
        if S.R13 == S.R0 then S.pc = 0x55850 else S.pc = 0x55ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ad8] = 2

EsoDoom.AotBlocks[0x55ae0] = function(S)
        -- 0x00055ae0 BEQ
        if S.R13 == S.R21 then S.pc = 0x55850 else S.pc = 0x55ae4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ae0] = 1

EsoDoom.AotBlocks[0x55ae4] = function(S)
        -- 0x00055ae4 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00055ae8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055aec JAL
        S.R1 = 0x55af0
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x55ae4] = 3

EsoDoom.AotBlocks[0x55af0] = function(S)
        -- 0x00055af0 JAL
        S.pc = 0x55850
        return
end
EsoDoom.AotBlockInsnCounts[0x55af0] = 1

EsoDoom.AotBlocks[0x55af4] = function(S)
        -- 0x00055af4 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055af8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56074 else S.pc = 0x55afc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55af4] = 2

EsoDoom.AotBlocks[0x55afc] = function(S)
        -- 0x00055afc ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00055b00 JAL
        S.pc = 0x55a20
        return
end
EsoDoom.AotBlockInsnCounts[0x55afc] = 2

EsoDoom.AotBlocks[0x55b04] = function(S)
        -- 0x00055b04 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055b08 ADDI
        S.R26 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00055b0c JAL
        S.pc = 0x554a4
        return
end
EsoDoom.AotBlockInsnCounts[0x55b04] = 3

EsoDoom.AotBlocks[0x55b10] = function(S)
        -- 0x00055b10 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055b14 ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055b18 JAL
        S.pc = 0x554a4
        return
end
EsoDoom.AotBlockInsnCounts[0x55b10] = 3

EsoDoom.AotBlocks[0x55b1c] = function(S)
        -- 0x00055b1c BNE
        if S.R10 ~= S.R0 then S.pc = 0x55b28 else S.pc = 0x55b20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b1c] = 1

EsoDoom.AotBlocks[0x55b20] = function(S)
        -- 0x00055b20 ANDI
        S.R23 = EsoDoom.BitAnd(S.R23, 0x1)
        -- 0x00055b24 BNE
        if S.R23 ~= S.R0 then S.pc = 0x55aa0 else S.pc = 0x55b28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b20] = 2

EsoDoom.AotBlocks[0x55b28] = function(S)
        -- 0x00055b28 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00055b2c ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055b30 LBU
        do local a = S.R25 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00055b34 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x00055b38 BEQ
        if S.R15 == S.R14 then S.pc = 0x55b2c else S.pc = 0x55b3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b28] = 5

EsoDoom.AotBlocks[0x55b2c] = function(S)
        -- 0x00055b2c ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055b30 LBU
        do local a = S.R25 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00055b34 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x00055b38 BEQ
        if S.R15 == S.R14 then S.pc = 0x55b2c else S.pc = 0x55b3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b2c] = 4

EsoDoom.AotBlocks[0x55b3c] = function(S)
        -- 0x00055b3c JAL
        S.pc = 0x55ac4
        return
end
EsoDoom.AotBlockInsnCounts[0x55b3c] = 1

EsoDoom.AotBlocks[0x55b40] = function(S)
        -- 0x00055b40 LW
        S.R22 = S.mem[(S.R2 + (96))] or 0
        -- 0x00055b44 LW
        S.R25 = S.mem[(S.R2 + (84))] or 0
        -- 0x00055b48 LW
        S.R26 = S.mem[(S.R2 + (80))] or 0
        -- 0x00055b4c JAL
        S.pc = 0x55320
        return
end
EsoDoom.AotBlockInsnCounts[0x55b40] = 4

EsoDoom.AotBlocks[0x55b50] = function(S)
        -- 0x00055b50 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 13)
        -- 0x00055b54 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x00055b58 BEQ
        if S.R15 == S.R0 then S.pc = 0x55b6c else S.pc = 0x55b5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b50] = 3

EsoDoom.AotBlocks[0x55b54] = function(S)
        -- 0x00055b54 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x00055b58 BEQ
        if S.R15 == S.R0 then S.pc = 0x55b6c else S.pc = 0x55b5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b54] = 2

EsoDoom.AotBlocks[0x55b5c] = function(S)
        -- 0x00055b5c AUIPC
        S.R15 = 0x491b5c
        -- 0x00055b60 FLD
        S.fpu.fld(11, S.R15 + (-1708))
        -- 0x00055b64 OP_FP
        S.fpu.op_fp(15, 1, 15, 11, 81)
        -- 0x00055b68 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56274 else S.pc = 0x55b6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b5c] = 4

EsoDoom.AotBlocks[0x55b6c] = function(S)
        -- 0x00055b6c OP_FP
        S.fpu.op_fp(14, 0, 13, 0, 105)
        -- 0x00055b70 AUIPC
        S.R15 = 0x491b70
        -- 0x00055b74 FLD
        S.fpu.fld(13, S.R15 + (-1592))
        -- 0x00055b78 LUI
        S.R13 = 0xfcc00000
        -- 0x00055b7c FMADD
        S.fpu.fmadd(14, 7, 14, 15, 1, 13)
        -- 0x00055b80 FSD
        S.fpu.fsd(14, S.R2 + (40))
        -- 0x00055b84 LW
        S.R14 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055b88 LW
        S.R15 = S.mem[(S.R2 + (44))] or 0
        -- 0x00055b8c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00055b90 ADD
        S.R11 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00055b94 BEQ
        if S.R19 == S.R0 then S.pc = 0x55c9c else S.pc = 0x55b98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b6c] = 11

EsoDoom.AotBlocks[0x55b98] = function(S)
        -- 0x00055b98 ADDI
        S.R17 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00055b9c ADDI
        S.R6 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00055ba0 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055ba4 SLLI
        S.R15 = BitAnd((S.R6 * 8), 0xFFFFFFFF)
        -- 0x00055ba8 AUIPC
        S.R12 = 0x47cba8
        -- 0x00055bac ADDI
        S.R12 = BitAnd((S.R12 + (-360)), 0xFFFFFFFF)
        -- 0x00055bb0 OP_FP
        S.fpu.op_fp(14, 0, 14, 0, 105)
        -- 0x00055bb4 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00055bb8 FLD
        S.fpu.fld(13, S.R15 + (-8))
        -- 0x00055bbc OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055bc0 ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055bc4 ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00055bc8 BEQ
        if S.R26 == S.R0 then S.pc = 0x55f60 else S.pc = 0x55bcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b98] = 13

EsoDoom.AotBlocks[0x55ba0] = function(S)
        -- 0x00055ba0 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055ba4 SLLI
        S.R15 = BitAnd((S.R6 * 8), 0xFFFFFFFF)
        -- 0x00055ba8 AUIPC
        S.R12 = 0x47cba8
        -- 0x00055bac ADDI
        S.R12 = BitAnd((S.R12 + (-360)), 0xFFFFFFFF)
        -- 0x00055bb0 OP_FP
        S.fpu.op_fp(14, 0, 14, 0, 105)
        -- 0x00055bb4 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00055bb8 FLD
        S.fpu.fld(13, S.R15 + (-8))
        -- 0x00055bbc OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055bc0 ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055bc4 ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00055bc8 BEQ
        if S.R26 == S.R0 then S.pc = 0x55f60 else S.pc = 0x55bcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ba0] = 11

EsoDoom.AotBlocks[0x55bcc] = function(S)
        -- 0x00055bcc AUIPC
        S.R13 = 0x491bcc
        -- 0x00055bd0 FLD
        S.fpu.fld(14, S.R13 + (-1828))
        -- 0x00055bd4 SW
        S.mem[(S.R2 + (40))] = S.R10
        -- 0x00055bd8 SW
        S.mem[(S.R2 + (44))] = S.R11
        -- 0x00055bdc OP_FP
        S.fpu.op_fp(14, 7, 14, 13, 13)
        -- 0x00055be0 FLD
        S.fpu.fld(13, S.R2 + (40))
        -- 0x00055be4 SB
        do local a = S.R20 + (0)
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
        -- 0x00055be8 OP_FP
        S.fpu.op_fp(14, 7, 14, 13, 5)
        -- 0x00055bec OP_FP
        S.fpu.op_fp(14, 1, 15, 14, 81)
        -- 0x00055bf0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5638c else S.pc = 0x55bf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55bcc] = 10

EsoDoom.AotBlocks[0x55bf4] = function(S)
        -- 0x00055bf4 AUIPC
        S.R14 = 0x491bf4
        -- 0x00055bf8 FLD
        S.fpu.fld(11, S.R14 + (-1860))
        -- 0x00055bfc AUIPC
        S.R14 = 0x491bfc
        -- 0x00055c00 FLD
        S.fpu.fld(12, S.R14 + (-1740))
        -- 0x00055c04 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055c08 JAL
        S.pc = 0x55c3c
        return
end
EsoDoom.AotBlockInsnCounts[0x55bf4] = 6

EsoDoom.AotBlocks[0x55c0c] = function(S)
        -- 0x00055c0c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00055c10 BGE
        do local a = S.R13; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55da8 else S.pc = 0x55c14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c0c] = 2

EsoDoom.AotBlocks[0x55c14] = function(S)
        -- 0x00055c14 OP_FP
        S.fpu.op_fp(15, 7, 15, 12, 9)
        -- 0x00055c18 OP_FP
        S.fpu.op_fp(14, 7, 14, 12, 9)
        -- 0x00055c1c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00055c20 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055c24 OP_FP
        S.fpu.op_fp(13, 0, 14, 0, 105)
        -- 0x00055c28 ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055c2c SB
        do local a = S.R15 + (-1)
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
        -- 0x00055c30 OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 5)
        -- 0x00055c34 OP_FP
        S.fpu.op_fp(14, 1, 15, 14, 81)
        -- 0x00055c38 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5638c else S.pc = 0x55c3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c14] = 10

EsoDoom.AotBlocks[0x55c3c] = function(S)
        -- 0x00055c3c OP_FP
        S.fpu.op_fp(13, 7, 11, 15, 5)
        -- 0x00055c40 OP_FP
        S.fpu.op_fp(14, 1, 13, 14, 81)
        -- 0x00055c44 BEQ
        if S.R14 == S.R0 then S.pc = 0x55c0c else S.pc = 0x55c48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c3c] = 3

EsoDoom.AotBlocks[0x55c48] = function(S)
        -- 0x00055c48 ADDI
        S.R13 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x00055c4c JAL
        S.pc = 0x55c54
        return
end
EsoDoom.AotBlockInsnCounts[0x55c48] = 2

EsoDoom.AotBlocks[0x55c50] = function(S)
        -- 0x00055c50 BEQ
        if S.R15 == S.R20 then S.pc = 0x56374 else S.pc = 0x55c54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c50] = 1

EsoDoom.AotBlocks[0x55c54] = function(S)
        -- 0x00055c54 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00055c58 LBU
        do local a = S.R15 + (-1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00055c5c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00055c60 BEQ
        if S.R14 == S.R13 then S.pc = 0x55c50 else S.pc = 0x55c64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c54] = 4

EsoDoom.AotBlocks[0x55c64] = function(S)
        -- 0x00055c64 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00055c68 SB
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
        -- 0x00055c6c ADDI
        S.R18 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x00055c70 JAL
        S.pc = 0x5585c
        return
end
EsoDoom.AotBlockInsnCounts[0x55c64] = 4

EsoDoom.AotBlocks[0x55c6c] = function(S)
        -- 0x00055c6c ADDI
        S.R18 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x00055c70 JAL
        S.pc = 0x5585c
        return
end
EsoDoom.AotBlockInsnCounts[0x55c6c] = 2

EsoDoom.AotBlocks[0x55c74] = function(S)
        -- 0x00055c74 OP_FP
        S.fpu.op_fp(14, 0, 13, 0, 105)
        -- 0x00055c78 AUIPC
        S.R15 = 0x491c78
        -- 0x00055c7c FLD
        S.fpu.fld(13, S.R15 + (-1856))
        -- 0x00055c80 LUI
        S.R13 = 0xfcc00000
        -- 0x00055c84 FMADD
        S.fpu.fmadd(14, 7, 14, 15, 1, 13)
        -- 0x00055c88 FSD
        S.fpu.fsd(14, S.R2 + (40))
        -- 0x00055c8c LW
        S.R14 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055c90 LW
        S.R15 = S.mem[(S.R2 + (44))] or 0
        -- 0x00055c94 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00055c98 ADD
        S.R11 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00055c9c AUIPC
        S.R15 = 0x491c9c
        -- 0x00055ca0 FLD
        S.fpu.fld(14, S.R15 + (-1884))
        -- 0x00055ca4 SW
        S.mem[(S.R2 + (40))] = S.R10
        -- 0x00055ca8 SW
        S.mem[(S.R2 + (44))] = S.R11
        -- 0x00055cac OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055cb0 FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x00055cb4 OP_FP
        S.fpu.op_fp(15, 1, 14, 15, 81)
        -- 0x00055cb8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55de8 else S.pc = 0x55cbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c74] = 18

EsoDoom.AotBlocks[0x55c9c] = function(S)
        -- 0x00055c9c AUIPC
        S.R15 = 0x491c9c
        -- 0x00055ca0 FLD
        S.fpu.fld(14, S.R15 + (-1884))
        -- 0x00055ca4 SW
        S.mem[(S.R2 + (40))] = S.R10
        -- 0x00055ca8 SW
        S.mem[(S.R2 + (44))] = S.R11
        -- 0x00055cac OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055cb0 FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x00055cb4 OP_FP
        S.fpu.op_fp(15, 1, 14, 15, 81)
        -- 0x00055cb8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55de8 else S.pc = 0x55cbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c9c] = 8

EsoDoom.AotBlocks[0x55cbc] = function(S)
        -- 0x00055cbc OP_FP
        S.fpu.op_fp(14, 1, 14, 14, 17)
        -- 0x00055cc0 OP_FP
        S.fpu.op_fp(15, 1, 15, 14, 81)
        -- 0x00055cc4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55f34 else S.pc = 0x55cc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cbc] = 3

EsoDoom.AotBlocks[0x55cc8] = function(S)
        -- 0x00055cc8 LW
        S.R15 = S.mem[(S.R2 + (60))] or 0
        -- 0x00055ccc BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55ce0 else S.pc = 0x55cd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cc8] = 2

EsoDoom.AotBlocks[0x55cd0] = function(S)
        -- 0x00055cd0 SLTI
        do local a = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (15)) and 1 or 0 end
        -- 0x00055cd4 AUIPC
        S.R12 = 0x47ccd4
        -- 0x00055cd8 ADDI
        S.R12 = BitAnd((S.R12 + (-660)), 0xFFFFFFFF)
        -- 0x00055cdc BNE
        if S.R15 ~= S.R0 then S.pc = 0x55db8 else S.pc = 0x55ce0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cd0] = 4

EsoDoom.AotBlocks[0x55cdc] = function(S)
        -- 0x00055cdc BNE
        if S.R15 ~= S.R0 then S.pc = 0x55db8 else S.pc = 0x55ce0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cdc] = 1

EsoDoom.AotBlocks[0x55ce0] = function(S)
        -- 0x00055ce0 BNE
        if S.R26 ~= S.R0 then S.pc = 0x55e08 else S.pc = 0x55ce4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ce0] = 1

EsoDoom.AotBlocks[0x55ce4] = function(S)
        -- 0x00055ce4 BEQ
        if S.R25 == S.R0 then S.pc = 0x55ff4 else S.pc = 0x55ce8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ce4] = 1

EsoDoom.AotBlocks[0x55ce8] = function(S)
        -- 0x00055ce8 BEQ
        if S.R16 == S.R0 then S.pc = 0x55ff4 else S.pc = 0x55cec end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ce8] = 1

EsoDoom.AotBlocks[0x55cec] = function(S)
        -- 0x00055cec ADDI
        S.R15 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055cf0 BGE
        do local a = S.R16; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55cf8 else S.pc = 0x55cf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cec] = 2

EsoDoom.AotBlocks[0x55cf4] = function(S)
        -- 0x00055cf4 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00055cf8 SUB
        S.R14 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00055cfc SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00055d00 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055d04 BNE
        if S.R15 ~= S.R0 then S.pc = 0x562cc else S.pc = 0x55d08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cf4] = 5

EsoDoom.AotBlocks[0x55cf8] = function(S)
        -- 0x00055cf8 SUB
        S.R14 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00055cfc SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00055d00 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055d04 BNE
        if S.R15 ~= S.R0 then S.pc = 0x562cc else S.pc = 0x55d08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cf8] = 4

EsoDoom.AotBlocks[0x55d08] = function(S)
        -- 0x00055d08 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055d0c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055d10 SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055d14 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055d18 JAL
        S.R1 = 0x55d1c
        S.pc = 0x57b24
        return
end
EsoDoom.AotBlockInsnCounts[0x55d08] = 5

EsoDoom.AotBlocks[0x55d1c] = function(S)
        -- 0x00055d1c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055d20 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055d24 LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055d28 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055d2c ADDI
        S.R25 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00055d30 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055d34 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55d48 else S.pc = 0x55d38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55d1c] = 7

EsoDoom.AotBlocks[0x55d38] = function(S)
        -- 0x00055d38 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055d3c JAL
        S.pc = 0x557a4
        return
end
EsoDoom.AotBlockInsnCounts[0x55d38] = 2

EsoDoom.AotBlocks[0x55d40] = function(S)
        -- 0x00055d40 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055d44 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00055d48 LW
        S.R12 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055d4c ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055d50 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055d54 SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055d58 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055d5c JAL
        S.R1 = 0x55d60
        S.pc = 0x57ed0
        return
end
EsoDoom.AotBlockInsnCounts[0x55d40] = 8

EsoDoom.AotBlocks[0x55d48] = function(S)
        -- 0x00055d48 LW
        S.R12 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055d4c ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055d50 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055d54 SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055d58 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055d5c JAL
        S.R1 = 0x55d60
        S.pc = 0x57ed0
        return
end
EsoDoom.AotBlockInsnCounts[0x55d48] = 6

EsoDoom.AotBlocks[0x55d60] = function(S)
        -- 0x00055d60 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055d64 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x00055d68 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055d6c LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055d70 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055d74 BGE
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56318 else S.pc = 0x55d78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55d60] = 6

EsoDoom.AotBlocks[0x55d78] = function(S)
        -- 0x00055d78 LW
        S.R15 = S.mem[(S.R26 + (16))] or 0
        -- 0x00055d7c SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055d80 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055d84 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00055d88 ADD
        S.R15 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x00055d8c LW
        S.R10 = S.mem[(S.R15 + (16))] or 0
        -- 0x00055d90 JAL
        S.R1 = 0x55d94
        S.pc = 0x57980
        return
end
EsoDoom.AotBlockInsnCounts[0x55d78] = 7

EsoDoom.AotBlocks[0x55d94] = function(S)
        -- 0x00055d94 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00055d98 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055d9c LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055da0 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00055da4 JAL
        S.pc = 0x557a4
        return
end
EsoDoom.AotBlockInsnCounts[0x55d94] = 5

EsoDoom.AotBlocks[0x55da8] = function(S)
        -- 0x00055da8 LW
        S.R15 = S.mem[(S.R2 + (60))] or 0
        -- 0x00055dac BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55e08 else S.pc = 0x55db0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55da8] = 2

EsoDoom.AotBlocks[0x55db0] = function(S)
        -- 0x00055db0 SLTI
        do local a = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (15)) and 1 or 0 end
        -- 0x00055db4 BEQ
        if S.R15 == S.R0 then S.pc = 0x55e08 else S.pc = 0x55db8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55db0] = 2

EsoDoom.AotBlocks[0x55db8] = function(S)
        -- 0x00055db8 SLLI
        S.R15 = BitAnd((S.R22 * 8), 0xFFFFFFFF)
        -- 0x00055dbc ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00055dc0 FLD
        S.fpu.fld(14, S.R15 + (0))
        -- 0x00055dc4 BGE
        do local a = S.R23; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55900 else S.pc = 0x55dc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55db8] = 4

EsoDoom.AotBlocks[0x55dc8] = function(S)
        -- 0x00055dc8 BLT
        do local a = S.R0; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55900 else S.pc = 0x55dcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55dc8] = 1

EsoDoom.AotBlocks[0x55dcc] = function(S)
        -- 0x00055dcc BNE
        if S.R19 ~= S.R0 then S.pc = 0x55f34 else S.pc = 0x55dd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55dcc] = 1

EsoDoom.AotBlocks[0x55dd0] = function(S)
        -- 0x00055dd0 AUIPC
        S.R15 = 0x490dd0
        -- 0x00055dd4 FLD
        S.fpu.fld(15, S.R15 + (1904))
        -- 0x00055dd8 OP_FP
        S.fpu.op_fp(14, 7, 14, 15, 9)
        -- 0x00055ddc FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x00055de0 OP_FP
        S.fpu.op_fp(15, 0, 15, 14, 81)
        -- 0x00055de4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55f34 else S.pc = 0x55de8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55dd0] = 6

EsoDoom.AotBlocks[0x55de8] = function(S)
        -- 0x00055de8 ADDI
        S.R15 = BitAnd((S.R0 + (49)), 0xFFFFFFFF)
        -- 0x00055dec SB
        do local a = S.R20 + (0)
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
        -- 0x00055df0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055df4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055df8 ADDI
        S.R19 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00055dfc JAL
        S.R1 = 0x55e00
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x55de8] = 6

EsoDoom.AotBlocks[0x55e00] = function(S)
        -- 0x00055e00 ADDI
        S.R18 = BitAnd((S.R22 + (2)), 0xFFFFFFFF)
        -- 0x00055e04 JAL
        S.pc = 0x5585c
        return
end
EsoDoom.AotBlockInsnCounts[0x55e00] = 2

EsoDoom.AotBlocks[0x55e08] = function(S)
        -- 0x00055e08 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055e0c ADDI
        S.R12 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x00055e10 BGE
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5650c else S.pc = 0x55e14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55e08] = 3

EsoDoom.AotBlocks[0x55e14] = function(S)
        -- 0x00055e14 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055e18 LW
        S.R14 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055e1c ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x00055e20 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00055e24 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00055e28 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055e2c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055e30 SW
        S.mem[(S.R2 + (16))] = S.R12
        -- 0x00055e34 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00055e38 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x00055e3c JAL
        S.R1 = 0x55e40
        S.pc = 0x57b24
        return
end
EsoDoom.AotBlockInsnCounts[0x55e14] = 11

EsoDoom.AotBlocks[0x55e40] = function(S)
        -- 0x00055e40 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055e44 LW
        S.R12 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055e48 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055e4c ADDI
        S.R14 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00055e50 BEQ
        if S.R25 == S.R0 then S.pc = 0x55e70 else S.pc = 0x55e54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55e40] = 5

EsoDoom.AotBlocks[0x55e54] = function(S)
        -- 0x00055e54 ADD
        S.R14 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00055e58 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00055e5c BGE
        do local a = S.R25; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55e64 else S.pc = 0x55e60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55e54] = 3

EsoDoom.AotBlocks[0x55e60] = function(S)
        -- 0x00055e60 ADDI
        S.R15 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055e64 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00055e68 SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00055e6c SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00055e70 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055e74 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055e78 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x00055e7c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055e80 JAL
        S.R1 = 0x55e84
        S.pc = 0x57ed0
        return
end
EsoDoom.AotBlockInsnCounts[0x55e60] = 9

EsoDoom.AotBlocks[0x55e64] = function(S)
        -- 0x00055e64 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00055e68 SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00055e6c SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00055e70 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055e74 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055e78 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x00055e7c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055e80 JAL
        S.R1 = 0x55e84
        S.pc = 0x57ed0
        return
end
EsoDoom.AotBlockInsnCounts[0x55e64] = 8

EsoDoom.AotBlocks[0x55e70] = function(S)
        -- 0x00055e70 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055e74 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055e78 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x00055e7c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055e80 JAL
        S.R1 = 0x55e84
        S.pc = 0x57ed0
        return
end
EsoDoom.AotBlockInsnCounts[0x55e70] = 5

EsoDoom.AotBlocks[0x55e84] = function(S)
        -- 0x00055e84 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055e88 LW
        S.R16 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055e8c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055e90 JAL
        S.pc = 0x55740
        return
end
EsoDoom.AotBlockInsnCounts[0x55e84] = 4

EsoDoom.AotBlocks[0x55e94] = function(S)
        -- 0x00055e94 ADDI
        S.R15 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x00055e98 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00055e9c ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x00055ea0 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00055ea4 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x557d0 else S.pc = 0x55ea8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55e94] = 5

EsoDoom.AotBlocks[0x55e98] = function(S)
        -- 0x00055e98 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00055e9c ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x00055ea0 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00055ea4 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x557d0 else S.pc = 0x55ea8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55e98] = 4

EsoDoom.AotBlocks[0x55ea8] = function(S)
        -- 0x00055ea8 JAL
        S.pc = 0x5599c
        return
end
EsoDoom.AotBlockInsnCounts[0x55ea8] = 1

EsoDoom.AotBlocks[0x55eac] = function(S)
        -- 0x00055eac BEQ
        if S.R22 == S.R0 then S.pc = 0x56250 else S.pc = 0x55eb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55eac] = 1

EsoDoom.AotBlocks[0x55eb0] = function(S)
        -- 0x00055eb0 SUB
        S.R15 = BitAnd((S.R0 - S.R22), 0xFFFFFFFF)
        -- 0x00055eb4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00055eb8 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00055ebc AUIPC
        S.R12 = 0x47cebc
        -- 0x00055ec0 ADDI
        S.R12 = BitAnd((S.R12 + (-1148)), 0xFFFFFFFF)
        -- 0x00055ec4 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00055ec8 FLD
        S.fpu.fld(15, S.R14 + (0))
        -- 0x00055ecc FLD
        S.fpu.fld(14, S.R2 + (8))
        -- 0x00055ed0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00055ed4 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 9)
        -- 0x00055ed8 BEQ
        if S.R15 == S.R0 then S.pc = 0x564f8 else S.pc = 0x55edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55eb0] = 11

EsoDoom.AotBlocks[0x55edc] = function(S)
        -- 0x00055edc AUIPC
        S.R14 = 0x47cedc
        -- 0x00055ee0 ADDI
        S.R14 = BitAnd((S.R14 + (-1220)), 0xFFFFFFFF)
        -- 0x00055ee4 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00055ee8 JAL
        S.pc = 0x55ef4
        return
end
EsoDoom.AotBlockInsnCounts[0x55edc] = 4

EsoDoom.AotBlocks[0x55eec] = function(S)
        -- 0x00055eec SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00055ef0 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00055ef4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00055ef8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x55f0c else S.pc = 0x55efc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55eec] = 4

EsoDoom.AotBlocks[0x55ef4] = function(S)
        -- 0x00055ef4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00055ef8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x55f0c else S.pc = 0x55efc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ef4] = 2

EsoDoom.AotBlocks[0x55efc] = function(S)
        -- 0x00055efc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00055f00 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00055f04 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00055f08 BEQ
        if S.R12 == S.R0 then S.pc = 0x55eec else S.pc = 0x55f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55efc] = 4

EsoDoom.AotBlocks[0x55f04] = function(S)
        -- 0x00055f04 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00055f08 BEQ
        if S.R12 == S.R0 then S.pc = 0x55eec else S.pc = 0x55f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f04] = 2

EsoDoom.AotBlocks[0x55f0c] = function(S)
        -- 0x00055f0c FLD
        S.fpu.fld(14, S.R14 + (0))
        -- 0x00055f10 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00055f14 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00055f18 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x00055f1c BEQ
        if S.R15 == S.R0 then S.pc = 0x55b54 else S.pc = 0x55f20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f0c] = 5

EsoDoom.AotBlocks[0x55f20] = function(S)
        -- 0x00055f20 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00055f24 JAL
        S.pc = 0x55f04
        return
end
EsoDoom.AotBlockInsnCounts[0x55f20] = 2

EsoDoom.AotBlocks[0x55f28] = function(S)
        -- 0x00055f28 XORI
        S.R18 = BitAnd(EsoDoom.BitXor(S.R23, 0xffffffff), 0xFFFFFFFF)
        -- 0x00055f2c ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055f30 JAL
        S.pc = 0x5583c
        return
end
EsoDoom.AotBlockInsnCounts[0x55f28] = 3

EsoDoom.AotBlocks[0x55f34] = function(S)
        -- 0x00055f34 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055f38 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055f3c JAL
        S.R1 = 0x55f40
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x55f34] = 3

EsoDoom.AotBlocks[0x55f40] = function(S)
        -- 0x00055f40 SUB
        S.R18 = BitAnd((S.R0 - S.R23), 0xFFFFFFFF)
        -- 0x00055f44 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055f48 JAL
        S.pc = 0x5585c
        return
end
EsoDoom.AotBlockInsnCounts[0x55f40] = 3

EsoDoom.AotBlocks[0x55f4c] = function(S)
        -- 0x00055f4c FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x00055f50 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00055f54 JAL
        S.pc = 0x55550
        return
end
EsoDoom.AotBlockInsnCounts[0x55f4c] = 3

EsoDoom.AotBlocks[0x55f58] = function(S)
        -- 0x00055f58 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00055f5c JAL
        S.pc = 0x557a4
        return
end
EsoDoom.AotBlockInsnCounts[0x55f58] = 2

EsoDoom.AotBlocks[0x55f60] = function(S)
        -- 0x00055f60 SW
        S.mem[(S.R2 + (40))] = S.R10
        -- 0x00055f64 SW
        S.mem[(S.R2 + (44))] = S.R11
        -- 0x00055f68 FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x00055f6c SB
        do local a = S.R20 + (0)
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
        -- 0x00055f70 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055f74 OP_FP
        S.fpu.op_fp(12, 7, 13, 14, 9)
        -- 0x00055f78 BEQ
        if S.R6 == S.R14 then S.pc = 0x564a8 else S.pc = 0x55f7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f60] = 7

EsoDoom.AotBlocks[0x55f7c] = function(S)
        -- 0x00055f7c AUIPC
        S.R14 = 0x490f7c
        -- 0x00055f80 FLD
        S.fpu.fld(13, S.R14 + (1460))
        -- 0x00055f84 ADD
        S.R11 = BitAnd((S.R20 + S.R6), 0xFFFFFFFF)
        -- 0x00055f88 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00055f8c OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 9)
        -- 0x00055f90 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00055f94 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055f98 OP_FP
        S.fpu.op_fp(14, 0, 14, 0, 105)
        -- 0x00055f9c ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055fa0 SB
        do local a = S.R13 + (-1)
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
        -- 0x00055fa4 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055fa8 BNE
        if S.R11 ~= S.R13 then S.pc = 0x55f8c else S.pc = 0x55fac end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f7c] = 12

EsoDoom.AotBlocks[0x55f8c] = function(S)
        -- 0x00055f8c OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 9)
        -- 0x00055f90 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00055f94 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055f98 OP_FP
        S.fpu.op_fp(14, 0, 14, 0, 105)
        -- 0x00055f9c ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055fa0 SB
        do local a = S.R13 + (-1)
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
        -- 0x00055fa4 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055fa8 BNE
        if S.R11 ~= S.R13 then S.pc = 0x55f8c else S.pc = 0x55fac end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f8c] = 8

EsoDoom.AotBlocks[0x55fac] = function(S)
        -- 0x00055fac ADDI
        S.R14 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00055fb0 ADD
        S.R14 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x00055fb4 AUIPC
        S.R13 = 0x490fb4
        -- 0x00055fb8 FLD
        S.fpu.fld(14, S.R13 + (1268))
        -- 0x00055fbc OP_FP
        S.fpu.op_fp(13, 7, 12, 14, 1)
        -- 0x00055fc0 OP_FP
        S.fpu.op_fp(13, 1, 13, 15, 81)
        -- 0x00055fc4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x56398 else S.pc = 0x55fc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55fac] = 7

EsoDoom.AotBlocks[0x55fb4] = function(S)
        -- 0x00055fb4 AUIPC
        S.R13 = 0x490fb4
        -- 0x00055fb8 FLD
        S.fpu.fld(14, S.R13 + (1268))
        -- 0x00055fbc OP_FP
        S.fpu.op_fp(13, 7, 12, 14, 1)
        -- 0x00055fc0 OP_FP
        S.fpu.op_fp(13, 1, 13, 15, 81)
        -- 0x00055fc4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x56398 else S.pc = 0x55fc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55fb4] = 5

EsoDoom.AotBlocks[0x55fc8] = function(S)
        -- 0x00055fc8 OP_FP
        S.fpu.op_fp(14, 7, 14, 12, 5)
        -- 0x00055fcc OP_FP
        S.fpu.op_fp(13, 1, 15, 14, 81)
        -- 0x00055fd0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x56444 else S.pc = 0x55fd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55fc8] = 3

EsoDoom.AotBlocks[0x55fd4] = function(S)
        -- 0x00055fd4 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x00055fd8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55ce4 else S.pc = 0x55fdc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55fd4] = 2

EsoDoom.AotBlocks[0x55fdc] = function(S)
        -- 0x00055fdc SLTI
        do local a = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R14 = (a < (15)) and 1 or 0 end
        -- 0x00055fe0 BEQ
        if S.R14 == S.R0 then S.pc = 0x55ce4 else S.pc = 0x55fe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55fdc] = 2

EsoDoom.AotBlocks[0x55fe4] = function(S)
        -- 0x00055fe4 SLLI
        S.R14 = BitAnd((S.R22 * 8), 0xFFFFFFFF)
        -- 0x00055fe8 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00055fec FLD
        S.fpu.fld(14, S.R12 + (0))
        -- 0x00055ff0 JAL
        S.pc = 0x55904
        return
end
EsoDoom.AotBlockInsnCounts[0x55fe4] = 4

EsoDoom.AotBlocks[0x55ff4] = function(S)
        -- 0x00055ff4 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055ff8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x562d0 else S.pc = 0x55ffc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ff4] = 2

EsoDoom.AotBlocks[0x55ffc] = function(S)
        -- 0x00055ffc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056000 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056004 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00056008 JAL
        S.R1 = 0x5600c
        S.pc = 0x57b24
        return
end
EsoDoom.AotBlockInsnCounts[0x55ffc] = 4

EsoDoom.AotBlocks[0x56004] = function(S)
        -- 0x00056004 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00056008 JAL
        S.R1 = 0x5600c
        S.pc = 0x57b24
        return
end
EsoDoom.AotBlockInsnCounts[0x56004] = 2

EsoDoom.AotBlocks[0x5600c] = function(S)
        -- 0x0005600c LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056010 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00056014 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056018 ADDI
        S.R14 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005601c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056020 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55d48 else S.pc = 0x56024 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5600c] = 6

EsoDoom.AotBlocks[0x56024] = function(S)
        -- 0x00056024 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056028 JAL
        S.pc = 0x557a4
        return
end
EsoDoom.AotBlockInsnCounts[0x56024] = 2

EsoDoom.AotBlocks[0x5602c] = function(S)
        -- 0x0005602c ADDI
        S.R13 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x00056030 BEQ
        if S.R15 == S.R13 then S.pc = 0x557cc else S.pc = 0x56034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5602c] = 2

EsoDoom.AotBlocks[0x56034] = function(S)
        -- 0x00056034 ADDI
        S.R13 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00056038 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0005603c JAL
        S.pc = 0x55e98
        return
end
EsoDoom.AotBlockInsnCounts[0x56034] = 3

EsoDoom.AotBlocks[0x56040] = function(S)
        -- 0x00056040 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056044 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056048 BGE
        do local a = S.R0; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5605c else S.pc = 0x5604c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56040] = 3

EsoDoom.AotBlocks[0x56044] = function(S)
        -- 0x00056044 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056048 BGE
        do local a = S.R0; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5605c else S.pc = 0x5604c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56044] = 2

EsoDoom.AotBlocks[0x56048] = function(S)
        -- 0x00056048 BGE
        do local a = S.R0; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5605c else S.pc = 0x5604c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56048] = 1

EsoDoom.AotBlocks[0x5604c] = function(S)
        -- 0x0005604c SW
        S.mem[(S.R2 + (36))] = S.R23
        -- 0x00056050 ADDI
        S.R19 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00056054 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00056058 JAL
        S.pc = 0x554bc
        return
end
EsoDoom.AotBlockInsnCounts[0x5604c] = 4

EsoDoom.AotBlocks[0x5605c] = function(S)
        -- 0x0005605c ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056060 SW
        S.mem[(S.R2 + (36))] = S.R23
        -- 0x00056064 SW
        S.mem[(S.R8 + (60))] = S.R0
        -- 0x00056068 ADDI
        S.R19 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005606c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056070 JAL
        S.pc = 0x554e8
        return
end
EsoDoom.AotBlockInsnCounts[0x5605c] = 6

EsoDoom.AotBlocks[0x56074] = function(S)
        -- 0x00056074 SW
        S.mem[(S.R2 + (76))] = S.R27
        -- 0x00056078 BGE
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56090 else S.pc = 0x5607c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56074] = 2

EsoDoom.AotBlocks[0x56078] = function(S)
        -- 0x00056078 BGE
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56090 else S.pc = 0x5607c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56078] = 1

EsoDoom.AotBlocks[0x5607c] = function(S)
        -- 0x0005607c ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056080 ADDI
        S.R12 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00056084 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056088 JAL
        S.R1 = 0x5608c
        S.pc = 0x5803c
        return
end
EsoDoom.AotBlockInsnCounts[0x5607c] = 4

EsoDoom.AotBlocks[0x5608c] = function(S)
        -- 0x0005608c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056090 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056094 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056098 BNE
        if S.R15 ~= S.R0 then S.pc = 0x563a0 else S.pc = 0x5609c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5608c] = 4

EsoDoom.AotBlocks[0x56090] = function(S)
        -- 0x00056090 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056094 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056098 BNE
        if S.R15 ~= S.R0 then S.pc = 0x563a0 else S.pc = 0x5609c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56090] = 3

EsoDoom.AotBlocks[0x5609c] = function(S)
        -- 0x0005609c ADDI
        S.R15 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x000560a0 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x000560a4 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x000560a8 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x000560ac ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000560b0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000560b4 SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x000560b8 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000560bc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000560c0 JAL
        S.R1 = 0x560c4
        S.pc = 0x54fd8
        return
end
EsoDoom.AotBlockInsnCounts[0x5609c] = 10

EsoDoom.AotBlocks[0x560a0] = function(S)
        -- 0x000560a0 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x000560a4 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x000560a8 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x000560ac ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000560b0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000560b4 SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x000560b8 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000560bc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000560c0 JAL
        S.R1 = 0x560c4
        S.pc = 0x54fd8
        return
end
EsoDoom.AotBlockInsnCounts[0x560a0] = 9

EsoDoom.AotBlocks[0x560b8] = function(S)
        -- 0x000560b8 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000560bc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000560c0 JAL
        S.R1 = 0x560c4
        S.pc = 0x54fd8
        return
end
EsoDoom.AotBlockInsnCounts[0x560b8] = 3

EsoDoom.AotBlocks[0x560c4] = function(S)
        -- 0x000560c4 SW
        S.mem[(S.R2 + (32))] = S.R10
        -- 0x000560c8 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000560cc ADDI
        S.R23 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x000560d0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000560d4 JAL
        S.R1 = 0x560d8
        S.pc = 0x581c4
        return
end
EsoDoom.AotBlockInsnCounts[0x560c4] = 5

EsoDoom.AotBlocks[0x560d8] = function(S)
        -- 0x000560d8 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000560dc ADDI
        S.R25 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000560e0 ADDI
        S.R12 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000560e4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000560e8 JAL
        S.R1 = 0x560ec
        S.pc = 0x5821c
        return
end
EsoDoom.AotBlockInsnCounts[0x560d8] = 5

EsoDoom.AotBlocks[0x560ec] = function(S)
        -- 0x000560ec LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x000560f0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000560f4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56190 else S.pc = 0x560f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x560ec] = 3

EsoDoom.AotBlocks[0x560f8] = function(S)
        -- 0x000560f8 SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x000560fc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056100 JAL
        S.R1 = 0x56104
        S.pc = 0x581c4
        return
end
EsoDoom.AotBlockInsnCounts[0x560f8] = 3

EsoDoom.AotBlocks[0x56104] = function(S)
        -- 0x00056104 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x00056108 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0005610c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056110 JAL
        S.R1 = 0x56114
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x56104] = 4

EsoDoom.AotBlocks[0x56114] = function(S)
        -- 0x00056114 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00056118 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R18), 0xFFFFFFFF)
        -- 0x0005611c BNE
        if S.R14 ~= S.R0 then S.pc = 0x56210 else S.pc = 0x56120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56114] = 3

EsoDoom.AotBlocks[0x56120] = function(S)
        -- 0x00056120 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00056124 BEQ
        if S.R15 == S.R0 then S.pc = 0x56498 else S.pc = 0x56128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56120] = 2

EsoDoom.AotBlocks[0x56128] = function(S)
        -- 0x00056128 BLT
        do local a = S.R25; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x561e0 else S.pc = 0x5612c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56128] = 1

EsoDoom.AotBlocks[0x5612c] = function(S)
        -- 0x0005612c LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056130 SB
        do local a = S.R19 + (0)
          local v = S.R23; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00056134 ADDI
        S.R25 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00056138 BEQ
        if S.R15 == S.R19 then S.pc = 0x56430 else S.pc = 0x5613c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5612c] = 4

EsoDoom.AotBlocks[0x5613c] = function(S)
        -- 0x0005613c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056140 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056144 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00056148 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005614c JAL
        S.R1 = 0x56150
        S.pc = 0x576e0
        return
end
EsoDoom.AotBlockInsnCounts[0x5613c] = 5

EsoDoom.AotBlocks[0x56150] = function(S)
        -- 0x00056150 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056154 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056158 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005615c ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00056160 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056164 BEQ
        if S.R21 == S.R27 then S.pc = 0x561fc else S.pc = 0x56168 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56150] = 6

EsoDoom.AotBlocks[0x56168] = function(S)
        -- 0x00056168 JAL
        S.R1 = 0x5616c
        S.pc = 0x576e0
        return
end
EsoDoom.AotBlockInsnCounts[0x56168] = 1

EsoDoom.AotBlocks[0x5616c] = function(S)
        -- 0x0005616c ADDI
        S.R11 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00056170 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056174 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056178 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005617c ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00056180 JAL
        S.R1 = 0x56184
        S.pc = 0x576e0
        return
end
EsoDoom.AotBlockInsnCounts[0x5616c] = 6

EsoDoom.AotBlocks[0x56184] = function(S)
        -- 0x00056184 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056188 ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005618c JAL
        S.pc = 0x560b8
        return
end
EsoDoom.AotBlockInsnCounts[0x56184] = 3

EsoDoom.AotBlocks[0x56190] = function(S)
        -- 0x00056190 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056194 JAL
        S.R1 = 0x56198
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x56190] = 2

EsoDoom.AotBlocks[0x56198] = function(S)
        -- 0x00056198 BLT
        do local a = S.R25; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x561b0 else S.pc = 0x5619c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56198] = 1

EsoDoom.AotBlocks[0x5619c] = function(S)
        -- 0x0005619c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x000561a0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x000561a4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000561a8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x000561ac BNE
        if S.R15 ~= S.R0 then S.pc = 0x56228 else S.pc = 0x561b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5619c] = 5

EsoDoom.AotBlocks[0x561b0] = function(S)
        -- 0x000561b0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000561b4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000561b8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000561bc JAL
        S.R1 = 0x561c0
        S.pc = 0x5803c
        return
end
EsoDoom.AotBlockInsnCounts[0x561b0] = 4

EsoDoom.AotBlocks[0x561c0] = function(S)
        -- 0x000561c0 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000561c4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000561c8 JAL
        S.R1 = 0x561cc
        S.pc = 0x581c4
        return
end
EsoDoom.AotBlockInsnCounts[0x561c0] = 3

EsoDoom.AotBlocks[0x561cc] = function(S)
        -- 0x000561cc BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x564e8 else S.pc = 0x561d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x561cc] = 1

EsoDoom.AotBlocks[0x561d0] = function(S)
        -- 0x000561d0 ADDI
        S.R15 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x000561d4 BEQ
        if S.R23 == S.R15 then S.pc = 0x56470 else S.pc = 0x561d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x561d0] = 2

EsoDoom.AotBlocks[0x561d8] = function(S)
        -- 0x000561d8 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x000561dc ADDI
        S.R23 = BitAnd((S.R15 + (49)), 0xFFFFFFFF)
        -- 0x000561e0 SB
        do local a = S.R19 + (0)
          local v = S.R23; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x000561e4 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000561e8 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x000561ec ADDI
        S.R21 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000561f0 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x000561f4 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x000561f8 JAL
        S.pc = 0x55ac4
        return
end
EsoDoom.AotBlockInsnCounts[0x561d8] = 9

EsoDoom.AotBlocks[0x561e0] = function(S)
        -- 0x000561e0 SB
        do local a = S.R19 + (0)
          local v = S.R23; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x000561e4 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000561e8 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x000561ec ADDI
        S.R21 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000561f0 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x000561f4 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x000561f8 JAL
        S.pc = 0x55ac4
        return
end
EsoDoom.AotBlockInsnCounts[0x561e0] = 7

EsoDoom.AotBlocks[0x561e8] = function(S)
        -- 0x000561e8 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x000561ec ADDI
        S.R21 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000561f0 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x000561f4 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x000561f8 JAL
        S.pc = 0x55ac4
        return
end
EsoDoom.AotBlockInsnCounts[0x561e8] = 5

EsoDoom.AotBlocks[0x561fc] = function(S)
        -- 0x000561fc JAL
        S.R1 = 0x56200
        S.pc = 0x576e0
        return
end
EsoDoom.AotBlockInsnCounts[0x561fc] = 1

EsoDoom.AotBlocks[0x56200] = function(S)
        -- 0x00056200 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056204 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056208 ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005620c JAL
        S.pc = 0x560b8
        return
end
EsoDoom.AotBlockInsnCounts[0x56200] = 4

EsoDoom.AotBlocks[0x56210] = function(S)
        -- 0x00056210 BLT
        do local a = S.R25; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56490 else S.pc = 0x56214 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56210] = 1

EsoDoom.AotBlocks[0x56214] = function(S)
        -- 0x00056214 LW
        S.R13 = S.mem[(S.R2 + (36))] or 0
        -- 0x00056218 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x0005621c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00056220 BEQ
        if S.R14 == S.R0 then S.pc = 0x56490 else S.pc = 0x56224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56214] = 4

EsoDoom.AotBlocks[0x56224] = function(S)
        -- 0x00056224 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5612c else S.pc = 0x56228 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56224] = 1

EsoDoom.AotBlocks[0x56228] = function(S)
        -- 0x00056228 ADDI
        S.R15 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x0005622c BEQ
        if S.R23 == S.R15 then S.pc = 0x56470 else S.pc = 0x56230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56228] = 2

EsoDoom.AotBlocks[0x56230] = function(S)
        -- 0x00056230 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x00056234 SB
        do local a = S.R19 + (0)
          local v = S.R23; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00056238 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005623c ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00056240 ADDI
        S.R21 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00056244 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00056248 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005624c JAL
        S.pc = 0x55ac4
        return
end
EsoDoom.AotBlockInsnCounts[0x56230] = 8

EsoDoom.AotBlocks[0x56250] = function(S)
        -- 0x00056250 FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x00056254 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00056258 JAL
        S.pc = 0x55b54
        return
end
EsoDoom.AotBlockInsnCounts[0x56250] = 3

EsoDoom.AotBlocks[0x5625c] = function(S)
        -- 0x0005625c ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056260 SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00056264 ADDI
        S.R16 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00056268 SW
        S.mem[(S.R2 + (28))] = S.R22
        -- 0x0005626c SW
        S.mem[(S.R2 + (32))] = S.R0
        -- 0x00056270 JAL
        S.pc = 0x5546c
        return
end
EsoDoom.AotBlockInsnCounts[0x5625c] = 6

EsoDoom.AotBlocks[0x56274] = function(S)
        -- 0x00056274 BEQ
        if S.R19 == S.R0 then S.pc = 0x55c74 else S.pc = 0x56278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56274] = 1

EsoDoom.AotBlocks[0x56278] = function(S)
        -- 0x00056278 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005627c BGE
        do local a = S.R0; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55cc8 else S.pc = 0x56280 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56278] = 2

EsoDoom.AotBlocks[0x56280] = function(S)
        -- 0x00056280 AUIPC
        S.R15 = 0x491280
        -- 0x00056284 FLD
        S.fpu.fld(13, S.R15 + (688))
        -- 0x00056288 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005628c OP_FP
        S.fpu.op_fp(14, 0, 13, 0, 105)
        -- 0x00056290 OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 9)
        -- 0x00056294 AUIPC
        S.R15 = 0x491294
        -- 0x00056298 FLD
        S.fpu.fld(13, S.R15 + (676))
        -- 0x0005629c LUI
        S.R13 = 0xfcc00000
        -- 0x000562a0 ADDI
        S.R17 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x000562a4 FMADD
        S.fpu.fmadd(14, 7, 15, 14, 1, 13)
        -- 0x000562a8 FSD
        S.fpu.fsd(14, S.R2 + (40))
        -- 0x000562ac LW
        S.R14 = S.mem[(S.R2 + (40))] or 0
        -- 0x000562b0 LW
        S.R15 = S.mem[(S.R2 + (44))] or 0
        -- 0x000562b4 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000562b8 ADD
        S.R11 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000562bc JAL
        S.pc = 0x55ba0
        return
end
EsoDoom.AotBlockInsnCounts[0x56280] = 16

EsoDoom.AotBlocks[0x562c0] = function(S)
        -- 0x000562c0 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x000562c4 BEQ
        if S.R15 == S.R0 then S.pc = 0x55740 else S.pc = 0x562c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x562c0] = 2

EsoDoom.AotBlocks[0x562c8] = function(S)
        -- 0x000562c8 JAL
        S.pc = 0x556ec
        return
end
EsoDoom.AotBlockInsnCounts[0x562c8] = 1

EsoDoom.AotBlocks[0x562cc] = function(S)
        -- 0x000562cc ADDI
        S.R25 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000562d0 LW
        S.R12 = S.mem[(S.R2 + (16))] or 0
        -- 0x000562d4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000562d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000562dc SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x000562e0 JAL
        S.R1 = 0x562e4
        S.pc = 0x57ed0
        return
end
EsoDoom.AotBlockInsnCounts[0x562cc] = 6

EsoDoom.AotBlocks[0x562d0] = function(S)
        -- 0x000562d0 LW
        S.R12 = S.mem[(S.R2 + (16))] or 0
        -- 0x000562d4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000562d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000562dc SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x000562e0 JAL
        S.R1 = 0x562e4
        S.pc = 0x57ed0
        return
end
EsoDoom.AotBlockInsnCounts[0x562d0] = 5

EsoDoom.AotBlocks[0x562e4] = function(S)
        -- 0x000562e4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000562e8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000562ec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000562f0 JAL
        S.R1 = 0x562f4
        S.pc = 0x57b24
        return
end
EsoDoom.AotBlockInsnCounts[0x562e4] = 4

EsoDoom.AotBlocks[0x562f4] = function(S)
        -- 0x000562f4 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x000562f8 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x000562fc ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056300 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56460 else S.pc = 0x56304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x562f4] = 4

EsoDoom.AotBlocks[0x56304] = function(S)
        -- 0x00056304 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00056308 ADDI
        S.R14 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005630c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056310 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056314 JAL
        S.pc = 0x557a4
        return
end
EsoDoom.AotBlockInsnCounts[0x56304] = 5

EsoDoom.AotBlocks[0x56318] = function(S)
        -- 0x00056318 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0005631c BNE
        if S.R13 ~= S.R0 then S.pc = 0x55d78 else S.pc = 0x56320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56318] = 2

EsoDoom.AotBlocks[0x56320] = function(S)
        -- 0x00056320 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00056324 SLLI
        S.R13 = BitAnd((S.R13 * 4096), 0xFFFFFFFF)
        -- 0x00056328 BNE
        if S.R13 ~= S.R0 then S.pc = 0x55d78 else S.pc = 0x5632c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56320] = 3

EsoDoom.AotBlocks[0x5632c] = function(S)
        -- 0x0005632c LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00056330 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 20), 0xFFFFFFFF)
        -- 0x00056334 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x7ff)
        -- 0x00056338 BEQ
        if S.R13 == S.R0 then S.pc = 0x55d78 else S.pc = 0x5633c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5632c] = 4

EsoDoom.AotBlocks[0x5633c] = function(S)
        -- 0x0005633c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056340 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00056344 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x00056348 JAL
        S.pc = 0x55d78
        return
end
EsoDoom.AotBlockInsnCounts[0x5633c] = 4

EsoDoom.AotBlocks[0x5634c] = function(S)
        -- 0x0005634c ADDI
        S.R15 = BitAnd((S.R0 + (49)), 0xFFFFFFFF)
        -- 0x00056350 ADDI
        S.R18 = BitAnd((S.R22 + (2)), 0xFFFFFFFF)
        -- 0x00056354 SB
        do local a = S.R20 + (0)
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
        -- 0x00056358 JAL
        S.pc = 0x55ac4
        return
end
EsoDoom.AotBlockInsnCounts[0x5634c] = 4

EsoDoom.AotBlocks[0x5635c] = function(S)
        -- 0x0005635c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056360 ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056364 JAL
        S.pc = 0x56048
        return
end
EsoDoom.AotBlockInsnCounts[0x5635c] = 3

EsoDoom.AotBlocks[0x56368] = function(S)
        -- 0x00056368 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005636c ADDI
        S.R26 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056370 JAL
        S.pc = 0x56048
        return
end
EsoDoom.AotBlockInsnCounts[0x56368] = 3

EsoDoom.AotBlocks[0x56374] = function(S)
        -- 0x00056374 ADDI
        S.R14 = BitAnd((S.R0 + (49)), 0xFFFFFFFF)
        -- 0x00056378 ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x0005637c SB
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
        -- 0x00056380 JAL
        S.pc = 0x55c6c
        return
end
EsoDoom.AotBlockInsnCounts[0x56374] = 4

EsoDoom.AotBlocks[0x56384] = function(S)
        -- 0x00056384 LW
        S.R12 = S.mem[(S.R2 + (16))] or 0
        -- 0x00056388 JAL
        S.pc = 0x55e70
        return
end
EsoDoom.AotBlockInsnCounts[0x56384] = 2

EsoDoom.AotBlocks[0x5638c] = function(S)
        -- 0x0005638c ADDI
        S.R18 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x00056390 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00056394 JAL
        S.pc = 0x5585c
        return
end
EsoDoom.AotBlockInsnCounts[0x5638c] = 3

EsoDoom.AotBlocks[0x56398] = function(S)
        -- 0x00056398 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005639c JAL
        S.pc = 0x55c48
        return
end
EsoDoom.AotBlockInsnCounts[0x56398] = 2

EsoDoom.AotBlocks[0x563a0] = function(S)
        -- 0x000563a0 LW
        S.R11 = S.mem[(S.R21 + (4))] or 0
        -- 0x000563a4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000563a8 JAL
        S.R1 = 0x563ac
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x563a0] = 3

EsoDoom.AotBlocks[0x563ac] = function(S)
        -- 0x000563ac ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000563b0 BEQ
        if S.R10 == S.R0 then S.pc = 0x5652c else S.pc = 0x563b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x563ac] = 2

EsoDoom.AotBlocks[0x563b4] = function(S)
        -- 0x000563b4 LW
        S.R12 = S.mem[(S.R21 + (16))] or 0
        -- 0x000563b8 ADDI
        S.R11 = BitAnd((S.R21 + (12)), 0xFFFFFFFF)
        -- 0x000563bc ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x000563c0 ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x000563c4 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x000563c8 JAL
        S.R1 = 0x563cc
        S.pc = 0x549a4
        return
end
EsoDoom.AotBlockInsnCounts[0x563b4] = 6

EsoDoom.AotBlocks[0x563cc] = function(S)
        -- 0x000563cc ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000563d0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000563d4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000563d8 JAL
        S.R1 = 0x563dc
        S.pc = 0x5803c
        return
end
EsoDoom.AotBlockInsnCounts[0x563cc] = 4

EsoDoom.AotBlocks[0x563dc] = function(S)
        -- 0x000563dc ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000563e0 JAL
        S.pc = 0x5609c
        return
end
EsoDoom.AotBlockInsnCounts[0x563dc] = 2

EsoDoom.AotBlocks[0x563e4] = function(S)
        -- 0x000563e4 OP_FP
        S.fpu.op_fp(15, 7, 15, 15, 1)
        -- 0x000563e8 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x000563ec OP_FP
        S.fpu.op_fp(13, 1, 14, 15, 81)
        -- 0x000563f0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x56408 else S.pc = 0x563f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x563e4] = 4

EsoDoom.AotBlocks[0x563f4] = function(S)
        -- 0x000563f4 OP_FP
        S.fpu.op_fp(13, 2, 15, 14, 81)
        -- 0x000563f8 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000563fc BEQ
        if S.R13 == S.R0 then S.pc = 0x5585c else S.pc = 0x56400 end
        return
end
EsoDoom.AotBlockInsnCounts[0x563f4] = 3

EsoDoom.AotBlocks[0x56400] = function(S)
        -- 0x00056400 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00056404 BEQ
        if S.R14 == S.R0 then S.pc = 0x5585c else S.pc = 0x56408 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56400] = 2

EsoDoom.AotBlocks[0x56408] = function(S)
        -- 0x00056408 ADDI
        S.R17 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005640c JAL
        S.pc = 0x55c48
        return
end
EsoDoom.AotBlockInsnCounts[0x56408] = 2

EsoDoom.AotBlocks[0x56410] = function(S)
        -- 0x00056410 AUIPC
        S.R13 = 0x6a410
        -- 0x00056414 ADDI
        S.R13 = BitAnd((S.R13 + (1216)), 0xFFFFFFFF)
        -- 0x00056418 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005641c ADDI
        S.R11 = BitAnd((S.R0 + (431)), 0xFFFFFFFF)
        -- 0x00056420 AUIPC
        S.R10 = 0x6a420
        -- 0x00056424 ADDI
        S.R10 = BitAnd((S.R10 + (1220)), 0xFFFFFFFF)
        -- 0x00056428 SW
        S.mem[(S.R2 + (76))] = S.R27
        -- 0x0005642c JAL
        S.R1 = 0x56430
        S.pc = 0x5e334
        return
end
EsoDoom.AotBlockInsnCounts[0x56410] = 8

EsoDoom.AotBlocks[0x56430] = function(S)
        -- 0x00056430 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056434 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00056438 ADDI
        S.R21 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005643c LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x00056440 JAL
        S.pc = 0x55a78
        return
end
EsoDoom.AotBlockInsnCounts[0x56430] = 5

EsoDoom.AotBlocks[0x56444] = function(S)
        -- 0x00056444 ADDI
        S.R13 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00056448 LBU
        do local a = S.R14 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005644c ADDI
        S.R19 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056450 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00056454 BEQ
        if S.R15 == S.R13 then S.pc = 0x56448 else S.pc = 0x56458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56444] = 5

EsoDoom.AotBlocks[0x56448] = function(S)
        -- 0x00056448 LBU
        do local a = S.R14 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005644c ADDI
        S.R19 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056450 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00056454 BEQ
        if S.R15 == S.R13 then S.pc = 0x56448 else S.pc = 0x56458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56448] = 4

EsoDoom.AotBlocks[0x56458] = function(S)
        -- 0x00056458 ADDI
        S.R18 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x0005645c JAL
        S.pc = 0x5585c
        return
end
EsoDoom.AotBlockInsnCounts[0x56458] = 2

EsoDoom.AotBlocks[0x56460] = function(S)
        -- 0x00056460 ADDI
        S.R14 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00056464 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00056468 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005646c JAL
        S.pc = 0x55d48
        return
end
EsoDoom.AotBlockInsnCounts[0x56460] = 4

EsoDoom.AotBlocks[0x56470] = function(S)
        -- 0x00056470 ADDI
        S.R15 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x00056474 SB
        do local a = S.R19 + (0)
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
        -- 0x00056478 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005647c ADDI
        S.R25 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00056480 ADDI
        S.R21 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00056484 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00056488 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005648c JAL
        S.pc = 0x55aa0
        return
end
EsoDoom.AotBlockInsnCounts[0x56470] = 8

EsoDoom.AotBlocks[0x56490] = function(S)
        -- 0x00056490 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x561b0 else S.pc = 0x56494 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56490] = 1

EsoDoom.AotBlocks[0x56494] = function(S)
        -- 0x00056494 JAL
        S.pc = 0x561e0
        return
end
EsoDoom.AotBlockInsnCounts[0x56494] = 1

EsoDoom.AotBlocks[0x56498] = function(S)
        -- 0x00056498 ADDI
        S.R15 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x0005649c BEQ
        if S.R23 == S.R15 then S.pc = 0x56470 else S.pc = 0x564a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56498] = 2

EsoDoom.AotBlocks[0x564a0] = function(S)
        -- 0x000564a0 BLT
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x561d8 else S.pc = 0x564a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x564a0] = 1

EsoDoom.AotBlocks[0x564a4] = function(S)
        -- 0x000564a4 JAL
        S.pc = 0x561e0
        return
end
EsoDoom.AotBlockInsnCounts[0x564a4] = 1

EsoDoom.AotBlocks[0x564a8] = function(S)
        -- 0x000564a8 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000564ac JAL
        S.pc = 0x55fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x564a8] = 2

EsoDoom.AotBlocks[0x564b0] = function(S)
        -- 0x000564b0 ADDI
        S.R22 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000564b4 LW
        S.R19 = S.mem[(S.R2 + (36))] or 0
        -- 0x000564b8 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x000564bc JAL
        S.pc = 0x55800
        return
end
EsoDoom.AotBlockInsnCounts[0x564b0] = 4

EsoDoom.AotBlocks[0x564b4] = function(S)
        -- 0x000564b4 LW
        S.R19 = S.mem[(S.R2 + (36))] or 0
        -- 0x000564b8 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x000564bc JAL
        S.pc = 0x55800
        return
end
EsoDoom.AotBlockInsnCounts[0x564b4] = 3

EsoDoom.AotBlocks[0x564c0] = function(S)
        -- 0x000564c0 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000564c4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000564c8 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000564cc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000564d0 JAL
        S.R1 = 0x564d4
        S.pc = 0x576e0
        return
end
EsoDoom.AotBlockInsnCounts[0x564c0] = 5

EsoDoom.AotBlocks[0x564d4] = function(S)
        -- 0x000564d4 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000564d8 ADDI
        S.R22 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000564dc BNE
        if S.R19 ~= S.R0 then S.pc = 0x564b4 else S.pc = 0x564e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x564d4] = 3

EsoDoom.AotBlocks[0x564e0] = function(S)
        -- 0x000564e0 LW
        S.R19 = S.mem[(S.R2 + (36))] or 0
        -- 0x000564e4 JAL
        S.pc = 0x56078
        return
end
EsoDoom.AotBlockInsnCounts[0x564e0] = 2

EsoDoom.AotBlocks[0x564e8] = function(S)
        -- 0x000564e8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x561e0 else S.pc = 0x564ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x564e8] = 1

EsoDoom.AotBlocks[0x564ec] = function(S)
        -- 0x000564ec ANDI
        S.R15 = EsoDoom.BitAnd(S.R23, 0x1)
        -- 0x000564f0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x561d0 else S.pc = 0x564f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x564ec] = 2

EsoDoom.AotBlocks[0x564f4] = function(S)
        -- 0x000564f4 JAL
        S.pc = 0x561e0
        return
end
EsoDoom.AotBlockInsnCounts[0x564f4] = 1

EsoDoom.AotBlocks[0x564f8] = function(S)
        -- 0x000564f8 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000564fc JAL
        S.pc = 0x55b54
        return
end
EsoDoom.AotBlockInsnCounts[0x564f8] = 2

EsoDoom.AotBlocks[0x56500] = function(S)
        -- 0x00056500 SW
        S.mem[(S.R8 + (60))] = S.R0
        -- 0x00056504 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056508 JAL
        S.pc = 0x554e8
        return
end
EsoDoom.AotBlockInsnCounts[0x56500] = 3

EsoDoom.AotBlocks[0x5650c] = function(S)
        -- 0x0005650c SUB
        S.R26 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00056510 BGE
        do local a = S.R19; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56520 else S.pc = 0x56514 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5650c] = 2

EsoDoom.AotBlocks[0x56514] = function(S)
        -- 0x00056514 ADDI
        S.R14 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00056518 SUB
        S.R25 = BitAnd((S.R25 - S.R19), 0xFFFFFFFF)
        -- 0x0005651c JAL
        S.pc = 0x556a4
        return
end
EsoDoom.AotBlockInsnCounts[0x56514] = 3

EsoDoom.AotBlocks[0x56520] = function(S)
        -- 0x00056520 ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x00056524 ADD
        S.R14 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00056528 JAL
        S.pc = 0x556a4
        return
end
EsoDoom.AotBlockInsnCounts[0x56520] = 3

EsoDoom.AotBlocks[0x5652c] = function(S)
        -- 0x0005652c AUIPC
        S.R13 = 0x6a52c
        -- 0x00056530 ADDI
        S.R13 = BitAnd((S.R13 + (932)), 0xFFFFFFFF)
        -- 0x00056534 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056538 ADDI
        S.R11 = BitAnd((S.R0 + (751)), 0xFFFFFFFF)
        -- 0x0005653c AUIPC
        S.R10 = 0x6a53c
        -- 0x00056540 ADDI
        S.R10 = BitAnd((S.R10 + (936)), 0xFFFFFFFF)
        -- 0x00056544 JAL
        S.R1 = 0x56548
        S.pc = 0x5e334
        return
end
EsoDoom.AotBlockInsnCounts[0x5652c] = 7

EsoDoom.AotBlocks[0x56548] = function(S)
        -- 0x00056548 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005654c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00056550 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00056554 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00056558 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0005655c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00056560 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00056564 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056568 AUIPC
        S.R19 = 0x491568
        -- 0x0005656c ADDI
        S.R19 = BitAnd((S.R19 + (-1948)), 0xFFFFFFFF)
        -- 0x00056570 JAL
        S.R1 = 0x56574
        S.pc = 0x4c588
        return
end
EsoDoom.AotBlockInsnCounts[0x56548] = 11

EsoDoom.AotBlocks[0x56574] = function(S)
        -- 0x00056574 LW
        S.R15 = S.mem[(S.R19 + (8))] or 0
        -- 0x00056578 LUI
        S.R14 = 0x1000
        -- 0x0005657c LW
        S.R9 = S.mem[(S.R15 + (4))] or 0
        -- 0x00056580 ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0xfffffffc)
        -- 0x00056584 ADDI
        S.R15 = BitAnd((S.R9 + (2047)), 0xFFFFFFFF)
        -- 0x00056588 ADDI
        S.R15 = BitAnd((S.R15 + (2032)), 0xFFFFFFFF)
        -- 0x0005658c SUB
        S.R8 = BitAnd((S.R15 - S.R8), 0xFFFFFFFF)
        -- 0x00056590 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 12), 0xFFFFFFFF)
        -- 0x00056594 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00056598 SLLI
        S.R8 = BitAnd((S.R8 * 4096), 0xFFFFFFFF)
        -- 0x0005659c BLT
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x565b8 else S.pc = 0x565a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56574] = 11

EsoDoom.AotBlocks[0x565a0] = function(S)
        -- 0x000565a0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000565a4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000565a8 JAL
        S.R1 = 0x565ac
        S.pc = 0x54584
        return
end
EsoDoom.AotBlockInsnCounts[0x565a0] = 3

EsoDoom.AotBlocks[0x565ac] = function(S)
        -- 0x000565ac LW
        S.R15 = S.mem[(S.R19 + (8))] or 0
        -- 0x000565b0 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x000565b4 BEQ
        if S.R10 == S.R15 then S.pc = 0x565e0 else S.pc = 0x565b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x565ac] = 3

EsoDoom.AotBlocks[0x565b8] = function(S)
        -- 0x000565b8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000565bc JAL
        S.R1 = 0x565c0
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x565b8] = 2

EsoDoom.AotBlocks[0x565c0] = function(S)
        -- 0x000565c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000565c4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000565c8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000565cc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000565d0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000565d4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000565d8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000565dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x565c0] = 8

EsoDoom.AotBlocks[0x565e0] = function(S)
        -- 0x000565e0 SUB
        S.R11 = BitAnd((S.R0 - S.R8), 0xFFFFFFFF)
        -- 0x000565e4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000565e8 JAL
        S.R1 = 0x565ec
        S.pc = 0x54584
        return
end
EsoDoom.AotBlockInsnCounts[0x565e0] = 3

EsoDoom.AotBlocks[0x565ec] = function(S)
        -- 0x000565ec ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000565f0 BEQ
        if S.R10 == S.R15 then S.pc = 0x56640 else S.pc = 0x565f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x565ec] = 2

EsoDoom.AotBlocks[0x565f4] = function(S)
        -- 0x000565f4 LW
        S.R14 = S.mem[(S.R19 + (8))] or 0
        -- 0x000565f8 AUIPC
        S.R15 = 0x4cc5f8
        -- 0x000565fc LW
        S.R15 = S.mem[(S.R15 + (-1924))] or 0
        -- 0x00056600 SUB
        S.R9 = BitAnd((S.R9 - S.R8), 0xFFFFFFFF)
        -- 0x00056604 ORI
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, 0x1), 0xFFFFFFFF)
        -- 0x00056608 SW
        S.mem[(S.R14 + (4))] = S.R9
        -- 0x0005660c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00056610 SUB
        S.R15 = BitAnd((S.R15 - S.R8), 0xFFFFFFFF)
        -- 0x00056614 AUIPC
        S.R14 = 0x4cc614
        -- 0x00056618 SW
        S.mem[(S.R14 + (-1952))] = S.R15
        -- 0x0005661c JAL
        S.R1 = 0x56620
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x565f4] = 11

EsoDoom.AotBlocks[0x56620] = function(S)
        -- 0x00056620 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056624 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00056628 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005662c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00056630 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00056634 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056638 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005663c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56620] = 8

EsoDoom.AotBlocks[0x56640] = function(S)
        -- 0x00056640 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056644 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00056648 JAL
        S.R1 = 0x5664c
        S.pc = 0x54584
        return
end
EsoDoom.AotBlockInsnCounts[0x56640] = 3

EsoDoom.AotBlocks[0x5664c] = function(S)
        -- 0x0005664c LW
        S.R14 = S.mem[(S.R19 + (8))] or 0
        -- 0x00056650 ADDI
        S.R13 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00056654 SUB
        S.R15 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x00056658 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x565b8 else S.pc = 0x5665c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5664c] = 4

EsoDoom.AotBlocks[0x5665c] = function(S)
        -- 0x0005665c LW
        S.R13 = S.mem[(S.R3 + (-1340))] or 0
        -- 0x00056660 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00056664 SW
        S.mem[(S.R14 + (4))] = S.R15
        -- 0x00056668 SUB
        S.R10 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x0005666c AUIPC
        S.R15 = 0x4cc66c
        -- 0x00056670 SW
        S.mem[(S.R15 + (-2040))] = S.R10
        -- 0x00056674 JAL
        S.pc = 0x565b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5665c] = 7

EsoDoom.AotBlocks[0x56678] = function(S)
        -- 0x00056678 BEQ
        if S.R11 == S.R0 then S.pc = 0x567a0 else S.pc = 0x5667c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56678] = 1

EsoDoom.AotBlocks[0x5667c] = function(S)
        -- 0x0005667c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00056680 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00056684 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00056688 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005668c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00056690 JAL
        S.R1 = 0x56694
        S.pc = 0x4c588
        return
end
EsoDoom.AotBlockInsnCounts[0x5667c] = 6

EsoDoom.AotBlocks[0x56694] = function(S)
        -- 0x00056694 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00056698 AUIPC
        S.R17 = 0x490698
        -- 0x0005669c ADDI
        S.R17 = BitAnd((S.R17 + (1844)), 0xFFFFFFFF)
        -- 0x000566a0 LW
        S.R16 = S.mem[(S.R17 + (8))] or 0
        -- 0x000566a4 LW
        S.R10 = S.mem[(S.R11 + (-4))] or 0
        -- 0x000566a8 ADDI
        S.R14 = BitAnd((S.R11 + (-8)), 0xFFFFFFFF)
        -- 0x000566ac ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0xfffffffe)
        -- 0x000566b0 ADD
        S.R12 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000566b4 LW
        S.R13 = S.mem[(S.R12 + (4))] or 0
        -- 0x000566b8 ANDI
        S.R6 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x000566bc ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffc)
        -- 0x000566c0 BEQ
        if S.R16 == S.R12 then S.pc = 0x56850 else S.pc = 0x566c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56694] = 12

EsoDoom.AotBlocks[0x566c4] = function(S)
        -- 0x000566c4 SW
        S.mem[(S.R12 + (4))] = S.R13
        -- 0x000566c8 ADD
        S.R16 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x000566cc LW
        S.R16 = S.mem[(S.R16 + (4))] or 0
        -- 0x000566d0 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x1)
        -- 0x000566d4 BNE
        if S.R6 ~= S.R0 then S.pc = 0x56768 else S.pc = 0x566d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x566c4] = 5

EsoDoom.AotBlocks[0x566d8] = function(S)
        -- 0x000566d8 LW
        S.R6 = S.mem[(S.R11 + (-8))] or 0
        -- 0x000566dc AUIPC
        S.R10 = 0x4906dc
        -- 0x000566e0 ADDI
        S.R10 = BitAnd((S.R10 + (1784)), 0xFFFFFFFF)
        -- 0x000566e4 SUB
        S.R14 = BitAnd((S.R14 - S.R6), 0xFFFFFFFF)
        -- 0x000566e8 LW
        S.R11 = S.mem[(S.R14 + (8))] or 0
        -- 0x000566ec ADD
        S.R15 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x000566f0 BEQ
        if S.R11 == S.R10 then S.pc = 0x56824 else S.pc = 0x566f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x566d8] = 7

EsoDoom.AotBlocks[0x566f4] = function(S)
        -- 0x000566f4 LW
        S.R6 = S.mem[(S.R14 + (12))] or 0
        -- 0x000566f8 SW
        S.mem[(S.R11 + (12))] = S.R6
        -- 0x000566fc SW
        S.mem[(S.R6 + (8))] = S.R11
        -- 0x00056700 BEQ
        if S.R16 == S.R0 then S.pc = 0x56898 else S.pc = 0x56704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x566f4] = 4

EsoDoom.AotBlocks[0x56704] = function(S)
        -- 0x00056704 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00056708 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0005670c SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x00056710 ADDI
        S.R13 = BitAnd((S.R0 + (511)), 0xFFFFFFFF)
        -- 0x00056714 BLTU
        if S.R13 < S.R15 then S.pc = 0x567b8 else S.pc = 0x56718 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56704] = 5

EsoDoom.AotBlocks[0x56710] = function(S)
        -- 0x00056710 ADDI
        S.R13 = BitAnd((S.R0 + (511)), 0xFFFFFFFF)
        -- 0x00056714 BLTU
        if S.R13 < S.R15 then S.pc = 0x567b8 else S.pc = 0x56718 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56710] = 2

EsoDoom.AotBlocks[0x56718] = function(S)
        -- 0x00056718 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xfffffff8)
        -- 0x0005671c ADDI
        S.R13 = BitAnd((S.R13 + (8)), 0xFFFFFFFF)
        -- 0x00056720 LW
        S.R11 = S.mem[(S.R17 + (4))] or 0
        -- 0x00056724 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00056728 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x0005672c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 5), 0xFFFFFFFF)
        -- 0x00056730 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056734 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R10 % 0x20)), 0xFFFFFFFF)
        -- 0x00056738 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0005673c ADDI
        S.R11 = BitAnd((S.R13 + (-8)), 0xFFFFFFFF)
        -- 0x00056740 SW
        S.mem[(S.R14 + (8))] = S.R12
        -- 0x00056744 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x00056748 SW
        S.mem[(S.R17 + (4))] = S.R15
        -- 0x0005674c SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x00056750 SW
        S.mem[(S.R12 + (12))] = S.R14
        -- 0x00056754 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056758 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005675c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056760 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00056764 JAL
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x56718] = 20

EsoDoom.AotBlocks[0x56754] = function(S)
        -- 0x00056754 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056758 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005675c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056760 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00056764 JAL
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x56754] = 5

EsoDoom.AotBlocks[0x56768] = function(S)
        -- 0x00056768 BNE
        if S.R16 ~= S.R0 then S.pc = 0x567a4 else S.pc = 0x5676c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56768] = 1

EsoDoom.AotBlocks[0x5676c] = function(S)
        -- 0x0005676c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00056770 AUIPC
        S.R10 = 0x490770
        -- 0x00056774 ADDI
        S.R10 = BitAnd((S.R10 + (1636)), 0xFFFFFFFF)
        -- 0x00056778 LW
        S.R13 = S.mem[(S.R12 + (8))] or 0
        -- 0x0005677c ORI
        S.R16 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00056780 ADD
        S.R11 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00056784 BEQ
        if S.R13 == S.R10 then S.pc = 0x568e4 else S.pc = 0x56788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5676c] = 7

EsoDoom.AotBlocks[0x56778] = function(S)
        -- 0x00056778 LW
        S.R13 = S.mem[(S.R12 + (8))] or 0
        -- 0x0005677c ORI
        S.R16 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00056780 ADD
        S.R11 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00056784 BEQ
        if S.R13 == S.R10 then S.pc = 0x568e4 else S.pc = 0x56788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56778] = 4

EsoDoom.AotBlocks[0x56788] = function(S)
        -- 0x00056788 LW
        S.R12 = S.mem[(S.R12 + (12))] or 0
        -- 0x0005678c SW
        S.mem[(S.R13 + (12))] = S.R12
        -- 0x00056790 SW
        S.mem[(S.R12 + (8))] = S.R13
        -- 0x00056794 SW
        S.mem[(S.R14 + (4))] = S.R16
        -- 0x00056798 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0005679c JAL
        S.pc = 0x56710
        return
end
EsoDoom.AotBlockInsnCounts[0x56788] = 6

EsoDoom.AotBlocks[0x567a0] = function(S)
        -- 0x000567a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x567a0] = 1

EsoDoom.AotBlocks[0x567a4] = function(S)
        -- 0x000567a4 ORI
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, 0x1), 0xFFFFFFFF)
        -- 0x000567a8 SW
        S.mem[(S.R11 + (-4))] = S.R10
        -- 0x000567ac SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x000567b0 ADDI
        S.R13 = BitAnd((S.R0 + (511)), 0xFFFFFFFF)
        -- 0x000567b4 BGEU
        if S.R13 >= S.R15 then S.pc = 0x56718 else S.pc = 0x567b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x567a4] = 5

EsoDoom.AotBlocks[0x567b8] = function(S)
        -- 0x000567b8 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 9), 0xFFFFFFFF)
        -- 0x000567bc ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000567c0 BLTU
        if S.R12 < S.R13 then S.pc = 0x568a0 else S.pc = 0x567c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x567b8] = 3

EsoDoom.AotBlocks[0x567c4] = function(S)
        -- 0x000567c4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x000567c8 ADDI
        S.R11 = BitAnd((S.R13 + (57)), 0xFFFFFFFF)
        -- 0x000567cc SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x000567d0 ADDI
        S.R12 = BitAnd((S.R13 + (56)), 0xFFFFFFFF)
        -- 0x000567d4 ADD
        S.R11 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x000567d8 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x000567dc ADDI
        S.R11 = BitAnd((S.R11 + (-8)), 0xFFFFFFFF)
        -- 0x000567e0 BNE
        if S.R11 ~= S.R13 then S.pc = 0x567f0 else S.pc = 0x567e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x567c4] = 8

EsoDoom.AotBlocks[0x567d4] = function(S)
        -- 0x000567d4 ADD
        S.R11 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x000567d8 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x000567dc ADDI
        S.R11 = BitAnd((S.R11 + (-8)), 0xFFFFFFFF)
        -- 0x000567e0 BNE
        if S.R11 ~= S.R13 then S.pc = 0x567f0 else S.pc = 0x567e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x567d4] = 4

EsoDoom.AotBlocks[0x567e4] = function(S)
        -- 0x000567e4 JAL
        S.pc = 0x56900
        return
end
EsoDoom.AotBlockInsnCounts[0x567e4] = 1

EsoDoom.AotBlocks[0x567e8] = function(S)
        -- 0x000567e8 LW
        S.R13 = S.mem[(S.R13 + (8))] or 0
        -- 0x000567ec BEQ
        if S.R11 == S.R13 then S.pc = 0x567fc else S.pc = 0x567f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x567e8] = 2

EsoDoom.AotBlocks[0x567f0] = function(S)
        -- 0x000567f0 LW
        S.R12 = S.mem[(S.R13 + (4))] or 0
        -- 0x000567f4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x000567f8 BLTU
        if S.R15 < S.R12 then S.pc = 0x567e8 else S.pc = 0x567fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x567f0] = 3

EsoDoom.AotBlocks[0x567fc] = function(S)
        -- 0x000567fc LW
        S.R11 = S.mem[(S.R13 + (12))] or 0
        -- 0x00056800 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x00056804 SW
        S.mem[(S.R14 + (8))] = S.R13
        -- 0x00056808 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005680c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00056810 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056814 SW
        S.mem[(S.R11 + (8))] = S.R14
        -- 0x00056818 SW
        S.mem[(S.R13 + (12))] = S.R14
        -- 0x0005681c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00056820 JAL
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x567fc] = 10

EsoDoom.AotBlocks[0x56800] = function(S)
        -- 0x00056800 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x00056804 SW
        S.mem[(S.R14 + (8))] = S.R13
        -- 0x00056808 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005680c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00056810 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056814 SW
        S.mem[(S.R11 + (8))] = S.R14
        -- 0x00056818 SW
        S.mem[(S.R13 + (12))] = S.R14
        -- 0x0005681c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00056820 JAL
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x56800] = 9

EsoDoom.AotBlocks[0x56824] = function(S)
        -- 0x00056824 BNE
        if S.R16 ~= S.R0 then S.pc = 0x568c4 else S.pc = 0x56828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56824] = 1

EsoDoom.AotBlocks[0x56828] = function(S)
        -- 0x00056828 LW
        S.R11 = S.mem[(S.R12 + (12))] or 0
        -- 0x0005682c LW
        S.R12 = S.mem[(S.R12 + (8))] or 0
        -- 0x00056830 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00056834 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x00056838 SW
        S.mem[(S.R12 + (12))] = S.R11
        -- 0x0005683c SW
        S.mem[(S.R11 + (8))] = S.R12
        -- 0x00056840 SW
        S.mem[(S.R14 + (4))] = S.R15
        -- 0x00056844 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00056848 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x0005684c JAL
        S.pc = 0x56754
        return
end
EsoDoom.AotBlockInsnCounts[0x56828] = 10

EsoDoom.AotBlocks[0x56850] = function(S)
        -- 0x00056850 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00056854 BNE
        if S.R6 ~= S.R0 then S.pc = 0x56874 else S.pc = 0x56858 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56850] = 2

EsoDoom.AotBlocks[0x56858] = function(S)
        -- 0x00056858 LW
        S.R15 = S.mem[(S.R11 + (-8))] or 0
        -- 0x0005685c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00056860 LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x00056864 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00056868 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0005686c SW
        S.mem[(S.R12 + (12))] = S.R15
        -- 0x00056870 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x00056874 ORI
        S.R12 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x00056878 LW
        S.R15 = S.mem[(S.R3 + (-1336))] or 0
        -- 0x0005687c SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x00056880 SW
        S.mem[(S.R17 + (8))] = S.R14
        -- 0x00056884 BLTU
        if S.R13 < S.R15 then S.pc = 0x56754 else S.pc = 0x56888 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56858] = 12

EsoDoom.AotBlocks[0x56874] = function(S)
        -- 0x00056874 ORI
        S.R12 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x00056878 LW
        S.R15 = S.mem[(S.R3 + (-1336))] or 0
        -- 0x0005687c SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x00056880 SW
        S.mem[(S.R17 + (8))] = S.R14
        -- 0x00056884 BLTU
        if S.R13 < S.R15 then S.pc = 0x56754 else S.pc = 0x56888 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56874] = 5

EsoDoom.AotBlocks[0x56888] = function(S)
        -- 0x00056888 LW
        S.R11 = S.mem[(S.R3 + (784))] or 0
        -- 0x0005688c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056890 JAL
        S.R1 = 0x56894
        S.pc = 0x56548
        return
end
EsoDoom.AotBlockInsnCounts[0x56888] = 3

EsoDoom.AotBlocks[0x56894] = function(S)
        -- 0x00056894 JAL
        S.pc = 0x56754
        return
end
EsoDoom.AotBlockInsnCounts[0x56894] = 1

EsoDoom.AotBlocks[0x56898] = function(S)
        -- 0x00056898 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0005689c JAL
        S.pc = 0x56778
        return
end
EsoDoom.AotBlockInsnCounts[0x56898] = 2

EsoDoom.AotBlocks[0x568a0] = function(S)
        -- 0x000568a0 ADDI
        S.R12 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x000568a4 BGEU
        if S.R12 >= S.R13 then S.pc = 0x568d4 else S.pc = 0x568a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x568a0] = 2

EsoDoom.AotBlocks[0x568a8] = function(S)
        -- 0x000568a8 ADDI
        S.R12 = BitAnd((S.R0 + (84)), 0xFFFFFFFF)
        -- 0x000568ac BLTU
        if S.R12 < S.R13 then S.pc = 0x5691c else S.pc = 0x568b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x568a8] = 2

EsoDoom.AotBlocks[0x568b0] = function(S)
        -- 0x000568b0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x000568b4 ADDI
        S.R11 = BitAnd((S.R13 + (111)), 0xFFFFFFFF)
        -- 0x000568b8 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x000568bc ADDI
        S.R12 = BitAnd((S.R13 + (110)), 0xFFFFFFFF)
        -- 0x000568c0 JAL
        S.pc = 0x567d4
        return
end
EsoDoom.AotBlockInsnCounts[0x568b0] = 5

EsoDoom.AotBlocks[0x568c4] = function(S)
        -- 0x000568c4 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000568c8 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x000568cc SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x000568d0 JAL
        S.pc = 0x56754
        return
end
EsoDoom.AotBlockInsnCounts[0x568c4] = 4

EsoDoom.AotBlocks[0x568d4] = function(S)
        -- 0x000568d4 ADDI
        S.R11 = BitAnd((S.R13 + (92)), 0xFFFFFFFF)
        -- 0x000568d8 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x000568dc ADDI
        S.R12 = BitAnd((S.R13 + (91)), 0xFFFFFFFF)
        -- 0x000568e0 JAL
        S.pc = 0x567d4
        return
end
EsoDoom.AotBlockInsnCounts[0x568d4] = 4

EsoDoom.AotBlocks[0x568e4] = function(S)
        -- 0x000568e4 SW
        S.mem[(S.R17 + (20))] = S.R14
        -- 0x000568e8 SW
        S.mem[(S.R17 + (16))] = S.R14
        -- 0x000568ec SW
        S.mem[(S.R14 + (12))] = S.R10
        -- 0x000568f0 SW
        S.mem[(S.R14 + (8))] = S.R10
        -- 0x000568f4 SW
        S.mem[(S.R14 + (4))] = S.R16
        -- 0x000568f8 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x000568fc JAL
        S.pc = 0x56754
        return
end
EsoDoom.AotBlockInsnCounts[0x568e4] = 7

EsoDoom.AotBlocks[0x56900] = function(S)
        -- 0x00056900 LW
        S.R10 = S.mem[(S.R17 + (4))] or 0
        -- 0x00056904 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 2), 0xFFFFFFFF)
        -- 0x00056908 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005690c SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R12 % 0x20)), 0xFFFFFFFF)
        -- 0x00056910 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00056914 SW
        S.mem[(S.R17 + (4))] = S.R15
        -- 0x00056918 JAL
        S.pc = 0x56800
        return
end
EsoDoom.AotBlockInsnCounts[0x56900] = 7

EsoDoom.AotBlocks[0x5691c] = function(S)
        -- 0x0005691c ADDI
        S.R12 = BitAnd((S.R0 + (340)), 0xFFFFFFFF)
        -- 0x00056920 BLTU
        if S.R12 < S.R13 then S.pc = 0x56938 else S.pc = 0x56924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5691c] = 2

EsoDoom.AotBlocks[0x56924] = function(S)
        -- 0x00056924 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00056928 ADDI
        S.R11 = BitAnd((S.R13 + (120)), 0xFFFFFFFF)
        -- 0x0005692c SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00056930 ADDI
        S.R12 = BitAnd((S.R13 + (119)), 0xFFFFFFFF)
        -- 0x00056934 JAL
        S.pc = 0x567d4
        return
end
EsoDoom.AotBlockInsnCounts[0x56924] = 5

EsoDoom.AotBlocks[0x56938] = function(S)
        -- 0x00056938 ADDI
        S.R12 = BitAnd((S.R0 + (1364)), 0xFFFFFFFF)
        -- 0x0005693c BLTU
        if S.R12 < S.R13 then S.pc = 0x56954 else S.pc = 0x56940 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56938] = 2

EsoDoom.AotBlocks[0x56940] = function(S)
        -- 0x00056940 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 18), 0xFFFFFFFF)
        -- 0x00056944 ADDI
        S.R11 = BitAnd((S.R13 + (125)), 0xFFFFFFFF)
        -- 0x00056948 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0005694c ADDI
        S.R12 = BitAnd((S.R13 + (124)), 0xFFFFFFFF)
        -- 0x00056950 JAL
        S.pc = 0x567d4
        return
end
EsoDoom.AotBlockInsnCounts[0x56940] = 5

EsoDoom.AotBlocks[0x56954] = function(S)
        -- 0x00056954 ADDI
        S.R11 = BitAnd((S.R0 + (1016)), 0xFFFFFFFF)
        -- 0x00056958 ADDI
        S.R12 = BitAnd((S.R0 + (126)), 0xFFFFFFFF)
        -- 0x0005695c JAL
        S.pc = 0x567d4
        return
end
EsoDoom.AotBlockInsnCounts[0x56954] = 3

EsoDoom.AotBlocks[0x56960] = function(S)
        -- 0x00056960 LW
        S.R16 = S.mem[(S.R10 + (16))] or 0
        -- 0x00056964 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 5), 0xFFFFFFFF)
        -- 0x00056968 BLT
        do local a = S.R28; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56978 else S.pc = 0x5696c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56960] = 3

EsoDoom.AotBlocks[0x5696c] = function(S)
        -- 0x0005696c SW
        S.mem[(S.R10 + (16))] = S.R0
        -- 0x00056970 SW
        S.mem[(S.R10 + (20))] = S.R0
        -- 0x00056974 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5696c] = 3

EsoDoom.AotBlocks[0x56970] = function(S)
        -- 0x00056970 SW
        S.mem[(S.R10 + (20))] = S.R0
        -- 0x00056974 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56970] = 2

EsoDoom.AotBlocks[0x56978] = function(S)
        -- 0x00056978 ADDI
        S.R6 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x0005697c SLLI
        S.R12 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00056980 SLLI
        S.R15 = BitAnd((S.R28 * 4), 0xFFFFFFFF)
        -- 0x00056984 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x1f)
        -- 0x00056988 ADD
        S.R12 = BitAnd((S.R6 + S.R12), 0xFFFFFFFF)
        -- 0x0005698c ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00056990 BEQ
        if S.R11 == S.R0 then S.pc = 0x569f4 else S.pc = 0x56994 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56978] = 7

EsoDoom.AotBlocks[0x56994] = function(S)
        -- 0x00056994 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00056998 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005699c SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x000569a0 BGEU
        if S.R15 >= S.R12 then S.pc = 0x56a30 else S.pc = 0x569a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56994] = 4

EsoDoom.AotBlocks[0x569a4] = function(S)
        -- 0x000569a4 ADDI
        S.R29 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000569a8 SUB
        S.R29 = BitAnd((S.R29 - S.R11), 0xFFFFFFFF)
        -- 0x000569ac ADDI
        S.R17 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x000569b0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000569b4 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x000569b8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000569bc SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R29 % 0x20)), 0xFFFFFFFF)
        -- 0x000569c0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000569c4 SW
        S.mem[(S.R17 + (-4))] = S.R14
        -- 0x000569c8 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x000569cc SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x000569d0 BLTU
        if S.R15 < S.R12 then S.pc = 0x569b0 else S.pc = 0x569d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x569a4] = 12

EsoDoom.AotBlocks[0x569b0] = function(S)
        -- 0x000569b0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000569b4 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x000569b8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000569bc SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R29 % 0x20)), 0xFFFFFFFF)
        -- 0x000569c0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000569c4 SW
        S.mem[(S.R17 + (-4))] = S.R14
        -- 0x000569c8 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x000569cc SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x000569d0 BLTU
        if S.R15 < S.R12 then S.pc = 0x569b0 else S.pc = 0x569d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x569b0] = 9

EsoDoom.AotBlocks[0x569d4] = function(S)
        -- 0x000569d4 SUB
        S.R16 = BitAnd((S.R16 - S.R28), 0xFFFFFFFF)
        -- 0x000569d8 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x000569dc ADD
        S.R16 = BitAnd((S.R6 + S.R16), 0xFFFFFFFF)
        -- 0x000569e0 SW
        S.mem[(S.R16 + (-4))] = S.R13
        -- 0x000569e4 ADDI
        S.R16 = BitAnd((S.R16 + (-4)), 0xFFFFFFFF)
        -- 0x000569e8 BEQ
        if S.R13 == S.R0 then S.pc = 0x56a1c else S.pc = 0x569ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x569d4] = 6

EsoDoom.AotBlocks[0x569ec] = function(S)
        -- 0x000569ec ADDI
        S.R16 = BitAnd((S.R16 + (4)), 0xFFFFFFFF)
        -- 0x000569f0 JAL
        S.pc = 0x56a1c
        return
end
EsoDoom.AotBlockInsnCounts[0x569ec] = 2

EsoDoom.AotBlocks[0x569f4] = function(S)
        -- 0x000569f4 ADDI
        S.R14 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x000569f8 BGEU
        if S.R15 >= S.R12 then S.pc = 0x5696c else S.pc = 0x569fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x569f4] = 2

EsoDoom.AotBlocks[0x569fc] = function(S)
        -- 0x000569fc LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00056a00 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00056a04 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00056a08 SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x00056a0c BLTU
        if S.R15 < S.R12 then S.pc = 0x569fc else S.pc = 0x56a10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x569fc] = 5

EsoDoom.AotBlocks[0x56a00] = function(S)
        -- 0x00056a00 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00056a04 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00056a08 SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x00056a0c BLTU
        if S.R15 < S.R12 then S.pc = 0x569fc else S.pc = 0x56a10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a00] = 4

EsoDoom.AotBlocks[0x56a10] = function(S)
        -- 0x00056a10 SUB
        S.R16 = BitAnd((S.R16 - S.R28), 0xFFFFFFFF)
        -- 0x00056a14 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00056a18 ADD
        S.R16 = BitAnd((S.R6 + S.R16), 0xFFFFFFFF)
        -- 0x00056a1c SUB
        S.R15 = BitAnd((S.R16 - S.R6), 0xFFFFFFFF)
        -- 0x00056a20 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00056a24 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00056a28 BEQ
        if S.R16 == S.R6 then S.pc = 0x56970 else S.pc = 0x56a2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a10] = 7

EsoDoom.AotBlocks[0x56a1c] = function(S)
        -- 0x00056a1c SUB
        S.R15 = BitAnd((S.R16 - S.R6), 0xFFFFFFFF)
        -- 0x00056a20 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00056a24 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00056a28 BEQ
        if S.R16 == S.R6 then S.pc = 0x56970 else S.pc = 0x56a2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a1c] = 4

EsoDoom.AotBlocks[0x56a2c] = function(S)
        -- 0x00056a2c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a2c] = 1

EsoDoom.AotBlocks[0x56a30] = function(S)
        -- 0x00056a30 SW
        S.mem[(S.R10 + (20))] = S.R13
        -- 0x00056a34 BEQ
        if S.R13 == S.R0 then S.pc = 0x5696c else S.pc = 0x56a38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a30] = 2

EsoDoom.AotBlocks[0x56a38] = function(S)
        -- 0x00056a38 ADDI
        S.R16 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00056a3c ADDI
        S.R16 = BitAnd((S.R16 + (4)), 0xFFFFFFFF)
        -- 0x00056a40 JAL
        S.pc = 0x56a1c
        return
end
EsoDoom.AotBlockInsnCounts[0x56a38] = 3

EsoDoom.AotBlocks[0x56a44] = function(S)
        -- 0x00056a44 LW
        S.R16 = S.mem[(S.R11 + (0))] or 0
        -- 0x00056a48 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00056a4c SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00056a50 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00056a54 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00056a58 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00056a5c SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00056a60 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00056a64 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00056a68 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00056a6c SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00056a70 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00056a74 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00056a78 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00056a7c SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00056a80 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00056a84 LBU
        do local a = S.R16 + (2); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056a88 ADDI
        S.R17 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00056a8c ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00056a90 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056a94 ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00056a98 ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00056a9c ADDI
        S.R24 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056aa0 BNE
        if S.R11 ~= S.R17 then S.pc = 0x570dc else S.pc = 0x56aa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a44] = 24

EsoDoom.AotBlocks[0x56a68] = function(S)
        -- 0x00056a68 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00056a6c SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00056a70 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00056a74 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00056a78 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00056a7c SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00056a80 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00056a84 LBU
        do local a = S.R16 + (2); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056a88 ADDI
        S.R17 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00056a8c ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00056a90 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056a94 ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00056a98 ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00056a9c ADDI
        S.R24 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056aa0 BNE
        if S.R11 ~= S.R17 then S.pc = 0x570dc else S.pc = 0x56aa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a68] = 15

EsoDoom.AotBlocks[0x56aa4] = function(S)
        -- 0x00056aa4 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00056aa8 ADDI
        S.R14 = BitAnd((S.R16 + (3)), 0xFFFFFFFF)
        -- 0x00056aac ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056ab0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ab4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056ab8 BEQ
        if S.R11 == S.R15 then S.pc = 0x56aac else S.pc = 0x56abc end
        return
end
EsoDoom.AotBlockInsnCounts[0x56aa4] = 6

EsoDoom.AotBlocks[0x56aac] = function(S)
        -- 0x00056aac ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056ab0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ab4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056ab8 BEQ
        if S.R11 == S.R15 then S.pc = 0x56aac else S.pc = 0x56abc end
        return
end
EsoDoom.AotBlockInsnCounts[0x56aac] = 4

EsoDoom.AotBlocks[0x56abc] = function(S)
        -- 0x00056abc SUB
        S.R16 = BitAnd((S.R9 - S.R16), 0xFFFFFFFF)
        -- 0x00056ac0 ADDI
        S.R25 = BitAnd((S.R16 + (-2)), 0xFFFFFFFF)
        -- 0x00056ac4 AUIPC
        S.R21 = 0x47cac4
        -- 0x00056ac8 ADDI
        S.R21 = BitAnd((S.R21 + (-444)), 0xFFFFFFFF)
        -- 0x00056acc ADD
        S.R11 = BitAnd((S.R21 + S.R11), 0xFFFFFFFF)
        -- 0x00056ad0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ad4 BEQ
        if S.R15 == S.R0 then S.pc = 0x56d88 else S.pc = 0x56ad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56abc] = 7

EsoDoom.AotBlocks[0x56ac4] = function(S)
        -- 0x00056ac4 AUIPC
        S.R21 = 0x47cac4
        -- 0x00056ac8 ADDI
        S.R21 = BitAnd((S.R21 + (-444)), 0xFFFFFFFF)
        -- 0x00056acc ADD
        S.R11 = BitAnd((S.R21 + S.R11), 0xFFFFFFFF)
        -- 0x00056ad0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ad4 BEQ
        if S.R15 == S.R0 then S.pc = 0x56d88 else S.pc = 0x56ad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ac4] = 5

EsoDoom.AotBlocks[0x56ad8] = function(S)
        -- 0x00056ad8 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056adc ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056ae0 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056ae4 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056ae8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056aec BEQ
        if S.R15 == S.R0 then S.pc = 0x56f20 else S.pc = 0x56af0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ad8] = 6

EsoDoom.AotBlocks[0x56af0] = function(S)
        -- 0x00056af0 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056af4 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056af8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056afc ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056b00 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056b04 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56af4 else S.pc = 0x56b08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56af0] = 6

EsoDoom.AotBlocks[0x56af4] = function(S)
        -- 0x00056af4 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056af8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056afc ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056b00 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056b04 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56af4 else S.pc = 0x56b08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56af4] = 5

EsoDoom.AotBlocks[0x56b08] = function(S)
        -- 0x00056b08 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056b0c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056b10 AUIPC
        S.R11 = 0x67b10
        -- 0x00056b14 ADDI
        S.R11 = BitAnd((S.R11 + (-348)), 0xFFFFFFFF)
        -- 0x00056b18 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x00056b1c JAL
        S.R1 = 0x56b20
        S.pc = 0x5421c
        return
end
EsoDoom.AotBlockInsnCounts[0x56b08] = 6

EsoDoom.AotBlocks[0x56b20] = function(S)
        -- 0x00056b20 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00056b24 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056b28 BEQ
        if S.R10 == S.R0 then S.pc = 0x56c7c else S.pc = 0x56b2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b20] = 3

EsoDoom.AotBlocks[0x56b2c] = function(S)
        -- 0x00056b2c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056b30 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056b34 BEQ
        if S.R8 == S.R0 then S.pc = 0x56b40 else S.pc = 0x56b38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b2c] = 3

EsoDoom.AotBlocks[0x56b38] = function(S)
        -- 0x00056b38 SUB
        S.R22 = BitAnd((S.R8 - S.R14), 0xFFFFFFFF)
        -- 0x00056b3c SLLI
        S.R22 = BitAnd((S.R22 * 4), 0xFFFFFFFF)
        -- 0x00056b40 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x00056b44 ADDI
        S.R13 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056b48 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056b4c BEQ
        if S.R15 == S.R13 then S.pc = 0x56c9c else S.pc = 0x56b50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b38] = 6

EsoDoom.AotBlocks[0x56b40] = function(S)
        -- 0x00056b40 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x00056b44 ADDI
        S.R13 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056b48 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056b4c BEQ
        if S.R15 == S.R13 then S.pc = 0x56c9c else S.pc = 0x56b50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b40] = 4

EsoDoom.AotBlocks[0x56b50] = function(S)
        -- 0x00056b50 SW
        S.mem[(S.R19 + (0))] = S.R14
        -- 0x00056b54 BNE
        if S.R20 ~= S.R0 then S.pc = 0x56d3c else S.pc = 0x56b58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b50] = 2

EsoDoom.AotBlocks[0x56b58] = function(S)
        -- 0x00056b58 SUB
        S.R15 = BitAnd((S.R8 - S.R9), 0xFFFFFFFF)
        -- 0x00056b5c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00056b60 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00056b64 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056b68 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56b78 else S.pc = 0x56b6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b58] = 5

EsoDoom.AotBlocks[0x56b6c] = function(S)
        -- 0x00056b6c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00056b70 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00056b74 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56b6c else S.pc = 0x56b78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b6c] = 3

EsoDoom.AotBlocks[0x56b78] = function(S)
        -- 0x00056b78 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00056b7c JAL
        S.R1 = 0x56b80
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x56b78] = 2

EsoDoom.AotBlocks[0x56b80] = function(S)
        -- 0x00056b80 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056b84 BEQ
        if S.R10 == S.R0 then S.pc = 0x572d4 else S.pc = 0x56b88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b80] = 2

EsoDoom.AotBlocks[0x56b88] = function(S)
        -- 0x00056b88 ADDI
        S.R20 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x00056b8c ADDI
        S.R17 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00056b90 BGEU
        if S.R9 >= S.R8 then S.pc = 0x57114 else S.pc = 0x56b94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b88] = 3

EsoDoom.AotBlocks[0x56b94] = function(S)
        -- 0x00056b94 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056b98 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056b9c ADDI
        S.R6 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00056ba0 LBU
        do local a = S.R8 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ba4 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00056ba8 ADDI
        S.R15 = BitAnd((S.R15 + (-46)), 0xFFFFFFFF)
        -- 0x00056bac BNE
        if S.R15 ~= S.R0 then S.pc = 0x56bb4 else S.pc = 0x56bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b94] = 7

EsoDoom.AotBlocks[0x56ba0] = function(S)
        -- 0x00056ba0 LBU
        do local a = S.R8 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ba4 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00056ba8 ADDI
        S.R15 = BitAnd((S.R15 + (-46)), 0xFFFFFFFF)
        -- 0x00056bac BNE
        if S.R15 ~= S.R0 then S.pc = 0x56bb4 else S.pc = 0x56bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ba0] = 4

EsoDoom.AotBlocks[0x56bb0] = function(S)
        -- 0x00056bb0 BGEU
        if S.R8 >= S.R9 then S.pc = 0x56c2c else S.pc = 0x56bb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56bb0] = 1

EsoDoom.AotBlocks[0x56bb4] = function(S)
        -- 0x00056bb4 BEQ
        if S.R13 == S.R6 then S.pc = 0x56c64 else S.pc = 0x56bb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56bb4] = 1

EsoDoom.AotBlocks[0x56bb8] = function(S)
        -- 0x00056bb8 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00056bbc ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00056bc0 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056bc4 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056bc8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056bcc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00056bd0 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R12 % 0x20)), 0xFFFFFFFF)
        -- 0x00056bd4 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R14), 0xFFFFFFFF)
        -- 0x00056bd8 BNE
        if S.R8 ~= S.R9 then S.pc = 0x56ba0 else S.pc = 0x56bdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x56bb8] = 9

EsoDoom.AotBlocks[0x56bc0] = function(S)
        -- 0x00056bc0 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056bc4 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056bc8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056bcc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00056bd0 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R12 % 0x20)), 0xFFFFFFFF)
        -- 0x00056bd4 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R14), 0xFFFFFFFF)
        -- 0x00056bd8 BNE
        if S.R8 ~= S.R9 then S.pc = 0x56ba0 else S.pc = 0x56bdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x56bc0] = 7

EsoDoom.AotBlocks[0x56bd8] = function(S)
        -- 0x00056bd8 BNE
        if S.R8 ~= S.R9 then S.pc = 0x56ba0 else S.pc = 0x56bdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x56bd8] = 1

EsoDoom.AotBlocks[0x56bdc] = function(S)
        -- 0x00056bdc ADDI
        S.R8 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x00056be0 SUB
        S.R8 = BitAnd((S.R8 - S.R20), 0xFFFFFFFF)
        -- 0x00056be4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00056be8 SW
        S.mem[(S.R17 + (0))] = S.R16
        -- 0x00056bec ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00056bf0 SW
        S.mem[(S.R19 + (16))] = S.R15
        -- 0x00056bf4 JAL
        S.R1 = 0x56bf8
        S.pc = 0x57980
        return
end
EsoDoom.AotBlockInsnCounts[0x56bdc] = 7

EsoDoom.AotBlocks[0x56bf8] = function(S)
        -- 0x00056bf8 LW
        S.R9 = S.mem[(S.R18 + (0))] or 0
        -- 0x00056bfc SLLI
        S.R8 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x00056c00 SUB
        S.R10 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00056c04 BLT
        do local a = S.R9; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56de8 else S.pc = 0x56c08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56bf8] = 4

EsoDoom.AotBlocks[0x56c08] = function(S)
        -- 0x00056c08 BLT
        do local a = S.R10; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57070 else S.pc = 0x56c0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c08] = 1

EsoDoom.AotBlocks[0x56c0c] = function(S)
        -- 0x00056c0c LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x00056c10 BLT
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57050 else S.pc = 0x56c14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c0c] = 2

EsoDoom.AotBlocks[0x56c14] = function(S)
        -- 0x00056c14 LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x00056c18 BLT
        do local a = S.R22; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56eb4 else S.pc = 0x56c1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c14] = 2

EsoDoom.AotBlocks[0x56c1c] = function(S)
        -- 0x00056c1c ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056c20 SW
        S.mem[(S.R24 + (0))] = S.R19
        -- 0x00056c24 SW
        S.mem[(S.R26 + (0))] = S.R22
        -- 0x00056c28 JAL
        S.pc = 0x56d48
        return
end
EsoDoom.AotBlockInsnCounts[0x56c1c] = 4

EsoDoom.AotBlocks[0x56c20] = function(S)
        -- 0x00056c20 SW
        S.mem[(S.R24 + (0))] = S.R19
        -- 0x00056c24 SW
        S.mem[(S.R26 + (0))] = S.R22
        -- 0x00056c28 JAL
        S.pc = 0x56d48
        return
end
EsoDoom.AotBlockInsnCounts[0x56c20] = 3

EsoDoom.AotBlocks[0x56c2c] = function(S)
        -- 0x00056c2c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056c30 AUIPC
        S.R11 = 0x67c30
        -- 0x00056c34 ADDI
        S.R11 = BitAnd((S.R11 + (-636)), 0xFFFFFFFF)
        -- 0x00056c38 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056c3c SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00056c40 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00056c44 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00056c48 JAL
        S.R1 = 0x56c4c
        S.pc = 0x5421c
        return
end
EsoDoom.AotBlockInsnCounts[0x56c2c] = 8

EsoDoom.AotBlocks[0x56c4c] = function(S)
        -- 0x00056c4c LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00056c50 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00056c54 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00056c58 ADDI
        S.R6 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00056c5c BEQ
        if S.R10 == S.R0 then S.pc = 0x56bd8 else S.pc = 0x56c60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c4c] = 5

EsoDoom.AotBlocks[0x56c60] = function(S)
        -- 0x00056c60 BNE
        if S.R13 ~= S.R6 then S.pc = 0x56bb8 else S.pc = 0x56c64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c60] = 1

EsoDoom.AotBlocks[0x56c64] = function(S)
        -- 0x00056c64 SW
        S.mem[(S.R17 + (0))] = S.R16
        -- 0x00056c68 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056c6c ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x00056c70 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00056c74 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056c78 JAL
        S.pc = 0x56bc0
        return
end
EsoDoom.AotBlockInsnCounts[0x56c64] = 6

EsoDoom.AotBlocks[0x56c6c] = function(S)
        -- 0x00056c6c ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x00056c70 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00056c74 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056c78 JAL
        S.pc = 0x56bc0
        return
end
EsoDoom.AotBlockInsnCounts[0x56c6c] = 4

EsoDoom.AotBlocks[0x56c7c] = function(S)
        -- 0x00056c7c BEQ
        if S.R8 == S.R0 then S.pc = 0x570ac else S.pc = 0x56c80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c7c] = 1

EsoDoom.AotBlocks[0x56c80] = function(S)
        -- 0x00056c80 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056c84 SUB
        S.R22 = BitAnd((S.R8 - S.R14), 0xFFFFFFFF)
        -- 0x00056c88 ADDI
        S.R13 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056c8c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x00056c90 SLLI
        S.R22 = BitAnd((S.R22 * 4), 0xFFFFFFFF)
        -- 0x00056c94 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056c98 BNE
        if S.R15 ~= S.R13 then S.pc = 0x56b50 else S.pc = 0x56c9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c80] = 7

EsoDoom.AotBlocks[0x56c9c] = function(S)
        -- 0x00056c9c LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ca0 ADDI
        S.R14 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x00056ca4 BEQ
        if S.R15 == S.R14 then S.pc = 0x57068 else S.pc = 0x56ca8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c9c] = 3

EsoDoom.AotBlocks[0x56ca8] = function(S)
        -- 0x00056ca8 ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x00056cac BNE
        if S.R15 ~= S.R14 then S.pc = 0x56ea8 else S.pc = 0x56cb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ca8] = 2

EsoDoom.AotBlocks[0x56cb0] = function(S)
        -- 0x00056cb0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056cb4 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056cb8 ADDI
        S.R12 = BitAnd((S.R8 + (2)), 0xFFFFFFFF)
        -- 0x00056cbc ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056cc0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056cc4 ADDI
        S.R10 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00056cc8 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056ccc ADDI
        S.R15 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00056cd0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056cd4 BLTU
        if S.R10 < S.R15 then S.pc = 0x56b50 else S.pc = 0x56cd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56cb0] = 10

EsoDoom.AotBlocks[0x56cb4] = function(S)
        -- 0x00056cb4 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056cb8 ADDI
        S.R12 = BitAnd((S.R8 + (2)), 0xFFFFFFFF)
        -- 0x00056cbc ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056cc0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056cc4 ADDI
        S.R10 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00056cc8 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056ccc ADDI
        S.R15 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00056cd0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056cd4 BLTU
        if S.R10 < S.R15 then S.pc = 0x56b50 else S.pc = 0x56cd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56cb4] = 9

EsoDoom.AotBlocks[0x56cbc] = function(S)
        -- 0x00056cbc ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056cc0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056cc4 ADDI
        S.R10 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00056cc8 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056ccc ADDI
        S.R15 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00056cd0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056cd4 BLTU
        if S.R10 < S.R15 then S.pc = 0x56b50 else S.pc = 0x56cd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56cbc] = 7

EsoDoom.AotBlocks[0x56cd8] = function(S)
        -- 0x00056cd8 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056cdc ADDI
        S.R14 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00056ce0 ADDI
        S.R13 = BitAnd((S.R13 + (-16)), 0xFFFFFFFF)
        -- 0x00056ce4 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056ce8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056cec ADDI
        S.R15 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00056cf0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056cf4 BLTU
        if S.R10 < S.R15 then S.pc = 0x56d28 else S.pc = 0x56cf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56cd8] = 8

EsoDoom.AotBlocks[0x56cf8] = function(S)
        -- 0x00056cf8 SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00056cfc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056d00 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00056d04 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056d08 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00056d0c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00056d10 ADD
        S.R13 = BitAnd((S.R21 + S.R13), 0xFFFFFFFF)
        -- 0x00056d14 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056d18 ADDI
        S.R13 = BitAnd((S.R15 + (-16)), 0xFFFFFFFF)
        -- 0x00056d1c ADDI
        S.R15 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00056d20 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056d24 BGEU
        if S.R10 >= S.R15 then S.pc = 0x56cf8 else S.pc = 0x56d28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56cf8] = 12

EsoDoom.AotBlocks[0x56d00] = function(S)
        -- 0x00056d00 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00056d04 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056d08 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00056d0c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00056d10 ADD
        S.R13 = BitAnd((S.R21 + S.R13), 0xFFFFFFFF)
        -- 0x00056d14 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056d18 ADDI
        S.R13 = BitAnd((S.R15 + (-16)), 0xFFFFFFFF)
        -- 0x00056d1c ADDI
        S.R15 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00056d20 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056d24 BGEU
        if S.R10 >= S.R15 then S.pc = 0x56cf8 else S.pc = 0x56d28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d00] = 10

EsoDoom.AotBlocks[0x56d28] = function(S)
        -- 0x00056d28 BEQ
        if S.R11 == S.R0 then S.pc = 0x56d30 else S.pc = 0x56d2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d28] = 1

EsoDoom.AotBlocks[0x56d2c] = function(S)
        -- 0x00056d2c SUB
        S.R13 = BitAnd((S.R0 - S.R13), 0xFFFFFFFF)
        -- 0x00056d30 SW
        S.mem[(S.R19 + (0))] = S.R14
        -- 0x00056d34 ADD
        S.R22 = BitAnd((S.R22 + S.R13), 0xFFFFFFFF)
        -- 0x00056d38 BEQ
        if S.R20 == S.R0 then S.pc = 0x56b58 else S.pc = 0x56d3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d2c] = 4

EsoDoom.AotBlocks[0x56d30] = function(S)
        -- 0x00056d30 SW
        S.mem[(S.R19 + (0))] = S.R14
        -- 0x00056d34 ADD
        S.R22 = BitAnd((S.R22 + S.R13), 0xFFFFFFFF)
        -- 0x00056d38 BEQ
        if S.R20 == S.R0 then S.pc = 0x56b58 else S.pc = 0x56d3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d30] = 3

EsoDoom.AotBlocks[0x56d3c] = function(S)
        -- 0x00056d3c SLTIU
        S.R8 = (S.R25 < 0x1) and 1 or 0
        -- 0x00056d40 SUB
        S.R8 = BitAnd((S.R0 - S.R8), 0xFFFFFFFF)
        -- 0x00056d44 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x6)
        -- 0x00056d48 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00056d4c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056d50 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00056d54 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00056d58 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00056d5c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00056d60 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00056d64 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00056d68 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00056d6c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00056d70 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00056d74 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00056d78 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00056d7c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056d80 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00056d84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d3c] = 19

EsoDoom.AotBlocks[0x56d48] = function(S)
        -- 0x00056d48 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00056d4c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056d50 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00056d54 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00056d58 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00056d5c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00056d60 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00056d64 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00056d68 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00056d6c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00056d70 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00056d74 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00056d78 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00056d7c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056d80 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00056d84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d48] = 16

EsoDoom.AotBlocks[0x56d6c] = function(S)
        -- 0x00056d6c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00056d70 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00056d74 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00056d78 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00056d7c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056d80 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00056d84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d6c] = 7

EsoDoom.AotBlocks[0x56d88] = function(S)
        -- 0x00056d88 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056d8c AUIPC
        S.R11 = 0x67d8c
        -- 0x00056d90 ADDI
        S.R11 = BitAnd((S.R11 + (-984)), 0xFFFFFFFF)
        -- 0x00056d94 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056d98 JAL
        S.R1 = 0x56d9c
        S.pc = 0x5421c
        return
end
EsoDoom.AotBlockInsnCounts[0x56d88] = 5

EsoDoom.AotBlocks[0x56d9c] = function(S)
        -- 0x00056d9c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056da0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x56f28 else S.pc = 0x56da4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d9c] = 2

EsoDoom.AotBlocks[0x56da4] = function(S)
        -- 0x00056da4 LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056da8 ADDI
        S.R8 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00056dac ADD
        S.R15 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x00056db0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056db4 BEQ
        if S.R15 == S.R0 then S.pc = 0x56f30 else S.pc = 0x56db8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56da4] = 5

EsoDoom.AotBlocks[0x56db8] = function(S)
        -- 0x00056db8 ADDI
        S.R15 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00056dbc ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056dc0 BNE
        if S.R14 ~= S.R15 then S.pc = 0x5721c else S.pc = 0x56dc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56db8] = 3

EsoDoom.AotBlocks[0x56dc4] = function(S)
        -- 0x00056dc4 LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056dc8 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00056dcc BEQ
        if S.R15 == S.R14 then S.pc = 0x56dc4 else S.pc = 0x56dd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56dc4] = 3

EsoDoom.AotBlocks[0x56dd0] = function(S)
        -- 0x00056dd0 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056dd4 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056dd8 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056ddc SLTIU
        S.R20 = (S.R15 < 0x1) and 1 or 0
        -- 0x00056de0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56af0 else S.pc = 0x56de4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56dd0] = 5

EsoDoom.AotBlocks[0x56de4] = function(S)
        -- 0x00056de4 JAL
        S.pc = 0x56f20
        return
end
EsoDoom.AotBlockInsnCounts[0x56de4] = 1

EsoDoom.AotBlocks[0x56de8] = function(S)
        -- 0x00056de8 SUB
        S.R8 = BitAnd((S.R10 - S.R9), 0xFFFFFFFF)
        -- 0x00056dec ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056df0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056df4 JAL
        S.R1 = 0x56df8
        S.pc = 0x58880
        return
end
EsoDoom.AotBlockInsnCounts[0x56de8] = 4

EsoDoom.AotBlocks[0x56df8] = function(S)
        -- 0x00056df8 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056dfc BEQ
        if S.R10 == S.R0 then S.pc = 0x56e2c else S.pc = 0x56e00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56df8] = 2

EsoDoom.AotBlocks[0x56e00] = function(S)
        -- 0x00056e00 ADDI
        S.R14 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00056e04 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x00056e08 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00056e0c ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x00056e10 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00056e14 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056e18 SLL
        S.R15 = BitAnd((S.R21 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00056e1c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x00056e20 BEQ
        if S.R15 == S.R0 then S.pc = 0x56e2c else S.pc = 0x56e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e00] = 9

EsoDoom.AotBlocks[0x56e08] = function(S)
        -- 0x00056e08 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00056e0c ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x00056e10 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00056e14 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056e18 SLL
        S.R15 = BitAnd((S.R21 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00056e1c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x00056e20 BEQ
        if S.R15 == S.R0 then S.pc = 0x56e2c else S.pc = 0x56e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e08] = 7

EsoDoom.AotBlocks[0x56e24] = function(S)
        -- 0x00056e24 BLT
        do local a = S.R21; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57170 else S.pc = 0x56e28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e24] = 1

EsoDoom.AotBlocks[0x56e28] = function(S)
        -- 0x00056e28 ADDI
        S.R21 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00056e2c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056e30 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056e34 JAL
        S.R1 = 0x56e38
        S.pc = 0x56960
        return
end
EsoDoom.AotBlockInsnCounts[0x56e28] = 4

EsoDoom.AotBlocks[0x56e2c] = function(S)
        -- 0x00056e2c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056e30 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056e34 JAL
        S.R1 = 0x56e38
        S.pc = 0x56960
        return
end
EsoDoom.AotBlockInsnCounts[0x56e2c] = 3

EsoDoom.AotBlocks[0x56e38] = function(S)
        -- 0x00056e38 LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x00056e3c ADD
        S.R22 = BitAnd((S.R22 + S.R8), 0xFFFFFFFF)
        -- 0x00056e40 BLT
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57050 else S.pc = 0x56e44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e38] = 3

EsoDoom.AotBlocks[0x56e44] = function(S)
        -- 0x00056e44 LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x00056e48 BGE
        do local a = S.R22; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x570e8 else S.pc = 0x56e4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e44] = 2

EsoDoom.AotBlocks[0x56e4c] = function(S)
        -- 0x00056e4c SUB
        S.R22 = BitAnd((S.R15 - S.R22), 0xFFFFFFFF)
        -- 0x00056e50 BLT
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5712c else S.pc = 0x56e54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e4c] = 2

EsoDoom.AotBlocks[0x56e54] = function(S)
        -- 0x00056e54 LW
        S.R14 = S.mem[(S.R18 + (12))] or 0
        -- 0x00056e58 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00056e5c BEQ
        if S.R14 == S.R13 then S.pc = 0x56f44 else S.pc = 0x56e60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e54] = 3

EsoDoom.AotBlocks[0x56e60] = function(S)
        -- 0x00056e60 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00056e64 BEQ
        if S.R14 == S.R13 then S.pc = 0x571a4 else S.pc = 0x56e68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e60] = 2

EsoDoom.AotBlocks[0x56e68] = function(S)
        -- 0x00056e68 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056e6c BNE
        if S.R14 ~= S.R13 then S.pc = 0x56f48 else S.pc = 0x56e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e68] = 2

EsoDoom.AotBlocks[0x56e70] = function(S)
        -- 0x00056e70 BNE
        if S.R22 ~= S.R9 then S.pc = 0x56f48 else S.pc = 0x56e74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e70] = 1

EsoDoom.AotBlocks[0x56e74] = function(S)
        -- 0x00056e74 BEQ
        if S.R22 == S.R14 then S.pc = 0x56e8c else S.pc = 0x56e78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e74] = 1

EsoDoom.AotBlocks[0x56e78] = function(S)
        -- 0x00056e78 ADDI
        S.R11 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00056e7c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056e80 JAL
        S.R1 = 0x56e84
        S.pc = 0x58880
        return
end
EsoDoom.AotBlockInsnCounts[0x56e78] = 3

EsoDoom.AotBlocks[0x56e84] = function(S)
        -- 0x00056e84 BEQ
        if S.R10 == S.R0 then S.pc = 0x56f48 else S.pc = 0x56e88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e84] = 1

EsoDoom.AotBlocks[0x56e88] = function(S)
        -- 0x00056e88 LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x00056e8c SW
        S.mem[(S.R26 + (0))] = S.R15
        -- 0x00056e90 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056e94 SW
        S.mem[(S.R19 + (16))] = S.R15
        -- 0x00056e98 SW
        S.mem[(S.R20 + (0))] = S.R15
        -- 0x00056e9c SW
        S.mem[(S.R24 + (0))] = S.R19
        -- 0x00056ea0 ADDI
        S.R8 = BitAnd((S.R0 + (98)), 0xFFFFFFFF)
        -- 0x00056ea4 JAL
        S.pc = 0x56d48
        return
end
EsoDoom.AotBlockInsnCounts[0x56e88] = 8

EsoDoom.AotBlocks[0x56e8c] = function(S)
        -- 0x00056e8c SW
        S.mem[(S.R26 + (0))] = S.R15
        -- 0x00056e90 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056e94 SW
        S.mem[(S.R19 + (16))] = S.R15
        -- 0x00056e98 SW
        S.mem[(S.R20 + (0))] = S.R15
        -- 0x00056e9c SW
        S.mem[(S.R24 + (0))] = S.R19
        -- 0x00056ea0 ADDI
        S.R8 = BitAnd((S.R0 + (98)), 0xFFFFFFFF)
        -- 0x00056ea4 JAL
        S.pc = 0x56d48
        return
end
EsoDoom.AotBlockInsnCounts[0x56e8c] = 7

EsoDoom.AotBlocks[0x56ea8] = function(S)
        -- 0x00056ea8 ADDI
        S.R12 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00056eac ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056eb0 JAL
        S.pc = 0x56cbc
        return
end
EsoDoom.AotBlockInsnCounts[0x56ea8] = 3

EsoDoom.AotBlocks[0x56eb4] = function(S)
        -- 0x00056eb4 SUB
        S.R22 = BitAnd((S.R15 - S.R22), 0xFFFFFFFF)
        -- 0x00056eb8 BGE
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56e54 else S.pc = 0x56ebc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56eb4] = 2

EsoDoom.AotBlocks[0x56ebc] = function(S)
        -- 0x00056ebc ADDI
        S.R8 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00056ec0 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056ec4 BNE
        if S.R8 ~= S.R0 then S.pc = 0x5715c else S.pc = 0x56ec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ebc] = 3

EsoDoom.AotBlocks[0x56ec0] = function(S)
        -- 0x00056ec0 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056ec4 BNE
        if S.R8 ~= S.R0 then S.pc = 0x5715c else S.pc = 0x56ec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ec0] = 2

EsoDoom.AotBlocks[0x56ec8] = function(S)
        -- 0x00056ec8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 5), 0xFFFFFFFF)
        -- 0x00056ecc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00056ed0 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x00056ed4 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00056ed8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056edc SLL
        S.R8 = BitAnd((S.R15 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00056ee0 AND
        S.R8 = EsoDoom.BitAnd(S.R8, S.R14)
        -- 0x00056ee4 SUB
        S.R9 = BitAnd((S.R9 - S.R22), 0xFFFFFFFF)
        -- 0x00056ee8 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00056eec ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056ef0 BEQ
        if S.R8 == S.R0 then S.pc = 0x5711c else S.pc = 0x56ef4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ec8] = 11

EsoDoom.AotBlocks[0x56ef4] = function(S)
        -- 0x00056ef4 JAL
        S.R1 = 0x56ef8
        S.pc = 0x56960
        return
end
EsoDoom.AotBlockInsnCounts[0x56ef4] = 1

EsoDoom.AotBlocks[0x56ef8] = function(S)
        -- 0x00056ef8 LW
        S.R8 = S.mem[(S.R18 + (12))] or 0
        -- 0x00056efc ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00056f00 LW
        S.R22 = S.mem[(S.R18 + (4))] or 0
        -- 0x00056f04 BEQ
        if S.R8 == S.R14 then S.pc = 0x56f60 else S.pc = 0x56f08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ef8] = 4

EsoDoom.AotBlocks[0x56f00] = function(S)
        -- 0x00056f00 LW
        S.R22 = S.mem[(S.R18 + (4))] or 0
        -- 0x00056f04 BEQ
        if S.R8 == S.R14 then S.pc = 0x56f60 else S.pc = 0x56f08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f00] = 2

EsoDoom.AotBlocks[0x56f08] = function(S)
        -- 0x00056f08 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00056f0c BEQ
        if S.R8 == S.R13 then S.pc = 0x57190 else S.pc = 0x56f10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f08] = 2

EsoDoom.AotBlocks[0x56f10] = function(S)
        -- 0x00056f10 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056f14 BEQ
        if S.R8 == S.R15 then S.pc = 0x57210 else S.pc = 0x56f18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f10] = 2

EsoDoom.AotBlocks[0x56f18] = function(S)
        -- 0x00056f18 ADDI
        S.R8 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x00056f1c JAL
        S.pc = 0x56c20
        return
end
EsoDoom.AotBlockInsnCounts[0x56f18] = 2

EsoDoom.AotBlocks[0x56f20] = function(S)
        -- 0x00056f20 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056f24 JAL
        S.pc = 0x56b08
        return
end
EsoDoom.AotBlockInsnCounts[0x56f20] = 2

EsoDoom.AotBlocks[0x56f28] = function(S)
        -- 0x00056f28 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056f2c ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056f30 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x00056f34 ADDI
        S.R15 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056f38 BEQ
        if S.R14 == S.R15 then S.pc = 0x57198 else S.pc = 0x56f3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f28] = 5

EsoDoom.AotBlocks[0x56f30] = function(S)
        -- 0x00056f30 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x00056f34 ADDI
        S.R15 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056f38 BEQ
        if S.R14 == S.R15 then S.pc = 0x57198 else S.pc = 0x56f3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f30] = 3

EsoDoom.AotBlocks[0x56f3c] = function(S)
        -- 0x00056f3c SW
        S.mem[(S.R19 + (0))] = S.R8
        -- 0x00056f40 JAL
        S.pc = 0x56d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x56f3c] = 2

EsoDoom.AotBlocks[0x56f44] = function(S)
        -- 0x00056f44 BEQ
        if S.R27 == S.R0 then S.pc = 0x56e8c else S.pc = 0x56f48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f44] = 1

EsoDoom.AotBlocks[0x56f48] = function(S)
        -- 0x00056f48 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056f4c ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00056f50 JAL
        S.R1 = 0x56f54
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x56f48] = 3

EsoDoom.AotBlocks[0x56f54] = function(S)
        -- 0x00056f54 ADDI
        S.R8 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056f58 SW
        S.mem[(S.R24 + (0))] = S.R0
        -- 0x00056f5c JAL
        S.pc = 0x56d48
        return
end
EsoDoom.AotBlockInsnCounts[0x56f54] = 3

EsoDoom.AotBlocks[0x56f60] = function(S)
        -- 0x00056f60 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056f64 SUB
        S.R27 = BitAnd((S.R15 - S.R27), 0xFFFFFFFF)
        -- 0x00056f68 BEQ
        if S.R27 == S.R0 then S.pc = 0x5710c else S.pc = 0x56f6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f60] = 3

EsoDoom.AotBlocks[0x56f68] = function(S)
        -- 0x00056f68 BEQ
        if S.R27 == S.R0 then S.pc = 0x5710c else S.pc = 0x56f6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f68] = 1

EsoDoom.AotBlocks[0x56f6c] = function(S)
        -- 0x00056f6c LW
        S.R16 = S.mem[(S.R19 + (16))] or 0
        -- 0x00056f70 ADDI
        S.R21 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00056f74 ADDI
        S.R15 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00056f78 SLLI
        S.R17 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00056f7c ADD
        S.R12 = BitAnd((S.R20 + S.R17), 0xFFFFFFFF)
        -- 0x00056f80 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00056f84 JAL
        S.pc = 0x56f94
        return
end
EsoDoom.AotBlockInsnCounts[0x56f6c] = 7

EsoDoom.AotBlocks[0x56f88] = function(S)
        -- 0x00056f88 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00056f8c SW
        S.mem[(S.R15 + (-4))] = S.R0
        -- 0x00056f90 BGEU
        if S.R15 >= S.R12 then S.pc = 0x571ac else S.pc = 0x56f94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f88] = 3

EsoDoom.AotBlocks[0x56f94] = function(S)
        -- 0x00056f94 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00056f98 BEQ
        if S.R14 == S.R13 then S.pc = 0x56f88 else S.pc = 0x56f9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f94] = 2

EsoDoom.AotBlocks[0x56f9c] = function(S)
        -- 0x00056f9c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056fa0 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x00056fa4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00056fa8 BEQ
        if S.R8 == S.R15 then S.pc = 0x571d8 else S.pc = 0x56fac end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f9c] = 4

EsoDoom.AotBlocks[0x56fac] = function(S)
        -- 0x00056fac ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0x1f)
        -- 0x00056fb0 BEQ
        if S.R9 == S.R0 then S.pc = 0x57188 else S.pc = 0x56fb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56fac] = 2

EsoDoom.AotBlocks[0x56fb4] = function(S)
        -- 0x00056fb4 ADD
        S.R17 = BitAnd((S.R21 + S.R17), 0xFFFFFFFF)
        -- 0x00056fb8 LW
        S.R10 = S.mem[(S.R17 + (-4))] or 0
        -- 0x00056fbc JAL
        S.R1 = 0x56fc0
        S.pc = 0x57980
        return
end
EsoDoom.AotBlockInsnCounts[0x56fb4] = 3

EsoDoom.AotBlocks[0x56fc0] = function(S)
        -- 0x00056fc0 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00056fc4 SUB
        S.R15 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x00056fc8 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57188 else S.pc = 0x56fcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56fc0] = 3

EsoDoom.AotBlocks[0x56fcc] = function(S)
        -- 0x00056fcc LW
        S.R15 = S.mem[(S.R19 + (16))] or 0
        -- 0x00056fd0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x572b4 else S.pc = 0x56fd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56fcc] = 2

EsoDoom.AotBlocks[0x56fd0] = function(S)
        -- 0x00056fd0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x572b4 else S.pc = 0x56fd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56fd0] = 1

EsoDoom.AotBlocks[0x56fd4] = function(S)
        -- 0x00056fd4 LW
        S.R12 = S.mem[(S.R19 + (20))] or 0
        -- 0x00056fd8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00056fdc ADD
        S.R13 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056fe0 ADDI
        S.R14 = BitAnd((S.R19 + (24)), 0xFFFFFFFF)
        -- 0x00056fe4 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x00056fe8 BGEU
        if S.R14 >= S.R13 then S.pc = 0x572c0 else S.pc = 0x56fec end
        return
end
EsoDoom.AotBlockInsnCounts[0x56fd4] = 6

EsoDoom.AotBlocks[0x56fec] = function(S)
        -- 0x00056fec ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056ff0 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00056ff4 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00056ff8 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00056ffc SLLI
        S.R15 = BitAnd((S.R15 * 2147483648), 0xFFFFFFFF)
        -- 0x00057000 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00057004 SW
        S.mem[(S.R11 + (-4))] = S.R15
        -- 0x00057008 LW
        S.R12 = S.mem[(S.R14 + (-4))] or 0
        -- 0x0005700c SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x00057010 BLTU
        if S.R14 < S.R13 then S.pc = 0x56ff0 else S.pc = 0x57014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56fec] = 10

EsoDoom.AotBlocks[0x56ff0] = function(S)
        -- 0x00056ff0 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00056ff4 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00056ff8 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00056ffc SLLI
        S.R15 = BitAnd((S.R15 * 2147483648), 0xFFFFFFFF)
        -- 0x00057000 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00057004 SW
        S.mem[(S.R11 + (-4))] = S.R15
        -- 0x00057008 LW
        S.R12 = S.mem[(S.R14 + (-4))] or 0
        -- 0x0005700c SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x00057010 BLTU
        if S.R14 < S.R13 then S.pc = 0x56ff0 else S.pc = 0x57014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ff0] = 9

EsoDoom.AotBlocks[0x57014] = function(S)
        -- 0x00057014 SUB
        S.R15 = BitAnd((S.R13 - S.R19), 0xFFFFFFFF)
        -- 0x00057018 ADDI
        S.R15 = BitAnd((S.R15 + (-25)), 0xFFFFFFFF)
        -- 0x0005701c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffc)
        -- 0x00057020 ADDI
        S.R14 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x00057024 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00057028 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x0005702c BEQ
        if S.R12 == S.R0 then S.pc = 0x57034 else S.pc = 0x57030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57014] = 7

EsoDoom.AotBlocks[0x57030] = function(S)
        -- 0x00057030 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057034 SUB
        S.R14 = BitAnd((S.R15 - S.R21), 0xFFFFFFFF)
        -- 0x00057038 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0005703c SW
        S.mem[(S.R19 + (16))] = S.R14
        -- 0x00057040 BEQ
        if S.R15 == S.R21 then S.pc = 0x572b8 else S.pc = 0x57044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57030] = 5

EsoDoom.AotBlocks[0x57034] = function(S)
        -- 0x00057034 SUB
        S.R14 = BitAnd((S.R15 - S.R21), 0xFFFFFFFF)
        -- 0x00057038 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0005703c SW
        S.mem[(S.R19 + (16))] = S.R14
        -- 0x00057040 BEQ
        if S.R15 == S.R21 then S.pc = 0x572b8 else S.pc = 0x57044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57034] = 4

EsoDoom.AotBlocks[0x57044] = function(S)
        -- 0x00057044 LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x00057048 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0005704c BGE
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57188 else S.pc = 0x57050 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57044] = 3

EsoDoom.AotBlocks[0x57050] = function(S)
        -- 0x00057050 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057054 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00057058 JAL
        S.R1 = 0x5705c
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x57050] = 3

EsoDoom.AotBlocks[0x5705c] = function(S)
        -- 0x0005705c ADDI
        S.R8 = BitAnd((S.R0 + (163)), 0xFFFFFFFF)
        -- 0x00057060 SW
        S.mem[(S.R24 + (0))] = S.R0
        -- 0x00057064 JAL
        S.pc = 0x56d48
        return
end
EsoDoom.AotBlockInsnCounts[0x5705c] = 3

EsoDoom.AotBlocks[0x57068] = function(S)
        -- 0x00057068 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005706c JAL
        S.pc = 0x56cb4
        return
end
EsoDoom.AotBlockInsnCounts[0x57068] = 2

EsoDoom.AotBlocks[0x57070] = function(S)
        -- 0x00057070 SUB
        S.R8 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00057074 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057078 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005707c ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00057080 JAL
        S.R1 = 0x57084
        S.pc = 0x5803c
        return
end
EsoDoom.AotBlockInsnCounts[0x57070] = 5

EsoDoom.AotBlocks[0x57084] = function(S)
        -- 0x00057084 LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x00057088 SUB
        S.R22 = BitAnd((S.R22 - S.R8), 0xFFFFFFFF)
        -- 0x0005708c ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057090 BLT
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57050 else S.pc = 0x57094 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57084] = 4

EsoDoom.AotBlocks[0x57094] = function(S)
        -- 0x00057094 LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x00057098 BGE
        do local a = S.R22; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56c1c else S.pc = 0x5709c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57094] = 2

EsoDoom.AotBlocks[0x5709c] = function(S)
        -- 0x0005709c SUB
        S.R22 = BitAnd((S.R15 - S.R22), 0xFFFFFFFF)
        -- 0x000570a0 ADDI
        S.R20 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x000570a4 BGE
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56e54 else S.pc = 0x570a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5709c] = 3

EsoDoom.AotBlocks[0x570a8] = function(S)
        -- 0x000570a8 JAL
        S.pc = 0x56ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x570a8] = 1

EsoDoom.AotBlocks[0x570ac] = function(S)
        -- 0x000570ac LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000570b0 ADDI
        S.R8 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000570b4 ADD
        S.R14 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000570b8 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000570bc BEQ
        if S.R14 == S.R0 then S.pc = 0x57224 else S.pc = 0x570c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x570ac] = 5

EsoDoom.AotBlocks[0x570c0] = function(S)
        -- 0x000570c0 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000570c4 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000570c8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000570cc ADD
        S.R13 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000570d0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000570d4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x570c4 else S.pc = 0x570d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x570c0] = 6

EsoDoom.AotBlocks[0x570c4] = function(S)
        -- 0x000570c4 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000570c8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000570cc ADD
        S.R13 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000570d0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000570d4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x570c4 else S.pc = 0x570d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x570c4] = 5

EsoDoom.AotBlocks[0x570d8] = function(S)
        -- 0x000570d8 JAL
        S.pc = 0x56b38
        return
end
EsoDoom.AotBlockInsnCounts[0x570d8] = 1

EsoDoom.AotBlocks[0x570dc] = function(S)
        -- 0x000570dc ADDI
        S.R9 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x000570e0 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000570e4 JAL
        S.pc = 0x56ac4
        return
end
EsoDoom.AotBlockInsnCounts[0x570dc] = 3

EsoDoom.AotBlocks[0x570e8] = function(S)
        -- 0x000570e8 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000570ec BEQ
        if S.R21 == S.R0 then S.pc = 0x56c20 else S.pc = 0x570f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x570e8] = 2

EsoDoom.AotBlocks[0x570ec] = function(S)
        -- 0x000570ec BEQ
        if S.R21 == S.R0 then S.pc = 0x56c20 else S.pc = 0x570f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x570ec] = 1

EsoDoom.AotBlocks[0x570f0] = function(S)
        -- 0x000570f0 LW
        S.R15 = S.mem[(S.R18 + (12))] or 0
        -- 0x000570f4 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000570f8 BEQ
        if S.R15 == S.R14 then S.pc = 0x56f60 else S.pc = 0x570fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x570f0] = 3

EsoDoom.AotBlocks[0x570fc] = function(S)
        -- 0x000570fc ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00057100 BEQ
        if S.R15 == S.R14 then S.pc = 0x56f68 else S.pc = 0x57104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x570fc] = 2

EsoDoom.AotBlocks[0x57104] = function(S)
        -- 0x00057104 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057108 BEQ
        if S.R15 == S.R14 then S.pc = 0x5713c else S.pc = 0x5710c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57104] = 2

EsoDoom.AotBlocks[0x5710c] = function(S)
        -- 0x0005710c ORI
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, 0x10), 0xFFFFFFFF)
        -- 0x00057110 JAL
        S.pc = 0x56c20
        return
end
EsoDoom.AotBlockInsnCounts[0x5710c] = 2

EsoDoom.AotBlocks[0x57114] = function(S)
        -- 0x00057114 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057118 JAL
        S.pc = 0x56bdc
        return
end
EsoDoom.AotBlockInsnCounts[0x57114] = 2

EsoDoom.AotBlocks[0x5711c] = function(S)
        -- 0x0005711c JAL
        S.R1 = 0x57120
        S.pc = 0x56960
        return
end
EsoDoom.AotBlockInsnCounts[0x5711c] = 1

EsoDoom.AotBlocks[0x57120] = function(S)
        -- 0x00057120 ADDI
        S.R8 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00057124 LW
        S.R22 = S.mem[(S.R18 + (4))] or 0
        -- 0x00057128 JAL
        S.pc = 0x570ec
        return
end
EsoDoom.AotBlockInsnCounts[0x57120] = 3

EsoDoom.AotBlocks[0x5712c] = function(S)
        -- 0x0005712c ADDI
        S.R8 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00057130 BEQ
        if S.R21 == S.R0 then S.pc = 0x56ec0 else S.pc = 0x57134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5712c] = 2

EsoDoom.AotBlocks[0x57134] = function(S)
        -- 0x00057134 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057138 JAL
        S.pc = 0x56ec8
        return
end
EsoDoom.AotBlockInsnCounts[0x57134] = 2

EsoDoom.AotBlocks[0x5713c] = function(S)
        -- 0x0005713c ANDI
        S.R15 = EsoDoom.BitAnd(S.R21, 0x2)
        -- 0x00057140 BEQ
        if S.R15 == S.R0 then S.pc = 0x5710c else S.pc = 0x57144 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5713c] = 2

EsoDoom.AotBlocks[0x57144] = function(S)
        -- 0x00057144 LW
        S.R15 = S.mem[(S.R20 + (0))] or 0
        -- 0x00057148 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R21, S.R15), 0xFFFFFFFF)
        -- 0x0005714c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00057150 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56f6c else S.pc = 0x57154 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57144] = 4

EsoDoom.AotBlocks[0x57154] = function(S)
        -- 0x00057154 ORI
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, 0x10), 0xFFFFFFFF)
        -- 0x00057158 JAL
        S.pc = 0x56c20
        return
end
EsoDoom.AotBlockInsnCounts[0x57154] = 2

EsoDoom.AotBlocks[0x5715c] = function(S)
        -- 0x0005715c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00057160 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057164 JAL
        S.R1 = 0x57168
        S.pc = 0x58880
        return
end
EsoDoom.AotBlockInsnCounts[0x5715c] = 3

EsoDoom.AotBlocks[0x57168] = function(S)
        -- 0x00057168 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005716c JAL
        S.pc = 0x56ec8
        return
end
EsoDoom.AotBlockInsnCounts[0x57168] = 2

EsoDoom.AotBlocks[0x57170] = function(S)
        -- 0x00057170 ADDI
        S.R11 = BitAnd((S.R8 + (-2)), 0xFFFFFFFF)
        -- 0x00057174 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057178 JAL
        S.R1 = 0x5717c
        S.pc = 0x58880
        return
end
EsoDoom.AotBlockInsnCounts[0x57170] = 3

EsoDoom.AotBlocks[0x5717c] = function(S)
        -- 0x0005717c BEQ
        if S.R10 == S.R0 then S.pc = 0x56e28 else S.pc = 0x57180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5717c] = 1

EsoDoom.AotBlocks[0x57180] = function(S)
        -- 0x00057180 ADDI
        S.R21 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00057184 JAL
        S.pc = 0x56e2c
        return
end
EsoDoom.AotBlockInsnCounts[0x57180] = 2

EsoDoom.AotBlocks[0x57188] = function(S)
        -- 0x00057188 ADDI
        S.R8 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0005718c JAL
        S.pc = 0x56c20
        return
end
EsoDoom.AotBlockInsnCounts[0x57188] = 2

EsoDoom.AotBlocks[0x57190] = function(S)
        -- 0x00057190 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057194 JAL
        S.pc = 0x56f68
        return
end
EsoDoom.AotBlockInsnCounts[0x57190] = 2

EsoDoom.AotBlocks[0x57198] = function(S)
        -- 0x00057198 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005719c ADDI
        S.R20 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000571a0 JAL
        S.pc = 0x56c9c
        return
end
EsoDoom.AotBlockInsnCounts[0x57198] = 3

EsoDoom.AotBlocks[0x571a4] = function(S)
        -- 0x000571a4 BNE
        if S.R27 ~= S.R0 then S.pc = 0x56e8c else S.pc = 0x571a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x571a4] = 1

EsoDoom.AotBlocks[0x571a8] = function(S)
        -- 0x000571a8 JAL
        S.pc = 0x56f48
        return
end
EsoDoom.AotBlockInsnCounts[0x571a8] = 1

EsoDoom.AotBlocks[0x571ac] = function(S)
        -- 0x000571ac LW
        S.R15 = S.mem[(S.R19 + (8))] or 0
        -- 0x000571b0 BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5722c else S.pc = 0x571b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x571ac] = 2

EsoDoom.AotBlocks[0x571b4] = function(S)
        -- 0x000571b4 SLLI
        S.R14 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x000571b8 ADDI
        S.R15 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x000571bc ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x000571c0 SW
        S.mem[(S.R19 + (16))] = S.R15
        -- 0x000571c4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000571c8 SW
        S.mem[(S.R14 + (20))] = S.R13
        -- 0x000571cc ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000571d0 ADDI
        S.R21 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000571d4 BNE
        if S.R8 ~= S.R14 then S.pc = 0x56fd0 else S.pc = 0x571d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x571b4] = 9

EsoDoom.AotBlocks[0x571d8] = function(S)
        -- 0x000571d8 LW
        S.R15 = S.mem[(S.R18 + (0))] or 0
        -- 0x000571dc ADDI
        S.R8 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x000571e0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000571e4 BNE
        if S.R15 ~= S.R9 then S.pc = 0x56c20 else S.pc = 0x571e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x571d8] = 4

EsoDoom.AotBlocks[0x571e8] = function(S)
        -- 0x000571e8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 5), 0xFFFFFFFF)
        -- 0x000571ec SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000571f0 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000571f4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000571f8 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000571fc SLL
        S.R8 = BitAnd((S.R8 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00057200 AND
        S.R8 = EsoDoom.BitAnd(S.R8, S.R15)
        -- 0x00057204 SLTIU
        S.R8 = (S.R8 < 0x1) and 1 or 0
        -- 0x00057208 ADDI
        S.R8 = BitAnd((S.R8 + (33)), 0xFFFFFFFF)
        -- 0x0005720c JAL
        S.pc = 0x56c20
        return
end
EsoDoom.AotBlockInsnCounts[0x571e8] = 10

EsoDoom.AotBlocks[0x57210] = function(S)
        -- 0x00057210 ORI
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, 0x2), 0xFFFFFFFF)
        -- 0x00057214 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057218 JAL
        S.pc = 0x57144
        return
end
EsoDoom.AotBlockInsnCounts[0x57210] = 3

EsoDoom.AotBlocks[0x5721c] = function(S)
        -- 0x0005721c ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057220 JAL
        S.pc = 0x56af0
        return
end
EsoDoom.AotBlockInsnCounts[0x5721c] = 2

EsoDoom.AotBlocks[0x57224] = function(S)
        -- 0x00057224 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00057228 JAL
        S.pc = 0x56b40
        return
end
EsoDoom.AotBlockInsnCounts[0x57224] = 2

EsoDoom.AotBlocks[0x5722c] = function(S)
        -- 0x0005722c LW
        S.R11 = S.mem[(S.R19 + (4))] or 0
        -- 0x00057230 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00057234 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00057238 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005723c SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00057240 JAL
        S.R1 = 0x57244
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x5722c] = 6

EsoDoom.AotBlocks[0x57244] = function(S)
        -- 0x00057244 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057248 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005724c BEQ
        if S.R10 == S.R0 then S.pc = 0x572f0 else S.pc = 0x57250 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57244] = 3

EsoDoom.AotBlocks[0x57250] = function(S)
        -- 0x00057250 LW
        S.R12 = S.mem[(S.R19 + (16))] or 0
        -- 0x00057254 ADDI
        S.R11 = BitAnd((S.R19 + (12)), 0xFFFFFFFF)
        -- 0x00057258 ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x0005725c ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x00057260 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00057264 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00057268 JAL
        S.R1 = 0x5726c
        S.pc = 0x549a4
        return
end
EsoDoom.AotBlockInsnCounts[0x57250] = 7

EsoDoom.AotBlocks[0x5726c] = function(S)
        -- 0x0005726c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057270 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00057274 JAL
        S.R1 = 0x57278
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x5726c] = 3

EsoDoom.AotBlocks[0x57278] = function(S)
        -- 0x00057278 LW
        S.R15 = S.mem[(S.R20 + (16))] or 0
        -- 0x0005727c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057280 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00057284 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00057288 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0005728c ADD
        S.R14 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x00057290 SW
        S.mem[(S.R20 + (16))] = S.R15
        -- 0x00057294 SW
        S.mem[(S.R14 + (20))] = S.R12
        -- 0x00057298 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005729c LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x000572a0 ADDI
        S.R21 = BitAnd((S.R20 + (20)), 0xFFFFFFFF)
        -- 0x000572a4 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000572a8 BEQ
        if S.R8 == S.R13 then S.pc = 0x571d8 else S.pc = 0x572ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x57278] = 13

EsoDoom.AotBlocks[0x572ac] = function(S)
        -- 0x000572ac BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56fac else S.pc = 0x572b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x572ac] = 1

EsoDoom.AotBlocks[0x572b0] = function(S)
        -- 0x000572b0 JAL
        S.pc = 0x56fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x572b0] = 1

EsoDoom.AotBlocks[0x572b4] = function(S)
        -- 0x000572b4 SW
        S.mem[(S.R19 + (16))] = S.R0
        -- 0x000572b8 SW
        S.mem[(S.R19 + (20))] = S.R0
        -- 0x000572bc JAL
        S.pc = 0x57044
        return
end
EsoDoom.AotBlockInsnCounts[0x572b4] = 3

EsoDoom.AotBlocks[0x572b8] = function(S)
        -- 0x000572b8 SW
        S.mem[(S.R19 + (20))] = S.R0
        -- 0x000572bc JAL
        S.pc = 0x57044
        return
end
EsoDoom.AotBlockInsnCounts[0x572b8] = 2

EsoDoom.AotBlocks[0x572c0] = function(S)
        -- 0x000572c0 SW
        S.mem[(S.R21 + (0))] = S.R12
        -- 0x000572c4 BEQ
        if S.R12 == S.R0 then S.pc = 0x572b4 else S.pc = 0x572c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x572c0] = 2

EsoDoom.AotBlocks[0x572c8] = function(S)
        -- 0x000572c8 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000572cc ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000572d0 JAL
        S.pc = 0x57034
        return
end
EsoDoom.AotBlockInsnCounts[0x572c8] = 3

EsoDoom.AotBlocks[0x572d4] = function(S)
        -- 0x000572d4 AUIPC
        S.R13 = 0x6a2d4
        -- 0x000572d8 ADDI
        S.R13 = BitAnd((S.R13 + (1532)), 0xFFFFFFFF)
        -- 0x000572dc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000572e0 ADDI
        S.R11 = BitAnd((S.R0 + (228)), 0xFFFFFFFF)
        -- 0x000572e4 AUIPC
        S.R10 = 0x6a2e4
        -- 0x000572e8 ADDI
        S.R10 = BitAnd((S.R10 + (1724)), 0xFFFFFFFF)
        -- 0x000572ec JAL
        S.R1 = 0x572f0
        S.pc = 0x5e334
        return
end
EsoDoom.AotBlockInsnCounts[0x572d4] = 7

EsoDoom.AotBlocks[0x572f0] = function(S)
        -- 0x000572f0 AUIPC
        S.R13 = 0x6a2f0
        -- 0x000572f4 ADDI
        S.R13 = BitAnd((S.R13 + (1504)), 0xFFFFFFFF)
        -- 0x000572f8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000572fc ADDI
        S.R11 = BitAnd((S.R0 + (132)), 0xFFFFFFFF)
        -- 0x00057300 AUIPC
        S.R10 = 0x6a300
        -- 0x00057304 ADDI
        S.R10 = BitAnd((S.R10 + (1696)), 0xFFFFFFFF)
        -- 0x00057308 JAL
        S.R1 = 0x5730c
        S.pc = 0x5e334
        return
end
EsoDoom.AotBlockInsnCounts[0x572f0] = 7

EsoDoom.AotBlocks[0x5730c] = function(S)
        -- 0x0005730c LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00057310 ADDI
        S.R16 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x00057314 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057318 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005731c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00057320 BEQ
        if S.R13 == S.R0 then S.pc = 0x57348 else S.pc = 0x57324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5730c] = 6

EsoDoom.AotBlocks[0x57314] = function(S)
        -- 0x00057314 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057318 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005731c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00057320 BEQ
        if S.R13 == S.R0 then S.pc = 0x57348 else S.pc = 0x57324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57314] = 4

EsoDoom.AotBlocks[0x57324] = function(S)
        -- 0x00057324 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057328 ADDI
        S.R12 = BitAnd((S.R15 + (-65)), 0xFFFFFFFF)
        -- 0x0005732c BGEU
        if S.R16 >= S.R12 then S.pc = 0x5733c else S.pc = 0x57330 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57324] = 3

EsoDoom.AotBlocks[0x57330] = function(S)
        -- 0x00057330 BEQ
        if S.R15 == S.R13 then S.pc = 0x57314 else S.pc = 0x57334 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57330] = 1

EsoDoom.AotBlocks[0x57334] = function(S)
        -- 0x00057334 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057338 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57334] = 2

EsoDoom.AotBlocks[0x5733c] = function(S)
        -- 0x0005733c ADDI
        S.R15 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x00057340 BEQ
        if S.R15 == S.R13 then S.pc = 0x57314 else S.pc = 0x57344 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5733c] = 2

EsoDoom.AotBlocks[0x57344] = function(S)
        -- 0x00057344 JAL
        S.pc = 0x57334
        return
end
EsoDoom.AotBlockInsnCounts[0x57344] = 1

EsoDoom.AotBlocks[0x57348] = function(S)
        -- 0x00057348 SW
        S.mem[(S.R10 + (0))] = S.R14
        -- 0x0005734c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057350 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57348] = 3

EsoDoom.AotBlocks[0x57354] = function(S)
        -- 0x00057354 LW
        S.R14 = S.mem[(S.R11 + (0))] or 0
        -- 0x00057358 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005735c SW
        S.mem[(S.R2 + (0))] = S.R19
        -- 0x00057360 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x00057364 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00057368 SW
        S.mem[(S.R2 + (12))] = S.R8
        -- 0x0005736c ANDI
        S.R19 = EsoDoom.BitAnd(S.R14, 0x1f)
        -- 0x00057370 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00057374 BNE
        if S.R19 ~= S.R0 then S.pc = 0x574e0 else S.pc = 0x57378 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57354] = 9

EsoDoom.AotBlocks[0x57378] = function(S)
        -- 0x00057378 ADDI
        S.R28 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x0005737c ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00057380 LW
        S.R11 = S.mem[(S.R10 + (0))] or 0
        -- 0x00057384 SW
        S.mem[(S.R8 + (-4))] = S.R0
        -- 0x00057388 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005738c BEQ
        if S.R13 == S.R0 then S.pc = 0x57520 else S.pc = 0x57390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57378] = 6

EsoDoom.AotBlocks[0x57380] = function(S)
        -- 0x00057380 LW
        S.R11 = S.mem[(S.R10 + (0))] or 0
        -- 0x00057384 SW
        S.mem[(S.R8 + (-4))] = S.R0
        -- 0x00057388 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005738c BEQ
        if S.R13 == S.R0 then S.pc = 0x57520 else S.pc = 0x57390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57380] = 4

EsoDoom.AotBlocks[0x57390] = function(S)
        -- 0x00057390 SW
        S.mem[(S.R2 + (8))] = S.R9
        -- 0x00057394 SW
        S.mem[(S.R2 + (4))] = S.R18
        -- 0x00057398 ADDI
        S.R29 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0005739c ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000573a0 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000573a4 ADDI
        S.R5 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000573a8 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000573ac AUIPC
        S.R31 = 0x47c3ac
        -- 0x000573b0 ADDI
        S.R31 = BitAnd((S.R31 + (1372)), 0xFFFFFFFF)
        -- 0x000573b4 ADDI
        S.R9 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000573b8 ADDI
        S.R7 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000573bc ADD
        S.R15 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x000573c0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000573c4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x574a4 else S.pc = 0x573c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57390] = 14

EsoDoom.AotBlocks[0x573bc] = function(S)
        -- 0x000573bc ADD
        S.R15 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x000573c0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000573c4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x574a4 else S.pc = 0x573c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x573bc] = 3

EsoDoom.AotBlocks[0x573c8] = function(S)
        -- 0x000573c8 BLTU
        if S.R7 < S.R13 then S.pc = 0x57510 else S.pc = 0x573cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x573c8] = 1

EsoDoom.AotBlocks[0x573cc] = function(S)
        -- 0x000573cc BGE
        do local a = S.R5; local b = S.R30
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5742c else S.pc = 0x573d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x573cc] = 1

EsoDoom.AotBlocks[0x573d0] = function(S)
        -- 0x000573d0 BGEU
        if S.R16 >= S.R29 then S.pc = 0x57410 else S.pc = 0x573d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x573d0] = 1

EsoDoom.AotBlocks[0x573d4] = function(S)
        -- 0x000573d4 SLTI
        do local a = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (8)) and 1 or 0 end
        -- 0x000573d8 BEQ
        if S.R15 == S.R0 then S.pc = 0x57410 else S.pc = 0x573dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x573d4] = 2

EsoDoom.AotBlocks[0x573dc] = function(S)
        -- 0x000573dc SUB
        S.R14 = BitAnd((S.R9 - S.R14), 0xFFFFFFFF)
        -- 0x000573e0 LW
        S.R17 = S.mem[(S.R16 + (0))] or 0
        -- 0x000573e4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000573e8 SUB
        S.R18 = BitAnd((S.R7 - S.R14), 0xFFFFFFFF)
        -- 0x000573ec ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000573f0 LW
        S.R6 = S.mem[(S.R15 + (4))] or 0
        -- 0x000573f4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000573f8 SLL
        S.R13 = BitAnd((S.R6 * 2^(S.R18 % 0x20)), 0xFFFFFFFF)
        -- 0x000573fc OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R17), 0xFFFFFFFF)
        -- 0x00057400 SRL
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R6, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00057404 SW
        S.mem[(S.R15 + (-4))] = S.R13
        -- 0x00057408 SW
        S.mem[(S.R15 + (0))] = S.R17
        -- 0x0005740c BLTU
        if S.R15 < S.R29 then S.pc = 0x573f0 else S.pc = 0x57410 end
        return
end
EsoDoom.AotBlockInsnCounts[0x573dc] = 13

EsoDoom.AotBlocks[0x573f0] = function(S)
        -- 0x000573f0 LW
        S.R6 = S.mem[(S.R15 + (4))] or 0
        -- 0x000573f4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000573f8 SLL
        S.R13 = BitAnd((S.R6 * 2^(S.R18 % 0x20)), 0xFFFFFFFF)
        -- 0x000573fc OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R17), 0xFFFFFFFF)
        -- 0x00057400 SRL
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R6, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00057404 SW
        S.mem[(S.R15 + (-4))] = S.R13
        -- 0x00057408 SW
        S.mem[(S.R15 + (0))] = S.R17
        -- 0x0005740c BLTU
        if S.R15 < S.R29 then S.pc = 0x573f0 else S.pc = 0x57410 end
        return
end
EsoDoom.AotBlockInsnCounts[0x573f0] = 8

EsoDoom.AotBlocks[0x57410] = function(S)
        -- 0x00057410 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00057414 BGEU
        if S.R12 >= S.R16 then S.pc = 0x5742c else S.pc = 0x57418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57410] = 2

EsoDoom.AotBlocks[0x57418] = function(S)
        -- 0x00057418 ADDI
        S.R29 = BitAnd((S.R16 + (-4)), 0xFFFFFFFF)
        -- 0x0005741c SW
        S.mem[(S.R16 + (-4))] = S.R0
        -- 0x00057420 ADDI
        S.R5 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x00057424 ADDI
        S.R16 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00057428 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005742c LBU
        do local a = S.R11 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057430 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00057434 BNE
        if S.R13 ~= S.R0 then S.pc = 0x573bc else S.pc = 0x57438 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57418] = 8

EsoDoom.AotBlocks[0x5742c] = function(S)
        -- 0x0005742c LBU
        do local a = S.R11 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057430 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00057434 BNE
        if S.R13 ~= S.R0 then S.pc = 0x573bc else S.pc = 0x57438 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5742c] = 3

EsoDoom.AotBlocks[0x57438] = function(S)
        -- 0x00057438 BEQ
        if S.R30 == S.R0 then S.pc = 0x57518 else S.pc = 0x5743c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57438] = 1

EsoDoom.AotBlocks[0x5743c] = function(S)
        -- 0x0005743c BGEU
        if S.R16 >= S.R29 then S.pc = 0x57448 else S.pc = 0x57440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5743c] = 1

EsoDoom.AotBlocks[0x57440] = function(S)
        -- 0x00057440 SLTI
        do local a = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (8)) and 1 or 0 end
        -- 0x00057444 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5754c else S.pc = 0x57448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57440] = 2

EsoDoom.AotBlocks[0x57448] = function(S)
        -- 0x00057448 BGEU
        if S.R12 >= S.R16 then S.pc = 0x574ec else S.pc = 0x5744c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57448] = 1

EsoDoom.AotBlocks[0x5744c] = function(S)
        -- 0x0005744c ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00057450 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00057454 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057458 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005745c ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00057460 SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x00057464 BGEU
        if S.R28 >= S.R15 then S.pc = 0x57454 else S.pc = 0x57468 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5744c] = 7

EsoDoom.AotBlocks[0x57454] = function(S)
        -- 0x00057454 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057458 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005745c ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00057460 SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x00057464 BGEU
        if S.R28 >= S.R15 then S.pc = 0x57454 else S.pc = 0x57468 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57454] = 5

EsoDoom.AotBlocks[0x57468] = function(S)
        -- 0x00057468 ADDI
        S.R13 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0005746c ADDI
        S.R14 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x00057470 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057474 BGEU
        if S.R14 >= S.R13 then S.pc = 0x5759c else S.pc = 0x57478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57468] = 4

EsoDoom.AotBlocks[0x57474] = function(S)
        -- 0x00057474 BGEU
        if S.R14 >= S.R13 then S.pc = 0x5759c else S.pc = 0x57478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57474] = 1

EsoDoom.AotBlocks[0x57478] = function(S)
        -- 0x00057478 ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0005747c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00057480 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00057484 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057488 BGEU
        if S.R28 >= S.R15 then S.pc = 0x57480 else S.pc = 0x5748c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57478] = 5

EsoDoom.AotBlocks[0x57480] = function(S)
        -- 0x00057480 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00057484 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057488 BGEU
        if S.R28 >= S.R15 then S.pc = 0x57480 else S.pc = 0x5748c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57480] = 3

EsoDoom.AotBlocks[0x5748c] = function(S)
        -- 0x0005748c LW
        S.R15 = S.mem[(S.R8 + (-4))] or 0
        -- 0x00057490 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5753c else S.pc = 0x57494 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5748c] = 2

EsoDoom.AotBlocks[0x57490] = function(S)
        -- 0x00057490 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5753c else S.pc = 0x57494 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57490] = 1

EsoDoom.AotBlocks[0x57494] = function(S)
        -- 0x00057494 BEQ
        if S.R12 == S.R28 then S.pc = 0x57534 else S.pc = 0x57498 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57494] = 1

EsoDoom.AotBlocks[0x57498] = function(S)
        -- 0x00057498 ADDI
        S.R28 = BitAnd((S.R28 + (-4)), 0xFFFFFFFF)
        -- 0x0005749c LW
        S.R15 = S.mem[(S.R28 + (0))] or 0
        -- 0x000574a0 JAL
        S.pc = 0x57490
        return
end
EsoDoom.AotBlockInsnCounts[0x57498] = 3

EsoDoom.AotBlocks[0x574a4] = function(S)
        -- 0x000574a4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000574a8 ADDI
        S.R30 = BitAnd((S.R30 + (1)), 0xFFFFFFFF)
        -- 0x000574ac BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x574c8 else S.pc = 0x574b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x574a4] = 3

EsoDoom.AotBlocks[0x574b0] = function(S)
        -- 0x000574b0 LW
        S.R13 = S.mem[(S.R16 + (0))] or 0
        -- 0x000574b4 SLLI
        S.R13 = BitAnd((S.R13 * 16), 0xFFFFFFFF)
        -- 0x000574b8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x000574bc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x000574c0 SW
        S.mem[(S.R16 + (0))] = S.R15
        -- 0x000574c4 JAL
        S.pc = 0x5742c
        return
end
EsoDoom.AotBlockInsnCounts[0x574b0] = 6

EsoDoom.AotBlocks[0x574b8] = function(S)
        -- 0x000574b8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x000574bc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x000574c0 SW
        S.mem[(S.R16 + (0))] = S.R15
        -- 0x000574c4 JAL
        S.pc = 0x5742c
        return
end
EsoDoom.AotBlockInsnCounts[0x574b8] = 4

EsoDoom.AotBlocks[0x574c8] = function(S)
        -- 0x000574c8 BGEU
        if S.R12 >= S.R16 then S.pc = 0x5742c else S.pc = 0x574cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x574c8] = 1

EsoDoom.AotBlocks[0x574cc] = function(S)
        -- 0x000574cc SW
        S.mem[(S.R16 + (-4))] = S.R0
        -- 0x000574d0 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000574d4 ADDI
        S.R16 = BitAnd((S.R16 + (-4)), 0xFFFFFFFF)
        -- 0x000574d8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000574dc JAL
        S.pc = 0x574b8
        return
end
EsoDoom.AotBlockInsnCounts[0x574cc] = 5

EsoDoom.AotBlocks[0x574e0] = function(S)
        -- 0x000574e0 ADDI
        S.R8 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000574e4 ADDI
        S.R28 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000574e8 JAL
        S.pc = 0x57380
        return
end
EsoDoom.AotBlockInsnCounts[0x574e0] = 3

EsoDoom.AotBlocks[0x574ec] = function(S)
        -- 0x000574ec LW
        S.R15 = S.mem[(S.R8 + (-4))] or 0
        -- 0x000574f0 BEQ
        if S.R19 == S.R0 then S.pc = 0x57490 else S.pc = 0x574f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x574ec] = 2

EsoDoom.AotBlocks[0x574f4] = function(S)
        -- 0x000574f4 ADDI
        S.R13 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000574f8 SUB
        S.R13 = BitAnd((S.R13 - S.R19), 0xFFFFFFFF)
        -- 0x000574fc ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00057500 SRL
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00057504 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00057508 SW
        S.mem[(S.R8 + (-4))] = S.R15
        -- 0x0005750c JAL
        S.pc = 0x57490
        return
end
EsoDoom.AotBlockInsnCounts[0x574f4] = 7

EsoDoom.AotBlocks[0x57510] = function(S)
        -- 0x00057510 ADDI
        S.R15 = BitAnd((S.R0 + (41)), 0xFFFFFFFF)
        -- 0x00057514 BEQ
        if S.R13 == S.R15 then S.pc = 0x57590 else S.pc = 0x57518 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57510] = 2

EsoDoom.AotBlocks[0x57518] = function(S)
        -- 0x00057518 LW
        S.R9 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005751c LW
        S.R18 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057520 ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00057524 LW
        S.R8 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057528 LW
        S.R19 = S.mem[(S.R2 + (0))] or 0
        -- 0x0005752c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00057530 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57518] = 7

EsoDoom.AotBlocks[0x57520] = function(S)
        -- 0x00057520 ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00057524 LW
        S.R8 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057528 LW
        S.R19 = S.mem[(S.R2 + (0))] or 0
        -- 0x0005752c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00057530 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57520] = 5

EsoDoom.AotBlocks[0x57524] = function(S)
        -- 0x00057524 LW
        S.R8 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057528 LW
        S.R19 = S.mem[(S.R2 + (0))] or 0
        -- 0x0005752c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00057530 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57524] = 4

EsoDoom.AotBlocks[0x57534] = function(S)
        -- 0x00057534 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057538 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0005753c LW
        S.R9 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057540 LW
        S.R18 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057544 ADDI
        S.R10 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00057548 JAL
        S.pc = 0x57524
        return
end
EsoDoom.AotBlockInsnCounts[0x57534] = 6

EsoDoom.AotBlocks[0x5753c] = function(S)
        -- 0x0005753c LW
        S.R9 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057540 LW
        S.R18 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057544 ADDI
        S.R10 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00057548 JAL
        S.pc = 0x57524
        return
end
EsoDoom.AotBlockInsnCounts[0x5753c] = 4

EsoDoom.AotBlocks[0x5754c] = function(S)
        -- 0x0005754c ADDI
        S.R17 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00057550 SUB
        S.R17 = BitAnd((S.R17 - S.R14), 0xFFFFFFFF)
        -- 0x00057554 LW
        S.R13 = S.mem[(S.R16 + (0))] or 0
        -- 0x00057558 SLLI
        S.R17 = BitAnd((S.R17 * 4), 0xFFFFFFFF)
        -- 0x0005755c ADDI
        S.R6 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00057560 SUB
        S.R6 = BitAnd((S.R6 - S.R17), 0xFFFFFFFF)
        -- 0x00057564 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00057568 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0005756c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057570 SLL
        S.R14 = BitAnd((S.R11 * 2^(S.R6 % 0x20)), 0xFFFFFFFF)
        -- 0x00057574 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00057578 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R11, S.R17 % 0x20), 0xFFFFFFFF)
        -- 0x0005757c SW
        S.mem[(S.R15 + (-4))] = S.R14
        -- 0x00057580 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00057584 BLTU
        if S.R15 < S.R29 then S.pc = 0x57568 else S.pc = 0x57588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5754c] = 15

EsoDoom.AotBlocks[0x57568] = function(S)
        -- 0x00057568 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0005756c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057570 SLL
        S.R14 = BitAnd((S.R11 * 2^(S.R6 % 0x20)), 0xFFFFFFFF)
        -- 0x00057574 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00057578 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R11, S.R17 % 0x20), 0xFFFFFFFF)
        -- 0x0005757c SW
        S.mem[(S.R15 + (-4))] = S.R14
        -- 0x00057580 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00057584 BLTU
        if S.R15 < S.R29 then S.pc = 0x57568 else S.pc = 0x57588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57568] = 8

EsoDoom.AotBlocks[0x57588] = function(S)
        -- 0x00057588 BLTU
        if S.R12 < S.R16 then S.pc = 0x5744c else S.pc = 0x5758c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57588] = 1

EsoDoom.AotBlocks[0x5758c] = function(S)
        -- 0x0005758c JAL
        S.pc = 0x574ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5758c] = 1

EsoDoom.AotBlocks[0x57590] = function(S)
        -- 0x00057590 ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x00057594 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x00057598 JAL
        S.pc = 0x57438
        return
end
EsoDoom.AotBlockInsnCounts[0x57590] = 3

EsoDoom.AotBlocks[0x5759c] = function(S)
        -- 0x0005759c SUB
        S.R16 = BitAnd((S.R28 - S.R16), 0xFFFFFFFF)
        -- 0x000575a0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R16, 0xfffffffc)
        -- 0x000575a4 JAL
        S.pc = 0x57478
        return
end
EsoDoom.AotBlockInsnCounts[0x5759c] = 3

EsoDoom.AotBlocks[0x575a8] = function(S)
        -- 0x000575a8 BEQ
        if S.R11 == S.R0 then S.pc = 0x575c8 else S.pc = 0x575ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x575a8] = 1

EsoDoom.AotBlocks[0x575ac] = function(S)
        -- 0x000575ac BEQ
        if S.R12 == S.R0 then S.pc = 0x575f0 else S.pc = 0x575b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575ac] = 1

EsoDoom.AotBlocks[0x575b0] = function(S)
        -- 0x000575b0 BEQ
        if S.R13 == S.R0 then S.pc = 0x57600 else S.pc = 0x575b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575b0] = 1

EsoDoom.AotBlocks[0x575b4] = function(S)
        -- 0x000575b4 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000575b8 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x000575bc LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000575c0 SLTU
        S.R10 = (S.R0 < S.R10) and 1 or 0
        -- 0x000575c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575b4] = 5

EsoDoom.AotBlocks[0x575c8] = function(S)
        -- 0x000575c8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000575cc ADDI
        S.R11 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x000575d0 BEQ
        if S.R12 == S.R0 then S.pc = 0x575f8 else S.pc = 0x575d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575c8] = 3

EsoDoom.AotBlocks[0x575d4] = function(S)
        -- 0x000575d4 BEQ
        if S.R13 == S.R0 then S.pc = 0x57608 else S.pc = 0x575d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575d4] = 1

EsoDoom.AotBlocks[0x575d8] = function(S)
        -- 0x000575d8 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000575dc SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x000575e0 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000575e4 SLTU
        S.R10 = (S.R0 < S.R10) and 1 or 0
        -- 0x000575e8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000575ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575d8] = 6

EsoDoom.AotBlocks[0x575e8] = function(S)
        -- 0x000575e8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000575ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575e8] = 2

EsoDoom.AotBlocks[0x575f0] = function(S)
        -- 0x000575f0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000575f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575f0] = 2

EsoDoom.AotBlocks[0x575f8] = function(S)
        -- 0x000575f8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000575fc JAL
        S.pc = 0x575e8
        return
end
EsoDoom.AotBlockInsnCounts[0x575f8] = 2

EsoDoom.AotBlocks[0x57600] = function(S)
        -- 0x00057600 ADDI
        S.R10 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x00057604 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57600] = 2

EsoDoom.AotBlocks[0x57608] = function(S)
        -- 0x00057608 ADDI
        S.R10 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0005760c JAL
        S.pc = 0x575e8
        return
end
EsoDoom.AotBlockInsnCounts[0x57608] = 2

EsoDoom.AotBlocks[0x57610] = function(S)
        -- 0x00057610 LW
        S.R15 = S.mem[(S.R10 + (68))] or 0
        -- 0x00057614 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00057618 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005761c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057620 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057624 BEQ
        if S.R15 == S.R0 then S.pc = 0x57654 else S.pc = 0x57628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57610] = 6

EsoDoom.AotBlocks[0x57628] = function(S)
        -- 0x00057628 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0005762c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00057630 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057634 BEQ
        if S.R10 == S.R0 then S.pc = 0x57684 else S.pc = 0x57638 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57628] = 4

EsoDoom.AotBlocks[0x57638] = function(S)
        -- 0x00057638 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x0005763c SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x00057640 SW
        S.mem[(S.R10 + (16))] = S.R0
        -- 0x00057644 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x00057648 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005764c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057650 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57638] = 7

EsoDoom.AotBlocks[0x57640] = function(S)
        -- 0x00057640 SW
        S.mem[(S.R10 + (16))] = S.R0
        -- 0x00057644 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x00057648 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005764c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057650 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57640] = 5

EsoDoom.AotBlocks[0x57648] = function(S)
        -- 0x00057648 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005764c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057650 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57648] = 3

EsoDoom.AotBlocks[0x57654] = function(S)
        -- 0x00057654 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00057658 ADDI
        S.R12 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0005765c ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00057660 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00057664 JAL
        S.R1 = 0x57668
        S.pc = 0x4bb54
        return
end
EsoDoom.AotBlockInsnCounts[0x57654] = 5

EsoDoom.AotBlocks[0x57668] = function(S)
        -- 0x00057668 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005766c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057670 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057674 SW
        S.mem[(S.R14 + (68))] = S.R10
        -- 0x00057678 BNE
        if S.R10 ~= S.R0 then S.pc = 0x57628 else S.pc = 0x5767c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57668] = 5

EsoDoom.AotBlocks[0x5767c] = function(S)
        -- 0x0005767c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057680 JAL
        S.pc = 0x57648
        return
end
EsoDoom.AotBlockInsnCounts[0x5767c] = 2

EsoDoom.AotBlocks[0x57684] = function(S)
        -- 0x00057684 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057688 SLL
        S.R15 = BitAnd((S.R11 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x0005768c ADDI
        S.R12 = BitAnd((S.R15 + (5)), 0xFFFFFFFF)
        -- 0x00057690 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057694 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00057698 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0005769c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000576a0 JAL
        S.R1 = 0x576a4
        S.pc = 0x4bb54
        return
end
EsoDoom.AotBlockInsnCounts[0x57684] = 8

EsoDoom.AotBlocks[0x576a4] = function(S)
        -- 0x000576a4 BEQ
        if S.R10 == S.R0 then S.pc = 0x5767c else S.pc = 0x576a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x576a4] = 1

EsoDoom.AotBlocks[0x576a8] = function(S)
        -- 0x000576a8 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x000576ac LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000576b0 SW
        S.mem[(S.R10 + (4))] = S.R13
        -- 0x000576b4 SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x000576b8 JAL
        S.pc = 0x57640
        return
end
EsoDoom.AotBlockInsnCounts[0x576a8] = 5

EsoDoom.AotBlocks[0x576bc] = function(S)
        -- 0x000576bc BEQ
        if S.R11 == S.R0 then S.pc = 0x576dc else S.pc = 0x576c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x576bc] = 1

EsoDoom.AotBlocks[0x576c0] = function(S)
        -- 0x000576c0 LW
        S.R14 = S.mem[(S.R11 + (4))] or 0
        -- 0x000576c4 LW
        S.R15 = S.mem[(S.R10 + (68))] or 0
        -- 0x000576c8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000576cc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000576d0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000576d4 SW
        S.mem[(S.R11 + (0))] = S.R14
        -- 0x000576d8 SW
        S.mem[(S.R15 + (0))] = S.R11
        -- 0x000576dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x576c0] = 8

EsoDoom.AotBlocks[0x576dc] = function(S)
        -- 0x000576dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x576dc] = 1

EsoDoom.AotBlocks[0x576e0] = function(S)
        -- 0x000576e0 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000576e4 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000576e8 LW
        S.R19 = S.mem[(S.R11 + (16))] or 0
        -- 0x000576ec SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000576f0 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000576f4 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000576f8 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x000576fc SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00057700 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00057704 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00057708 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0005770c ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057710 ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00057714 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057718 ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005771c ADDI
        S.R9 = BitAnd((S.R11 + (20)), 0xFFFFFFFF)
        -- 0x00057720 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057724 LW
        S.R22 = S.mem[(S.R9 + (0))] or 0
        -- 0x00057728 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005772c ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x00057730 SLLI
        S.R10 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00057734 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00057738 JAL
        S.R1 = 0x5773c
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x576e0] = 23

EsoDoom.AotBlocks[0x57724] = function(S)
        -- 0x00057724 LW
        S.R22 = S.mem[(S.R9 + (0))] or 0
        -- 0x00057728 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005772c ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x00057730 SLLI
        S.R10 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00057734 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00057738 JAL
        S.R1 = 0x5773c
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x57724] = 6

EsoDoom.AotBlocks[0x5773c] = function(S)
        -- 0x0005773c ADD
        S.R8 = BitAnd((S.R10 + S.R8), 0xFFFFFFFF)
        -- 0x00057740 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057744 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x00057748 JAL
        S.R1 = 0x5774c
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x5773c] = 4

EsoDoom.AotBlocks[0x5774c] = function(S)
        -- 0x0005774c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00057750 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00057754 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00057758 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0005775c SLLI
        S.R15 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00057760 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x00057764 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00057768 SW
        S.mem[(S.R9 + (-4))] = S.R15
        -- 0x0005776c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00057770 BLT
        do local a = S.R21; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57724 else S.pc = 0x57774 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5774c] = 10

EsoDoom.AotBlocks[0x57774] = function(S)
        -- 0x00057774 BEQ
        if S.R8 == S.R0 then S.pc = 0x57794 else S.pc = 0x57778 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57774] = 1

EsoDoom.AotBlocks[0x57778] = function(S)
        -- 0x00057778 LW
        S.R15 = S.mem[(S.R20 + (8))] or 0
        -- 0x0005777c BGE
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x577c4 else S.pc = 0x57780 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57778] = 2

EsoDoom.AotBlocks[0x57780] = function(S)
        -- 0x00057780 SLLI
        S.R15 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x00057784 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x00057788 SW
        S.mem[(S.R15 + (20))] = S.R8
        -- 0x0005778c ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00057790 SW
        S.mem[(S.R20 + (16))] = S.R19
        -- 0x00057794 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00057798 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005779c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000577a0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000577a4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000577a8 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000577ac LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000577b0 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x000577b4 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000577b8 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000577bc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000577c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57780] = 17

EsoDoom.AotBlocks[0x57794] = function(S)
        -- 0x00057794 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00057798 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005779c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000577a0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000577a4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000577a8 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000577ac LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000577b0 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x000577b4 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000577b8 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000577bc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000577c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57794] = 12

EsoDoom.AotBlocks[0x577c4] = function(S)
        -- 0x000577c4 LW
        S.R11 = S.mem[(S.R20 + (4))] or 0
        -- 0x000577c8 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000577cc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000577d0 JAL
        S.R1 = 0x577d4
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x577c4] = 4

EsoDoom.AotBlocks[0x577d4] = function(S)
        -- 0x000577d4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000577d8 BEQ
        if S.R10 == S.R0 then S.pc = 0x5782c else S.pc = 0x577dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x577d4] = 2

EsoDoom.AotBlocks[0x577dc] = function(S)
        -- 0x000577dc LW
        S.R12 = S.mem[(S.R20 + (16))] or 0
        -- 0x000577e0 ADDI
        S.R11 = BitAnd((S.R20 + (12)), 0xFFFFFFFF)
        -- 0x000577e4 ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x000577e8 ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x000577ec SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x000577f0 JAL
        S.R1 = 0x577f4
        S.pc = 0x549a4
        return
end
EsoDoom.AotBlockInsnCounts[0x577dc] = 6

EsoDoom.AotBlocks[0x577f4] = function(S)
        -- 0x000577f4 LW
        S.R14 = S.mem[(S.R20 + (4))] or 0
        -- 0x000577f8 LW
        S.R15 = S.mem[(S.R23 + (68))] or 0
        -- 0x000577fc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00057800 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00057804 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057808 SW
        S.mem[(S.R20 + (0))] = S.R14
        -- 0x0005780c SW
        S.mem[(S.R15 + (0))] = S.R20
        -- 0x00057810 ADDI
        S.R20 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057814 SLLI
        S.R15 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x00057818 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0005781c SW
        S.mem[(S.R15 + (20))] = S.R8
        -- 0x00057820 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00057824 SW
        S.mem[(S.R20 + (16))] = S.R19
        -- 0x00057828 JAL
        S.pc = 0x57794
        return
end
EsoDoom.AotBlockInsnCounts[0x577f4] = 14

EsoDoom.AotBlocks[0x5782c] = function(S)
        -- 0x0005782c AUIPC
        S.R13 = 0x6a82c
        -- 0x00057830 ADDI
        S.R13 = BitAnd((S.R13 + (164)), 0xFFFFFFFF)
        -- 0x00057834 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057838 ADDI
        S.R11 = BitAnd((S.R0 + (186)), 0xFFFFFFFF)
        -- 0x0005783c AUIPC
        S.R10 = 0x6a83c
        -- 0x00057840 ADDI
        S.R10 = BitAnd((S.R10 + (552)), 0xFFFFFFFF)
        -- 0x00057844 JAL
        S.R1 = 0x57848
        S.pc = 0x5e334
        return
end
EsoDoom.AotBlockInsnCounts[0x5782c] = 7

EsoDoom.AotBlocks[0x57848] = function(S)
        -- 0x00057848 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005784c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00057850 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00057854 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00057858 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0005785c SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00057860 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00057864 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00057868 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005786c ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00057870 ADDI
        S.R20 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00057874 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057878 ADDI
        S.R21 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005787c ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057880 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5795c else S.pc = 0x57884 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57848] = 15

EsoDoom.AotBlocks[0x57884] = function(S)
        -- 0x00057884 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00057888 ADDI
        S.R10 = BitAnd((S.R13 + (8)), 0xFFFFFFFF)
        -- 0x0005788c JAL
        S.R1 = 0x57890
        S.pc = 0x63460
        return
end
EsoDoom.AotBlockInsnCounts[0x57884] = 3

EsoDoom.AotBlocks[0x57890] = function(S)
        -- 0x00057890 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057894 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057898 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005789c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000578a0 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57898 else S.pc = 0x578a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57890] = 5

EsoDoom.AotBlocks[0x57898] = function(S)
        -- 0x00057898 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005789c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000578a0 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57898 else S.pc = 0x578a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57898] = 3

EsoDoom.AotBlocks[0x578a4] = function(S)
        -- 0x000578a4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000578a8 JAL
        S.R1 = 0x578ac
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x578a4] = 2

EsoDoom.AotBlocks[0x578ac] = function(S)
        -- 0x000578ac ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000578b0 BEQ
        if S.R10 == S.R0 then S.pc = 0x57964 else S.pc = 0x578b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x578ac] = 2

EsoDoom.AotBlocks[0x578b4] = function(S)
        -- 0x000578b4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000578b8 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x000578bc SW
        S.mem[(S.R10 + (20))] = S.R8
        -- 0x000578c0 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000578c4 BGE
        do local a = S.R15; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57950 else S.pc = 0x578c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x578b4] = 5

EsoDoom.AotBlocks[0x578c8] = function(S)
        -- 0x000578c8 ADDI
        S.R8 = BitAnd((S.R21 + (9)), 0xFFFFFFFF)
        -- 0x000578cc ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000578d0 ADD
        S.R21 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x000578d4 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000578d8 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000578dc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000578e0 ADDI
        S.R13 = BitAnd((S.R13 + (-48)), 0xFFFFFFFF)
        -- 0x000578e4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000578e8 JAL
        S.R1 = 0x578ec
        S.pc = 0x576e0
        return
end
EsoDoom.AotBlockInsnCounts[0x578c8] = 9

EsoDoom.AotBlocks[0x578d4] = function(S)
        -- 0x000578d4 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000578d8 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000578dc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000578e0 ADDI
        S.R13 = BitAnd((S.R13 + (-48)), 0xFFFFFFFF)
        -- 0x000578e4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000578e8 JAL
        S.R1 = 0x578ec
        S.pc = 0x576e0
        return
end
EsoDoom.AotBlockInsnCounts[0x578d4] = 6

EsoDoom.AotBlocks[0x578ec] = function(S)
        -- 0x000578ec ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000578f0 BNE
        if S.R9 ~= S.R21 then S.pc = 0x578d4 else S.pc = 0x578f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x578ec] = 2

EsoDoom.AotBlocks[0x578f4] = function(S)
        -- 0x000578f4 ADD
        S.R8 = BitAnd((S.R8 + S.R20), 0xFFFFFFFF)
        -- 0x000578f8 ADDI
        S.R8 = BitAnd((S.R8 + (-8)), 0xFFFFFFFF)
        -- 0x000578fc BGE
        do local a = S.R20; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57928 else S.pc = 0x57900 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x578f4] = 3

EsoDoom.AotBlocks[0x578fc] = function(S)
        -- 0x000578fc BGE
        do local a = S.R20; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57928 else S.pc = 0x57900 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x578fc] = 1

EsoDoom.AotBlocks[0x57900] = function(S)
        -- 0x00057900 SUB
        S.R9 = BitAnd((S.R19 - S.R20), 0xFFFFFFFF)
        -- 0x00057904 ADD
        S.R9 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x00057908 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005790c ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00057910 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057914 ADDI
        S.R13 = BitAnd((S.R13 + (-48)), 0xFFFFFFFF)
        -- 0x00057918 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0005791c JAL
        S.R1 = 0x57920
        S.pc = 0x576e0
        return
end
EsoDoom.AotBlockInsnCounts[0x57900] = 8

EsoDoom.AotBlocks[0x57908] = function(S)
        -- 0x00057908 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005790c ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00057910 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057914 ADDI
        S.R13 = BitAnd((S.R13 + (-48)), 0xFFFFFFFF)
        -- 0x00057918 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0005791c JAL
        S.R1 = 0x57920
        S.pc = 0x576e0
        return
end
EsoDoom.AotBlockInsnCounts[0x57908] = 6

EsoDoom.AotBlocks[0x57920] = function(S)
        -- 0x00057920 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057924 BNE
        if S.R8 ~= S.R9 then S.pc = 0x57908 else S.pc = 0x57928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57920] = 2

EsoDoom.AotBlocks[0x57928] = function(S)
        -- 0x00057928 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005792c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00057930 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00057934 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00057938 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005793c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057940 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057944 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057948 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005794c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57928] = 10

EsoDoom.AotBlocks[0x57950] = function(S)
        -- 0x00057950 ADDI
        S.R8 = BitAnd((S.R21 + (10)), 0xFFFFFFFF)
        -- 0x00057954 ADDI
        S.R20 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00057958 JAL
        S.pc = 0x578fc
        return
end
EsoDoom.AotBlockInsnCounts[0x57950] = 3

EsoDoom.AotBlocks[0x5795c] = function(S)
        -- 0x0005795c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057960 JAL
        S.pc = 0x578a4
        return
end
EsoDoom.AotBlockInsnCounts[0x5795c] = 2

EsoDoom.AotBlocks[0x57964] = function(S)
        -- 0x00057964 AUIPC
        S.R13 = 0x6a964
        -- 0x00057968 ADDI
        S.R13 = BitAnd((S.R13 + (-148)), 0xFFFFFFFF)
        -- 0x0005796c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057970 ADDI
        S.R11 = BitAnd((S.R0 + (211)), 0xFFFFFFFF)
        -- 0x00057974 AUIPC
        S.R10 = 0x6a974
        -- 0x00057978 ADDI
        S.R10 = BitAnd((S.R10 + (240)), 0xFFFFFFFF)
        -- 0x0005797c JAL
        S.R1 = 0x57980
        S.pc = 0x5e334
        return
end
EsoDoom.AotBlockInsnCounts[0x57964] = 7

EsoDoom.AotBlocks[0x57980] = function(S)
        -- 0x00057980 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057984 LUI
        S.R14 = 0x10000
        -- 0x00057988 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005798c BGEU
        if S.R15 >= S.R14 then S.pc = 0x57998 else S.pc = 0x57990 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57980] = 4

EsoDoom.AotBlocks[0x57990] = function(S)
        -- 0x00057990 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00057994 ADDI
        S.R10 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00057998 LUI
        S.R14 = 0x1000000
        -- 0x0005799c BGEU
        if S.R15 >= S.R14 then S.pc = 0x579a8 else S.pc = 0x579a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57990] = 4

EsoDoom.AotBlocks[0x57998] = function(S)
        -- 0x00057998 LUI
        S.R14 = 0x1000000
        -- 0x0005799c BGEU
        if S.R15 >= S.R14 then S.pc = 0x579a8 else S.pc = 0x579a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57998] = 2

EsoDoom.AotBlocks[0x579a0] = function(S)
        -- 0x000579a0 ADDI
        S.R10 = BitAnd((S.R10 + (8)), 0xFFFFFFFF)
        -- 0x000579a4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000579a8 LUI
        S.R14 = 0x10000000
        -- 0x000579ac BLTU
        if S.R15 < S.R14 then S.pc = 0x579c8 else S.pc = 0x579b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579a0] = 4

EsoDoom.AotBlocks[0x579a8] = function(S)
        -- 0x000579a8 LUI
        S.R14 = 0x10000000
        -- 0x000579ac BLTU
        if S.R15 < S.R14 then S.pc = 0x579c8 else S.pc = 0x579b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579a8] = 2

EsoDoom.AotBlocks[0x579b0] = function(S)
        -- 0x000579b0 LUI
        S.R14 = 0x40000000
        -- 0x000579b4 BGEU
        if S.R15 >= S.R14 then S.pc = 0x579f0 else S.pc = 0x579b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579b0] = 2

EsoDoom.AotBlocks[0x579b8] = function(S)
        -- 0x000579b8 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000579bc BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57a04 else S.pc = 0x579c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x579b8] = 2

EsoDoom.AotBlocks[0x579c0] = function(S)
        -- 0x000579c0 ADDI
        S.R10 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x000579c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579c0] = 2

EsoDoom.AotBlocks[0x579c8] = function(S)
        -- 0x000579c8 SLLI
        S.R14 = BitAnd((S.R15 * 16), 0xFFFFFFFF)
        -- 0x000579cc LUI
        S.R13 = 0x40000000
        -- 0x000579d0 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x000579d4 BGEU
        if S.R14 >= S.R13 then S.pc = 0x579f4 else S.pc = 0x579d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579c8] = 4

EsoDoom.AotBlocks[0x579d8] = function(S)
        -- 0x000579d8 SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x000579dc BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57a04 else S.pc = 0x579e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x579d8] = 2

EsoDoom.AotBlocks[0x579e0] = function(S)
        -- 0x000579e0 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000579e4 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x579c0 else S.pc = 0x579e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x579e0] = 2

EsoDoom.AotBlocks[0x579e8] = function(S)
        -- 0x000579e8 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000579ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579e8] = 2

EsoDoom.AotBlocks[0x579f0] = function(S)
        -- 0x000579f0 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000579f4 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x000579f8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000579fc ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00057a00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579f0] = 5

EsoDoom.AotBlocks[0x579f4] = function(S)
        -- 0x000579f4 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x000579f8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000579fc ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00057a00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579f4] = 4

EsoDoom.AotBlocks[0x57a04] = function(S)
        -- 0x00057a04 ADDI
        S.R10 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x00057a08 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a04] = 2

EsoDoom.AotBlocks[0x57a0c] = function(S)
        -- 0x00057a0c LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00057a10 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00057a14 BEQ
        if S.R14 == S.R0 then S.pc = 0x57a40 else S.pc = 0x57a18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a0c] = 3

EsoDoom.AotBlocks[0x57a18] = function(S)
        -- 0x00057a18 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00057a1c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057a20 BNE
        if S.R13 ~= S.R0 then S.pc = 0x57a38 else S.pc = 0x57a24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a18] = 3

EsoDoom.AotBlocks[0x57a24] = function(S)
        -- 0x00057a24 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x00057a28 BEQ
        if S.R14 == S.R0 then S.pc = 0x57ae4 else S.pc = 0x57a2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a24] = 2

EsoDoom.AotBlocks[0x57a2c] = function(S)
        -- 0x00057a2c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00057a30 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057a34 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057a38 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057a3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a2c] = 5

EsoDoom.AotBlocks[0x57a38] = function(S)
        -- 0x00057a38 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057a3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a38] = 2

EsoDoom.AotBlocks[0x57a40] = function(S)
        -- 0x00057a40 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00057a44 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00057a48 BNE
        if S.R14 ~= S.R0 then S.pc = 0x57a90 else S.pc = 0x57a4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a40] = 3

EsoDoom.AotBlocks[0x57a4c] = function(S)
        -- 0x00057a4c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00057a50 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00057a54 ADDI
        S.R14 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00057a58 BNE
        if S.R13 ~= S.R0 then S.pc = 0x57a64 else S.pc = 0x57a5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a4c] = 4

EsoDoom.AotBlocks[0x57a5c] = function(S)
        -- 0x00057a5c ADDI
        S.R14 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00057a60 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00057a64 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00057a68 BEQ
        if S.R13 == S.R0 then S.pc = 0x57acc else S.pc = 0x57a6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a5c] = 4

EsoDoom.AotBlocks[0x57a64] = function(S)
        -- 0x00057a64 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00057a68 BEQ
        if S.R13 == S.R0 then S.pc = 0x57acc else S.pc = 0x57a6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a64] = 2

EsoDoom.AotBlocks[0x57a6c] = function(S)
        -- 0x00057a6c ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00057a70 BEQ
        if S.R13 == S.R0 then S.pc = 0x57ab0 else S.pc = 0x57a74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a6c] = 2

EsoDoom.AotBlocks[0x57a74] = function(S)
        -- 0x00057a74 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00057a78 BNE
        if S.R13 ~= S.R0 then S.pc = 0x57a84 else S.pc = 0x57a7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a74] = 2

EsoDoom.AotBlocks[0x57a7c] = function(S)
        -- 0x00057a7c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00057a80 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00057a84 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057a88 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057a8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a7c] = 5

EsoDoom.AotBlocks[0x57a84] = function(S)
        -- 0x00057a84 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057a88 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057a8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a84] = 3

EsoDoom.AotBlocks[0x57a88] = function(S)
        -- 0x00057a88 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057a8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a88] = 2

EsoDoom.AotBlocks[0x57a90] = function(S)
        -- 0x00057a90 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00057a94 BEQ
        if S.R14 == S.R0 then S.pc = 0x57ad8 else S.pc = 0x57a98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a90] = 2

EsoDoom.AotBlocks[0x57a98] = function(S)
        -- 0x00057a98 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00057a9c BNE
        if S.R14 ~= S.R0 then S.pc = 0x57b08 else S.pc = 0x57aa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a98] = 2

EsoDoom.AotBlocks[0x57aa0] = function(S)
        -- 0x00057aa0 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00057aa4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00057aa8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00057aac BNE
        if S.R13 ~= S.R0 then S.pc = 0x57a74 else S.pc = 0x57ab0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57aa0] = 4

EsoDoom.AotBlocks[0x57aa8] = function(S)
        -- 0x00057aa8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00057aac BNE
        if S.R13 ~= S.R0 then S.pc = 0x57a74 else S.pc = 0x57ab0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57aa8] = 2

EsoDoom.AotBlocks[0x57ab0] = function(S)
        -- 0x00057ab0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00057ab4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x00057ab8 BEQ
        if S.R12 == S.R0 then S.pc = 0x57af8 else S.pc = 0x57abc end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ab0] = 3

EsoDoom.AotBlocks[0x57abc] = function(S)
        -- 0x00057abc ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00057ac0 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x00057ac4 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057ac8 JAL
        S.pc = 0x57a88
        return
end
EsoDoom.AotBlockInsnCounts[0x57abc] = 4

EsoDoom.AotBlocks[0x57acc] = function(S)
        -- 0x00057acc ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00057ad0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00057ad4 JAL
        S.pc = 0x57aa8
        return
end
EsoDoom.AotBlockInsnCounts[0x57acc] = 3

EsoDoom.AotBlocks[0x57ad8] = function(S)
        -- 0x00057ad8 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00057adc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00057ae0 JAL
        S.pc = 0x57a64
        return
end
EsoDoom.AotBlockInsnCounts[0x57ad8] = 3

EsoDoom.AotBlocks[0x57ae4] = function(S)
        -- 0x00057ae4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00057ae8 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00057aec SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057af0 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057af4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ae4] = 5

EsoDoom.AotBlocks[0x57af8] = function(S)
        -- 0x00057af8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00057afc BNE
        if S.R15 ~= S.R0 then S.pc = 0x57b18 else S.pc = 0x57b00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57af8] = 2

EsoDoom.AotBlocks[0x57b00] = function(S)
        -- 0x00057b00 ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00057b04 JAL
        S.pc = 0x57a38
        return
end
EsoDoom.AotBlockInsnCounts[0x57b00] = 2

EsoDoom.AotBlocks[0x57b08] = function(S)
        -- 0x00057b08 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00057b0c ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00057b10 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057b14 JAL
        S.pc = 0x57a88
        return
end
EsoDoom.AotBlockInsnCounts[0x57b08] = 4

EsoDoom.AotBlocks[0x57b18] = function(S)
        -- 0x00057b18 ADDI
        S.R14 = BitAnd((S.R14 + (3)), 0xFFFFFFFF)
        -- 0x00057b1c SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057b20 JAL
        S.pc = 0x57a88
        return
end
EsoDoom.AotBlockInsnCounts[0x57b18] = 3

EsoDoom.AotBlocks[0x57b24] = function(S)
        -- 0x00057b24 LW
        S.R15 = S.mem[(S.R10 + (68))] or 0
        -- 0x00057b28 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00057b2c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00057b30 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057b34 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057b38 BEQ
        if S.R15 == S.R0 then S.pc = 0x57b68 else S.pc = 0x57b3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57b24] = 6

EsoDoom.AotBlocks[0x57b3c] = function(S)
        -- 0x00057b3c LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x00057b40 BEQ
        if S.R10 == S.R0 then S.pc = 0x57bac else S.pc = 0x57b44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57b3c] = 2

EsoDoom.AotBlocks[0x57b44] = function(S)
        -- 0x00057b44 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00057b48 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00057b4c SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00057b50 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057b54 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x00057b58 SW
        S.mem[(S.R10 + (20))] = S.R13
        -- 0x00057b5c SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00057b60 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057b64 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57b44] = 9

EsoDoom.AotBlocks[0x57b68] = function(S)
        -- 0x00057b68 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00057b6c ADDI
        S.R12 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x00057b70 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00057b74 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00057b78 JAL
        S.R1 = 0x57b7c
        S.pc = 0x4bb54
        return
end
EsoDoom.AotBlockInsnCounts[0x57b68] = 5

EsoDoom.AotBlocks[0x57b7c] = function(S)
        -- 0x00057b7c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057b80 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057b84 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057b88 SW
        S.mem[(S.R14 + (68))] = S.R10
        -- 0x00057b8c BNE
        if S.R10 ~= S.R0 then S.pc = 0x57b3c else S.pc = 0x57b90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57b7c] = 5

EsoDoom.AotBlocks[0x57b90] = function(S)
        -- 0x00057b90 AUIPC
        S.R13 = 0x6ab90
        -- 0x00057b94 ADDI
        S.R13 = BitAnd((S.R13 + (-704)), 0xFFFFFFFF)
        -- 0x00057b98 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057b9c ADDI
        S.R11 = BitAnd((S.R0 + (325)), 0xFFFFFFFF)
        -- 0x00057ba0 AUIPC
        S.R10 = 0x6aba0
        -- 0x00057ba4 ADDI
        S.R10 = BitAnd((S.R10 + (-316)), 0xFFFFFFFF)
        -- 0x00057ba8 JAL
        S.R1 = 0x57bac
        S.pc = 0x5e334
        return
end
EsoDoom.AotBlockInsnCounts[0x57b90] = 7

EsoDoom.AotBlocks[0x57bac] = function(S)
        -- 0x00057bac ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057bb0 ADDI
        S.R12 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x00057bb4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057bb8 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00057bbc JAL
        S.R1 = 0x57bc0
        S.pc = 0x4bb54
        return
end
EsoDoom.AotBlockInsnCounts[0x57bac] = 5

EsoDoom.AotBlocks[0x57bc0] = function(S)
        -- 0x00057bc0 BEQ
        if S.R10 == S.R0 then S.pc = 0x57b90 else S.pc = 0x57bc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57bc0] = 1

EsoDoom.AotBlocks[0x57bc4] = function(S)
        -- 0x00057bc4 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057bc8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00057bcc ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00057bd0 SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x00057bd4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057bd8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057bdc SW
        S.mem[(S.R10 + (4))] = S.R14
        -- 0x00057be0 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x00057be4 SW
        S.mem[(S.R10 + (20))] = S.R13
        -- 0x00057be8 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00057bec ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057bf0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57bc4] = 12

EsoDoom.AotBlocks[0x57bf4] = function(S)
        -- 0x00057bf4 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00057bf8 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00057bfc SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00057c00 LW
        S.R18 = S.mem[(S.R12 + (16))] or 0
        -- 0x00057c04 LW
        S.R23 = S.mem[(S.R11 + (16))] or 0
        -- 0x00057c08 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00057c0c SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00057c10 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00057c14 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00057c18 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057c1c ADDI
        S.R24 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00057c20 BLT
        do local a = S.R23; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57c38 else S.pc = 0x57c24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57bf4] = 12

EsoDoom.AotBlocks[0x57c24] = function(S)
        -- 0x00057c24 ADDI
        S.R14 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057c28 ADDI
        S.R24 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057c2c ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00057c30 ADDI
        S.R19 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00057c34 ADDI
        S.R23 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057c38 LW
        S.R15 = S.mem[(S.R24 + (8))] or 0
        -- 0x00057c3c LW
        S.R11 = S.mem[(S.R24 + (4))] or 0
        -- 0x00057c40 ADD
        S.R22 = BitAnd((S.R18 + S.R23), 0xFFFFFFFF)
        -- 0x00057c44 SLT
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x00057c48 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00057c4c JAL
        S.R1 = 0x57c50
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x57c24] = 11

EsoDoom.AotBlocks[0x57c38] = function(S)
        -- 0x00057c38 LW
        S.R15 = S.mem[(S.R24 + (8))] or 0
        -- 0x00057c3c LW
        S.R11 = S.mem[(S.R24 + (4))] or 0
        -- 0x00057c40 ADD
        S.R22 = BitAnd((S.R18 + S.R23), 0xFFFFFFFF)
        -- 0x00057c44 SLT
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x00057c48 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00057c4c JAL
        S.R1 = 0x57c50
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x57c38] = 6

EsoDoom.AotBlocks[0x57c50] = function(S)
        -- 0x00057c50 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00057c54 BEQ
        if S.R10 == S.R0 then S.pc = 0x57e98 else S.pc = 0x57c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57c50] = 2

EsoDoom.AotBlocks[0x57c58] = function(S)
        -- 0x00057c58 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057c5c SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00057c60 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00057c64 SLLI
        S.R20 = BitAnd((S.R22 * 4), 0xFFFFFFFF)
        -- 0x00057c68 ADDI
        S.R21 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00057c6c ADD
        S.R20 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x00057c70 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00057c74 BGEU
        if S.R21 >= S.R20 then S.pc = 0x57c84 else S.pc = 0x57c78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57c58] = 8

EsoDoom.AotBlocks[0x57c78] = function(S)
        -- 0x00057c78 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00057c7c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057c80 BLTU
        if S.R15 < S.R20 then S.pc = 0x57c78 else S.pc = 0x57c84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57c78] = 3

EsoDoom.AotBlocks[0x57c84] = function(S)
        -- 0x00057c84 ADDI
        S.R19 = BitAnd((S.R19 + (20)), 0xFFFFFFFF)
        -- 0x00057c88 SLLI
        S.R23 = BitAnd((S.R23 * 4), 0xFFFFFFFF)
        -- 0x00057c8c ADD
        S.R23 = BitAnd((S.R19 + S.R23), 0xFFFFFFFF)
        -- 0x00057c90 BGEU
        if S.R19 >= S.R23 then S.pc = 0x57e48 else S.pc = 0x57c94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57c84] = 4

EsoDoom.AotBlocks[0x57c94] = function(S)
        -- 0x00057c94 ADDI
        S.R15 = BitAnd((S.R24 + (20)), 0xFFFFFFFF)
        -- 0x00057c98 SLLI
        S.R18 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00057c9c ADD
        S.R18 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00057ca0 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00057ca4 ADDI
        S.R25 = BitAnd((S.R24 + (21)), 0xFFFFFFFF)
        -- 0x00057ca8 SLTU
        S.R25 = (S.R18 < S.R25) and 1 or 0
        -- 0x00057cac SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x00057cb0 SUB
        S.R24 = BitAnd((S.R18 - S.R24), 0xFFFFFFFF)
        -- 0x00057cb4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R25, 0x1), 0xFFFFFFFF)
        -- 0x00057cb8 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00057cbc ADDI
        S.R15 = BitAnd((S.R24 + (-21)), 0xFFFFFFFF)
        -- 0x00057cc0 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00057cc4 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00057cc8 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00057ccc SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00057cd0 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00057cd4 JAL
        S.pc = 0x57cec
        return
end
EsoDoom.AotBlockInsnCounts[0x57c94] = 17

EsoDoom.AotBlocks[0x57cd8] = function(S)
        -- 0x00057cd8 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00057cdc BNE
        if S.R9 ~= S.R0 then S.pc = 0x57d98 else S.pc = 0x57ce0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57cd8] = 2

EsoDoom.AotBlocks[0x57ce0] = function(S)
        -- 0x00057ce0 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x00057ce4 ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x00057ce8 BGEU
        if S.R19 >= S.R23 then S.pc = 0x57e34 else S.pc = 0x57cec end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ce0] = 3

EsoDoom.AotBlocks[0x57cec] = function(S)
        -- 0x00057cec LW
        S.R9 = S.mem[(S.R19 + (0))] or 0
        -- 0x00057cf0 SLLI
        S.R8 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00057cf4 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00057cf8 BEQ
        if S.R8 == S.R0 then S.pc = 0x57cd8 else S.pc = 0x57cfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x57cec] = 4

EsoDoom.AotBlocks[0x57cfc] = function(S)
        -- 0x00057cfc LW
        S.R25 = S.mem[(S.R2 + (0))] or 0
        -- 0x00057d00 ADDI
        S.R26 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00057d04 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057d08 LW
        S.R27 = S.mem[(S.R25 + (0))] or 0
        -- 0x00057d0c LW
        S.R9 = S.mem[(S.R26 + (0))] or 0
        -- 0x00057d10 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00057d14 SLLI
        S.R10 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00057d18 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00057d1c JAL
        S.R1 = 0x57d20
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x57cfc] = 9

EsoDoom.AotBlocks[0x57d08] = function(S)
        -- 0x00057d08 LW
        S.R27 = S.mem[(S.R25 + (0))] or 0
        -- 0x00057d0c LW
        S.R9 = S.mem[(S.R26 + (0))] or 0
        -- 0x00057d10 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00057d14 SLLI
        S.R10 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00057d18 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00057d1c JAL
        S.R1 = 0x57d20
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x57d08] = 6

EsoDoom.AotBlocks[0x57d20] = function(S)
        -- 0x00057d20 SLLI
        S.R17 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00057d24 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R17, 16), 0xFFFFFFFF)
        -- 0x00057d28 ADD
        S.R14 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00057d2c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00057d30 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00057d34 ADD
        S.R24 = BitAnd((S.R14 + S.R24), 0xFFFFFFFF)
        -- 0x00057d38 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00057d3c JAL
        S.R1 = 0x57d40
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x57d20] = 8

EsoDoom.AotBlocks[0x57d40] = function(S)
        -- 0x00057d40 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R24, 16), 0xFFFFFFFF)
        -- 0x00057d44 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00057d48 SLLI
        S.R15 = BitAnd((S.R24 * 65536), 0xFFFFFFFF)
        -- 0x00057d4c ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00057d50 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00057d54 SLLI
        S.R14 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00057d58 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00057d5c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00057d60 ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x00057d64 SW
        S.mem[(S.R26 + (-4))] = S.R15
        -- 0x00057d68 SRLI
        S.R24 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00057d6c BLTU
        if S.R25 < S.R18 then S.pc = 0x57d08 else S.pc = 0x57d70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57d40] = 12

EsoDoom.AotBlocks[0x57d70] = function(S)
        -- 0x00057d70 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057d74 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057d78 BEQ
        if S.R15 == S.R0 then S.pc = 0x57d84 else S.pc = 0x57d7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57d70] = 3

EsoDoom.AotBlocks[0x57d7c] = function(S)
        -- 0x00057d7c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057d80 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xfffffffc)
        -- 0x00057d84 ADD
        S.R14 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x00057d88 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x00057d8c LW
        S.R9 = S.mem[(S.R19 + (0))] or 0
        -- 0x00057d90 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00057d94 BEQ
        if S.R9 == S.R0 then S.pc = 0x57ce0 else S.pc = 0x57d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57d7c] = 7

EsoDoom.AotBlocks[0x57d84] = function(S)
        -- 0x00057d84 ADD
        S.R14 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x00057d88 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x00057d8c LW
        S.R9 = S.mem[(S.R19 + (0))] or 0
        -- 0x00057d90 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00057d94 BEQ
        if S.R9 == S.R0 then S.pc = 0x57ce0 else S.pc = 0x57d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57d84] = 5

EsoDoom.AotBlocks[0x57d98] = function(S)
        -- 0x00057d98 LW
        S.R24 = S.mem[(S.R21 + (0))] or 0
        -- 0x00057d9c LW
        S.R25 = S.mem[(S.R2 + (0))] or 0
        -- 0x00057da0 ADDI
        S.R26 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00057da4 ADDI
        S.R8 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00057da8 ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057dac LHU
        do local a = S.R25 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x00057db0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057db4 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00057db8 JAL
        S.R1 = 0x57dbc
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x57d98] = 9

EsoDoom.AotBlocks[0x57dac] = function(S)
        -- 0x00057dac LHU
        do local a = S.R25 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x00057db0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057db4 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00057db8 JAL
        S.R1 = 0x57dbc
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x57dac] = 4

EsoDoom.AotBlocks[0x57dbc] = function(S)
        -- 0x00057dbc ADD
        S.R14 = BitAnd((S.R10 + S.R27), 0xFFFFFFFF)
        -- 0x00057dc0 ADD
        S.R27 = BitAnd((S.R14 + S.R8), 0xFFFFFFFF)
        -- 0x00057dc4 SLLI
        S.R15 = BitAnd((S.R24 * 65536), 0xFFFFFFFF)
        -- 0x00057dc8 SLLI
        S.R11 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00057dcc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00057dd0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00057dd4 SW
        S.mem[(S.R26 + (0))] = S.R15
        -- 0x00057dd8 LHU
        do local a = S.R25 + (2); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x00057ddc LW
        S.R8 = S.mem[(S.R26 + (4))] or 0
        -- 0x00057de0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057de4 JAL
        S.R1 = 0x57de8
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x57dbc] = 11

EsoDoom.AotBlocks[0x57de8] = function(S)
        -- 0x00057de8 SLLI
        S.R15 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00057dec SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00057df0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00057df4 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00057df8 ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x00057dfc ADD
        S.R24 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00057e00 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00057e04 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R24, 16), 0xFFFFFFFF)
        -- 0x00057e08 BLTU
        if S.R25 < S.R18 then S.pc = 0x57dac else S.pc = 0x57e0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57de8] = 9

EsoDoom.AotBlocks[0x57e0c] = function(S)
        -- 0x00057e0c LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057e10 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057e14 BEQ
        if S.R15 == S.R0 then S.pc = 0x57e20 else S.pc = 0x57e18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e0c] = 3

EsoDoom.AotBlocks[0x57e18] = function(S)
        -- 0x00057e18 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057e1c ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xfffffffc)
        -- 0x00057e20 ADD
        S.R14 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x00057e24 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x00057e28 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x00057e2c ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x00057e30 BLTU
        if S.R19 < S.R23 then S.pc = 0x57cec else S.pc = 0x57e34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e18] = 7

EsoDoom.AotBlocks[0x57e20] = function(S)
        -- 0x00057e20 ADD
        S.R14 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x00057e24 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x00057e28 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x00057e2c ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x00057e30 BLTU
        if S.R19 < S.R23 then S.pc = 0x57cec else S.pc = 0x57e34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e20] = 5

EsoDoom.AotBlocks[0x57e34] = function(S)
        -- 0x00057e34 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00057e38 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00057e3c LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00057e40 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00057e44 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00057e48 BLT
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57e58 else S.pc = 0x57e4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e34] = 6

EsoDoom.AotBlocks[0x57e48] = function(S)
        -- 0x00057e48 BLT
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57e58 else S.pc = 0x57e4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e48] = 1

EsoDoom.AotBlocks[0x57e4c] = function(S)
        -- 0x00057e4c JAL
        S.pc = 0x57e64
        return
end
EsoDoom.AotBlockInsnCounts[0x57e4c] = 1

EsoDoom.AotBlocks[0x57e50] = function(S)
        -- 0x00057e50 ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00057e54 BEQ
        if S.R22 == S.R0 then S.pc = 0x57e64 else S.pc = 0x57e58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e50] = 2

EsoDoom.AotBlocks[0x57e58] = function(S)
        -- 0x00057e58 LW
        S.R15 = S.mem[(S.R20 + (-4))] or 0
        -- 0x00057e5c ADDI
        S.R20 = BitAnd((S.R20 + (-4)), 0xFFFFFFFF)
        -- 0x00057e60 BEQ
        if S.R15 == S.R0 then S.pc = 0x57e50 else S.pc = 0x57e64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e58] = 3

EsoDoom.AotBlocks[0x57e64] = function(S)
        -- 0x00057e64 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057e68 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00057e6c LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00057e70 SW
        S.mem[(S.R15 + (16))] = S.R22
        -- 0x00057e74 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00057e78 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00057e7c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00057e80 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00057e84 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00057e88 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00057e8c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00057e90 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00057e94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e64] = 13

EsoDoom.AotBlocks[0x57e98] = function(S)
        -- 0x00057e98 AUIPC
        S.R13 = 0x6ae98
        -- 0x00057e9c ADDI
        S.R13 = BitAnd((S.R13 + (-1480)), 0xFFFFFFFF)
        -- 0x00057ea0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057ea4 ADDI
        S.R11 = BitAnd((S.R0 + (354)), 0xFFFFFFFF)
        -- 0x00057ea8 AUIPC
        S.R10 = 0x6aea8
        -- 0x00057eac ADDI
        S.R10 = BitAnd((S.R10 + (-1092)), 0xFFFFFFFF)
        -- 0x00057eb0 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00057eb4 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00057eb8 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00057ebc SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00057ec0 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00057ec4 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00057ec8 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00057ecc JAL
        S.R1 = 0x57ed0
        S.pc = 0x5e334
        return
end
EsoDoom.AotBlockInsnCounts[0x57e98] = 14

EsoDoom.AotBlocks[0x57ed0] = function(S)
        -- 0x00057ed0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00057ed4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00057ed8 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00057edc SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00057ee0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00057ee4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0x3)
        -- 0x00057ee8 ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00057eec ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057ef0 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057ef4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x57fc8 else S.pc = 0x57ef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ed0] = 10

EsoDoom.AotBlocks[0x57ef8] = function(S)
        -- 0x00057ef8 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00057efc BEQ
        if S.R8 == S.R0 then S.pc = 0x57fac else S.pc = 0x57f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ef8] = 2

EsoDoom.AotBlocks[0x57f00] = function(S)
        -- 0x00057f00 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00057f04 LW
        S.R9 = S.mem[(S.R19 + (64))] or 0
        -- 0x00057f08 BEQ
        if S.R9 == S.R0 then S.pc = 0x57ff0 else S.pc = 0x57f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f00] = 3

EsoDoom.AotBlocks[0x57f0c] = function(S)
        -- 0x00057f0c ANDI
        S.R15 = EsoDoom.BitAnd(S.R8, 0x1)
        -- 0x00057f10 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x00057f14 BNE
        if S.R15 ~= S.R0 then S.pc = 0x57f30 else S.pc = 0x57f18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f0c] = 3

EsoDoom.AotBlocks[0x57f18] = function(S)
        -- 0x00057f18 LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x00057f1c BEQ
        if S.R10 == S.R0 then S.pc = 0x57f70 else S.pc = 0x57f20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f18] = 2

EsoDoom.AotBlocks[0x57f20] = function(S)
        -- 0x00057f20 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057f24 ANDI
        S.R15 = EsoDoom.BitAnd(S.R8, 0x1)
        -- 0x00057f28 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x00057f2c BEQ
        if S.R15 == S.R0 then S.pc = 0x57f18 else S.pc = 0x57f30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f20] = 4

EsoDoom.AotBlocks[0x57f24] = function(S)
        -- 0x00057f24 ANDI
        S.R15 = EsoDoom.BitAnd(S.R8, 0x1)
        -- 0x00057f28 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x00057f2c BEQ
        if S.R15 == S.R0 then S.pc = 0x57f18 else S.pc = 0x57f30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f24] = 3

EsoDoom.AotBlocks[0x57f30] = function(S)
        -- 0x00057f30 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057f34 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057f38 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057f3c JAL
        S.R1 = 0x57f40
        S.pc = 0x57bf4
        return
end
EsoDoom.AotBlockInsnCounts[0x57f30] = 4

EsoDoom.AotBlocks[0x57f40] = function(S)
        -- 0x00057f40 BEQ
        if S.R18 == S.R0 then S.pc = 0x57f60 else S.pc = 0x57f44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f40] = 1

EsoDoom.AotBlocks[0x57f44] = function(S)
        -- 0x00057f44 LW
        S.R14 = S.mem[(S.R18 + (4))] or 0
        -- 0x00057f48 LW
        S.R15 = S.mem[(S.R19 + (68))] or 0
        -- 0x00057f4c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00057f50 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00057f54 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057f58 SW
        S.mem[(S.R18 + (0))] = S.R14
        -- 0x00057f5c SW
        S.mem[(S.R15 + (0))] = S.R18
        -- 0x00057f60 BEQ
        if S.R8 == S.R0 then S.pc = 0x57f90 else S.pc = 0x57f64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f44] = 8

EsoDoom.AotBlocks[0x57f60] = function(S)
        -- 0x00057f60 BEQ
        if S.R8 == S.R0 then S.pc = 0x57f90 else S.pc = 0x57f64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f60] = 1

EsoDoom.AotBlocks[0x57f64] = function(S)
        -- 0x00057f64 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057f68 LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x00057f6c BNE
        if S.R10 ~= S.R0 then S.pc = 0x57f20 else S.pc = 0x57f70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f64] = 3

EsoDoom.AotBlocks[0x57f70] = function(S)
        -- 0x00057f70 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057f74 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057f78 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057f7c JAL
        S.R1 = 0x57f80
        S.pc = 0x57bf4
        return
end
EsoDoom.AotBlockInsnCounts[0x57f70] = 4

EsoDoom.AotBlocks[0x57f80] = function(S)
        -- 0x00057f80 SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x00057f84 SW
        S.mem[(S.R10 + (0))] = S.R0
        -- 0x00057f88 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057f8c JAL
        S.pc = 0x57f24
        return
end
EsoDoom.AotBlockInsnCounts[0x57f80] = 4

EsoDoom.AotBlocks[0x57f90] = function(S)
        -- 0x00057f90 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00057f94 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00057f98 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00057f9c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00057fa0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057fa4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057fa8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f90] = 7

EsoDoom.AotBlocks[0x57fac] = function(S)
        -- 0x00057fac LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00057fb0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00057fb4 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057fb8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057fbc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00057fc0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057fc4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57fac] = 7

EsoDoom.AotBlocks[0x57fc8] = function(S)
        -- 0x00057fc8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00057fcc AUIPC
        S.R14 = 0x47cfcc
        -- 0x00057fd0 ADDI
        S.R14 = BitAnd((S.R14 + (-1476)), 0xFFFFFFFF)
        -- 0x00057fd4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00057fd8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00057fdc LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057fe0 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057fe4 JAL
        S.R1 = 0x57fe8
        S.pc = 0x576e0
        return
end
EsoDoom.AotBlockInsnCounts[0x57fc8] = 8

EsoDoom.AotBlocks[0x57fe8] = function(S)
        -- 0x00057fe8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057fec JAL
        S.pc = 0x57ef8
        return
end
EsoDoom.AotBlockInsnCounts[0x57fe8] = 2

EsoDoom.AotBlocks[0x57ff0] = function(S)
        -- 0x00057ff0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057ff4 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057ff8 JAL
        S.R1 = 0x57ffc
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x57ff0] = 3

EsoDoom.AotBlocks[0x57ff4] = function(S)
        -- 0x00057ff4 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057ff8 JAL
        S.R1 = 0x57ffc
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x57ff4] = 2

EsoDoom.AotBlocks[0x57ffc] = function(S)
        -- 0x00057ffc ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00058000 BEQ
        if S.R10 == S.R0 then S.pc = 0x58020 else S.pc = 0x58004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ffc] = 2

EsoDoom.AotBlocks[0x58000] = function(S)
        -- 0x00058000 BEQ
        if S.R10 == S.R0 then S.pc = 0x58020 else S.pc = 0x58004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58000] = 1

EsoDoom.AotBlocks[0x58004] = function(S)
        -- 0x00058004 ADDI
        S.R14 = BitAnd((S.R0 + (625)), 0xFFFFFFFF)
        -- 0x00058008 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005800c SW
        S.mem[(S.R10 + (20))] = S.R14
        -- 0x00058010 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00058014 SW
        S.mem[(S.R19 + (64))] = S.R10
        -- 0x00058018 SW
        S.mem[(S.R10 + (0))] = S.R0
        -- 0x0005801c JAL
        S.pc = 0x57f0c
        return
end
EsoDoom.AotBlockInsnCounts[0x58004] = 7

EsoDoom.AotBlocks[0x58020] = function(S)
        -- 0x00058020 AUIPC
        S.R13 = 0x6b020
        -- 0x00058024 ADDI
        S.R13 = BitAnd((S.R13 + (-1872)), 0xFFFFFFFF)
        -- 0x00058028 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005802c ADDI
        S.R11 = BitAnd((S.R0 + (325)), 0xFFFFFFFF)
        -- 0x00058030 AUIPC
        S.R10 = 0x6b030
        -- 0x00058034 ADDI
        S.R10 = BitAnd((S.R10 + (-1484)), 0xFFFFFFFF)
        -- 0x00058038 JAL
        S.R1 = 0x5803c
        S.pc = 0x5e334
        return
end
EsoDoom.AotBlockInsnCounts[0x58020] = 7

EsoDoom.AotBlocks[0x5803c] = function(S)
        -- 0x0005803c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00058040 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00058044 LW
        S.R18 = S.mem[(S.R11 + (16))] or 0
        -- 0x00058048 LW
        S.R15 = S.mem[(S.R11 + (8))] or 0
        -- 0x0005804c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00058050 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 5), 0xFFFFFFFF)
        -- 0x00058054 ADD
        S.R18 = BitAnd((S.R20 + S.R18), 0xFFFFFFFF)
        -- 0x00058058 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0005805c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00058060 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00058064 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00058068 ADDI
        S.R8 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0005806c ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00058070 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00058074 LW
        S.R11 = S.mem[(S.R11 + (4))] or 0
        -- 0x00058078 BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58088 else S.pc = 0x5807c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5803c] = 16

EsoDoom.AotBlocks[0x5807c] = function(S)
        -- 0x0005807c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00058080 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00058084 BLT
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5807c else S.pc = 0x58088 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5807c] = 3

EsoDoom.AotBlocks[0x58088] = function(S)
        -- 0x00058088 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005808c SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00058090 JAL
        S.R1 = 0x58094
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x58088] = 3

EsoDoom.AotBlocks[0x58094] = function(S)
        -- 0x00058094 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00058098 BEQ
        if S.R10 == S.R0 then S.pc = 0x581a8 else S.pc = 0x5809c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58094] = 2

EsoDoom.AotBlocks[0x5809c] = function(S)
        -- 0x0005809c ADDI
        S.R11 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x000580a0 BGE
        do local a = S.R0; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x580c8 else S.pc = 0x580a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5809c] = 2

EsoDoom.AotBlocks[0x580a4] = function(S)
        -- 0x000580a4 ADDI
        S.R14 = BitAnd((S.R20 + (5)), 0xFFFFFFFF)
        -- 0x000580a8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000580ac ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000580b0 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000580b4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000580b8 SW
        S.mem[(S.R15 + (-4))] = S.R0
        -- 0x000580bc BNE
        if S.R15 ~= S.R14 then S.pc = 0x580b4 else S.pc = 0x580c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x580a4] = 7

EsoDoom.AotBlocks[0x580b4] = function(S)
        -- 0x000580b4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000580b8 SW
        S.mem[(S.R15 + (-4))] = S.R0
        -- 0x000580bc BNE
        if S.R15 ~= S.R14 then S.pc = 0x580b4 else S.pc = 0x580c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x580b4] = 3

EsoDoom.AotBlocks[0x580c0] = function(S)
        -- 0x000580c0 SLLI
        S.R20 = BitAnd((S.R20 * 4), 0xFFFFFFFF)
        -- 0x000580c4 ADD
        S.R11 = BitAnd((S.R11 + S.R20), 0xFFFFFFFF)
        -- 0x000580c8 LW
        S.R16 = S.mem[(S.R9 + (16))] or 0
        -- 0x000580cc ADDI
        S.R15 = BitAnd((S.R9 + (20)), 0xFFFFFFFF)
        -- 0x000580d0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1f)
        -- 0x000580d4 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x000580d8 ADD
        S.R16 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000580dc BEQ
        if S.R12 == S.R0 then S.pc = 0x5817c else S.pc = 0x580e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x580c0] = 8

EsoDoom.AotBlocks[0x580c8] = function(S)
        -- 0x000580c8 LW
        S.R16 = S.mem[(S.R9 + (16))] or 0
        -- 0x000580cc ADDI
        S.R15 = BitAnd((S.R9 + (20)), 0xFFFFFFFF)
        -- 0x000580d0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1f)
        -- 0x000580d4 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x000580d8 ADD
        S.R16 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000580dc BEQ
        if S.R12 == S.R0 then S.pc = 0x5817c else S.pc = 0x580e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x580c8] = 6

EsoDoom.AotBlocks[0x580e0] = function(S)
        -- 0x000580e0 ADDI
        S.R6 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000580e4 SUB
        S.R6 = BitAnd((S.R6 - S.R12), 0xFFFFFFFF)
        -- 0x000580e8 ADDI
        S.R17 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000580ec ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000580f0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000580f4 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x000580f8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000580fc SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R12 % 0x20)), 0xFFFFFFFF)
        -- 0x00058100 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00058104 SW
        S.mem[(S.R17 + (-4))] = S.R14
        -- 0x00058108 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0005810c SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R6 % 0x20), 0xFFFFFFFF)
        -- 0x00058110 BLTU
        if S.R15 < S.R16 then S.pc = 0x580f0 else S.pc = 0x58114 end
        return
end
EsoDoom.AotBlockInsnCounts[0x580e0] = 13

EsoDoom.AotBlocks[0x580f0] = function(S)
        -- 0x000580f0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000580f4 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x000580f8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000580fc SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R12 % 0x20)), 0xFFFFFFFF)
        -- 0x00058100 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00058104 SW
        S.mem[(S.R17 + (-4))] = S.R14
        -- 0x00058108 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0005810c SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R6 % 0x20), 0xFFFFFFFF)
        -- 0x00058110 BLTU
        if S.R15 < S.R16 then S.pc = 0x580f0 else S.pc = 0x58114 end
        return
end
EsoDoom.AotBlockInsnCounts[0x580f0] = 9

EsoDoom.AotBlocks[0x58114] = function(S)
        -- 0x00058114 ADDI
        S.R15 = BitAnd((S.R9 + (21)), 0xFFFFFFFF)
        -- 0x00058118 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005811c BLTU
        if S.R16 < S.R15 then S.pc = 0x5812c else S.pc = 0x58120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58114] = 3

EsoDoom.AotBlocks[0x58120] = function(S)
        -- 0x00058120 SUB
        S.R16 = BitAnd((S.R16 - S.R9), 0xFFFFFFFF)
        -- 0x00058124 ADDI
        S.R16 = BitAnd((S.R16 + (-21)), 0xFFFFFFFF)
        -- 0x00058128 ANDI
        S.R14 = EsoDoom.BitAnd(S.R16, 0xfffffffc)
        -- 0x0005812c ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00058130 SW
        S.mem[(S.R11 + (4))] = S.R13
        -- 0x00058134 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5813c else S.pc = 0x58138 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58120] = 6

EsoDoom.AotBlocks[0x5812c] = function(S)
        -- 0x0005812c ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00058130 SW
        S.mem[(S.R11 + (4))] = S.R13
        -- 0x00058134 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5813c else S.pc = 0x58138 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5812c] = 3

EsoDoom.AotBlocks[0x58138] = function(S)
        -- 0x00058138 ADDI
        S.R8 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005813c LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x00058140 LW
        S.R15 = S.mem[(S.R19 + (68))] or 0
        -- 0x00058144 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00058148 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0005814c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00058150 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058154 SW
        S.mem[(S.R10 + (16))] = S.R8
        -- 0x00058158 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005815c SW
        S.mem[(S.R9 + (0))] = S.R14
        -- 0x00058160 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x00058164 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00058168 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005816c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00058170 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00058174 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00058178 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58138] = 17

EsoDoom.AotBlocks[0x5813c] = function(S)
        -- 0x0005813c LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x00058140 LW
        S.R15 = S.mem[(S.R19 + (68))] or 0
        -- 0x00058144 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00058148 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0005814c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00058150 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058154 SW
        S.mem[(S.R10 + (16))] = S.R8
        -- 0x00058158 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005815c SW
        S.mem[(S.R9 + (0))] = S.R14
        -- 0x00058160 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x00058164 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00058168 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005816c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00058170 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00058174 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00058178 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5813c] = 16

EsoDoom.AotBlocks[0x5817c] = function(S)
        -- 0x0005817c LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058180 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00058184 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00058188 SW
        S.mem[(S.R11 + (-4))] = S.R14
        -- 0x0005818c BGEU
        if S.R15 >= S.R16 then S.pc = 0x58138 else S.pc = 0x58190 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5817c] = 5

EsoDoom.AotBlocks[0x58190] = function(S)
        -- 0x00058190 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058194 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00058198 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0005819c SW
        S.mem[(S.R11 + (-4))] = S.R14
        -- 0x000581a0 BLTU
        if S.R15 < S.R16 then S.pc = 0x5817c else S.pc = 0x581a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58190] = 5

EsoDoom.AotBlocks[0x581a4] = function(S)
        -- 0x000581a4 JAL
        S.pc = 0x58138
        return
end
EsoDoom.AotBlockInsnCounts[0x581a4] = 1

EsoDoom.AotBlocks[0x581a8] = function(S)
        -- 0x000581a8 AUIPC
        S.R13 = 0x6a1a8
        -- 0x000581ac ADDI
        S.R13 = BitAnd((S.R13 + (1832)), 0xFFFFFFFF)
        -- 0x000581b0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000581b4 ADDI
        S.R11 = BitAnd((S.R0 + (478)), 0xFFFFFFFF)
        -- 0x000581b8 AUIPC
        S.R10 = 0x6b1b8
        -- 0x000581bc ADDI
        S.R10 = BitAnd((S.R10 + (-1876)), 0xFFFFFFFF)
        -- 0x000581c0 JAL
        S.R1 = 0x581c4
        S.pc = 0x5e334
        return
end
EsoDoom.AotBlockInsnCounts[0x581a8] = 7

EsoDoom.AotBlocks[0x581c4] = function(S)
        -- 0x000581c4 LW
        S.R14 = S.mem[(S.R10 + (16))] or 0
        -- 0x000581c8 LW
        S.R15 = S.mem[(S.R11 + (16))] or 0
        -- 0x000581cc ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000581d0 SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000581d4 BNE
        if S.R14 ~= S.R15 then S.pc = 0x58218 else S.pc = 0x581d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x581c4] = 5

EsoDoom.AotBlocks[0x581d8] = function(S)
        -- 0x000581d8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000581dc ADDI
        S.R12 = BitAnd((S.R12 + (20)), 0xFFFFFFFF)
        -- 0x000581e0 ADDI
        S.R11 = BitAnd((S.R11 + (20)), 0xFFFFFFFF)
        -- 0x000581e4 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000581e8 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000581ec JAL
        S.pc = 0x581f4
        return
end
EsoDoom.AotBlockInsnCounts[0x581d8] = 6

EsoDoom.AotBlocks[0x581f0] = function(S)
        -- 0x000581f0 BGEU
        if S.R12 >= S.R15 then S.pc = 0x58218 else S.pc = 0x581f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x581f0] = 1

EsoDoom.AotBlocks[0x581f4] = function(S)
        -- 0x000581f4 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x000581f8 LW
        S.R14 = S.mem[(S.R11 + (-4))] or 0
        -- 0x000581fc ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00058200 ADDI
        S.R11 = BitAnd((S.R11 + (-4)), 0xFFFFFFFF)
        -- 0x00058204 BEQ
        if S.R13 == S.R14 then S.pc = 0x581f0 else S.pc = 0x58208 end
        return
end
EsoDoom.AotBlockInsnCounts[0x581f4] = 5

EsoDoom.AotBlocks[0x58208] = function(S)
        -- 0x00058208 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005820c BGEU
        if S.R13 >= S.R14 then S.pc = 0x58218 else S.pc = 0x58210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58208] = 2

EsoDoom.AotBlocks[0x58210] = function(S)
        -- 0x00058210 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00058214 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58210] = 2

EsoDoom.AotBlocks[0x58218] = function(S)
        -- 0x00058218 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58218] = 1

EsoDoom.AotBlocks[0x5821c] = function(S)
        -- 0x0005821c LW
        S.R14 = S.mem[(S.R11 + (16))] or 0
        -- 0x00058220 LW
        S.R15 = S.mem[(S.R12 + (16))] or 0
        -- 0x00058224 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00058228 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005822c ADDI
        S.R30 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00058230 SUB
        S.R17 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00058234 BNE
        if S.R14 ~= S.R15 then S.pc = 0x58274 else S.pc = 0x58238 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5821c] = 7

EsoDoom.AotBlocks[0x58238] = function(S)
        -- 0x00058238 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0005823c ADDI
        S.R11 = BitAnd((S.R11 + (20)), 0xFFFFFFFF)
        -- 0x00058240 ADDI
        S.R14 = BitAnd((S.R12 + (20)), 0xFFFFFFFF)
        -- 0x00058244 ADD
        S.R15 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00058248 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0005824c JAL
        S.pc = 0x58254
        return
end
EsoDoom.AotBlockInsnCounts[0x58238] = 6

EsoDoom.AotBlocks[0x58250] = function(S)
        -- 0x00058250 BGEU
        if S.R11 >= S.R15 then S.pc = 0x583e8 else S.pc = 0x58254 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58250] = 1

EsoDoom.AotBlocks[0x58254] = function(S)
        -- 0x00058254 LW
        S.R16 = S.mem[(S.R15 + (-4))] or 0
        -- 0x00058258 LW
        S.R13 = S.mem[(S.R14 + (-4))] or 0
        -- 0x0005825c ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00058260 ADDI
        S.R14 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x00058264 BEQ
        if S.R16 == S.R13 then S.pc = 0x58250 else S.pc = 0x58268 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58254] = 5

EsoDoom.AotBlocks[0x58268] = function(S)
        -- 0x00058268 BGEU
        if S.R16 >= S.R13 then S.pc = 0x5840c else S.pc = 0x5826c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58268] = 1

EsoDoom.AotBlocks[0x5826c] = function(S)
        -- 0x0005826c ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00058270 JAL
        S.pc = 0x58288
        return
end
EsoDoom.AotBlockInsnCounts[0x5826c] = 2

EsoDoom.AotBlocks[0x58274] = function(S)
        -- 0x00058274 BLT
        do local a = S.R17; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5826c else S.pc = 0x58278 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58274] = 1

EsoDoom.AotBlocks[0x58278] = function(S)
        -- 0x00058278 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005827c ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058280 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00058284 ADDI
        S.R30 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00058288 LW
        S.R11 = S.mem[(S.R12 + (4))] or 0
        -- 0x0005828c SW
        S.mem[(S.R2 + (12))] = S.R30
        -- 0x00058290 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00058294 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x00058298 JAL
        S.R1 = 0x5829c
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x58278] = 9

EsoDoom.AotBlocks[0x58288] = function(S)
        -- 0x00058288 LW
        S.R11 = S.mem[(S.R12 + (4))] or 0
        -- 0x0005828c SW
        S.mem[(S.R2 + (12))] = S.R30
        -- 0x00058290 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00058294 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x00058298 JAL
        S.R1 = 0x5829c
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x58288] = 5

EsoDoom.AotBlocks[0x5829c] = function(S)
        -- 0x0005829c LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x000582a0 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x000582a4 LW
        S.R30 = S.mem[(S.R2 + (12))] or 0
        -- 0x000582a8 BEQ
        if S.R10 == S.R0 then S.pc = 0x58438 else S.pc = 0x582ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5829c] = 4

EsoDoom.AotBlocks[0x582ac] = function(S)
        -- 0x000582ac LW
        S.R16 = S.mem[(S.R12 + (16))] or 0
        -- 0x000582b0 LW
        S.R31 = S.mem[(S.R30 + (16))] or 0
        -- 0x000582b4 ADDI
        S.R5 = BitAnd((S.R12 + (20)), 0xFFFFFFFF)
        -- 0x000582b8 SLLI
        S.R14 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x000582bc SLLI
        S.R31 = BitAnd((S.R31 * 4), 0xFFFFFFFF)
        -- 0x000582c0 ADDI
        S.R12 = BitAnd((S.R30 + (20)), 0xFFFFFFFF)
        -- 0x000582c4 ADDI
        S.R7 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x000582c8 SW
        S.mem[(S.R10 + (12))] = S.R17
        -- 0x000582cc ADD
        S.R6 = BitAnd((S.R5 + S.R14), 0xFFFFFFFF)
        -- 0x000582d0 ADD
        S.R31 = BitAnd((S.R12 + S.R31), 0xFFFFFFFF)
        -- 0x000582d4 ADDI
        S.R29 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x000582d8 ADDI
        S.R28 = BitAnd((S.R7 + (0)), 0xFFFFFFFF)
        -- 0x000582dc ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000582e0 LW
        S.R14 = S.mem[(S.R29 + (0))] or 0
        -- 0x000582e4 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000582e8 ADDI
        S.R28 = BitAnd((S.R28 + (4)), 0xFFFFFFFF)
        -- 0x000582ec SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000582f0 SLLI
        S.R11 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x000582f4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000582f8 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000582fc SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00058300 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00058304 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00058308 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0005830c SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00058310 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00058314 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00058318 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0005831c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00058320 SLLI
        S.R13 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00058324 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00058328 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0005832c SW
        S.mem[(S.R28 + (-4))] = S.R15
        -- 0x00058330 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x00058334 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00058338 BLTU
        if S.R12 < S.R31 then S.pc = 0x582e0 else S.pc = 0x5833c end
        return
end
EsoDoom.AotBlockInsnCounts[0x582ac] = 36

EsoDoom.AotBlocks[0x582e0] = function(S)
        -- 0x000582e0 LW
        S.R14 = S.mem[(S.R29 + (0))] or 0
        -- 0x000582e4 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000582e8 ADDI
        S.R28 = BitAnd((S.R28 + (4)), 0xFFFFFFFF)
        -- 0x000582ec SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000582f0 SLLI
        S.R11 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x000582f4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000582f8 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000582fc SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00058300 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00058304 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00058308 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0005830c SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00058310 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00058314 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00058318 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0005831c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00058320 SLLI
        S.R13 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00058324 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00058328 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0005832c SW
        S.mem[(S.R28 + (-4))] = S.R15
        -- 0x00058330 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x00058334 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00058338 BLTU
        if S.R12 < S.R31 then S.pc = 0x582e0 else S.pc = 0x5833c end
        return
end
EsoDoom.AotBlockInsnCounts[0x582e0] = 23

EsoDoom.AotBlocks[0x5833c] = function(S)
        -- 0x0005833c ADDI
        S.R13 = BitAnd((S.R30 + (21)), 0xFFFFFFFF)
        -- 0x00058340 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058344 BLTU
        if S.R31 < S.R13 then S.pc = 0x58354 else S.pc = 0x58348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5833c] = 3

EsoDoom.AotBlocks[0x58348] = function(S)
        -- 0x00058348 SUB
        S.R31 = BitAnd((S.R31 - S.R30), 0xFFFFFFFF)
        -- 0x0005834c ADDI
        S.R31 = BitAnd((S.R31 + (-21)), 0xFFFFFFFF)
        -- 0x00058350 ANDI
        S.R14 = EsoDoom.BitAnd(S.R31, 0xfffffffc)
        -- 0x00058354 ADD
        S.R29 = BitAnd((S.R5 + S.R14), 0xFFFFFFFF)
        -- 0x00058358 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x0005835c ADD
        S.R14 = BitAnd((S.R14 + S.R7), 0xFFFFFFFF)
        -- 0x00058360 SUB
        S.R28 = BitAnd((S.R7 - S.R5), 0xFFFFFFFF)
        -- 0x00058364 ADDI
        S.R12 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00058368 ADDI
        S.R30 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0005836c BGEU
        if S.R29 >= S.R6 then S.pc = 0x583c4 else S.pc = 0x58370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58348] = 10

EsoDoom.AotBlocks[0x58354] = function(S)
        -- 0x00058354 ADD
        S.R29 = BitAnd((S.R5 + S.R14), 0xFFFFFFFF)
        -- 0x00058358 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x0005835c ADD
        S.R14 = BitAnd((S.R14 + S.R7), 0xFFFFFFFF)
        -- 0x00058360 SUB
        S.R28 = BitAnd((S.R7 - S.R5), 0xFFFFFFFF)
        -- 0x00058364 ADDI
        S.R12 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00058368 ADDI
        S.R30 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0005836c BGEU
        if S.R29 >= S.R6 then S.pc = 0x583c4 else S.pc = 0x58370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58354] = 7

EsoDoom.AotBlocks[0x58370] = function(S)
        -- 0x00058370 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00058374 ADD
        S.R11 = BitAnd((S.R12 + S.R28), 0xFFFFFFFF)
        -- 0x00058378 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0005837c SLLI
        S.R14 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00058380 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00058384 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00058388 ADD
        S.R15 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0005838c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00058390 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00058394 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00058398 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0005839c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000583a0 SLLI
        S.R13 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000583a4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x000583a8 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x000583ac SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000583b0 BLTU
        if S.R12 < S.R6 then S.pc = 0x58370 else S.pc = 0x583b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58370] = 17

EsoDoom.AotBlocks[0x583b4] = function(S)
        -- 0x000583b4 ADDI
        S.R14 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x000583b8 SUB
        S.R14 = BitAnd((S.R14 - S.R29), 0xFFFFFFFF)
        -- 0x000583bc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x000583c0 ADD
        S.R14 = BitAnd((S.R14 + S.R30), 0xFFFFFFFF)
        -- 0x000583c4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x583d8 else S.pc = 0x583c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x583b4] = 5

EsoDoom.AotBlocks[0x583c4] = function(S)
        -- 0x000583c4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x583d8 else S.pc = 0x583c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x583c4] = 1

EsoDoom.AotBlocks[0x583c8] = function(S)
        -- 0x000583c8 LW
        S.R15 = S.mem[(S.R14 + (-4))] or 0
        -- 0x000583cc ADDI
        S.R14 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x000583d0 ADDI
        S.R16 = BitAnd((S.R16 + (-1)), 0xFFFFFFFF)
        -- 0x000583d4 BEQ
        if S.R15 == S.R0 then S.pc = 0x583c8 else S.pc = 0x583d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x583c8] = 4

EsoDoom.AotBlocks[0x583d8] = function(S)
        -- 0x000583d8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000583dc SW
        S.mem[(S.R10 + (16))] = S.R16
        -- 0x000583e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000583e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x583d8] = 4

EsoDoom.AotBlocks[0x583e8] = function(S)
        -- 0x000583e8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000583ec JAL
        S.R1 = 0x583f0
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x583e8] = 2

EsoDoom.AotBlocks[0x583f0] = function(S)
        -- 0x000583f0 BEQ
        if S.R10 == S.R0 then S.pc = 0x5841c else S.pc = 0x583f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x583f0] = 1

EsoDoom.AotBlocks[0x583f4] = function(S)
        -- 0x000583f4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000583f8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000583fc SW
        S.mem[(S.R10 + (20))] = S.R0
        -- 0x00058400 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00058404 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00058408 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x583f4] = 6

EsoDoom.AotBlocks[0x5840c] = function(S)
        -- 0x0005840c ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00058410 ADDI
        S.R12 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x00058414 ADDI
        S.R30 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00058418 JAL
        S.pc = 0x58288
        return
end
EsoDoom.AotBlockInsnCounts[0x5840c] = 4

EsoDoom.AotBlocks[0x5841c] = function(S)
        -- 0x0005841c AUIPC
        S.R13 = 0x6a41c
        -- 0x00058420 ADDI
        S.R13 = BitAnd((S.R13 + (1204)), 0xFFFFFFFF)
        -- 0x00058424 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058428 ADDI
        S.R11 = BitAnd((S.R0 + (567)), 0xFFFFFFFF)
        -- 0x0005842c AUIPC
        S.R10 = 0x6a42c
        -- 0x00058430 ADDI
        S.R10 = BitAnd((S.R10 + (1592)), 0xFFFFFFFF)
        -- 0x00058434 JAL
        S.R1 = 0x58438
        S.pc = 0x5e334
        return
end
EsoDoom.AotBlockInsnCounts[0x5841c] = 7

EsoDoom.AotBlocks[0x58438] = function(S)
        -- 0x00058438 AUIPC
        S.R13 = 0x6a438
        -- 0x0005843c ADDI
        S.R13 = BitAnd((S.R13 + (1176)), 0xFFFFFFFF)
        -- 0x00058440 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058444 ADDI
        S.R11 = BitAnd((S.R0 + (581)), 0xFFFFFFFF)
        -- 0x00058448 AUIPC
        S.R10 = 0x6a448
        -- 0x0005844c ADDI
        S.R10 = BitAnd((S.R10 + (1564)), 0xFFFFFFFF)
        -- 0x00058450 JAL
        S.R1 = 0x58454
        S.pc = 0x5e334
        return
end
EsoDoom.AotBlockInsnCounts[0x58438] = 7

EsoDoom.AotBlocks[0x58454] = function(S)
        -- 0x00058454 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00058458 FSD
        S.fpu.fsd(10, S.R2 + (8))
        -- 0x0005845c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00058460 LUI
        S.R15 = 0x7ff00000
        -- 0x00058464 LUI
        S.R14 = 0xfcc00000
        -- 0x00058468 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0005846c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00058470 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058474 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5848c else S.pc = 0x58478 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58454] = 9

EsoDoom.AotBlocks[0x58478] = function(S)
        -- 0x00058478 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005847c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00058480 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00058484 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00058488 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58478] = 5

EsoDoom.AotBlocks[0x5848c] = function(S)
        -- 0x0005848c SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00058490 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 20), 0xFFFFFFFF)
        -- 0x00058494 ADDI
        S.R14 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x00058498 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x584bc else S.pc = 0x5849c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5848c] = 4

EsoDoom.AotBlocks[0x5849c] = function(S)
        -- 0x0005849c LUI
        S.R14 = 0x80000
        -- 0x000584a0 SRA
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x000584a4 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000584a8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000584ac SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000584b0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x000584b4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000584b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5849c] = 8

EsoDoom.AotBlocks[0x584bc] = function(S)
        -- 0x000584bc ADDI
        S.R15 = BitAnd((S.R15 + (-20)), 0xFFFFFFFF)
        -- 0x000584c0 ADDI
        S.R13 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x000584c4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000584c8 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x584d4 else S.pc = 0x584cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x584bc] = 4

EsoDoom.AotBlocks[0x584cc] = function(S)
        -- 0x000584cc LUI
        S.R14 = 0x80000000
        -- 0x000584d0 SRL
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x000584d4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000584d8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000584dc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000584e0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x000584e4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000584e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x584cc] = 8

EsoDoom.AotBlocks[0x584d4] = function(S)
        -- 0x000584d4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000584d8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000584dc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000584e0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x000584e4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000584e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x584d4] = 6

EsoDoom.AotBlocks[0x584ec] = function(S)
        -- 0x000584ec ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000584f0 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000584f4 LW
        S.R8 = S.mem[(S.R10 + (16))] or 0
        -- 0x000584f8 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000584fc ADDI
        S.R9 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x00058500 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00058504 ADD
        S.R8 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x00058508 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0005850c LW
        S.R18 = S.mem[(S.R8 + (-4))] or 0
        -- 0x00058510 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00058514 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00058518 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005851c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00058520 JAL
        S.R1 = 0x58524
        S.pc = 0x57980
        return
end
EsoDoom.AotBlockInsnCounts[0x584ec] = 14

EsoDoom.AotBlocks[0x58524] = function(S)
        -- 0x00058524 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058528 ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005852c SUB
        S.R15 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00058530 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x00058534 ADDI
        S.R15 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00058538 ADDI
        S.R19 = BitAnd((S.R8 + (-4)), 0xFFFFFFFF)
        -- 0x0005853c BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x585d4 else S.pc = 0x58540 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58524] = 7

EsoDoom.AotBlocks[0x58540] = function(S)
        -- 0x00058540 ADDI
        S.R13 = BitAnd((S.R10 + (-11)), 0xFFFFFFFF)
        -- 0x00058544 BGEU
        if S.R9 >= S.R19 then S.pc = 0x58584 else S.pc = 0x58548 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58540] = 2

EsoDoom.AotBlocks[0x58548] = function(S)
        -- 0x00058548 LW
        S.R15 = S.mem[(S.R8 + (-8))] or 0
        -- 0x0005854c BEQ
        if S.R13 == S.R0 then S.pc = 0x585a4 else S.pc = 0x58550 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58548] = 2

EsoDoom.AotBlocks[0x58550] = function(S)
        -- 0x00058550 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00058554 SLL
        S.R18 = BitAnd((S.R18 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x00058558 SRL
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x0005855c OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R12), 0xFFFFFFFF)
        -- 0x00058560 LUI
        S.R10 = 0x3ff00000
        -- 0x00058564 ADDI
        S.R11 = BitAnd((S.R8 + (-8)), 0xFFFFFFFF)
        -- 0x00058568 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x0005856c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R18, S.R10), 0xFFFFFFFF)
        -- 0x00058570 BGEU
        if S.R9 >= S.R11 then S.pc = 0x585ac else S.pc = 0x58574 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58550] = 9

EsoDoom.AotBlocks[0x58574] = function(S)
        -- 0x00058574 LW
        S.R11 = S.mem[(S.R8 + (-12))] or 0
        -- 0x00058578 SRL
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R11, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x0005857c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00058580 JAL
        S.pc = 0x585ac
        return
end
EsoDoom.AotBlockInsnCounts[0x58574] = 4

EsoDoom.AotBlocks[0x58584] = function(S)
        -- 0x00058584 ADDI
        S.R15 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x00058588 BEQ
        if S.R10 == S.R15 then S.pc = 0x585a0 else S.pc = 0x5858c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58584] = 2

EsoDoom.AotBlocks[0x5858c] = function(S)
        -- 0x0005858c LUI
        S.R15 = 0x3ff00000
        -- 0x00058590 SLL
        S.R18 = BitAnd((S.R18 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x00058594 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x00058598 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005859c JAL
        S.pc = 0x585ac
        return
end
EsoDoom.AotBlockInsnCounts[0x5858c] = 5

EsoDoom.AotBlocks[0x585a0] = function(S)
        -- 0x000585a0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000585a4 LUI
        S.R14 = 0x3ff00000
        -- 0x000585a8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R18, S.R14), 0xFFFFFFFF)
        -- 0x000585ac LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000585b0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000585b4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000585b8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000585bc FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x000585c0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000585c4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000585c8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000585cc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000585d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x585a0] = 13

EsoDoom.AotBlocks[0x585a4] = function(S)
        -- 0x000585a4 LUI
        S.R14 = 0x3ff00000
        -- 0x000585a8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R18, S.R14), 0xFFFFFFFF)
        -- 0x000585ac LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000585b0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000585b4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000585b8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000585bc FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x000585c0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000585c4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000585c8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000585cc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000585d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x585a4] = 12

EsoDoom.AotBlocks[0x585ac] = function(S)
        -- 0x000585ac LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000585b0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000585b4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000585b8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000585bc FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x000585c0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000585c4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000585c8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000585cc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000585d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x585ac] = 10

EsoDoom.AotBlocks[0x585d4] = function(S)
        -- 0x000585d4 ADDI
        S.R14 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x000585d8 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x000585dc LUI
        S.R15 = 0x3ff00000
        -- 0x000585e0 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R18, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x000585e4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x000585e8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000585ec BGEU
        if S.R9 >= S.R19 then S.pc = 0x585f8 else S.pc = 0x585f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x585d4] = 7

EsoDoom.AotBlocks[0x585f0] = function(S)
        -- 0x000585f0 LW
        S.R15 = S.mem[(S.R8 + (-8))] or 0
        -- 0x000585f4 SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x000585f8 ADDI
        S.R10 = BitAnd((S.R10 + (21)), 0xFFFFFFFF)
        -- 0x000585fc SLL
        S.R18 = BitAnd((S.R18 * 2^(S.R10 % 0x20)), 0xFFFFFFFF)
        -- 0x00058600 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x00058604 JAL
        S.pc = 0x585ac
        return
end
EsoDoom.AotBlockInsnCounts[0x585f0] = 6

EsoDoom.AotBlocks[0x585f8] = function(S)
        -- 0x000585f8 ADDI
        S.R10 = BitAnd((S.R10 + (21)), 0xFFFFFFFF)
        -- 0x000585fc SLL
        S.R18 = BitAnd((S.R18 * 2^(S.R10 % 0x20)), 0xFFFFFFFF)
        -- 0x00058600 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x00058604 JAL
        S.pc = 0x585ac
        return
end
EsoDoom.AotBlockInsnCounts[0x585f8] = 4

EsoDoom.AotBlocks[0x58608] = function(S)
        -- 0x00058608 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0005860c SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00058610 FSD
        S.fpu.fsd(10, S.R2 + (8))
        -- 0x00058614 ADDI
        S.R21 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00058618 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005861c SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00058620 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00058624 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00058628 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0005862c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00058630 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00058634 LW
        S.R18 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058638 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005863c ADDI
        S.R20 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00058640 JAL
        S.R1 = 0x58644
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x58608] = 15

EsoDoom.AotBlocks[0x58644] = function(S)
        -- 0x00058644 BEQ
        if S.R10 == S.R0 then S.pc = 0x5873c else S.pc = 0x58648 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58644] = 1

EsoDoom.AotBlocks[0x58648] = function(S)
        -- 0x00058648 LUI
        S.R14 = 0x100000
        -- 0x0005864c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R19, 20), 0xFFFFFFFF)
        -- 0x00058650 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00058654 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x7ff)
        -- 0x00058658 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005865c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R19)
        -- 0x00058660 BEQ
        if S.R8 == S.R0 then S.pc = 0x58668 else S.pc = 0x58664 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58648] = 7

EsoDoom.AotBlocks[0x58664] = function(S)
        -- 0x00058664 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00058668 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005866c BNE
        if S.R18 ~= S.R0 then S.pc = 0x586d0 else S.pc = 0x58670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58664] = 3

EsoDoom.AotBlocks[0x58668] = function(S)
        -- 0x00058668 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005866c BNE
        if S.R18 ~= S.R0 then S.pc = 0x586d0 else S.pc = 0x58670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58668] = 2

EsoDoom.AotBlocks[0x58670] = function(S)
        -- 0x00058670 ADDI
        S.R10 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x00058674 JAL
        S.R1 = 0x58678
        S.pc = 0x57a0c
        return
end
EsoDoom.AotBlockInsnCounts[0x58670] = 2

EsoDoom.AotBlocks[0x58678] = function(S)
        -- 0x00058678 LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005867c ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00058680 SW
        S.mem[(S.R9 + (16))] = S.R18
        -- 0x00058684 SW
        S.mem[(S.R9 + (20))] = S.R13
        -- 0x00058688 ADDI
        S.R14 = BitAnd((S.R10 + (32)), 0xFFFFFFFF)
        -- 0x0005868c BEQ
        if S.R8 == S.R0 then S.pc = 0x58718 else S.pc = 0x58690 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58678] = 6

EsoDoom.AotBlocks[0x58690] = function(S)
        -- 0x00058690 ADDI
        S.R8 = BitAnd((S.R8 + (-1075)), 0xFFFFFFFF)
        -- 0x00058694 ADD
        S.R8 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x00058698 ADDI
        S.R15 = BitAnd((S.R0 + (53)), 0xFFFFFFFF)
        -- 0x0005869c SW
        S.mem[(S.R21 + (0))] = S.R8
        -- 0x000586a0 SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000586a4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000586a8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000586ac SW
        S.mem[(S.R20 + (0))] = S.R10
        -- 0x000586b0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000586b4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000586b8 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000586bc LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000586c0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000586c4 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000586c8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000586cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58690] = 16

EsoDoom.AotBlocks[0x586a4] = function(S)
        -- 0x000586a4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000586a8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000586ac SW
        S.mem[(S.R20 + (0))] = S.R10
        -- 0x000586b0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000586b4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000586b8 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000586bc LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000586c0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000586c4 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000586c8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000586cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x586a4] = 11

EsoDoom.AotBlocks[0x586d0] = function(S)
        -- 0x000586d0 ADDI
        S.R10 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x000586d4 SW
        S.mem[(S.R2 + (24))] = S.R18
        -- 0x000586d8 JAL
        S.R1 = 0x586dc
        S.pc = 0x57a0c
        return
end
EsoDoom.AotBlockInsnCounts[0x586d0] = 3

EsoDoom.AotBlocks[0x586dc] = function(S)
        -- 0x000586dc LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x000586e0 LW
        S.R12 = S.mem[(S.R2 + (24))] or 0
        -- 0x000586e4 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000586e8 BEQ
        if S.R10 == S.R0 then S.pc = 0x58700 else S.pc = 0x586ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x586dc] = 4

EsoDoom.AotBlocks[0x586ec] = function(S)
        -- 0x000586ec ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000586f0 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x000586f4 SLL
        S.R15 = BitAnd((S.R13 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x000586f8 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x000586fc SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R10 % 0x20), 0xFFFFFFFF)
        -- 0x00058700 SLTU
        S.R18 = (S.R0 < S.R13) and 1 or 0
        -- 0x00058704 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00058708 SW
        S.mem[(S.R9 + (20))] = S.R12
        -- 0x0005870c SW
        S.mem[(S.R9 + (24))] = S.R13
        -- 0x00058710 SW
        S.mem[(S.R9 + (16))] = S.R18
        -- 0x00058714 BNE
        if S.R8 ~= S.R0 then S.pc = 0x58690 else S.pc = 0x58718 end
        return
end
EsoDoom.AotBlockInsnCounts[0x586ec] = 11

EsoDoom.AotBlocks[0x58700] = function(S)
        -- 0x00058700 SLTU
        S.R18 = (S.R0 < S.R13) and 1 or 0
        -- 0x00058704 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00058708 SW
        S.mem[(S.R9 + (20))] = S.R12
        -- 0x0005870c SW
        S.mem[(S.R9 + (24))] = S.R13
        -- 0x00058710 SW
        S.mem[(S.R9 + (16))] = S.R18
        -- 0x00058714 BNE
        if S.R8 ~= S.R0 then S.pc = 0x58690 else S.pc = 0x58718 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58700] = 6

EsoDoom.AotBlocks[0x58704] = function(S)
        -- 0x00058704 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00058708 SW
        S.mem[(S.R9 + (20))] = S.R12
        -- 0x0005870c SW
        S.mem[(S.R9 + (24))] = S.R13
        -- 0x00058710 SW
        S.mem[(S.R9 + (16))] = S.R18
        -- 0x00058714 BNE
        if S.R8 ~= S.R0 then S.pc = 0x58690 else S.pc = 0x58718 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58704] = 5

EsoDoom.AotBlocks[0x58718] = function(S)
        -- 0x00058718 SLLI
        S.R13 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x0005871c ADD
        S.R13 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00058720 LW
        S.R10 = S.mem[(S.R13 + (16))] or 0
        -- 0x00058724 ADDI
        S.R14 = BitAnd((S.R14 + (-1074)), 0xFFFFFFFF)
        -- 0x00058728 SW
        S.mem[(S.R21 + (0))] = S.R14
        -- 0x0005872c JAL
        S.R1 = 0x58730
        S.pc = 0x57980
        return
end
EsoDoom.AotBlockInsnCounts[0x58718] = 6

EsoDoom.AotBlocks[0x58730] = function(S)
        -- 0x00058730 SLLI
        S.R15 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00058734 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00058738 JAL
        S.pc = 0x586a4
        return
end
EsoDoom.AotBlockInsnCounts[0x58730] = 3

EsoDoom.AotBlocks[0x5873c] = function(S)
        -- 0x0005873c AUIPC
        S.R13 = 0x6a73c
        -- 0x00058740 ADDI
        S.R13 = BitAnd((S.R13 + (404)), 0xFFFFFFFF)
        -- 0x00058744 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058748 ADDI
        S.R11 = BitAnd((S.R0 + (783)), 0xFFFFFFFF)
        -- 0x0005874c AUIPC
        S.R10 = 0x6a74c
        -- 0x00058750 ADDI
        S.R10 = BitAnd((S.R10 + (792)), 0xFFFFFFFF)
        -- 0x00058754 JAL
        S.R1 = 0x58758
        S.pc = 0x5e334
        return
end
EsoDoom.AotBlockInsnCounts[0x5873c] = 7

EsoDoom.AotBlocks[0x58758] = function(S)
        -- 0x00058758 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0005875c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00058760 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00058764 ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x00058768 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0005876c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00058770 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00058774 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00058778 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0005877c JAL
        S.R1 = 0x58780
        S.pc = 0x584ec
        return
end
EsoDoom.AotBlockInsnCounts[0x58758] = 10

EsoDoom.AotBlocks[0x58780] = function(S)
        -- 0x00058780 FSD
        S.fpu.fsd(10, S.R2 + (0))
        -- 0x00058784 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00058788 ADDI
        S.R11 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x0005878c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00058790 ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00058794 JAL
        S.R1 = 0x58798
        S.pc = 0x584ec
        return
end
EsoDoom.AotBlockInsnCounts[0x58780] = 6

EsoDoom.AotBlocks[0x58798] = function(S)
        -- 0x00058798 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x0005879c LW
        S.R15 = S.mem[(S.R9 + (16))] or 0
        -- 0x000587a0 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x000587a4 LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x000587a8 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x000587ac SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000587b0 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x000587b4 FSD
        S.fpu.fsd(10, S.R2 + (8))
        -- 0x000587b8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000587bc LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x000587c0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58800 else S.pc = 0x587c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58798] = 11

EsoDoom.AotBlocks[0x587c4] = function(S)
        -- 0x000587c4 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x000587c8 SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x000587cc SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x000587d0 ADD
        S.R19 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000587d4 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x000587d8 FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x000587dc FLD
        S.fpu.fld(14, S.R2 + (8))
        -- 0x000587e0 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000587e4 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000587e8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000587ec LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000587f0 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000587f4 OP_FP
        S.fpu.op_fp(10, 7, 15, 14, 13)
        -- 0x000587f8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000587fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x587c4] = 15

EsoDoom.AotBlocks[0x587d8] = function(S)
        -- 0x000587d8 FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x000587dc FLD
        S.fpu.fld(14, S.R2 + (8))
        -- 0x000587e0 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000587e4 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000587e8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000587ec LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000587f0 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000587f4 OP_FP
        S.fpu.op_fp(10, 7, 15, 14, 13)
        -- 0x000587f8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000587fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x587d8] = 10

EsoDoom.AotBlocks[0x58800] = function(S)
        -- 0x00058800 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00058804 SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x00058808 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0005880c SUB
        S.R13 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00058810 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00058814 JAL
        S.pc = 0x587d8
        return
end
EsoDoom.AotBlockInsnCounts[0x58800] = 6

EsoDoom.AotBlocks[0x58818] = function(S)
        -- 0x00058818 LW
        S.R13 = S.mem[(S.R12 + (16))] or 0
        -- 0x0005881c ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00058820 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 5), 0xFFFFFFFF)
        -- 0x00058824 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00058828 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0005882c ADDI
        S.R15 = BitAnd((S.R12 + (20)), 0xFFFFFFFF)
        -- 0x00058830 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00058834 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00058838 ADD
        S.R11 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0005883c BGEU
        if S.R15 >= S.R13 then S.pc = 0x5886c else S.pc = 0x58840 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58818] = 10

EsoDoom.AotBlocks[0x58840] = function(S)
        -- 0x00058840 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00058844 LW
        S.R16 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058848 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005884c ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00058850 SW
        S.mem[(S.R14 + (-4))] = S.R16
        -- 0x00058854 BLTU
        if S.R15 < S.R13 then S.pc = 0x58844 else S.pc = 0x58858 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58840] = 6

EsoDoom.AotBlocks[0x58844] = function(S)
        -- 0x00058844 LW
        S.R16 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058848 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005884c ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00058850 SW
        S.mem[(S.R14 + (-4))] = S.R16
        -- 0x00058854 BLTU
        if S.R15 < S.R13 then S.pc = 0x58844 else S.pc = 0x58858 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58844] = 5

