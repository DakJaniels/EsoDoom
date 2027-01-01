-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x37bc4] = function(S)
        -- 0x00037bc4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037bc8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037bcc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037bd0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037bd4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037bd8 SH
        do local a = S.R6 + (8)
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
        -- 0x00037bdc JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x37bc4] = 7

EsoDoom.AotBlocks[0x37be0] = function(S)
        -- 0x00037be0 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037be4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00037be8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037bec SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037bf0 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037bf4 JAL
        S.R1 = 0x37bf8
        S.pc = 0x2b868
        return
end
EsoDoom.AotBlockInsnCounts[0x37be0] = 6

EsoDoom.AotBlocks[0x37bf8] = function(S)
        -- 0x00037bf8 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037bfc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037c00 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x37c04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37bf8] = 3

EsoDoom.AotBlocks[0x37c04] = function(S)
        -- 0x00037c04 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037c08 SH
        do local a = S.R13 + (18)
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
        -- 0x00037c0c BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x37c10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37c04] = 3

EsoDoom.AotBlocks[0x37c10] = function(S)
        -- 0x00037c10 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037c14 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037c18 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037c1c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037c20 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037c24 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037c28 LUI
        S.R14 = 0x49a000
        -- 0x00037c2c ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037c30 LH
        do local a = S.R6 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x00037c34 LH
        do local a = S.R6 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x00037c38 LH
        do local a = S.R6 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x00037c3c SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037c40 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037c44 JAL
        S.pc = 0x37c60
        return
end
EsoDoom.AotBlockInsnCounts[0x37c10] = 14

EsoDoom.AotBlocks[0x37c48] = function(S)
        -- 0x00037c48 BNE
        if S.R16 ~= S.R13 then S.pc = 0x37c50 else S.pc = 0x37c4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37c48] = 1

EsoDoom.AotBlocks[0x37c4c] = function(S)
        -- 0x00037c4c JAL
        S.pc = 0x38c90
        return
end
EsoDoom.AotBlockInsnCounts[0x37c4c] = 1

EsoDoom.AotBlocks[0x37c50] = function(S)
        -- 0x00037c50 BEQ
        if S.R17 == S.R13 then S.pc = 0x388d8 else S.pc = 0x37c54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37c50] = 1

EsoDoom.AotBlocks[0x37c54] = function(S)
        -- 0x00037c54 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037c58 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037c5c BEQ
        if S.R15 == S.R11 then S.pc = 0x3746c else S.pc = 0x37c60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37c54] = 3

EsoDoom.AotBlocks[0x37c60] = function(S)
        -- 0x00037c60 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037c64 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37c48 else S.pc = 0x37c68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37c60] = 2

EsoDoom.AotBlocks[0x37c68] = function(S)
        -- 0x00037c68 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037c6c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037c70 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037c74 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037c78 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037c7c SH
        do local a = S.R6 + (8)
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
        -- 0x00037c80 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x37c68] = 7

EsoDoom.AotBlocks[0x37c84] = function(S)
        -- 0x00037c84 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037c88 SH
        do local a = S.R13 + (18)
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
        -- 0x00037c8c BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37cf8 else S.pc = 0x37c90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37c84] = 3

EsoDoom.AotBlocks[0x37c90] = function(S)
        -- 0x00037c90 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037c94 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037c98 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037c9c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037ca0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037ca4 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037ca8 LUI
        S.R14 = 0x49a000
        -- 0x00037cac ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037cb0 LH
        do local a = S.R6 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x00037cb4 LH
        do local a = S.R6 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x00037cb8 LH
        do local a = S.R6 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x00037cbc SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037cc0 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037cc4 JAL
        S.pc = 0x37cdc
        return
end
EsoDoom.AotBlockInsnCounts[0x37c90] = 14

EsoDoom.AotBlocks[0x37cc8] = function(S)
        -- 0x00037cc8 BEQ
        if S.R16 == S.R13 then S.pc = 0x3870c else S.pc = 0x37ccc end
        return
end
EsoDoom.AotBlockInsnCounts[0x37cc8] = 1

EsoDoom.AotBlocks[0x37ccc] = function(S)
        -- 0x00037ccc BEQ
        if S.R17 == S.R13 then S.pc = 0x38754 else S.pc = 0x37cd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37ccc] = 1

EsoDoom.AotBlocks[0x37cd0] = function(S)
        -- 0x00037cd0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037cd4 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037cd8 BEQ
        if S.R15 == S.R11 then S.pc = 0x37cf8 else S.pc = 0x37cdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x37cd0] = 3

EsoDoom.AotBlocks[0x37cdc] = function(S)
        -- 0x00037cdc LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037ce0 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37cc8 else S.pc = 0x37ce4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37cdc] = 2

EsoDoom.AotBlocks[0x37ce4] = function(S)
        -- 0x00037ce4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037ce8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037cec ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037cf0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037cf4 SH
        do local a = S.R6 + (8)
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
        -- 0x00037cf8 JAL
        S.R1 = 0x37cfc
        S.pc = 0x17fa4
        return
end
EsoDoom.AotBlockInsnCounts[0x37ce4] = 6

EsoDoom.AotBlocks[0x37cf8] = function(S)
        -- 0x00037cf8 JAL
        S.R1 = 0x37cfc
        S.pc = 0x17fa4
        return
end
EsoDoom.AotBlockInsnCounts[0x37cf8] = 1

EsoDoom.AotBlocks[0x37cfc] = function(S)
        -- 0x00037cfc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037d00 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x37cfc] = 2

EsoDoom.AotBlocks[0x37d04] = function(S)
        -- 0x00037d04 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037d08 ADDI
        S.R12 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00037d0c ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037d10 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037d14 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037d18 JAL
        S.R1 = 0x37d1c
        S.pc = 0x2b868
        return
end
EsoDoom.AotBlockInsnCounts[0x37d04] = 6

EsoDoom.AotBlocks[0x37d1c] = function(S)
        -- 0x00037d1c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037d20 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037d24 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x37d28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37d1c] = 3

EsoDoom.AotBlocks[0x37d28] = function(S)
        -- 0x00037d28 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037d2c SH
        do local a = S.R13 + (18)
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
        -- 0x00037d30 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x37d34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37d28] = 3

EsoDoom.AotBlocks[0x37d34] = function(S)
        -- 0x00037d34 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037d38 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037d3c SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037d40 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037d44 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037d48 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037d4c LUI
        S.R14 = 0x49a000
        -- 0x00037d50 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037d54 LH
        do local a = S.R6 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x00037d58 LH
        do local a = S.R6 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x00037d5c LH
        do local a = S.R6 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x00037d60 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037d64 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037d68 JAL
        S.pc = 0x37d80
        return
end
EsoDoom.AotBlockInsnCounts[0x37d34] = 14

EsoDoom.AotBlocks[0x37d6c] = function(S)
        -- 0x00037d6c BEQ
        if S.R16 == S.R13 then S.pc = 0x38814 else S.pc = 0x37d70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37d6c] = 1

EsoDoom.AotBlocks[0x37d70] = function(S)
        -- 0x00037d70 BEQ
        if S.R17 == S.R13 then S.pc = 0x38788 else S.pc = 0x37d74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37d70] = 1

EsoDoom.AotBlocks[0x37d74] = function(S)
        -- 0x00037d74 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037d78 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037d7c BEQ
        if S.R15 == S.R11 then S.pc = 0x3746c else S.pc = 0x37d80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37d74] = 3

EsoDoom.AotBlocks[0x37d80] = function(S)
        -- 0x00037d80 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037d84 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37d6c else S.pc = 0x37d88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37d80] = 2

EsoDoom.AotBlocks[0x37d88] = function(S)
        -- 0x00037d88 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037d8c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037d90 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037d94 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037d98 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037d9c SH
        do local a = S.R6 + (8)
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
        -- 0x00037da0 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x37d88] = 7

EsoDoom.AotBlocks[0x37da4] = function(S)
        -- 0x00037da4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037da8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00037dac SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037db0 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037db4 JAL
        S.R1 = 0x37db8
        S.pc = 0x24ce4
        return
end
EsoDoom.AotBlockInsnCounts[0x37da4] = 5

EsoDoom.AotBlocks[0x37db8] = function(S)
        -- 0x00037db8 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037dbc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037dc0 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x37dc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37db8] = 3

EsoDoom.AotBlocks[0x37dc4] = function(S)
        -- 0x00037dc4 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037dc8 SH
        do local a = S.R13 + (18)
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
        -- 0x00037dcc BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x37dd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37dc4] = 3

EsoDoom.AotBlocks[0x37dd0] = function(S)
        -- 0x00037dd0 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037dd4 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037dd8 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037ddc ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037de0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037de4 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037de8 LUI
        S.R14 = 0x49a000
        -- 0x00037dec ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037df0 LH
        do local a = S.R6 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x00037df4 LH
        do local a = S.R6 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x00037df8 LH
        do local a = S.R6 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x00037dfc SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037e00 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037e04 JAL
        S.pc = 0x37e1c
        return
end
EsoDoom.AotBlockInsnCounts[0x37dd0] = 14

EsoDoom.AotBlocks[0x37e08] = function(S)
        -- 0x00037e08 BEQ
        if S.R16 == S.R13 then S.pc = 0x3899c else S.pc = 0x37e0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37e08] = 1

EsoDoom.AotBlocks[0x37e0c] = function(S)
        -- 0x00037e0c BEQ
        if S.R17 == S.R13 then S.pc = 0x389d4 else S.pc = 0x37e10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37e0c] = 1

EsoDoom.AotBlocks[0x37e10] = function(S)
        -- 0x00037e10 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037e14 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037e18 BEQ
        if S.R15 == S.R11 then S.pc = 0x3746c else S.pc = 0x37e1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37e10] = 3

EsoDoom.AotBlocks[0x37e14] = function(S)
        -- 0x00037e14 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037e18 BEQ
        if S.R15 == S.R11 then S.pc = 0x3746c else S.pc = 0x37e1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37e14] = 2

EsoDoom.AotBlocks[0x37e1c] = function(S)
        -- 0x00037e1c LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037e20 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37e08 else S.pc = 0x37e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37e1c] = 2

EsoDoom.AotBlocks[0x37e24] = function(S)
        -- 0x00037e24 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037e28 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037e2c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037e30 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037e34 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037e38 SH
        do local a = S.R6 + (8)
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
        -- 0x00037e3c JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x37e24] = 7

EsoDoom.AotBlocks[0x37e40] = function(S)
        -- 0x00037e40 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037e44 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00037e48 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037e4c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037e50 JAL
        S.R1 = 0x37e54
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x37e40] = 5

EsoDoom.AotBlocks[0x37e54] = function(S)
        -- 0x00037e54 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037e58 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037e5c BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x37e60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37e54] = 3

EsoDoom.AotBlocks[0x37e60] = function(S)
        -- 0x00037e60 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037e64 SH
        do local a = S.R13 + (18)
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
        -- 0x00037e68 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x37e6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37e60] = 3

EsoDoom.AotBlocks[0x37e6c] = function(S)
        -- 0x00037e6c LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037e70 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037e74 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037e78 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037e7c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037e80 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037e84 LUI
        S.R14 = 0x49a000
        -- 0x00037e88 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037e8c LH
        do local a = S.R6 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x00037e90 LH
        do local a = S.R6 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x00037e94 LH
        do local a = S.R6 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x00037e98 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037e9c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037ea0 JAL
        S.pc = 0x37eb8
        return
end
EsoDoom.AotBlockInsnCounts[0x37e6c] = 14

EsoDoom.AotBlocks[0x37ea4] = function(S)
        -- 0x00037ea4 BEQ
        if S.R16 == S.R13 then S.pc = 0x388a0 else S.pc = 0x37ea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37ea4] = 1

EsoDoom.AotBlocks[0x37ea8] = function(S)
        -- 0x00037ea8 BEQ
        if S.R17 == S.R13 then S.pc = 0x38964 else S.pc = 0x37eac end
        return
end
EsoDoom.AotBlockInsnCounts[0x37ea8] = 1

EsoDoom.AotBlocks[0x37eac] = function(S)
        -- 0x00037eac ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037eb0 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037eb4 BEQ
        if S.R15 == S.R11 then S.pc = 0x3746c else S.pc = 0x37eb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37eac] = 3

EsoDoom.AotBlocks[0x37eb8] = function(S)
        -- 0x00037eb8 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037ebc BNE
        if S.R10 ~= S.R13 then S.pc = 0x37ea4 else S.pc = 0x37ec0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37eb8] = 2

EsoDoom.AotBlocks[0x37ec0] = function(S)
        -- 0x00037ec0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037ec4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037ec8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037ecc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037ed0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037ed4 SH
        do local a = S.R6 + (8)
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
        -- 0x00037ed8 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x37ec0] = 7

EsoDoom.AotBlocks[0x37edc] = function(S)
        -- 0x00037edc ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037ee0 JAL
        S.pc = 0x37774
        return
end
EsoDoom.AotBlockInsnCounts[0x37edc] = 2

EsoDoom.AotBlocks[0x37ee4] = function(S)
        -- 0x00037ee4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00037ee8 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00037eec JAL
        S.pc = 0x37798
        return
end
EsoDoom.AotBlockInsnCounts[0x37ee4] = 3

EsoDoom.AotBlocks[0x37ef0] = function(S)
        -- 0x00037ef0 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037ef4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037ef8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037efc SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037f00 JAL
        S.R1 = 0x37f04
        S.pc = 0x24ce4
        return
end
EsoDoom.AotBlockInsnCounts[0x37ef0] = 5

EsoDoom.AotBlocks[0x37f04] = function(S)
        -- 0x00037f04 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037f08 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037f0c BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x37f10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37f04] = 3

EsoDoom.AotBlocks[0x37f10] = function(S)
        -- 0x00037f10 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037f14 SH
        do local a = S.R13 + (18)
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
        -- 0x00037f18 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x37f1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37f10] = 3

EsoDoom.AotBlocks[0x37f1c] = function(S)
        -- 0x00037f1c LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037f20 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037f24 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037f28 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037f2c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037f30 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037f34 LUI
        S.R14 = 0x49a000
        -- 0x00037f38 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037f3c LH
        do local a = S.R6 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x00037f40 LH
        do local a = S.R6 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x00037f44 LH
        do local a = S.R6 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x00037f48 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037f4c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037f50 JAL
        S.pc = 0x37f68
        return
end
EsoDoom.AotBlockInsnCounts[0x37f1c] = 14

EsoDoom.AotBlocks[0x37f54] = function(S)
        -- 0x00037f54 BEQ
        if S.R16 == S.R13 then S.pc = 0x38a44 else S.pc = 0x37f58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37f54] = 1

EsoDoom.AotBlocks[0x37f58] = function(S)
        -- 0x00037f58 BEQ
        if S.R17 == S.R13 then S.pc = 0x38bcc else S.pc = 0x37f5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37f58] = 1

EsoDoom.AotBlocks[0x37f5c] = function(S)
        -- 0x00037f5c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037f60 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037f64 BEQ
        if S.R11 == S.R15 then S.pc = 0x3746c else S.pc = 0x37f68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37f5c] = 3

EsoDoom.AotBlocks[0x37f68] = function(S)
        -- 0x00037f68 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037f6c BNE
        if S.R10 ~= S.R13 then S.pc = 0x37f54 else S.pc = 0x37f70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37f68] = 2

EsoDoom.AotBlocks[0x37f70] = function(S)
        -- 0x00037f70 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037f74 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037f78 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037f7c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037f80 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037f84 SH
        do local a = S.R6 + (8)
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
        -- 0x00037f88 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x37f70] = 7

EsoDoom.AotBlocks[0x37f8c] = function(S)
        -- 0x00037f8c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037f90 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037f94 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037f98 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037f9c JAL
        S.R1 = 0x37fa0
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x37f8c] = 5

EsoDoom.AotBlocks[0x37fa0] = function(S)
        -- 0x00037fa0 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037fa4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037fa8 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x37fac end
        return
end
EsoDoom.AotBlockInsnCounts[0x37fa0] = 3

EsoDoom.AotBlocks[0x37fac] = function(S)
        -- 0x00037fac LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037fb0 SH
        do local a = S.R13 + (18)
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
        -- 0x00037fb4 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x37fb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37fac] = 3

EsoDoom.AotBlocks[0x37fb8] = function(S)
        -- 0x00037fb8 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037fbc LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037fc0 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037fc4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037fc8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037fcc ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037fd0 LUI
        S.R14 = 0x49a000
        -- 0x00037fd4 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037fd8 LH
        do local a = S.R6 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x00037fdc LH
        do local a = S.R6 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x00037fe0 LH
        do local a = S.R6 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x00037fe4 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037fe8 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037fec JAL
        S.pc = 0x38004
        return
end
EsoDoom.AotBlockInsnCounts[0x37fb8] = 14

EsoDoom.AotBlocks[0x37ff0] = function(S)
        -- 0x00037ff0 BEQ
        if S.R16 == S.R13 then S.pc = 0x388bc else S.pc = 0x37ff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37ff0] = 1

EsoDoom.AotBlocks[0x37ff4] = function(S)
        -- 0x00037ff4 BEQ
        if S.R17 == S.R13 then S.pc = 0x388f4 else S.pc = 0x37ff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37ff4] = 1

EsoDoom.AotBlocks[0x37ff8] = function(S)
        -- 0x00037ff8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037ffc ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00038000 BEQ
        if S.R15 == S.R11 then S.pc = 0x3746c else S.pc = 0x38004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37ff8] = 3

EsoDoom.AotBlocks[0x38000] = function(S)
        -- 0x00038000 BEQ
        if S.R15 == S.R11 then S.pc = 0x3746c else S.pc = 0x38004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38000] = 1

EsoDoom.AotBlocks[0x38004] = function(S)
        -- 0x00038004 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00038008 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37ff0 else S.pc = 0x3800c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38004] = 2

EsoDoom.AotBlocks[0x3800c] = function(S)
        -- 0x0003800c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038010 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038014 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038018 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003801c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038020 SH
        do local a = S.R6 + (8)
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
        -- 0x00038024 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x3800c] = 7

EsoDoom.AotBlocks[0x38028] = function(S)
        -- 0x00038028 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003802c ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00038030 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00038034 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00038038 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0003803c JAL
        S.R1 = 0x38040
        S.pc = 0x2b868
        return
end
EsoDoom.AotBlockInsnCounts[0x38028] = 6

EsoDoom.AotBlocks[0x38040] = function(S)
        -- 0x00038040 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038044 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00038048 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x3804c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38040] = 3

EsoDoom.AotBlocks[0x3804c] = function(S)
        -- 0x0003804c LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00038050 SH
        do local a = S.R13 + (18)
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
        -- 0x00038054 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x38058 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3804c] = 3

EsoDoom.AotBlocks[0x38058] = function(S)
        -- 0x00038058 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x0003805c LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00038060 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00038064 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00038068 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003806c ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00038070 LUI
        S.R14 = 0x49a000
        -- 0x00038074 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00038078 LH
        do local a = S.R6 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x0003807c LH
        do local a = S.R6 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x00038080 LH
        do local a = S.R6 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x00038084 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00038088 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003808c JAL
        S.pc = 0x380a4
        return
end
EsoDoom.AotBlockInsnCounts[0x38058] = 14

EsoDoom.AotBlocks[0x38090] = function(S)
        -- 0x00038090 BEQ
        if S.R16 == S.R13 then S.pc = 0x389f0 else S.pc = 0x38094 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38090] = 1

EsoDoom.AotBlocks[0x38094] = function(S)
        -- 0x00038094 BEQ
        if S.R17 == S.R13 then S.pc = 0x38cac else S.pc = 0x38098 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38094] = 1

EsoDoom.AotBlocks[0x38098] = function(S)
        -- 0x00038098 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003809c ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000380a0 BEQ
        if S.R15 == S.R11 then S.pc = 0x3746c else S.pc = 0x380a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38098] = 3

EsoDoom.AotBlocks[0x380a4] = function(S)
        -- 0x000380a4 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000380a8 BNE
        if S.R10 ~= S.R13 then S.pc = 0x38090 else S.pc = 0x380ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x380a4] = 2

EsoDoom.AotBlocks[0x380ac] = function(S)
        -- 0x000380ac XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000380b0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000380b4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000380b8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000380bc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000380c0 SH
        do local a = S.R6 + (8)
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
        -- 0x000380c4 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x380ac] = 7

EsoDoom.AotBlocks[0x380c8] = function(S)
        -- 0x000380c8 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000380cc ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000380d0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000380d4 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000380d8 JAL
        S.R1 = 0x380dc
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x380c8] = 5

EsoDoom.AotBlocks[0x380dc] = function(S)
        -- 0x000380dc LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000380e0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000380e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x380e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x380dc] = 3

EsoDoom.AotBlocks[0x380e8] = function(S)
        -- 0x000380e8 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x000380ec SH
        do local a = S.R13 + (18)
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
        -- 0x000380f0 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x380f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x380e8] = 3

EsoDoom.AotBlocks[0x380f4] = function(S)
        -- 0x000380f4 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x000380f8 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000380fc SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00038100 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00038104 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00038108 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x0003810c LUI
        S.R14 = 0x49a000
        -- 0x00038110 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00038114 LH
        do local a = S.R6 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x00038118 LH
        do local a = S.R6 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x0003811c LH
        do local a = S.R6 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x00038120 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00038124 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00038128 JAL
        S.pc = 0x38140
        return
end
EsoDoom.AotBlockInsnCounts[0x380f4] = 14

EsoDoom.AotBlocks[0x3812c] = function(S)
        -- 0x0003812c BEQ
        if S.R16 == S.R13 then S.pc = 0x38a60 else S.pc = 0x38130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3812c] = 1

EsoDoom.AotBlocks[0x38130] = function(S)
        -- 0x00038130 BEQ
        if S.R17 == S.R13 then S.pc = 0x387a4 else S.pc = 0x38134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38130] = 1

EsoDoom.AotBlocks[0x38134] = function(S)
        -- 0x00038134 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00038138 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0003813c BEQ
        if S.R15 == S.R11 then S.pc = 0x3746c else S.pc = 0x38140 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38134] = 3

EsoDoom.AotBlocks[0x38140] = function(S)
        -- 0x00038140 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00038144 BNE
        if S.R10 ~= S.R13 then S.pc = 0x3812c else S.pc = 0x38148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38140] = 2

EsoDoom.AotBlocks[0x38148] = function(S)
        -- 0x00038148 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0003814c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038150 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038154 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038158 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003815c SH
        do local a = S.R6 + (8)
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
        -- 0x00038160 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38148] = 7

EsoDoom.AotBlocks[0x38164] = function(S)
        -- 0x00038164 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00038168 JAL
        S.pc = 0x37774
        return
end
EsoDoom.AotBlockInsnCounts[0x38164] = 2

EsoDoom.AotBlocks[0x3816c] = function(S)
        -- 0x0003816c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00038170 JAL
        S.pc = 0x37774
        return
end
EsoDoom.AotBlockInsnCounts[0x3816c] = 2

EsoDoom.AotBlocks[0x38174] = function(S)
        -- 0x00038174 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00038178 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003817c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00038180 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00038184 JAL
        S.R1 = 0x38188
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x38174] = 5

EsoDoom.AotBlocks[0x38188] = function(S)
        -- 0x00038188 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003818c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00038190 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x38194 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38188] = 3

EsoDoom.AotBlocks[0x38194] = function(S)
        -- 0x00038194 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00038198 SH
        do local a = S.R13 + (18)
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
        -- 0x0003819c BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x381a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x38194] = 3

EsoDoom.AotBlocks[0x381a0] = function(S)
        -- 0x000381a0 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x000381a4 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000381a8 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000381ac ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000381b0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000381b4 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x000381b8 LUI
        S.R14 = 0x49a000
        -- 0x000381bc ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000381c0 LH
        do local a = S.R6 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x000381c4 LH
        do local a = S.R6 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x000381c8 LH
        do local a = S.R6 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x000381cc SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000381d0 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000381d4 JAL
        S.pc = 0x381ec
        return
end
EsoDoom.AotBlockInsnCounts[0x381a0] = 14

EsoDoom.AotBlocks[0x381d8] = function(S)
        -- 0x000381d8 BEQ
        if S.R16 == S.R13 then S.pc = 0x38a28 else S.pc = 0x381dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x381d8] = 1

EsoDoom.AotBlocks[0x381dc] = function(S)
        -- 0x000381dc BEQ
        if S.R17 == S.R13 then S.pc = 0x38b5c else S.pc = 0x381e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x381dc] = 1

EsoDoom.AotBlocks[0x381e0] = function(S)
        -- 0x000381e0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000381e4 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000381e8 BEQ
        if S.R15 == S.R11 then S.pc = 0x3746c else S.pc = 0x381ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x381e0] = 3

EsoDoom.AotBlocks[0x381ec] = function(S)
        -- 0x000381ec LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000381f0 BNE
        if S.R10 ~= S.R13 then S.pc = 0x381d8 else S.pc = 0x381f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x381ec] = 2

EsoDoom.AotBlocks[0x381f4] = function(S)
        -- 0x000381f4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000381f8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000381fc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038200 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038204 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038208 SH
        do local a = S.R6 + (8)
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
        -- 0x0003820c JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x381f4] = 7

EsoDoom.AotBlocks[0x38210] = function(S)
        -- 0x00038210 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00038214 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00038218 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003821c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00038220 JAL
        S.R1 = 0x38224
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x38210] = 5

EsoDoom.AotBlocks[0x38224] = function(S)
        -- 0x00038224 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038228 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003822c BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x38230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38224] = 3

EsoDoom.AotBlocks[0x38230] = function(S)
        -- 0x00038230 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00038234 SH
        do local a = S.R13 + (18)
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
        -- 0x00038238 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x3823c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x38230] = 3

EsoDoom.AotBlocks[0x3823c] = function(S)
        -- 0x0003823c LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00038240 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00038244 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00038248 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003824c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00038250 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00038254 LUI
        S.R14 = 0x49a000
        -- 0x00038258 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x0003825c LH
        do local a = S.R6 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x00038260 LH
        do local a = S.R6 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x00038264 LH
        do local a = S.R6 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x00038268 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0003826c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00038270 JAL
        S.pc = 0x38288
        return
end
EsoDoom.AotBlockInsnCounts[0x3823c] = 14

EsoDoom.AotBlocks[0x38274] = function(S)
        -- 0x00038274 BEQ
        if S.R16 == S.R13 then S.pc = 0x38b94 else S.pc = 0x38278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38274] = 1

EsoDoom.AotBlocks[0x38278] = function(S)
        -- 0x00038278 BEQ
        if S.R17 == S.R13 then S.pc = 0x38b78 else S.pc = 0x3827c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38278] = 1

EsoDoom.AotBlocks[0x3827c] = function(S)
        -- 0x0003827c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00038280 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00038284 BEQ
        if S.R15 == S.R11 then S.pc = 0x3746c else S.pc = 0x38288 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3827c] = 3

EsoDoom.AotBlocks[0x38288] = function(S)
        -- 0x00038288 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003828c BNE
        if S.R10 ~= S.R13 then S.pc = 0x38274 else S.pc = 0x38290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38288] = 2

EsoDoom.AotBlocks[0x38290] = function(S)
        -- 0x00038290 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038294 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038298 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003829c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000382a0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000382a4 SH
        do local a = S.R6 + (8)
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
        -- 0x000382a8 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38290] = 7

EsoDoom.AotBlocks[0x382ac] = function(S)
        -- 0x000382ac ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000382b0 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000382b4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000382b8 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000382bc JAL
        S.R1 = 0x382c0
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x382ac] = 5

EsoDoom.AotBlocks[0x382c0] = function(S)
        -- 0x000382c0 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000382c4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000382c8 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x382cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x382c0] = 3

EsoDoom.AotBlocks[0x382cc] = function(S)
        -- 0x000382cc LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x000382d0 SH
        do local a = S.R13 + (18)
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
        -- 0x000382d4 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x382d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x382cc] = 3

EsoDoom.AotBlocks[0x382d8] = function(S)
        -- 0x000382d8 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x000382dc LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000382e0 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000382e4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000382e8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000382ec ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x000382f0 LUI
        S.R14 = 0x49a000
        -- 0x000382f4 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000382f8 LH
        do local a = S.R6 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x000382fc LH
        do local a = S.R6 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x00038300 LH
        do local a = S.R6 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x00038304 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00038308 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003830c JAL
        S.pc = 0x38324
        return
end
EsoDoom.AotBlockInsnCounts[0x382d8] = 14

EsoDoom.AotBlocks[0x38310] = function(S)
        -- 0x00038310 BEQ
        if S.R16 == S.R13 then S.pc = 0x38bb0 else S.pc = 0x38314 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38310] = 1

EsoDoom.AotBlocks[0x38314] = function(S)
        -- 0x00038314 BEQ
        if S.R17 == S.R13 then S.pc = 0x38be8 else S.pc = 0x38318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38314] = 1

EsoDoom.AotBlocks[0x38318] = function(S)
        -- 0x00038318 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003831c ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00038320 BEQ
        if S.R15 == S.R11 then S.pc = 0x3746c else S.pc = 0x38324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38318] = 3

EsoDoom.AotBlocks[0x38324] = function(S)
        -- 0x00038324 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00038328 BNE
        if S.R10 ~= S.R13 then S.pc = 0x38310 else S.pc = 0x3832c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38324] = 2

EsoDoom.AotBlocks[0x3832c] = function(S)
        -- 0x0003832c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038330 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038334 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038338 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003833c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038340 SH
        do local a = S.R6 + (8)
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
        -- 0x00038344 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x3832c] = 7

EsoDoom.AotBlocks[0x38348] = function(S)
        -- 0x00038348 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003834c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00038350 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00038354 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00038358 JAL
        S.R1 = 0x3835c
        S.pc = 0x1fe40
        return
end
EsoDoom.AotBlockInsnCounts[0x38348] = 5

EsoDoom.AotBlocks[0x3835c] = function(S)
        -- 0x0003835c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038360 BNE
        if S.R10 ~= S.R0 then S.pc = 0x374c4 else S.pc = 0x38364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3835c] = 2

EsoDoom.AotBlocks[0x38364] = function(S)
        -- 0x00038364 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038368 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38364] = 2

EsoDoom.AotBlocks[0x3836c] = function(S)
        -- 0x0003836c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00038370 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00038374 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00038378 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0003837c JAL
        S.R1 = 0x38380
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x3836c] = 5

EsoDoom.AotBlocks[0x38380] = function(S)
        -- 0x00038380 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038384 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00038388 BNE
        if S.R10 ~= S.R0 then S.pc = 0x38390 else S.pc = 0x3838c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38380] = 3

EsoDoom.AotBlocks[0x3838c] = function(S)
        -- 0x0003838c JAL
        S.pc = 0x3746c
        return
end
EsoDoom.AotBlockInsnCounts[0x3838c] = 1

EsoDoom.AotBlocks[0x38390] = function(S)
        -- 0x00038390 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00038394 SH
        do local a = S.R13 + (18)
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
        -- 0x00038398 BLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x383a0 else S.pc = 0x3839c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x38390] = 3

EsoDoom.AotBlocks[0x3839c] = function(S)
        -- 0x0003839c JAL
        S.pc = 0x3746c
        return
end
EsoDoom.AotBlockInsnCounts[0x3839c] = 1

EsoDoom.AotBlocks[0x383a0] = function(S)
        -- 0x000383a0 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x000383a4 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000383a8 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000383ac ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000383b0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000383b4 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x000383b8 LUI
        S.R14 = 0x49a000
        -- 0x000383bc ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000383c0 LH
        do local a = S.R6 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x000383c4 LH
        do local a = S.R6 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x000383c8 LH
        do local a = S.R6 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x000383cc SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000383d0 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000383d4 JAL
        S.pc = 0x383f0
        return
end
EsoDoom.AotBlockInsnCounts[0x383a0] = 14

EsoDoom.AotBlocks[0x383d8] = function(S)
        -- 0x000383d8 BEQ
        if S.R16 == S.R13 then S.pc = 0x38a0c else S.pc = 0x383dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x383d8] = 1

EsoDoom.AotBlocks[0x383dc] = function(S)
        -- 0x000383dc BEQ
        if S.R17 == S.R13 then S.pc = 0x38c3c else S.pc = 0x383e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x383dc] = 1

EsoDoom.AotBlocks[0x383e0] = function(S)
        -- 0x000383e0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000383e4 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000383e8 BNE
        if S.R15 ~= S.R11 then S.pc = 0x383f0 else S.pc = 0x383ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x383e0] = 3

EsoDoom.AotBlocks[0x383ec] = function(S)
        -- 0x000383ec JAL
        S.pc = 0x3746c
        return
end
EsoDoom.AotBlockInsnCounts[0x383ec] = 1

EsoDoom.AotBlocks[0x383f0] = function(S)
        -- 0x000383f0 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000383f4 BNE
        if S.R10 ~= S.R13 then S.pc = 0x383d8 else S.pc = 0x383f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x383f0] = 2

EsoDoom.AotBlocks[0x383f8] = function(S)
        -- 0x000383f8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000383fc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038400 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038404 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038408 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003840c SH
        do local a = S.R6 + (8)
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
        -- 0x00038410 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x383f8] = 7

EsoDoom.AotBlocks[0x38414] = function(S)
        -- 0x00038414 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00038418 JAL
        S.pc = 0x37774
        return
end
EsoDoom.AotBlockInsnCounts[0x38414] = 2

EsoDoom.AotBlocks[0x3841c] = function(S)
        -- 0x0003841c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00038420 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00038424 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00038428 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0003842c JAL
        S.R1 = 0x38430
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x3841c] = 5

EsoDoom.AotBlocks[0x38430] = function(S)
        -- 0x00038430 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038434 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00038438 BNE
        if S.R10 ~= S.R0 then S.pc = 0x38440 else S.pc = 0x3843c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38430] = 3

EsoDoom.AotBlocks[0x3843c] = function(S)
        -- 0x0003843c JAL
        S.pc = 0x3746c
        return
end
EsoDoom.AotBlockInsnCounts[0x3843c] = 1

EsoDoom.AotBlocks[0x38440] = function(S)
        -- 0x00038440 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00038444 SH
        do local a = S.R13 + (18)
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
        -- 0x00038448 BLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x38450 else S.pc = 0x3844c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x38440] = 3

EsoDoom.AotBlocks[0x3844c] = function(S)
        -- 0x0003844c JAL
        S.pc = 0x3746c
        return
end
EsoDoom.AotBlockInsnCounts[0x3844c] = 1

EsoDoom.AotBlocks[0x38450] = function(S)
        -- 0x00038450 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00038454 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00038458 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0003845c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00038460 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00038464 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00038468 LUI
        S.R14 = 0x49a000
        -- 0x0003846c ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00038470 LH
        do local a = S.R6 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x00038474 LH
        do local a = S.R6 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x00038478 LH
        do local a = S.R6 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x0003847c SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00038480 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00038484 JAL
        S.pc = 0x384a0
        return
end
EsoDoom.AotBlockInsnCounts[0x38450] = 14

EsoDoom.AotBlocks[0x38488] = function(S)
        -- 0x00038488 BEQ
        if S.R16 == S.R13 then S.pc = 0x38c04 else S.pc = 0x3848c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38488] = 1

EsoDoom.AotBlocks[0x3848c] = function(S)
        -- 0x0003848c BEQ
        if S.R17 == S.R13 then S.pc = 0x38cc8 else S.pc = 0x38490 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3848c] = 1

EsoDoom.AotBlocks[0x38490] = function(S)
        -- 0x00038490 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00038494 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00038498 BNE
        if S.R11 ~= S.R15 then S.pc = 0x384a0 else S.pc = 0x3849c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38490] = 3

EsoDoom.AotBlocks[0x3849c] = function(S)
        -- 0x0003849c JAL
        S.pc = 0x3746c
        return
end
EsoDoom.AotBlockInsnCounts[0x3849c] = 1

EsoDoom.AotBlocks[0x384a0] = function(S)
        -- 0x000384a0 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000384a4 BNE
        if S.R10 ~= S.R13 then S.pc = 0x38488 else S.pc = 0x384a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x384a0] = 2

EsoDoom.AotBlocks[0x384a8] = function(S)
        -- 0x000384a8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000384ac SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000384b0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000384b4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000384b8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000384bc SH
        do local a = S.R6 + (8)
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
        -- 0x000384c0 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x384a8] = 7

EsoDoom.AotBlocks[0x384c4] = function(S)
        -- 0x000384c4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000384c8 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000384cc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000384d0 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000384d4 JAL
        S.R1 = 0x384d8
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x384c4] = 5

EsoDoom.AotBlocks[0x384d8] = function(S)
        -- 0x000384d8 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000384dc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000384e0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x384e8 else S.pc = 0x384e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x384d8] = 3

EsoDoom.AotBlocks[0x384e4] = function(S)
        -- 0x000384e4 JAL
        S.pc = 0x3746c
        return
end
EsoDoom.AotBlockInsnCounts[0x384e4] = 1

EsoDoom.AotBlocks[0x384e8] = function(S)
        -- 0x000384e8 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x000384ec SH
        do local a = S.R13 + (18)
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
        -- 0x000384f0 BLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x384f8 else S.pc = 0x384f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x384e8] = 3

EsoDoom.AotBlocks[0x384f4] = function(S)
        -- 0x000384f4 JAL
        S.pc = 0x3746c
        return
end
EsoDoom.AotBlockInsnCounts[0x384f4] = 1

EsoDoom.AotBlocks[0x384f8] = function(S)
        -- 0x000384f8 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x000384fc LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00038500 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00038504 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00038508 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003850c ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00038510 LUI
        S.R14 = 0x49a000
        -- 0x00038514 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00038518 LH
        do local a = S.R6 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x0003851c LH
        do local a = S.R6 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x00038520 LH
        do local a = S.R6 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x00038524 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00038528 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003852c JAL
        S.pc = 0x38548
        return
end
EsoDoom.AotBlockInsnCounts[0x384f8] = 14

EsoDoom.AotBlocks[0x38530] = function(S)
        -- 0x00038530 BEQ
        if S.R16 == S.R13 then S.pc = 0x38c20 else S.pc = 0x38534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38530] = 1

EsoDoom.AotBlocks[0x38534] = function(S)
        -- 0x00038534 BEQ
        if S.R17 == S.R13 then S.pc = 0x38c58 else S.pc = 0x38538 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38534] = 1

EsoDoom.AotBlocks[0x38538] = function(S)
        -- 0x00038538 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003853c ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00038540 BNE
        if S.R11 ~= S.R15 then S.pc = 0x38548 else S.pc = 0x38544 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38538] = 3

EsoDoom.AotBlocks[0x38544] = function(S)
        -- 0x00038544 JAL
        S.pc = 0x3746c
        return
end
EsoDoom.AotBlockInsnCounts[0x38544] = 1

EsoDoom.AotBlocks[0x38548] = function(S)
        -- 0x00038548 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003854c BNE
        if S.R10 ~= S.R13 then S.pc = 0x38530 else S.pc = 0x38550 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38548] = 2

EsoDoom.AotBlocks[0x38550] = function(S)
        -- 0x00038550 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038554 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038558 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003855c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038560 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038564 SH
        do local a = S.R6 + (8)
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
        -- 0x00038568 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38550] = 7

EsoDoom.AotBlocks[0x3856c] = function(S)
        -- 0x0003856c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00038570 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00038574 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00038578 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003857c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00038580 JAL
        S.R1 = 0x38584
        S.pc = 0x2b868
        return
end
EsoDoom.AotBlockInsnCounts[0x3856c] = 6

EsoDoom.AotBlocks[0x38584] = function(S)
        -- 0x00038584 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038588 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003858c BNE
        if S.R10 ~= S.R0 then S.pc = 0x38594 else S.pc = 0x38590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38584] = 3

EsoDoom.AotBlocks[0x38590] = function(S)
        -- 0x00038590 JAL
        S.pc = 0x3746c
        return
end
EsoDoom.AotBlockInsnCounts[0x38590] = 1

EsoDoom.AotBlocks[0x38594] = function(S)
        -- 0x00038594 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00038598 SH
        do local a = S.R13 + (18)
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
        -- 0x0003859c BLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x385a4 else S.pc = 0x385a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x38594] = 3

EsoDoom.AotBlocks[0x385a0] = function(S)
        -- 0x000385a0 JAL
        S.pc = 0x3746c
        return
end
EsoDoom.AotBlockInsnCounts[0x385a0] = 1

EsoDoom.AotBlocks[0x385a4] = function(S)
        -- 0x000385a4 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x000385a8 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000385ac SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000385b0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000385b4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000385b8 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x000385bc LUI
        S.R14 = 0x49a000
        -- 0x000385c0 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000385c4 LH
        do local a = S.R6 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x000385c8 LH
        do local a = S.R6 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x000385cc LH
        do local a = S.R6 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x000385d0 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000385d4 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000385d8 JAL
        S.pc = 0x385f4
        return
end
EsoDoom.AotBlockInsnCounts[0x385a4] = 14

EsoDoom.AotBlocks[0x385dc] = function(S)
        -- 0x000385dc BEQ
        if S.R16 == S.R13 then S.pc = 0x387c0 else S.pc = 0x385e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x385dc] = 1

EsoDoom.AotBlocks[0x385e0] = function(S)
        -- 0x000385e0 BEQ
        if S.R17 == S.R13 then S.pc = 0x3876c else S.pc = 0x385e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x385e0] = 1

EsoDoom.AotBlocks[0x385e4] = function(S)
        -- 0x000385e4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000385e8 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000385ec BNE
        if S.R11 ~= S.R15 then S.pc = 0x385f4 else S.pc = 0x385f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x385e4] = 3

EsoDoom.AotBlocks[0x385f0] = function(S)
        -- 0x000385f0 JAL
        S.pc = 0x3746c
        return
end
EsoDoom.AotBlockInsnCounts[0x385f0] = 1

EsoDoom.AotBlocks[0x385f4] = function(S)
        -- 0x000385f4 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000385f8 BNE
        if S.R10 ~= S.R13 then S.pc = 0x385dc else S.pc = 0x385fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x385f4] = 2

EsoDoom.AotBlocks[0x385fc] = function(S)
        -- 0x000385fc XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038600 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038604 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038608 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003860c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038610 SH
        do local a = S.R6 + (8)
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
        -- 0x00038614 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x385fc] = 7

EsoDoom.AotBlocks[0x38618] = function(S)
        -- 0x00038618 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003861c ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00038620 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00038624 JAL
        S.R1 = 0x38628
        S.pc = 0x26930
        return
end
EsoDoom.AotBlockInsnCounts[0x38618] = 4

EsoDoom.AotBlocks[0x38624] = function(S)
        -- 0x00038624 JAL
        S.R1 = 0x38628
        S.pc = 0x26930
        return
end
EsoDoom.AotBlockInsnCounts[0x38624] = 1

EsoDoom.AotBlocks[0x38628] = function(S)
        -- 0x00038628 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003862c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038630 JAL
        S.R1 = 0x38634
        S.pc = 0x36c2c
        return
end
EsoDoom.AotBlockInsnCounts[0x38628] = 3

EsoDoom.AotBlocks[0x38634] = function(S)
        -- 0x00038634 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038638 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38634] = 2

EsoDoom.AotBlocks[0x3863c] = function(S)
        -- 0x0003863c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00038640 ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00038644 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00038648 JAL
        S.R1 = 0x3864c
        S.pc = 0x26930
        return
end
EsoDoom.AotBlockInsnCounts[0x3863c] = 4

EsoDoom.AotBlocks[0x3864c] = function(S)
        -- 0x0003864c LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038650 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038654 JAL
        S.R1 = 0x38658
        S.pc = 0x36c2c
        return
end
EsoDoom.AotBlockInsnCounts[0x3864c] = 3

EsoDoom.AotBlocks[0x38658] = function(S)
        -- 0x00038658 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003865c JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38658] = 2

EsoDoom.AotBlocks[0x38660] = function(S)
        -- 0x00038660 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00038664 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00038668 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003866c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00038670 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00038674 JAL
        S.R1 = 0x38678
        S.pc = 0x1fe40
        return
end
EsoDoom.AotBlockInsnCounts[0x38660] = 6

EsoDoom.AotBlocks[0x38678] = function(S)
        -- 0x00038678 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003867c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00038680 BNE
        if S.R10 ~= S.R0 then S.pc = 0x38688 else S.pc = 0x38684 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38678] = 3

EsoDoom.AotBlocks[0x38684] = function(S)
        -- 0x00038684 JAL
        S.pc = 0x3746c
        return
end
EsoDoom.AotBlockInsnCounts[0x38684] = 1

EsoDoom.AotBlocks[0x38688] = function(S)
        -- 0x00038688 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x0003868c SH
        do local a = S.R13 + (18)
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
        -- 0x00038690 BLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x38698 else S.pc = 0x38694 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x38688] = 3

EsoDoom.AotBlocks[0x38694] = function(S)
        -- 0x00038694 JAL
        S.pc = 0x3746c
        return
end
EsoDoom.AotBlockInsnCounts[0x38694] = 1

EsoDoom.AotBlocks[0x38698] = function(S)
        -- 0x00038698 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x0003869c LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000386a0 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000386a4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000386a8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000386ac ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x000386b0 LUI
        S.R14 = 0x49a000
        -- 0x000386b4 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000386b8 LH
        do local a = S.R6 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x000386bc LH
        do local a = S.R6 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x000386c0 LH
        do local a = S.R6 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x000386c4 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000386c8 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000386cc JAL
        S.pc = 0x386e8
        return
end
EsoDoom.AotBlockInsnCounts[0x38698] = 14

EsoDoom.AotBlocks[0x386d0] = function(S)
        -- 0x000386d0 BEQ
        if S.R16 == S.R13 then S.pc = 0x38b40 else S.pc = 0x386d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x386d0] = 1

EsoDoom.AotBlocks[0x386d4] = function(S)
        -- 0x000386d4 BEQ
        if S.R17 == S.R13 then S.pc = 0x38b24 else S.pc = 0x386d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x386d4] = 1

EsoDoom.AotBlocks[0x386d8] = function(S)
        -- 0x000386d8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000386dc ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000386e0 BNE
        if S.R11 ~= S.R15 then S.pc = 0x386e8 else S.pc = 0x386e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x386d8] = 3

EsoDoom.AotBlocks[0x386e4] = function(S)
        -- 0x000386e4 JAL
        S.pc = 0x3746c
        return
end
EsoDoom.AotBlockInsnCounts[0x386e4] = 1

EsoDoom.AotBlocks[0x386e8] = function(S)
        -- 0x000386e8 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000386ec BNE
        if S.R10 ~= S.R13 then S.pc = 0x386d0 else S.pc = 0x386f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x386e8] = 2

EsoDoom.AotBlocks[0x386f0] = function(S)
        -- 0x000386f0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000386f4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000386f8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000386fc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038700 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038704 SH
        do local a = S.R6 + (8)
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
        -- 0x00038708 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x386f0] = 7

EsoDoom.AotBlocks[0x3870c] = function(S)
        -- 0x0003870c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038710 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038714 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038718 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003871c SH
        do local a = S.R6 + (12)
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
        -- 0x00038720 JAL
        S.pc = 0x37cf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3870c] = 6

EsoDoom.AotBlocks[0x38714] = function(S)
        -- 0x00038714 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038718 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003871c SH
        do local a = S.R6 + (12)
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
        -- 0x00038720 JAL
        S.pc = 0x37cf8
        return
end
EsoDoom.AotBlockInsnCounts[0x38714] = 4

EsoDoom.AotBlocks[0x38724] = function(S)
        -- 0x00038724 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038728 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003872c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038730 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038734 SH
        do local a = S.R6 + (12)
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
        -- 0x00038738 JAL
        S.pc = 0x3775c
        return
end
EsoDoom.AotBlockInsnCounts[0x38724] = 6

EsoDoom.AotBlocks[0x3873c] = function(S)
        -- 0x0003873c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038740 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038744 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038748 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003874c SH
        do local a = S.R6 + (10)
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
        -- 0x00038750 JAL
        S.pc = 0x3775c
        return
end
EsoDoom.AotBlockInsnCounts[0x3873c] = 6

EsoDoom.AotBlocks[0x38754] = function(S)
        -- 0x00038754 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038758 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003875c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038760 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038764 SH
        do local a = S.R6 + (10)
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
        -- 0x00038768 JAL
        S.pc = 0x37cf8
        return
end
EsoDoom.AotBlockInsnCounts[0x38754] = 6

EsoDoom.AotBlocks[0x3876c] = function(S)
        -- 0x0003876c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038770 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038774 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038778 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003877c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038780 SH
        do local a = S.R6 + (10)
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
        -- 0x00038784 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x3876c] = 7

EsoDoom.AotBlocks[0x38788] = function(S)
        -- 0x00038788 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0003878c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038790 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038794 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038798 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003879c SH
        do local a = S.R6 + (10)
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
        -- 0x000387a0 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38788] = 7

EsoDoom.AotBlocks[0x387a4] = function(S)
        -- 0x000387a4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000387a8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000387ac ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000387b0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000387b4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000387b8 SH
        do local a = S.R6 + (10)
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
        -- 0x000387bc JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x387a4] = 7

EsoDoom.AotBlocks[0x387c0] = function(S)
        -- 0x000387c0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000387c4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000387c8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000387cc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000387d0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000387d4 SH
        do local a = S.R6 + (12)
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
        -- 0x000387d8 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x387c0] = 7

EsoDoom.AotBlocks[0x387dc] = function(S)
        -- 0x000387dc XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000387e0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000387e4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000387e8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000387ec ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000387f0 SH
        do local a = S.R6 + (12)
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
        -- 0x000387f4 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x387dc] = 7

EsoDoom.AotBlocks[0x387f8] = function(S)
        -- 0x000387f8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000387fc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038800 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038804 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038808 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003880c SH
        do local a = S.R6 + (12)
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
        -- 0x00038810 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x387f8] = 7

EsoDoom.AotBlocks[0x38814] = function(S)
        -- 0x00038814 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038818 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003881c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038820 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038824 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038828 SH
        do local a = S.R6 + (12)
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
        -- 0x0003882c JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38814] = 7

EsoDoom.AotBlocks[0x38830] = function(S)
        -- 0x00038830 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038834 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038838 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003883c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038840 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038844 SH
        do local a = S.R6 + (10)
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
        -- 0x00038848 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38830] = 7

EsoDoom.AotBlocks[0x3884c] = function(S)
        -- 0x0003884c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038850 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038854 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038858 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003885c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038860 SH
        do local a = S.R6 + (10)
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
        -- 0x00038864 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x3884c] = 7

EsoDoom.AotBlocks[0x38868] = function(S)
        -- 0x00038868 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0003886c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038870 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038874 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038878 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003887c SH
        do local a = S.R6 + (12)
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
        -- 0x00038880 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38868] = 7

EsoDoom.AotBlocks[0x38884] = function(S)
        -- 0x00038884 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038888 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003888c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038890 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038894 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038898 SH
        do local a = S.R6 + (12)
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
        -- 0x0003889c JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38884] = 7

EsoDoom.AotBlocks[0x388a0] = function(S)
        -- 0x000388a0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000388a4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000388a8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000388ac LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000388b0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000388b4 SH
        do local a = S.R6 + (12)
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
        -- 0x000388b8 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x388a0] = 7

EsoDoom.AotBlocks[0x388bc] = function(S)
        -- 0x000388bc XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000388c0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000388c4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000388c8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000388cc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000388d0 SH
        do local a = S.R6 + (12)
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
        -- 0x000388d4 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x388bc] = 7

EsoDoom.AotBlocks[0x388c8] = function(S)
        -- 0x000388c8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000388cc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000388d0 SH
        do local a = S.R6 + (12)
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
        -- 0x000388d4 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x388c8] = 4

EsoDoom.AotBlocks[0x388d8] = function(S)
        -- 0x000388d8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000388dc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000388e0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000388e4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000388e8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000388ec SH
        do local a = S.R6 + (10)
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
        -- 0x000388f0 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x388d8] = 7

EsoDoom.AotBlocks[0x388f4] = function(S)
        -- 0x000388f4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000388f8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000388fc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038900 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038904 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038908 SH
        do local a = S.R6 + (10)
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
        -- 0x0003890c JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x388f4] = 7

EsoDoom.AotBlocks[0x38910] = function(S)
        -- 0x00038910 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038914 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038918 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003891c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038920 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038924 SH
        do local a = S.R6 + (10)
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
        -- 0x00038928 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38910] = 7

EsoDoom.AotBlocks[0x3892c] = function(S)
        -- 0x0003892c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038930 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038934 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038938 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003893c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038940 SH
        do local a = S.R6 + (10)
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
        -- 0x00038944 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x3892c] = 7

EsoDoom.AotBlocks[0x38948] = function(S)
        -- 0x00038948 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0003894c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038950 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038954 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038958 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003895c SH
        do local a = S.R6 + (10)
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
        -- 0x00038960 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38948] = 7

EsoDoom.AotBlocks[0x38964] = function(S)
        -- 0x00038964 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038968 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003896c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038970 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038974 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038978 SH
        do local a = S.R6 + (10)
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
        -- 0x0003897c JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38964] = 7

EsoDoom.AotBlocks[0x38980] = function(S)
        -- 0x00038980 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038984 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038988 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003898c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038990 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038994 SH
        do local a = S.R6 + (12)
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
        -- 0x00038998 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38980] = 7

EsoDoom.AotBlocks[0x3899c] = function(S)
        -- 0x0003899c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000389a0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000389a4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000389a8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000389ac ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000389b0 SH
        do local a = S.R6 + (12)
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
        -- 0x000389b4 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x3899c] = 7

EsoDoom.AotBlocks[0x389b8] = function(S)
        -- 0x000389b8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000389bc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000389c0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000389c4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000389c8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000389cc SH
        do local a = S.R6 + (10)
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
        -- 0x000389d0 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x389b8] = 7

EsoDoom.AotBlocks[0x389d4] = function(S)
        -- 0x000389d4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000389d8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000389dc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000389e0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000389e4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000389e8 SH
        do local a = S.R6 + (10)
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
        -- 0x000389ec JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x389d4] = 7

EsoDoom.AotBlocks[0x389f0] = function(S)
        -- 0x000389f0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000389f4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000389f8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000389fc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038a00 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038a04 SH
        do local a = S.R6 + (12)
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
        -- 0x00038a08 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x389f0] = 7

EsoDoom.AotBlocks[0x389fc] = function(S)
        -- 0x000389fc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038a00 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038a04 SH
        do local a = S.R6 + (12)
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
        -- 0x00038a08 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x389fc] = 4

EsoDoom.AotBlocks[0x38a0c] = function(S)
        -- 0x00038a0c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038a10 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038a14 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038a18 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038a1c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038a20 SH
        do local a = S.R6 + (12)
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
        -- 0x00038a24 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38a0c] = 7

EsoDoom.AotBlocks[0x38a28] = function(S)
        -- 0x00038a28 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038a2c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038a30 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038a34 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038a38 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038a3c SH
        do local a = S.R6 + (12)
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
        -- 0x00038a40 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38a28] = 7

EsoDoom.AotBlocks[0x38a44] = function(S)
        -- 0x00038a44 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038a48 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038a4c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038a50 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038a54 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038a58 SH
        do local a = S.R6 + (12)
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
        -- 0x00038a5c JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38a44] = 7

EsoDoom.AotBlocks[0x38a60] = function(S)
        -- 0x00038a60 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038a64 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038a68 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038a6c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038a70 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038a74 SH
        do local a = S.R6 + (12)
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
        -- 0x00038a78 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38a60] = 7

EsoDoom.AotBlocks[0x38a7c] = function(S)
        -- 0x00038a7c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038a80 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038a84 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038a88 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00038a8c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038a90 SH
        do local a = S.R6 + (10)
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
        -- 0x00038a94 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38a7c] = 7

EsoDoom.AotBlocks[0x38a98] = function(S)
        -- 0x00038a98 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038a9c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038aa0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038aa4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038aa8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038aac SH
        do local a = S.R6 + (12)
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
        -- 0x00038ab0 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38a98] = 7

EsoDoom.AotBlocks[0x38ab4] = function(S)
        -- 0x00038ab4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038ab8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038abc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038ac0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038ac4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038ac8 SH
        do local a = S.R6 + (12)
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
        -- 0x00038acc JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38ab4] = 7

EsoDoom.AotBlocks[0x38ad0] = function(S)
        -- 0x00038ad0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038ad4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038ad8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038adc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038ae0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038ae4 SH
        do local a = S.R6 + (12)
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
        -- 0x00038ae8 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38ad0] = 7

EsoDoom.AotBlocks[0x38aec] = function(S)
        -- 0x00038aec XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038af0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038af4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038af8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038afc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038b00 SH
        do local a = S.R6 + (10)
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
        -- 0x00038b04 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38aec] = 7

EsoDoom.AotBlocks[0x38b08] = function(S)
        -- 0x00038b08 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038b0c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038b10 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038b14 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038b18 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038b1c SH
        do local a = S.R6 + (10)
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
        -- 0x00038b20 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38b08] = 7

EsoDoom.AotBlocks[0x38b24] = function(S)
        -- 0x00038b24 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038b28 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038b2c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038b30 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038b34 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038b38 SH
        do local a = S.R6 + (10)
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
        -- 0x00038b3c JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38b24] = 7

EsoDoom.AotBlocks[0x38b40] = function(S)
        -- 0x00038b40 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038b44 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038b48 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038b4c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038b50 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038b54 SH
        do local a = S.R6 + (12)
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
        -- 0x00038b58 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38b40] = 7

EsoDoom.AotBlocks[0x38b5c] = function(S)
        -- 0x00038b5c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038b60 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038b64 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038b68 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038b6c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038b70 SH
        do local a = S.R6 + (10)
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
        -- 0x00038b74 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38b5c] = 7

EsoDoom.AotBlocks[0x38b70] = function(S)
        -- 0x00038b70 SH
        do local a = S.R6 + (10)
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
        -- 0x00038b74 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38b70] = 2

EsoDoom.AotBlocks[0x38b78] = function(S)
        -- 0x00038b78 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038b7c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038b80 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038b84 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038b88 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038b8c SH
        do local a = S.R6 + (10)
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
        -- 0x00038b90 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38b78] = 7

EsoDoom.AotBlocks[0x38b94] = function(S)
        -- 0x00038b94 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038b98 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038b9c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038ba0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038ba4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038ba8 SH
        do local a = S.R6 + (12)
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
        -- 0x00038bac JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38b94] = 7

EsoDoom.AotBlocks[0x38bb0] = function(S)
        -- 0x00038bb0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038bb4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038bb8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038bbc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038bc0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038bc4 SH
        do local a = S.R6 + (12)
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
        -- 0x00038bc8 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38bb0] = 7

EsoDoom.AotBlocks[0x38bcc] = function(S)
        -- 0x00038bcc XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038bd0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038bd4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038bd8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038bdc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038be0 SH
        do local a = S.R6 + (10)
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
        -- 0x00038be4 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38bcc] = 7

EsoDoom.AotBlocks[0x38be8] = function(S)
        -- 0x00038be8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038bec SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038bf0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038bf4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038bf8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038bfc SH
        do local a = S.R6 + (10)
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
        -- 0x00038c00 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38be8] = 7

EsoDoom.AotBlocks[0x38c04] = function(S)
        -- 0x00038c04 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038c08 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038c0c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038c10 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038c14 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038c18 SH
        do local a = S.R6 + (12)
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
        -- 0x00038c1c JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38c04] = 7

EsoDoom.AotBlocks[0x38c20] = function(S)
        -- 0x00038c20 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038c24 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038c28 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038c2c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038c30 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038c34 SH
        do local a = S.R6 + (12)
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
        -- 0x00038c38 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38c20] = 7

EsoDoom.AotBlocks[0x38c3c] = function(S)
        -- 0x00038c3c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038c40 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038c44 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038c48 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038c4c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038c50 SH
        do local a = S.R6 + (10)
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
        -- 0x00038c54 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38c3c] = 7

EsoDoom.AotBlocks[0x38c58] = function(S)
        -- 0x00038c58 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038c5c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038c60 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038c64 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038c68 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038c6c SH
        do local a = S.R6 + (10)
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
        -- 0x00038c70 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38c58] = 7

EsoDoom.AotBlocks[0x38c74] = function(S)
        -- 0x00038c74 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038c78 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038c7c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038c80 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038c84 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038c88 SH
        do local a = S.R6 + (12)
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
        -- 0x00038c8c JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38c74] = 7

EsoDoom.AotBlocks[0x38c90] = function(S)
        -- 0x00038c90 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038c94 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038c98 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038c9c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038ca0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038ca4 SH
        do local a = S.R6 + (12)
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
        -- 0x00038ca8 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38c90] = 7

EsoDoom.AotBlocks[0x38cac] = function(S)
        -- 0x00038cac XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038cb0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038cb4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038cb8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038cbc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038cc0 SH
        do local a = S.R6 + (10)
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
        -- 0x00038cc4 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38cac] = 7

EsoDoom.AotBlocks[0x38cc8] = function(S)
        -- 0x00038cc8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038ccc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038cd0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038cd4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038cd8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038cdc SH
        do local a = S.R6 + (10)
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
        -- 0x00038ce0 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x38cc8] = 7

EsoDoom.AotBlocks[0x38ce4] = function(S)
        -- 0x00038ce4 LHU
        do local a = S.R11 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00038ce8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x20)
        -- 0x00038cec BEQ
        if S.R15 == S.R0 then S.pc = 0x38cf4 else S.pc = 0x38cf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38ce4] = 3

EsoDoom.AotBlocks[0x38cf0] = function(S)
        -- 0x00038cf0 JAL
        S.pc = 0x373e4
        return
end
EsoDoom.AotBlockInsnCounts[0x38cf0] = 1

EsoDoom.AotBlocks[0x38cf4] = function(S)
        -- 0x00038cf4 LH
        do local a = S.R11 + (18); local m = a % 4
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
        -- 0x00038cf8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038cfc BNE
        if S.R15 ~= S.R14 then S.pc = 0x38d04 else S.pc = 0x38d00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38cf4] = 3

EsoDoom.AotBlocks[0x38d00] = function(S)
        -- 0x00038d00 JAL
        S.pc = 0x37460
        return
end
EsoDoom.AotBlockInsnCounts[0x38d00] = 1

EsoDoom.AotBlocks[0x38d04] = function(S)
        -- 0x00038d04 JAL
        S.pc = 0x3744c
        return
end
EsoDoom.AotBlockInsnCounts[0x38d04] = 1

EsoDoom.AotBlocks[0x38d08] = function(S)
        -- 0x00038d08 LW
        S.R13 = S.mem[(S.R12 + (104))] or 0
        -- 0x00038d0c LUI
        S.R15 = 0x10000
        -- 0x00038d10 AND
        S.R14 = EsoDoom.BitAnd(S.R13, S.R15)
        -- 0x00038d14 BNE
        if S.R14 ~= S.R0 then S.pc = 0x38ef8 else S.pc = 0x38d18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38d08] = 4

EsoDoom.AotBlocks[0x38d18] = function(S)
        -- 0x00038d18 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038d1c BEQ
        if S.R11 == S.R15 then S.pc = 0x38ef8 else S.pc = 0x38d20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38d18] = 2

EsoDoom.AotBlocks[0x38d20] = function(S)
        -- 0x00038d20 LW
        S.R6 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00038d24 BGE
        do local a = S.R0; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x38ef8 else S.pc = 0x38d28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x38d20] = 2

EsoDoom.AotBlocks[0x38d28] = function(S)
        -- 0x00038d28 LW
        S.R30 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00038d2c LUI
        S.R16 = 0x49a000
        -- 0x00038d30 LH
        do local a = S.R10 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R28 = h end
        -- 0x00038d34 ADDI
        S.R16 = BitAnd((S.R16 + (1528)), 0xFFFFFFFF)
        -- 0x00038d38 LUI
        S.R17 = 0x2a000
        -- 0x00038d3c LUI
        S.R10 = 0xba2e9000
        -- 0x00038d40 LW
        S.R31 = S.mem[(S.R16 + (4))] or 0
        -- 0x00038d44 ADDI
        S.R13 = BitAnd((S.R30 + (16)), 0xFFFFFFFF)
        -- 0x00038d48 ADDI
        S.R17 = BitAnd((S.R17 + (1948)), 0xFFFFFFFF)
        -- 0x00038d4c ADDI
        S.R10 = BitAnd((S.R10 + (-1117)), 0xFFFFFFFF)
        -- 0x00038d50 ADDI
        S.R29 = BitAnd((S.R0 + (41)), 0xFFFFFFFF)
        -- 0x00038d54 JAL
        S.pc = 0x38d64
        return
end
EsoDoom.AotBlockInsnCounts[0x38d28] = 12

EsoDoom.AotBlocks[0x38d58] = function(S)
        -- 0x00038d58 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00038d5c ADDI
        S.R13 = BitAnd((S.R13 + (88)), 0xFFFFFFFF)
        -- 0x00038d60 BEQ
        if S.R14 == S.R6 then S.pc = 0x38ef8 else S.pc = 0x38d64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38d58] = 3

EsoDoom.AotBlocks[0x38d64] = function(S)
        -- 0x00038d64 LH
        do local a = S.R13 + (0); local m = a % 4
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
        -- 0x00038d68 BNE
        if S.R15 ~= S.R28 then S.pc = 0x38d58 else S.pc = 0x38d6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38d64] = 2

EsoDoom.AotBlocks[0x38d6c] = function(S)
        -- 0x00038d6c BEQ
        if S.R31 == S.R16 then S.pc = 0x38d58 else S.pc = 0x38d70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38d6c] = 1

EsoDoom.AotBlocks[0x38d70] = function(S)
        -- 0x00038d70 ADDI
        S.R15 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x00038d74 JAL
        S.pc = 0x38d80
        return
end
EsoDoom.AotBlockInsnCounts[0x38d70] = 2

EsoDoom.AotBlocks[0x38d78] = function(S)
        -- 0x00038d78 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00038d7c BEQ
        if S.R15 == S.R16 then S.pc = 0x38d58 else S.pc = 0x38d80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38d78] = 2

EsoDoom.AotBlocks[0x38d80] = function(S)
        -- 0x00038d80 LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x00038d84 BNE
        if S.R11 ~= S.R17 then S.pc = 0x38d78 else S.pc = 0x38d88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38d80] = 2

EsoDoom.AotBlocks[0x38d88] = function(S)
        -- 0x00038d88 LW
        S.R11 = S.mem[(S.R15 + (88))] or 0
        -- 0x00038d8c BNE
        if S.R11 ~= S.R29 then S.pc = 0x38d78 else S.pc = 0x38d90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38d88] = 2

EsoDoom.AotBlocks[0x38d90] = function(S)
        -- 0x00038d90 LW
        S.R11 = S.mem[(S.R15 + (52))] or 0
        -- 0x00038d94 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00038d98 SUB
        S.R11 = BitAnd((S.R11 - S.R30), 0xFFFFFFFF)
        -- 0x00038d9c SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 3), 0xFFFFFFFF)
        -- 0x00038da0 MUL
        do local a = S.R11; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00038da4 BNE
        if S.R11 ~= S.R14 then S.pc = 0x38d78 else S.pc = 0x38da8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38d90] = 6

EsoDoom.AotBlocks[0x38da8] = function(S)
        -- 0x00038da8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00038dac ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00038db0 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x00038db4 LW
        S.R12 = S.mem[(S.R15 + (16))] or 0
        -- 0x00038db8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00038dbc LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x00038dc0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00038dc4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00038dc8 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00038dcc LW
        S.R15 = S.mem[(S.R14 + (16))] or 0
        -- 0x00038dd0 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00038dd4 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00038dd8 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00038ddc LW
        S.R15 = S.mem[(S.R14 + (20))] or 0
        -- 0x00038de0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00038de4 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x00038de8 ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00038dec JAL
        S.R1 = 0x38df0
        S.pc = 0x27818
        return
end
EsoDoom.AotBlockInsnCounts[0x38da8] = 18

EsoDoom.AotBlocks[0x38df0] = function(S)
        -- 0x00038df0 BEQ
        if S.R10 == S.R0 then S.pc = 0x38f00 else S.pc = 0x38df4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38df0] = 1

EsoDoom.AotBlocks[0x38df4] = function(S)
        -- 0x00038df4 LW
        S.R12 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00038df8 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00038dfc LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00038e00 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038e04 BEQ
        if S.R12 == S.R13 then S.pc = 0x38e10 else S.pc = 0x38e08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38df4] = 5

EsoDoom.AotBlocks[0x38e08] = function(S)
        -- 0x00038e08 LW
        S.R13 = S.mem[(S.R14 + (56))] or 0
        -- 0x00038e0c SW
        S.mem[(S.R14 + (20))] = S.R13
        -- 0x00038e10 LW
        S.R13 = S.mem[(S.R14 + (132))] or 0
        -- 0x00038e14 BEQ
        if S.R13 == S.R0 then S.pc = 0x38e28 else S.pc = 0x38e18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38e08] = 4

EsoDoom.AotBlocks[0x38e10] = function(S)
        -- 0x00038e10 LW
        S.R13 = S.mem[(S.R14 + (132))] or 0
        -- 0x00038e14 BEQ
        if S.R13 == S.R0 then S.pc = 0x38e28 else S.pc = 0x38e18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38e10] = 2

EsoDoom.AotBlocks[0x38e18] = function(S)
        -- 0x00038e18 LW
        S.R12 = S.mem[(S.R14 + (20))] or 0
        -- 0x00038e1c LW
        S.R11 = S.mem[(S.R13 + (28))] or 0
        -- 0x00038e20 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00038e24 SW
        S.mem[(S.R13 + (24))] = S.R12
        -- 0x00038e28 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00038e2c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00038e30 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00038e34 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00038e38 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00038e3c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00038e40 JAL
        S.R1 = 0x38e44
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x38e18] = 11

EsoDoom.AotBlocks[0x38e1c] = function(S)
        -- 0x00038e1c LW
        S.R11 = S.mem[(S.R13 + (28))] or 0
        -- 0x00038e20 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00038e24 SW
        S.mem[(S.R13 + (24))] = S.R12
        -- 0x00038e28 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00038e2c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00038e30 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00038e34 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00038e38 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00038e3c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00038e40 JAL
        S.R1 = 0x38e44
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x38e1c] = 10

EsoDoom.AotBlocks[0x38e28] = function(S)
        -- 0x00038e28 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00038e2c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00038e30 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00038e34 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00038e38 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00038e3c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00038e40 JAL
        S.R1 = 0x38e44
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x38e28] = 7

EsoDoom.AotBlocks[0x38e44] = function(S)
        -- 0x00038e44 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00038e48 LW
        S.R11 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00038e4c LW
        S.R13 = S.mem[(S.R15 + (32))] or 0
        -- 0x00038e50 LUI
        S.R12 = 0x6e000
        -- 0x00038e54 ADDI
        S.R12 = BitAnd((S.R12 + (-1292)), 0xFFFFFFFF)
        -- 0x00038e58 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 19), 0xFFFFFFFF)
        -- 0x00038e5c SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00038e60 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00038e64 ADD
        S.R13 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00038e68 LW
        S.R16 = S.mem[(S.R12 + (0))] or 0
        -- 0x00038e6c LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x00038e70 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00038e74 LW
        S.R17 = S.mem[(S.R15 + (16))] or 0
        -- 0x00038e78 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00038e7c SLLI
        S.R11 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00038e80 SLLI
        S.R13 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00038e84 ADD
        S.R11 = BitAnd((S.R11 + S.R16), 0xFFFFFFFF)
        -- 0x00038e88 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00038e8c LW
        S.R12 = S.mem[(S.R14 + (20))] or 0
        -- 0x00038e90 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00038e94 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00038e98 ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00038e9c ADD
        S.R11 = BitAnd((S.R11 + S.R17), 0xFFFFFFFF)
        -- 0x00038ea0 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00038ea4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00038ea8 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x00038eac JAL
        S.R1 = 0x38eb0
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x38e44] = 27

EsoDoom.AotBlocks[0x38eb0] = function(S)
        -- 0x00038eb0 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00038eb4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038eb8 LW
        S.R13 = S.mem[(S.R14 + (132))] or 0
        -- 0x00038ebc BEQ
        if S.R13 == S.R0 then S.pc = 0x38ec8 else S.pc = 0x38ec0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38eb0] = 4

EsoDoom.AotBlocks[0x38ec0] = function(S)
        -- 0x00038ec0 ADDI
        S.R13 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x00038ec4 SW
        S.mem[(S.R14 + (124))] = S.R13
        -- 0x00038ec8 LW
        S.R15 = S.mem[(S.R15 + (32))] or 0
        -- 0x00038ecc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00038ed0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00038ed4 SW
        S.mem[(S.R14 + (80))] = S.R0
        -- 0x00038ed8 SW
        S.mem[(S.R14 + (32))] = S.R15
        -- 0x00038edc SW
        S.mem[(S.R14 + (76))] = S.R0
        -- 0x00038ee0 SW
        S.mem[(S.R14 + (72))] = S.R0
        -- 0x00038ee4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00038ee8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00038eec ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038ef0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00038ef4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38ec0] = 14

EsoDoom.AotBlocks[0x38ec8] = function(S)
        -- 0x00038ec8 LW
        S.R15 = S.mem[(S.R15 + (32))] or 0
        -- 0x00038ecc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00038ed0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00038ed4 SW
        S.mem[(S.R14 + (80))] = S.R0
        -- 0x00038ed8 SW
        S.mem[(S.R14 + (32))] = S.R15
        -- 0x00038edc SW
        S.mem[(S.R14 + (76))] = S.R0
        -- 0x00038ee0 SW
        S.mem[(S.R14 + (72))] = S.R0
        -- 0x00038ee4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00038ee8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00038eec ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038ef0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00038ef4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38ec8] = 12

EsoDoom.AotBlocks[0x38ef8] = function(S)
        -- 0x00038ef8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00038efc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38ef8] = 2

EsoDoom.AotBlocks[0x38f00] = function(S)
        -- 0x00038f00 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00038f04 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00038f08 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00038f0c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00038f10 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00038f14 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00038f18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38f00] = 7

EsoDoom.AotBlocks[0x38f1c] = function(S)
        -- 0x00038f1c LUI
        S.R15 = 0x49a000
        -- 0x00038f20 ADDI
        S.R15 = BitAnd((S.R15 + (1528)), 0xFFFFFFFF)
        -- 0x00038f24 SW
        S.mem[(S.R15 + (4))] = S.R15
        -- 0x00038f28 SW
        S.mem[(S.R15 + (0))] = S.R15
        -- 0x00038f2c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38f1c] = 5

EsoDoom.AotBlocks[0x38f30] = function(S)
        -- 0x00038f30 LUI
        S.R15 = 0x49a000
        -- 0x00038f34 ADDI
        S.R15 = BitAnd((S.R15 + (1528)), 0xFFFFFFFF)
        -- 0x00038f38 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038f3c SW
        S.mem[(S.R14 + (4))] = S.R10
        -- 0x00038f40 SW
        S.mem[(S.R10 + (0))] = S.R14
        -- 0x00038f44 SW
        S.mem[(S.R10 + (4))] = S.R15
        -- 0x00038f48 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x00038f4c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38f30] = 8

EsoDoom.AotBlocks[0x38f50] = function(S)
        -- 0x00038f50 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00038f54 SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x00038f58 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38f50] = 3

EsoDoom.AotBlocks[0x38f5c] = function(S)
        -- 0x00038f5c LW
        S.R15 = S.mem[(S.R3 + (-736))] or 0
        -- 0x00038f60 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3905c else S.pc = 0x38f64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38f5c] = 2

EsoDoom.AotBlocks[0x38f64] = function(S)
        -- 0x00038f64 LW
        S.R15 = S.mem[(S.R3 + (-536))] or 0
        -- 0x00038f68 BNE
        if S.R15 ~= S.R0 then S.pc = 0x39024 else S.pc = 0x38f6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38f64] = 2

EsoDoom.AotBlocks[0x38f6c] = function(S)
        -- 0x00038f6c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00038f70 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00038f74 LUI
        S.R8 = 0x498000
        -- 0x00038f78 ADDI
        S.R8 = BitAnd((S.R8 + (980)), 0xFFFFFFFF)
        -- 0x00038f7c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00038f80 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00038f84 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00038f88 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00038f8c BNE
        if S.R15 ~= S.R0 then S.pc = 0x39090 else S.pc = 0x38f90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38f6c] = 9

EsoDoom.AotBlocks[0x38f90] = function(S)
        -- 0x00038f90 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x00038f94 BNE
        if S.R15 ~= S.R0 then S.pc = 0x39080 else S.pc = 0x38f98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38f90] = 2

EsoDoom.AotBlocks[0x38f98] = function(S)
        -- 0x00038f98 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00038f9c BNE
        if S.R15 ~= S.R0 then S.pc = 0x39070 else S.pc = 0x38fa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38f98] = 2

EsoDoom.AotBlocks[0x38fa0] = function(S)
        -- 0x00038fa0 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00038fa4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x39060 else S.pc = 0x38fa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38fa0] = 2

EsoDoom.AotBlocks[0x38fa8] = function(S)
        -- 0x00038fa8 LUI
        S.R9 = 0x49a000
        -- 0x00038fac ADDI
        S.R9 = BitAnd((S.R9 + (1528)), 0xFFFFFFFF)
        -- 0x00038fb0 LW
        S.R8 = S.mem[(S.R9 + (4))] or 0
        -- 0x00038fb4 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00038fb8 BNE
        if S.R8 ~= S.R9 then S.pc = 0x38fd0 else S.pc = 0x38fbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x38fa8] = 5

EsoDoom.AotBlocks[0x38fbc] = function(S)
        -- 0x00038fbc JAL
        S.pc = 0x38ff8
        return
end
EsoDoom.AotBlockInsnCounts[0x38fbc] = 1

EsoDoom.AotBlocks[0x38fc0] = function(S)
        -- 0x00038fc0 BEQ
        if S.R15 == S.R0 then S.pc = 0x38fc8 else S.pc = 0x38fc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38fc0] = 1

EsoDoom.AotBlocks[0x38fc4] = function(S)
        -- 0x00038fc4 JALR
        do local t = S.R15 + (0); S.R1 = 0x38fc8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38fc4] = 1

EsoDoom.AotBlocks[0x38fc8] = function(S)
        -- 0x00038fc8 LW
        S.R8 = S.mem[(S.R8 + (4))] or 0
        -- 0x00038fcc BEQ
        if S.R8 == S.R9 then S.pc = 0x38ff8 else S.pc = 0x38fd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38fc8] = 2

EsoDoom.AotBlocks[0x38fd0] = function(S)
        -- 0x00038fd0 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00038fd4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00038fd8 BNE
        if S.R15 ~= S.R18 then S.pc = 0x38fc0 else S.pc = 0x38fdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x38fd0] = 3

EsoDoom.AotBlocks[0x38fdc] = function(S)
        -- 0x00038fdc LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x00038fe0 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00038fe4 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00038fe8 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00038fec JAL
        S.R1 = 0x38ff0
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x38fdc] = 5

EsoDoom.AotBlocks[0x38ff0] = function(S)
        -- 0x00038ff0 LW
        S.R8 = S.mem[(S.R8 + (4))] or 0
        -- 0x00038ff4 BNE
        if S.R8 ~= S.R9 then S.pc = 0x38fd0 else S.pc = 0x38ff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38ff0] = 2

EsoDoom.AotBlocks[0x38ff8] = function(S)
        -- 0x00038ff8 JAL
        S.R1 = 0x38ffc
        S.pc = 0x3634c
        return
end
EsoDoom.AotBlockInsnCounts[0x38ff8] = 1

EsoDoom.AotBlocks[0x38ffc] = function(S)
        -- 0x00038ffc JAL
        S.R1 = 0x39000
        S.pc = 0x2a918
        return
end
EsoDoom.AotBlockInsnCounts[0x38ffc] = 1

EsoDoom.AotBlocks[0x39000] = function(S)
        -- 0x00039000 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00039004 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039008 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003900c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00039010 SW
        S.mem[(S.R3 + (-112))] = S.R15
        -- 0x00039014 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039018 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003901c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039020 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39000] = 9

EsoDoom.AotBlocks[0x39004] = function(S)
        -- 0x00039004 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039008 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003900c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00039010 SW
        S.mem[(S.R3 + (-112))] = S.R15
        -- 0x00039014 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039018 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003901c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039020 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39004] = 8

EsoDoom.AotBlocks[0x39024] = function(S)
        -- 0x00039024 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00039028 LW
        S.R14 = S.mem[(S.R3 + (-816))] or 0
        -- 0x0003902c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00039030 BNE
        if S.R15 ~= S.R0 then S.pc = 0x38f6c else S.pc = 0x39034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39024] = 4

EsoDoom.AotBlocks[0x39034] = function(S)
        -- 0x00039034 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00039038 LUI
        S.R15 = 0x498000
        -- 0x0003903c ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00039040 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00039044 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00039048 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x0003904c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00039050 LW
        S.R14 = S.mem[(S.R15 + (24))] or 0
        -- 0x00039054 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00039058 BEQ
        if S.R14 == S.R15 then S.pc = 0x38f6c else S.pc = 0x3905c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39034] = 10

EsoDoom.AotBlocks[0x3905c] = function(S)
        -- 0x0003905c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3905c] = 1

EsoDoom.AotBlocks[0x39060] = function(S)
        -- 0x00039060 LUI
        S.R10 = 0x498000
        -- 0x00039064 ADDI
        S.R10 = BitAnd((S.R10 + (692)), 0xFFFFFFFF)
        -- 0x00039068 JAL
        S.R1 = 0x3906c
        S.pc = 0x394d4
        return
end
EsoDoom.AotBlockInsnCounts[0x39060] = 3

EsoDoom.AotBlocks[0x3906c] = function(S)
        -- 0x0003906c JAL
        S.pc = 0x38fa8
        return
end
EsoDoom.AotBlockInsnCounts[0x3906c] = 1

EsoDoom.AotBlocks[0x39070] = function(S)
        -- 0x00039070 LUI
        S.R10 = 0x498000
        -- 0x00039074 ADDI
        S.R10 = BitAnd((S.R10 + (404)), 0xFFFFFFFF)
        -- 0x00039078 JAL
        S.R1 = 0x3907c
        S.pc = 0x394d4
        return
end
EsoDoom.AotBlockInsnCounts[0x39070] = 3

EsoDoom.AotBlocks[0x3907c] = function(S)
        -- 0x0003907c JAL
        S.pc = 0x38fa0
        return
end
EsoDoom.AotBlockInsnCounts[0x3907c] = 1

EsoDoom.AotBlocks[0x39080] = function(S)
        -- 0x00039080 LUI
        S.R10 = 0x498000
        -- 0x00039084 ADDI
        S.R10 = BitAnd((S.R10 + (116)), 0xFFFFFFFF)
        -- 0x00039088 JAL
        S.R1 = 0x3908c
        S.pc = 0x394d4
        return
end
EsoDoom.AotBlockInsnCounts[0x39080] = 3

EsoDoom.AotBlocks[0x3908c] = function(S)
        -- 0x0003908c JAL
        S.pc = 0x38f98
        return
end
EsoDoom.AotBlockInsnCounts[0x3908c] = 1

EsoDoom.AotBlocks[0x39090] = function(S)
        -- 0x00039090 LUI
        S.R10 = 0x498000
        -- 0x00039094 ADDI
        S.R10 = BitAnd((S.R10 + (-172)), 0xFFFFFFFF)
        -- 0x00039098 JAL
        S.R1 = 0x3909c
        S.pc = 0x394d4
        return
end
EsoDoom.AotBlockInsnCounts[0x39090] = 3

EsoDoom.AotBlocks[0x3909c] = function(S)
        -- 0x0003909c JAL
        S.pc = 0x38f90
        return
end
EsoDoom.AotBlockInsnCounts[0x3909c] = 1

EsoDoom.AotBlocks[0x390a0] = function(S)
        -- 0x000390a0 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x000390a4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000390a8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000390ac LW
        S.R11 = S.mem[(S.R15 + (72))] or 0
        -- 0x000390b0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000390b4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000390b8 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000390bc SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000390c0 JAL
        S.R1 = 0x390c4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x390a0] = 9

EsoDoom.AotBlocks[0x390c4] = function(S)
        -- 0x000390c4 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000390c8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000390cc LW
        S.R11 = S.mem[(S.R15 + (76))] or 0
        -- 0x000390d0 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000390d4 JAL
        S.R1 = 0x390d8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x390c4] = 5

EsoDoom.AotBlocks[0x390cc] = function(S)
        -- 0x000390cc LW
        S.R11 = S.mem[(S.R15 + (76))] or 0
        -- 0x000390d0 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000390d4 JAL
        S.R1 = 0x390d8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x390cc] = 3

EsoDoom.AotBlocks[0x390d8] = function(S)
        -- 0x000390d8 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x000390dc SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x000390e0 LUI
        S.R15 = 0x100000
        -- 0x000390e4 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x390ec else S.pc = 0x390e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x390d8] = 4

EsoDoom.AotBlocks[0x390e8] = function(S)
        -- 0x000390e8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000390ec LW
        S.R15 = S.mem[(S.R8 + (204))] or 0
        -- 0x000390f0 SW
        S.mem[(S.R8 + (36))] = S.R10
        -- 0x000390f4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x000390f8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x39104 else S.pc = 0x390fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x390e8] = 5

EsoDoom.AotBlocks[0x390ec] = function(S)
        -- 0x000390ec LW
        S.R15 = S.mem[(S.R8 + (204))] or 0
        -- 0x000390f0 SW
        S.mem[(S.R8 + (36))] = S.R10
        -- 0x000390f4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x000390f8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x39104 else S.pc = 0x390fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x390ec] = 4

EsoDoom.AotBlocks[0x390fc] = function(S)
        -- 0x000390fc LW
        S.R15 = S.mem[(S.R3 + (-108))] or 0
        -- 0x00039100 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3912c else S.pc = 0x39104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x390fc] = 2

EsoDoom.AotBlocks[0x39104] = function(S)
        -- 0x00039104 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00039108 LW
        S.R14 = S.mem[(S.R8 + (28))] or 0
        -- 0x0003910c LW
        S.R15 = S.mem[(S.R15 + (20))] or 0
        -- 0x00039110 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00039114 SW
        S.mem[(S.R8 + (24))] = S.R15
        -- 0x00039118 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003911c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039120 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039124 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039128 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39104] = 10

EsoDoom.AotBlocks[0x39118] = function(S)
        -- 0x00039118 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003911c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039120 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039124 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039128 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39118] = 5

EsoDoom.AotBlocks[0x3912c] = function(S)
        -- 0x0003912c LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00039130 ADDI
        S.R13 = BitAnd((S.R0 + (409)), 0xFFFFFFFF)
        -- 0x00039134 LUI
        S.R14 = 0x6e000
        -- 0x00039138 MUL
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003913c ADDI
        S.R14 = BitAnd((S.R14 + (-1292)), 0xFFFFFFFF)
        -- 0x00039140 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00039144 ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00039148 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x0003914c SLLI
        S.R15 = BitAnd((S.R15 * 524288), 0xFFFFFFFF)
        -- 0x00039150 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 17), 0xFFFFFFFF)
        -- 0x00039154 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00039158 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003915c JAL
        S.R1 = 0x39160
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3912c] = 13

EsoDoom.AotBlocks[0x39160] = function(S)
        -- 0x00039160 LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x00039164 LW
        S.R15 = S.mem[(S.R8 + (28))] or 0
        -- 0x00039168 BNE
        if S.R14 ~= S.R0 then S.pc = 0x39188 else S.pc = 0x3916c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39160] = 3

EsoDoom.AotBlocks[0x3916c] = function(S)
        -- 0x0003916c LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x00039170 LUI
        S.R13 = 0x290000
        -- 0x00039174 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00039178 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x391d0 else S.pc = 0x3917c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3916c] = 4

EsoDoom.AotBlocks[0x3917c] = function(S)
        -- 0x0003917c SW
        S.mem[(S.R8 + (28))] = S.R13
        -- 0x00039180 SW
        S.mem[(S.R8 + (32))] = S.R0
        -- 0x00039184 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00039188 LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003918c LUI
        S.R14 = 0xfffc0000
        -- 0x00039190 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00039194 LW
        S.R12 = S.mem[(S.R13 + (20))] or 0
        -- 0x00039198 LW
        S.R13 = S.mem[(S.R13 + (60))] or 0
        -- 0x0003919c LUI
        S.R11 = 0xfffc0000
        -- 0x000391a0 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000391a4 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000391a8 SW
        S.mem[(S.R8 + (24))] = S.R15
        -- 0x000391ac ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000391b0 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39118 else S.pc = 0x391b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3917c] = 14

EsoDoom.AotBlocks[0x39188] = function(S)
        -- 0x00039188 LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003918c LUI
        S.R14 = 0xfffc0000
        -- 0x00039190 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00039194 LW
        S.R12 = S.mem[(S.R13 + (20))] or 0
        -- 0x00039198 LW
        S.R13 = S.mem[(S.R13 + (60))] or 0
        -- 0x0003919c LUI
        S.R11 = 0xfffc0000
        -- 0x000391a0 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000391a4 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000391a8 SW
        S.mem[(S.R8 + (24))] = S.R15
        -- 0x000391ac ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000391b0 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39118 else S.pc = 0x391b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39188] = 11

EsoDoom.AotBlocks[0x391b4] = function(S)
        -- 0x000391b4 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x000391b8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000391bc SW
        S.mem[(S.R8 + (24))] = S.R13
        -- 0x000391c0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000391c4 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000391c8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000391cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x391b4] = 7

EsoDoom.AotBlocks[0x391d0] = function(S)
        -- 0x000391d0 LUI
        S.R13 = 0x148000
        -- 0x000391d4 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x391fc else S.pc = 0x391d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x391d0] = 2

EsoDoom.AotBlocks[0x391d8] = function(S)
        -- 0x000391d8 SW
        S.mem[(S.R8 + (28))] = S.R13
        -- 0x000391dc BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x391f4 else S.pc = 0x391e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x391d8] = 2

EsoDoom.AotBlocks[0x391e0] = function(S)
        -- 0x000391e0 LUI
        S.R15 = 0x4000
        -- 0x000391e4 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000391e8 LUI
        S.R15 = 0x148000
        -- 0x000391ec SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x000391f0 JAL
        S.pc = 0x39188
        return
end
EsoDoom.AotBlockInsnCounts[0x391e0] = 5

EsoDoom.AotBlocks[0x391ec] = function(S)
        -- 0x000391ec SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x000391f0 JAL
        S.pc = 0x39188
        return
end
EsoDoom.AotBlockInsnCounts[0x391ec] = 2

EsoDoom.AotBlocks[0x391f4] = function(S)
        -- 0x000391f4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000391f8 JAL
        S.pc = 0x391e0
        return
end
EsoDoom.AotBlockInsnCounts[0x391f4] = 2

EsoDoom.AotBlocks[0x391fc] = function(S)
        -- 0x000391fc SW
        S.mem[(S.R8 + (28))] = S.R15
        -- 0x00039200 BEQ
        if S.R14 == S.R0 then S.pc = 0x39188 else S.pc = 0x39204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x391fc] = 2

EsoDoom.AotBlocks[0x39204] = function(S)
        -- 0x00039204 LUI
        S.R13 = 0x4000
        -- 0x00039208 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003920c BNE
        if S.R14 ~= S.R0 then S.pc = 0x391ec else S.pc = 0x39210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39204] = 3

EsoDoom.AotBlocks[0x39210] = function(S)
        -- 0x00039210 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00039214 SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x00039218 JAL
        S.pc = 0x39188
        return
end
EsoDoom.AotBlockInsnCounts[0x39210] = 3

EsoDoom.AotBlocks[0x3921c] = function(S)
        -- 0x0003921c LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00039220 LH
        do local a = S.R10 + (10); local m = a % 4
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
        -- 0x00039224 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00039228 LW
        S.R12 = S.mem[(S.R15 + (32))] or 0
        -- 0x0003922c LW
        S.R16 = S.mem[(S.R15 + (20))] or 0
        -- 0x00039230 LW
        S.R11 = S.mem[(S.R15 + (56))] or 0
        -- 0x00039234 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00039238 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003923c ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00039240 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x00039244 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00039248 SLT
        do local a = S.R11; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = (a < b) and 1 or 0 end
        -- 0x0003924c LB
        do local a = S.R10 + (8); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R10 = v end
        -- 0x00039250 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x00039254 SW
        S.mem[(S.R3 + (-108))] = S.R12
        -- 0x00039258 BEQ
        if S.R10 == S.R0 then S.pc = 0x39284 else S.pc = 0x3925c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3921c] = 16

EsoDoom.AotBlocks[0x3925c] = function(S)
        -- 0x0003925c BGE
        do local a = S.R11; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39324 else S.pc = 0x39260 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3925c] = 1

EsoDoom.AotBlocks[0x39260] = function(S)
        -- 0x00039260 LB
        do local a = S.R13 + (9); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R14 = v end
        -- 0x00039264 BEQ
        if S.R14 == S.R0 then S.pc = 0x393a0 else S.pc = 0x39268 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39260] = 2

EsoDoom.AotBlocks[0x39268] = function(S)
        -- 0x00039268 LW
        S.R13 = S.mem[(S.R15 + (100))] or 0
        -- 0x0003926c LUI
        S.R14 = 0x489000
        -- 0x00039270 ADDI
        S.R14 = BitAnd((S.R14 + (-1380)), 0xFFFFFFFF)
        -- 0x00039274 BEQ
        if S.R13 == S.R14 then S.pc = 0x393b4 else S.pc = 0x39278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39268] = 4

EsoDoom.AotBlocks[0x39278] = function(S)
        -- 0x00039278 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003927c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00039280 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39278] = 3

EsoDoom.AotBlocks[0x39284] = function(S)
        -- 0x00039284 LB
        do local a = S.R13 + (9); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R10 = v end
        -- 0x00039288 BEQ
        if S.R10 == S.R0 then S.pc = 0x39278 else S.pc = 0x3928c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39284] = 2

EsoDoom.AotBlocks[0x3928c] = function(S)
        -- 0x0003928c LW
        S.R14 = S.mem[(S.R3 + (-108))] or 0
        -- 0x00039290 BEQ
        if S.R14 == S.R0 then S.pc = 0x39268 else S.pc = 0x39294 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3928c] = 2

EsoDoom.AotBlocks[0x39294] = function(S)
        -- 0x00039294 LW
        S.R14 = S.mem[(S.R15 + (32))] or 0
        -- 0x00039298 LUI
        S.R12 = 0xc0000000
        -- 0x0003929c ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000392a0 LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000392a4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 19), 0xFFFFFFFF)
        -- 0x000392a8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000392ac ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000392b0 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000392b4 SLLI
        S.R15 = BitAnd((S.R10 * 2048), 0xFFFFFFFF)
        -- 0x000392b8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000392bc SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000392c0 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x000392c4 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x000392c8 JAL
        S.R1 = 0x392cc
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x39294] = 14

EsoDoom.AotBlocks[0x392cc] = function(S)
        -- 0x000392cc LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x000392d0 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x000392d4 LUI
        S.R12 = 0x6e000
        -- 0x000392d8 LW
        S.R17 = S.mem[(S.R13 + (0))] or 0
        -- 0x000392dc ADDI
        S.R12 = BitAnd((S.R12 + (-1292)), 0xFFFFFFFF)
        -- 0x000392e0 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x000392e4 LW
        S.R16 = S.mem[(S.R17 + (72))] or 0
        -- 0x000392e8 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x000392ec ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x000392f0 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x000392f4 SW
        S.mem[(S.R17 + (72))] = S.R14
        -- 0x000392f8 JAL
        S.R1 = 0x392fc
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x392cc] = 12

EsoDoom.AotBlocks[0x392fc] = function(S)
        -- 0x000392fc LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039300 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x00039304 LW
        S.R14 = S.mem[(S.R15 + (76))] or 0
        -- 0x00039308 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003930c SW
        S.mem[(S.R15 + (76))] = S.R14
        -- 0x00039310 LB
        do local a = S.R13 + (8); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R14 = v end
        -- 0x00039314 BNE
        if S.R14 ~= S.R0 then S.pc = 0x39268 else S.pc = 0x39318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x392fc] = 7

EsoDoom.AotBlocks[0x39318] = function(S)
        -- 0x00039318 LB
        do local a = S.R13 + (9); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R14 = v end
        -- 0x0003931c BNE
        if S.R14 ~= S.R0 then S.pc = 0x39268 else S.pc = 0x39320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39318] = 2

EsoDoom.AotBlocks[0x39320] = function(S)
        -- 0x00039320 JAL
        S.pc = 0x39278
        return
end
EsoDoom.AotBlockInsnCounts[0x39320] = 1

EsoDoom.AotBlocks[0x39324] = function(S)
        -- 0x00039324 LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00039328 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 19), 0xFFFFFFFF)
        -- 0x0003932c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00039330 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00039334 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039338 SLLI
        S.R15 = BitAnd((S.R10 * 2048), 0xFFFFFFFF)
        -- 0x0003933c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00039340 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00039344 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00039348 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0003934c JAL
        S.R1 = 0x39350
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x39324] = 11

EsoDoom.AotBlocks[0x39350] = function(S)
        -- 0x00039350 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039354 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039358 LUI
        S.R12 = 0x6e000
        -- 0x0003935c LW
        S.R6 = S.mem[(S.R13 + (0))] or 0
        -- 0x00039360 ADDI
        S.R12 = BitAnd((S.R12 + (-1292)), 0xFFFFFFFF)
        -- 0x00039364 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00039368 LW
        S.R16 = S.mem[(S.R6 + (72))] or 0
        -- 0x0003936c LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039370 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x00039374 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039378 SW
        S.mem[(S.R6 + (72))] = S.R14
        -- 0x0003937c JAL
        S.R1 = 0x39380
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x39350] = 12

EsoDoom.AotBlocks[0x39380] = function(S)
        -- 0x00039380 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039384 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x00039388 LW
        S.R14 = S.mem[(S.R15 + (76))] or 0
        -- 0x0003938c ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00039390 SW
        S.mem[(S.R15 + (76))] = S.R14
        -- 0x00039394 LB
        do local a = S.R13 + (9); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R10 = v end
        -- 0x00039398 BNE
        if S.R10 ~= S.R0 then S.pc = 0x3928c else S.pc = 0x3939c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39380] = 7

EsoDoom.AotBlocks[0x3939c] = function(S)
        -- 0x0003939c LB
        do local a = S.R13 + (8); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R10 = v end
        -- 0x000393a0 BEQ
        if S.R10 == S.R0 then S.pc = 0x39278 else S.pc = 0x393a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3939c] = 2

EsoDoom.AotBlocks[0x393a0] = function(S)
        -- 0x000393a0 BEQ
        if S.R10 == S.R0 then S.pc = 0x39278 else S.pc = 0x393a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x393a0] = 1

EsoDoom.AotBlocks[0x393a4] = function(S)
        -- 0x000393a4 LW
        S.R13 = S.mem[(S.R15 + (100))] or 0
        -- 0x000393a8 LUI
        S.R14 = 0x489000
        -- 0x000393ac ADDI
        S.R14 = BitAnd((S.R14 + (-1380)), 0xFFFFFFFF)
        -- 0x000393b0 BNE
        if S.R13 ~= S.R14 then S.pc = 0x39278 else S.pc = 0x393b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x393a4] = 4

EsoDoom.AotBlocks[0x393b4] = function(S)
        -- 0x000393b4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000393b8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000393bc ADDI
        S.R11 = BitAnd((S.R0 + (150)), 0xFFFFFFFF)
        -- 0x000393c0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000393c4 JAL
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x393b4] = 5

EsoDoom.AotBlocks[0x393c8] = function(S)
        -- 0x000393c8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000393cc SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000393d0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000393d4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000393d8 JAL
        S.R1 = 0x393dc
        S.pc = 0x2d39c
        return
end
EsoDoom.AotBlockInsnCounts[0x393c8] = 5

EsoDoom.AotBlocks[0x393dc] = function(S)
        -- 0x000393dc LW
        S.R15 = S.mem[(S.R8 + (28))] or 0
        -- 0x000393e0 LUI
        S.R14 = 0x60000
        -- 0x000393e4 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x393f4 else S.pc = 0x393e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x393dc] = 3

EsoDoom.AotBlocks[0x393e8] = function(S)
        -- 0x000393e8 LUI
        S.R14 = 0xffff0000
        -- 0x000393ec ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000393f0 SW
        S.mem[(S.R8 + (28))] = S.R15
        -- 0x000393f4 LUI
        S.R14 = 0x60000
        -- 0x000393f8 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39400 else S.pc = 0x393fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x393e8] = 5

EsoDoom.AotBlocks[0x393f4] = function(S)
        -- 0x000393f4 LUI
        S.R14 = 0x60000
        -- 0x000393f8 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39400 else S.pc = 0x393fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x393f4] = 2

EsoDoom.AotBlocks[0x393fc] = function(S)
        -- 0x000393fc SW
        S.mem[(S.R8 + (28))] = S.R14
        -- 0x00039400 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x00039404 SW
        S.mem[(S.R8 + (32))] = S.R0
        -- 0x00039408 LW
        S.R15 = S.mem[(S.R14 + (20))] or 0
        -- 0x0003940c LW
        S.R14 = S.mem[(S.R14 + (56))] or 0
        -- 0x00039410 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00039414 SLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x00039418 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x0003941c SW
        S.mem[(S.R3 + (-108))] = S.R15
        -- 0x00039420 JAL
        S.R1 = 0x39424
        S.pc = 0x390a0
        return
end
EsoDoom.AotBlockInsnCounts[0x393fc] = 10

EsoDoom.AotBlocks[0x39400] = function(S)
        -- 0x00039400 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x00039404 SW
        S.mem[(S.R8 + (32))] = S.R0
        -- 0x00039408 LW
        S.R15 = S.mem[(S.R14 + (20))] or 0
        -- 0x0003940c LW
        S.R14 = S.mem[(S.R14 + (56))] or 0
        -- 0x00039410 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00039414 SLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x00039418 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x0003941c SW
        S.mem[(S.R3 + (-108))] = S.R15
        -- 0x00039420 JAL
        S.R1 = 0x39424
        S.pc = 0x390a0
        return
end
EsoDoom.AotBlockInsnCounts[0x39400] = 9

EsoDoom.AotBlocks[0x39424] = function(S)
        -- 0x00039424 LW
        S.R15 = S.mem[(S.R8 + (236))] or 0
        -- 0x00039428 BEQ
        if S.R15 == S.R0 then S.pc = 0x394a4 else S.pc = 0x3942c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39424] = 2

EsoDoom.AotBlocks[0x3942c] = function(S)
        -- 0x0003942c LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x00039430 BEQ
        if S.R15 == S.R14 then S.pc = 0x394a4 else S.pc = 0x39434 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3942c] = 2

EsoDoom.AotBlocks[0x39434] = function(S)
        -- 0x00039434 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00039438 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x0003943c LW
        S.R11 = S.mem[(S.R14 + (16))] or 0
        -- 0x00039440 LW
        S.R10 = S.mem[(S.R14 + (12))] or 0
        -- 0x00039444 JAL
        S.R1 = 0x39448
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x39434] = 5

EsoDoom.AotBlocks[0x39448] = function(S)
        -- 0x00039448 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003944c LUI
        S.R15 = 0xfc71c000
        -- 0x00039450 ADDI
        S.R15 = BitAnd((S.R15 + (1821)), 0xFFFFFFFF)
        -- 0x00039454 LW
        S.R13 = S.mem[(S.R12 + (32))] or 0
        -- 0x00039458 LUI
        S.R14 = 0xf8e39000
        -- 0x0003945c ADDI
        S.R14 = BitAnd((S.R14 + (-454)), 0xFFFFFFFF)
        -- 0x00039460 SUB
        S.R11 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x00039464 ADD
        S.R16 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00039468 BLTU
        if S.R14 < S.R16 then S.pc = 0x394b8 else S.pc = 0x3946c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39448] = 9

EsoDoom.AotBlocks[0x3946c] = function(S)
        -- 0x0003946c BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x394c8 else S.pc = 0x39470 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3946c] = 1

EsoDoom.AotBlocks[0x39470] = function(S)
        -- 0x00039470 LUI
        S.R15 = 0x38e4000
        -- 0x00039474 ADDI
        S.R15 = BitAnd((S.R15 + (-1821)), 0xFFFFFFFF)
        -- 0x00039478 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003947c SW
        S.mem[(S.R12 + (32))] = S.R13
        -- 0x00039480 LBU
        do local a = S.R8 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00039484 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x00039488 BEQ
        if S.R15 == S.R0 then S.pc = 0x39494 else S.pc = 0x3948c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39470] = 7

EsoDoom.AotBlocks[0x39480] = function(S)
        -- 0x00039480 LBU
        do local a = S.R8 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00039484 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x00039488 BEQ
        if S.R15 == S.R0 then S.pc = 0x39494 else S.pc = 0x3948c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39480] = 3

EsoDoom.AotBlocks[0x3948c] = function(S)
        -- 0x0003948c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00039490 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x00039494 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039498 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003949c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000394a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3948c] = 6

EsoDoom.AotBlocks[0x39494] = function(S)
        -- 0x00039494 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039498 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003949c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000394a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39494] = 4

EsoDoom.AotBlocks[0x394a4] = function(S)
        -- 0x000394a4 LW
        S.R15 = S.mem[(S.R8 + (228))] or 0
        -- 0x000394a8 BEQ
        if S.R15 == S.R0 then S.pc = 0x39480 else S.pc = 0x394ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x394a4] = 2

EsoDoom.AotBlocks[0x394ac] = function(S)
        -- 0x000394ac ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000394b0 SW
        S.mem[(S.R8 + (228))] = S.R15
        -- 0x000394b4 JAL
        S.pc = 0x39480
        return
end
EsoDoom.AotBlockInsnCounts[0x394ac] = 3

EsoDoom.AotBlocks[0x394b8] = function(S)
        -- 0x000394b8 LW
        S.R15 = S.mem[(S.R8 + (228))] or 0
        -- 0x000394bc SW
        S.mem[(S.R12 + (32))] = S.R10
        -- 0x000394c0 BEQ
        if S.R15 == S.R0 then S.pc = 0x39480 else S.pc = 0x394c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x394b8] = 3

EsoDoom.AotBlocks[0x394c4] = function(S)
        -- 0x000394c4 JAL
        S.pc = 0x394ac
        return
end
EsoDoom.AotBlockInsnCounts[0x394c4] = 1

EsoDoom.AotBlocks[0x394c8] = function(S)
        -- 0x000394c8 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000394cc SW
        S.mem[(S.R12 + (32))] = S.R13
        -- 0x000394d0 JAL
        S.pc = 0x39480
        return
end
EsoDoom.AotBlockInsnCounts[0x394c8] = 3

EsoDoom.AotBlocks[0x394d4] = function(S)
        -- 0x000394d4 LW
        S.R13 = S.mem[(S.R10 + (204))] or 0
        -- 0x000394d8 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x000394dc ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x000394e0 LW
        S.R15 = S.mem[(S.R14 + (104))] or 0
        -- 0x000394e4 BEQ
        if S.R13 == S.R0 then S.pc = 0x39660 else S.pc = 0x394e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x394d4] = 5

EsoDoom.AotBlocks[0x394e8] = function(S)
        -- 0x000394e8 LUI
        S.R13 = 0x1000
        -- 0x000394ec OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x000394f0 SW
        S.mem[(S.R14 + (104))] = S.R15
        -- 0x000394f4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x000394f8 BEQ
        if S.R13 == S.R0 then S.pc = 0x3950c else S.pc = 0x394fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x394e8] = 5

EsoDoom.AotBlocks[0x394f0] = function(S)
        -- 0x000394f0 SW
        S.mem[(S.R14 + (104))] = S.R15
        -- 0x000394f4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x000394f8 BEQ
        if S.R13 == S.R0 then S.pc = 0x3950c else S.pc = 0x394fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x394f0] = 3

EsoDoom.AotBlocks[0x394fc] = function(S)
        -- 0x000394fc ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00039500 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffff7f)
        -- 0x00039504 SW
        S.mem[(S.R10 + (8))] = S.R13
        -- 0x00039508 SW
        S.mem[(S.R14 + (104))] = S.R15
        -- 0x0003950c LW
        S.R13 = S.mem[(S.R10 + (4))] or 0
        -- 0x00039510 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00039514 BEQ
        if S.R13 == S.R15 then S.pc = 0x39778 else S.pc = 0x39518 end
        return
end
EsoDoom.AotBlockInsnCounts[0x394fc] = 7

EsoDoom.AotBlocks[0x3950c] = function(S)
        -- 0x0003950c LW
        S.R13 = S.mem[(S.R10 + (4))] or 0
        -- 0x00039510 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00039514 BEQ
        if S.R13 == S.R15 then S.pc = 0x39778 else S.pc = 0x39518 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3950c] = 3

EsoDoom.AotBlocks[0x39518] = function(S)
        -- 0x00039518 LW
        S.R15 = S.mem[(S.R14 + (124))] or 0
        -- 0x0003951c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00039520 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00039524 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00039528 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003952c BEQ
        if S.R15 == S.R0 then S.pc = 0x396c8 else S.pc = 0x39530 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39518] = 6

EsoDoom.AotBlocks[0x39530] = function(S)
        -- 0x00039530 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00039534 SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x00039538 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003953c JAL
        S.R1 = 0x39540
        S.pc = 0x390a0
        return
end
EsoDoom.AotBlockInsnCounts[0x39530] = 4

EsoDoom.AotBlocks[0x39538] = function(S)
        -- 0x00039538 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003953c JAL
        S.R1 = 0x39540
        S.pc = 0x390a0
        return
end
EsoDoom.AotBlockInsnCounts[0x39538] = 2

EsoDoom.AotBlocks[0x39540] = function(S)
        -- 0x00039540 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00039544 LW
        S.R15 = S.mem[(S.R15 + (52))] or 0
        -- 0x00039548 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003954c LH
        do local a = S.R15 + (14); local m = a % 4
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
        -- 0x00039550 BNE
        if S.R15 ~= S.R0 then S.pc = 0x396bc else S.pc = 0x39554 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39540] = 5

EsoDoom.AotBlocks[0x39554] = function(S)
        -- 0x00039554 LBU
        do local a = S.R8 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00039558 SLLI
        S.R14 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0003955c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 24), 0xFFFFFFFF)
        -- 0x00039560 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39688 else S.pc = 0x39564 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39554] = 4

EsoDoom.AotBlocks[0x39564] = function(S)
        -- 0x00039564 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00039568 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x0003956c BEQ
        if S.R14 == S.R0 then S.pc = 0x39598 else S.pc = 0x39570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39564] = 3

EsoDoom.AotBlocks[0x39570] = function(S)
        -- 0x00039570 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00039574 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00039578 BNE
        if S.R15 ~= S.R0 then S.pc = 0x396d0 else S.pc = 0x3957c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39570] = 3

EsoDoom.AotBlocks[0x3957c] = function(S)
        -- 0x0003957c LW
        S.R15 = S.mem[(S.R8 + (156))] or 0
        -- 0x00039580 BNE
        if S.R15 ~= S.R0 then S.pc = 0x39718 else S.pc = 0x39584 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3957c] = 2

EsoDoom.AotBlocks[0x39584] = function(S)
        -- 0x00039584 LW
        S.R14 = S.mem[(S.R8 + (128))] or 0
        -- 0x00039588 BEQ
        if S.R14 == S.R0 then S.pc = 0x39598 else S.pc = 0x3958c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39584] = 2

EsoDoom.AotBlocks[0x3958c] = function(S)
        -- 0x0003958c LW
        S.R14 = S.mem[(S.R8 + (120))] or 0
        -- 0x00039590 BEQ
        if S.R14 == S.R0 then S.pc = 0x39598 else S.pc = 0x39594 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3958c] = 2

EsoDoom.AotBlocks[0x39594] = function(S)
        -- 0x00039594 SW
        S.mem[(S.R8 + (124))] = S.R15
        -- 0x00039598 BEQ
        if S.R13 == S.R0 then S.pc = 0x3968c else S.pc = 0x3959c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39594] = 2

EsoDoom.AotBlocks[0x39598] = function(S)
        -- 0x00039598 BEQ
        if S.R13 == S.R0 then S.pc = 0x3968c else S.pc = 0x3959c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39598] = 1

EsoDoom.AotBlocks[0x3959c] = function(S)
        -- 0x0003959c LW
        S.R15 = S.mem[(S.R8 + (200))] or 0
        -- 0x000395a0 BEQ
        if S.R15 == S.R0 then S.pc = 0x39764 else S.pc = 0x395a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3959c] = 2

EsoDoom.AotBlocks[0x395a4] = function(S)
        -- 0x000395a4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000395a8 JAL
        S.R1 = 0x395ac
        S.pc = 0x2d39c
        return
end
EsoDoom.AotBlockInsnCounts[0x395a4] = 2

EsoDoom.AotBlocks[0x395ac] = function(S)
        -- 0x000395ac LW
        S.R15 = S.mem[(S.R8 + (56))] or 0
        -- 0x000395b0 BEQ
        if S.R15 == S.R0 then S.pc = 0x395bc else S.pc = 0x395b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x395ac] = 2

EsoDoom.AotBlocks[0x395b4] = function(S)
        -- 0x000395b4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000395b8 SW
        S.mem[(S.R8 + (56))] = S.R15
        -- 0x000395bc LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x000395c0 BEQ
        if S.R15 == S.R0 then S.pc = 0x395cc else S.pc = 0x395c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x395b4] = 4

EsoDoom.AotBlocks[0x395bc] = function(S)
        -- 0x000395bc LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x000395c0 BEQ
        if S.R15 == S.R0 then S.pc = 0x395cc else S.pc = 0x395c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x395bc] = 2

EsoDoom.AotBlocks[0x395c4] = function(S)
        -- 0x000395c4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000395c8 SW
        S.mem[(S.R8 + (52))] = S.R15
        -- 0x000395cc LW
        S.R14 = S.mem[(S.R8 + (60))] or 0
        -- 0x000395d0 BEQ
        if S.R14 == S.R0 then S.pc = 0x395f8 else S.pc = 0x395d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x395c4] = 4

EsoDoom.AotBlocks[0x395cc] = function(S)
        -- 0x000395cc LW
        S.R14 = S.mem[(S.R8 + (60))] or 0
        -- 0x000395d0 BEQ
        if S.R14 == S.R0 then S.pc = 0x395f8 else S.pc = 0x395d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x395cc] = 2

EsoDoom.AotBlocks[0x395d4] = function(S)
        -- 0x000395d4 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000395d8 SW
        S.mem[(S.R8 + (60))] = S.R14
        -- 0x000395dc BNE
        if S.R14 ~= S.R0 then S.pc = 0x395f8 else S.pc = 0x395e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x395d4] = 3

EsoDoom.AotBlocks[0x395e0] = function(S)
        -- 0x000395e0 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x000395e4 LUI
        S.R13 = 0xfffc0000
        -- 0x000395e8 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000395ec LW
        S.R14 = S.mem[(S.R12 + (104))] or 0
        -- 0x000395f0 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x000395f4 SW
        S.mem[(S.R12 + (104))] = S.R14
        -- 0x000395f8 LW
        S.R14 = S.mem[(S.R8 + (72))] or 0
        -- 0x000395fc BEQ
        if S.R14 == S.R0 then S.pc = 0x39608 else S.pc = 0x39600 end
        return
end
EsoDoom.AotBlockInsnCounts[0x395e0] = 8

EsoDoom.AotBlocks[0x395f8] = function(S)
        -- 0x000395f8 LW
        S.R14 = S.mem[(S.R8 + (72))] or 0
        -- 0x000395fc BEQ
        if S.R14 == S.R0 then S.pc = 0x39608 else S.pc = 0x39600 end
        return
end
EsoDoom.AotBlockInsnCounts[0x395f8] = 2

EsoDoom.AotBlocks[0x39600] = function(S)
        -- 0x00039600 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00039604 SW
        S.mem[(S.R8 + (72))] = S.R14
        -- 0x00039608 LW
        S.R14 = S.mem[(S.R8 + (64))] or 0
        -- 0x0003960c BEQ
        if S.R14 == S.R0 then S.pc = 0x39618 else S.pc = 0x39610 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39600] = 4

EsoDoom.AotBlocks[0x39608] = function(S)
        -- 0x00039608 LW
        S.R14 = S.mem[(S.R8 + (64))] or 0
        -- 0x0003960c BEQ
        if S.R14 == S.R0 then S.pc = 0x39618 else S.pc = 0x39610 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39608] = 2

EsoDoom.AotBlocks[0x39610] = function(S)
        -- 0x00039610 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00039614 SW
        S.mem[(S.R8 + (64))] = S.R14
        -- 0x00039618 LW
        S.R14 = S.mem[(S.R8 + (228))] or 0
        -- 0x0003961c BEQ
        if S.R14 == S.R0 then S.pc = 0x39628 else S.pc = 0x39620 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39610] = 4

EsoDoom.AotBlocks[0x39618] = function(S)
        -- 0x00039618 LW
        S.R14 = S.mem[(S.R8 + (228))] or 0
        -- 0x0003961c BEQ
        if S.R14 == S.R0 then S.pc = 0x39628 else S.pc = 0x39620 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39618] = 2

EsoDoom.AotBlocks[0x39620] = function(S)
        -- 0x00039620 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00039624 SW
        S.mem[(S.R8 + (228))] = S.R14
        -- 0x00039628 LW
        S.R14 = S.mem[(S.R8 + (232))] or 0
        -- 0x0003962c BEQ
        if S.R14 == S.R0 then S.pc = 0x39638 else S.pc = 0x39630 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39620] = 4

EsoDoom.AotBlocks[0x39628] = function(S)
        -- 0x00039628 LW
        S.R14 = S.mem[(S.R8 + (232))] or 0
        -- 0x0003962c BEQ
        if S.R14 == S.R0 then S.pc = 0x39638 else S.pc = 0x39630 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39628] = 2

EsoDoom.AotBlocks[0x39630] = function(S)
        -- 0x00039630 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00039634 SW
        S.mem[(S.R8 + (232))] = S.R14
        -- 0x00039638 BEQ
        if S.R15 == S.R0 then S.pc = 0x39694 else S.pc = 0x3963c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39630] = 3

EsoDoom.AotBlocks[0x39638] = function(S)
        -- 0x00039638 BEQ
        if S.R15 == S.R0 then S.pc = 0x39694 else S.pc = 0x3963c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39638] = 1

EsoDoom.AotBlocks[0x3963c] = function(S)
        -- 0x0003963c ADDI
        S.R14 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x00039640 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39670 else S.pc = 0x39644 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3963c] = 2

EsoDoom.AotBlocks[0x39644] = function(S)
        -- 0x00039644 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x00039648 BNE
        if S.R15 ~= S.R0 then S.pc = 0x39670 else S.pc = 0x3964c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39644] = 2

EsoDoom.AotBlocks[0x3964c] = function(S)
        -- 0x0003964c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039650 SW
        S.mem[(S.R8 + (244))] = S.R0
        -- 0x00039654 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039658 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003965c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3964c] = 5

EsoDoom.AotBlocks[0x39660] = function(S)
        -- 0x00039660 LUI
        S.R13 = 0xfffff000
        -- 0x00039664 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00039668 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0003966c JAL
        S.pc = 0x394f0
        return
end
EsoDoom.AotBlockInsnCounts[0x39660] = 4

EsoDoom.AotBlocks[0x39670] = function(S)
        -- 0x00039670 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00039674 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039678 SW
        S.mem[(S.R8 + (244))] = S.R15
        -- 0x0003967c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039680 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039684 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39670] = 6

EsoDoom.AotBlocks[0x39688] = function(S)
        -- 0x00039688 SB
        do local a = S.R8 + (13)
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
        -- 0x0003968c SW
        S.mem[(S.R8 + (200))] = S.R0
        -- 0x00039690 JAL
        S.pc = 0x395a4
        return
end
EsoDoom.AotBlockInsnCounts[0x39688] = 3

EsoDoom.AotBlocks[0x3968c] = function(S)
        -- 0x0003968c SW
        S.mem[(S.R8 + (200))] = S.R0
        -- 0x00039690 JAL
        S.pc = 0x395a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3968c] = 2

EsoDoom.AotBlocks[0x39694] = function(S)
        -- 0x00039694 LW
        S.R15 = S.mem[(S.R8 + (72))] or 0
        -- 0x00039698 BEQ
        if S.R15 == S.R0 then S.pc = 0x3964c else S.pc = 0x3969c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39694] = 2

EsoDoom.AotBlocks[0x3969c] = function(S)
        -- 0x0003969c ADDI
        S.R14 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x000396a0 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3970c else S.pc = 0x396a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3969c] = 2

EsoDoom.AotBlocks[0x396a4] = function(S)
        -- 0x000396a4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000396a8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000396ac SW
        S.mem[(S.R8 + (244))] = S.R15
        -- 0x000396b0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000396b4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000396b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x396a4] = 6

EsoDoom.AotBlocks[0x396bc] = function(S)
        -- 0x000396bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000396c0 JAL
        S.R1 = 0x396c4
        S.pc = 0x361dc
        return
end
EsoDoom.AotBlockInsnCounts[0x396bc] = 2

EsoDoom.AotBlocks[0x396c4] = function(S)
        -- 0x000396c4 JAL
        S.pc = 0x39554
        return
end
EsoDoom.AotBlockInsnCounts[0x396c4] = 1

EsoDoom.AotBlocks[0x396c8] = function(S)
        -- 0x000396c8 JAL
        S.R1 = 0x396cc
        S.pc = 0x3921c
        return
end
EsoDoom.AotBlockInsnCounts[0x396c8] = 1

EsoDoom.AotBlocks[0x396cc] = function(S)
        -- 0x000396cc JAL
        S.pc = 0x39538
        return
end
EsoDoom.AotBlockInsnCounts[0x396cc] = 1

EsoDoom.AotBlocks[0x396d0] = function(S)
        -- 0x000396d0 LW
        S.R12 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000396d4 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000396d8 BEQ
        if S.R12 == S.R14 then S.pc = 0x39740 else S.pc = 0x396dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x396d0] = 3

EsoDoom.AotBlocks[0x396dc] = function(S)
        -- 0x000396dc SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000396e0 ADD
        S.R14 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x000396e4 LW
        S.R14 = S.mem[(S.R14 + (128))] or 0
        -- 0x000396e8 BEQ
        if S.R14 == S.R0 then S.pc = 0x39598 else S.pc = 0x396ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x396dc] = 4

EsoDoom.AotBlocks[0x396ec] = function(S)
        -- 0x000396ec LW
        S.R14 = S.mem[(S.R8 + (120))] or 0
        -- 0x000396f0 BEQ
        if S.R14 == S.R15 then S.pc = 0x39598 else S.pc = 0x396f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x396ec] = 2

EsoDoom.AotBlocks[0x396f4] = function(S)
        -- 0x000396f4 ADDI
        S.R14 = BitAnd((S.R15 + (-5)), 0xFFFFFFFF)
        -- 0x000396f8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000396fc BLTU
        if S.R11 < S.R14 then S.pc = 0x39594 else S.pc = 0x39700 end
        return
end
EsoDoom.AotBlockInsnCounts[0x396f4] = 3

EsoDoom.AotBlocks[0x39700] = function(S)
        -- 0x00039700 BEQ
        if S.R12 == S.R0 then S.pc = 0x39598 else S.pc = 0x39704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39700] = 1

EsoDoom.AotBlocks[0x39704] = function(S)
        -- 0x00039704 SW
        S.mem[(S.R8 + (124))] = S.R15
        -- 0x00039708 JAL
        S.pc = 0x39598
        return
end
EsoDoom.AotBlockInsnCounts[0x39704] = 2

EsoDoom.AotBlocks[0x3970c] = function(S)
        -- 0x0003970c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x00039710 BEQ
        if S.R15 == S.R0 then S.pc = 0x3964c else S.pc = 0x39714 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3970c] = 2

EsoDoom.AotBlocks[0x39714] = function(S)
        -- 0x00039714 JAL
        S.pc = 0x396a4
        return
end
EsoDoom.AotBlockInsnCounts[0x39714] = 1

EsoDoom.AotBlocks[0x39718] = function(S)
        -- 0x00039718 LW
        S.R14 = S.mem[(S.R8 + (120))] or 0
        -- 0x0003971c ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00039720 BNE
        if S.R14 ~= S.R15 then S.pc = 0x39594 else S.pc = 0x39724 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39718] = 3

EsoDoom.AotBlocks[0x39724] = function(S)
        -- 0x00039724 LW
        S.R15 = S.mem[(S.R8 + (56))] or 0
        -- 0x00039728 BEQ
        if S.R15 == S.R0 then S.pc = 0x39598 else S.pc = 0x3972c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39724] = 2

EsoDoom.AotBlocks[0x3972c] = function(S)
        -- 0x0003972c LW
        S.R15 = S.mem[(S.R8 + (128))] or 0
        -- 0x00039730 BEQ
        if S.R15 == S.R0 then S.pc = 0x39598 else S.pc = 0x39734 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3972c] = 2

EsoDoom.AotBlocks[0x39734] = function(S)
        -- 0x00039734 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00039738 SW
        S.mem[(S.R8 + (124))] = S.R15
        -- 0x0003973c JAL
        S.pc = 0x39598
        return
end
EsoDoom.AotBlockInsnCounts[0x39734] = 3

EsoDoom.AotBlocks[0x39740] = function(S)
        -- 0x00039740 BNE
        if S.R15 ~= S.R12 then S.pc = 0x396dc else S.pc = 0x39744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39740] = 1

EsoDoom.AotBlocks[0x39744] = function(S)
        -- 0x00039744 LW
        S.R14 = S.mem[(S.R8 + (160))] or 0
        -- 0x00039748 BEQ
        if S.R14 == S.R0 then S.pc = 0x3977c else S.pc = 0x3974c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39744] = 2

EsoDoom.AotBlocks[0x3974c] = function(S)
        -- 0x0003974c LW
        S.R12 = S.mem[(S.R8 + (120))] or 0
        -- 0x00039750 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00039754 BEQ
        if S.R12 == S.R14 then S.pc = 0x39794 else S.pc = 0x39758 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3974c] = 3

EsoDoom.AotBlocks[0x39758] = function(S)
        -- 0x00039758 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003975c SW
        S.mem[(S.R8 + (124))] = S.R15
        -- 0x00039760 JAL
        S.pc = 0x39598
        return
end
EsoDoom.AotBlockInsnCounts[0x39758] = 3

EsoDoom.AotBlocks[0x39764] = function(S)
        -- 0x00039764 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00039768 JAL
        S.R1 = 0x3976c
        S.pc = 0x28368
        return
end
EsoDoom.AotBlockInsnCounts[0x39764] = 2

EsoDoom.AotBlocks[0x3976c] = function(S)
        -- 0x0003976c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00039770 SW
        S.mem[(S.R8 + (200))] = S.R15
        -- 0x00039774 JAL
        S.pc = 0x395a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3976c] = 3

EsoDoom.AotBlocks[0x39778] = function(S)
        -- 0x00039778 JAL
        S.pc = 0x393c8
        return
end
EsoDoom.AotBlockInsnCounts[0x39778] = 1

EsoDoom.AotBlocks[0x3977c] = function(S)
        -- 0x0003977c LW
        S.R14 = S.mem[(S.R8 + (136))] or 0
        -- 0x00039780 BEQ
        if S.R14 == S.R0 then S.pc = 0x39598 else S.pc = 0x39784 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3977c] = 2

EsoDoom.AotBlocks[0x39784] = function(S)
        -- 0x00039784 LW
        S.R14 = S.mem[(S.R8 + (120))] or 0
        -- 0x00039788 BEQ
        if S.R14 == S.R15 then S.pc = 0x39598 else S.pc = 0x3978c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39784] = 2

EsoDoom.AotBlocks[0x3978c] = function(S)
        -- 0x0003978c SW
        S.mem[(S.R8 + (124))] = S.R15
        -- 0x00039790 JAL
        S.pc = 0x39598
        return
end
EsoDoom.AotBlockInsnCounts[0x3978c] = 2

EsoDoom.AotBlocks[0x39794] = function(S)
        -- 0x00039794 LW
        S.R14 = S.mem[(S.R8 + (136))] or 0
        -- 0x00039798 BEQ
        if S.R14 == S.R0 then S.pc = 0x39598 else S.pc = 0x3979c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39794] = 2

EsoDoom.AotBlocks[0x3979c] = function(S)
        -- 0x0003979c SW
        S.mem[(S.R8 + (124))] = S.R15
        -- 0x000397a0 JAL
        S.pc = 0x39598
        return
end
EsoDoom.AotBlockInsnCounts[0x3979c] = 2

EsoDoom.AotBlocks[0x397a4] = function(S)
        -- 0x000397a4 LUI
        S.R15 = 0x49a000
        -- 0x000397a8 ADDI
        S.R15 = BitAnd((S.R15 + (1796)), 0xFFFFFFFF)
        -- 0x000397ac SW
        S.mem[(S.R3 + (-100))] = S.R15
        -- 0x000397b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x397a4] = 4

EsoDoom.AotBlocks[0x397b4] = function(S)
        -- 0x000397b4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000397b8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000397bc LUI
        S.R8 = 0x49a000
        -- 0x000397c0 ADDI
        S.R8 = BitAnd((S.R8 + (1540)), 0xFFFFFFFF)
        -- 0x000397c4 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x000397c8 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000397cc SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x000397d0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000397d4 ADDI
        S.R14 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x000397d8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000397dc ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000397e0 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x397f0 else S.pc = 0x397e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x397b4] = 12

EsoDoom.AotBlocks[0x397e4] = function(S)
        -- 0x000397e4 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x000397e8 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x000397ec BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x397e4 else S.pc = 0x397f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x397e4] = 3

EsoDoom.AotBlocks[0x397f0] = function(S)
        -- 0x000397f0 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x000397f4 BGE
        do local a = S.R9; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39810 else S.pc = 0x397f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x397f0] = 2

EsoDoom.AotBlocks[0x397f8] = function(S)
        -- 0x000397f8 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x000397fc BLT
        do local a = S.R18; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x398ac else S.pc = 0x39800 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x397f8] = 2

EsoDoom.AotBlocks[0x39800] = function(S)
        -- 0x00039800 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00039804 JAL
        S.R1 = 0x39808
        S.pc = 0x3dc74
        return
end
EsoDoom.AotBlockInsnCounts[0x39800] = 2

EsoDoom.AotBlocks[0x39808] = function(S)
        -- 0x00039808 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x0003980c SW
        S.mem[(S.R8 + (0))] = S.R9
        -- 0x00039810 BGE
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39894 else S.pc = 0x39814 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39808] = 3

EsoDoom.AotBlocks[0x39810] = function(S)
        -- 0x00039810 BGE
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39894 else S.pc = 0x39814 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39810] = 1

EsoDoom.AotBlocks[0x39814] = function(S)
        -- 0x00039814 ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00039818 JAL
        S.pc = 0x3982c
        return
end
EsoDoom.AotBlockInsnCounts[0x39814] = 2

EsoDoom.AotBlocks[0x3981c] = function(S)
        -- 0x0003981c JAL
        S.R1 = 0x39820
        S.pc = 0x3dc74
        return
end
EsoDoom.AotBlockInsnCounts[0x3981c] = 1

EsoDoom.AotBlocks[0x39820] = function(S)
        -- 0x00039820 LW
        S.R15 = S.mem[(S.R9 + (12))] or 0
        -- 0x00039824 ADDI
        S.R9 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x00039828 BGE
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39848 else S.pc = 0x3982c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39820] = 3

EsoDoom.AotBlocks[0x3982c] = function(S)
        -- 0x0003982c LW
        S.R11 = S.mem[(S.R9 + (8))] or 0
        -- 0x00039830 ADDI
        S.R10 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00039834 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00039838 BGE
        do local a = S.R18; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3981c else S.pc = 0x3983c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3982c] = 4

EsoDoom.AotBlocks[0x3983c] = function(S)
        -- 0x0003983c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00039840 JAL
        S.R1 = 0x39844
        S.pc = 0x3dc74
        return
end
EsoDoom.AotBlockInsnCounts[0x3983c] = 2

EsoDoom.AotBlocks[0x39844] = function(S)
        -- 0x00039844 ADDI
        S.R15 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00039848 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0003984c BEQ
        if S.R9 == S.R8 then S.pc = 0x39894 else S.pc = 0x39850 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39844] = 3

EsoDoom.AotBlocks[0x39848] = function(S)
        -- 0x00039848 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0003984c BEQ
        if S.R9 == S.R8 then S.pc = 0x39894 else S.pc = 0x39850 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39848] = 2

EsoDoom.AotBlocks[0x39850] = function(S)
        -- 0x00039850 LW
        S.R11 = S.mem[(S.R3 + (-104))] or 0
        -- 0x00039854 BEQ
        if S.R9 == S.R11 then S.pc = 0x3988c else S.pc = 0x39858 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39850] = 2

EsoDoom.AotBlocks[0x39858] = function(S)
        -- 0x00039858 SUB
        S.R12 = BitAnd((S.R11 - S.R9), 0xFFFFFFFF)
        -- 0x0003985c ADD
        S.R12 = BitAnd((S.R8 + S.R12), 0xFFFFFFFF)
        -- 0x00039860 ADDI
        S.R14 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x00039864 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00039868 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003986c ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00039870 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00039874 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00039878 LW
        S.R13 = S.mem[(S.R14 + (-4))] or 0
        -- 0x0003987c SW
        S.mem[(S.R15 + (4))] = S.R13
        -- 0x00039880 BNE
        if S.R12 ~= S.R15 then S.pc = 0x39868 else S.pc = 0x39884 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39858] = 11

EsoDoom.AotBlocks[0x39868] = function(S)
        -- 0x00039868 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003986c ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00039870 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00039874 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00039878 LW
        S.R13 = S.mem[(S.R14 + (-4))] or 0
        -- 0x0003987c SW
        S.mem[(S.R15 + (4))] = S.R13
        -- 0x00039880 BNE
        if S.R12 ~= S.R15 then S.pc = 0x39868 else S.pc = 0x39884 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39868] = 7

EsoDoom.AotBlocks[0x39884] = function(S)
        -- 0x00039884 ADD
        S.R8 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x00039888 SUB
        S.R8 = BitAnd((S.R8 - S.R9), 0xFFFFFFFF)
        -- 0x0003988c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00039890 SW
        S.mem[(S.R3 + (-104))] = S.R8
        -- 0x00039894 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039898 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003989c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000398a0 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x000398a4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000398a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39884] = 10

EsoDoom.AotBlocks[0x3988c] = function(S)
        -- 0x0003988c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00039890 SW
        S.mem[(S.R3 + (-104))] = S.R8
        -- 0x00039894 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039898 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003989c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000398a0 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x000398a4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000398a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3988c] = 8

EsoDoom.AotBlocks[0x39894] = function(S)
        -- 0x00039894 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039898 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003989c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000398a0 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x000398a4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000398a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39894] = 6

EsoDoom.AotBlocks[0x398ac] = function(S)
        -- 0x000398ac ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000398b0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000398b4 JAL
        S.R1 = 0x398b8
        S.pc = 0x3dc74
        return
end
EsoDoom.AotBlockInsnCounts[0x398ac] = 3

EsoDoom.AotBlocks[0x398b8] = function(S)
        -- 0x000398b8 LW
        S.R12 = S.mem[(S.R3 + (-104))] or 0
        -- 0x000398bc ADDI
        S.R14 = BitAnd((S.R12 + (8)), 0xFFFFFFFF)
        -- 0x000398c0 SW
        S.mem[(S.R3 + (-104))] = S.R14
        -- 0x000398c4 BEQ
        if S.R12 == S.R8 then S.pc = 0x398d8 else S.pc = 0x398c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x398b8] = 4

EsoDoom.AotBlocks[0x398c8] = function(S)
        -- 0x000398c8 SUB
        S.R12 = BitAnd((S.R12 - S.R8), 0xFFFFFFFF)
        -- 0x000398cc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000398d0 ADDI
        S.R10 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x000398d4 JAL
        S.R1 = 0x398d8
        S.pc = 0x546d0
        return
end
EsoDoom.AotBlockInsnCounts[0x398c8] = 4

EsoDoom.AotBlocks[0x398d8] = function(S)
        -- 0x000398d8 SW
        S.mem[(S.R8 + (0))] = S.R9
        -- 0x000398dc SW
        S.mem[(S.R8 + (4))] = S.R18
        -- 0x000398e0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000398e4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000398e8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000398ec LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x000398f0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000398f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x398d8] = 8

EsoDoom.AotBlocks[0x398f8] = function(S)
        -- 0x000398f8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000398fc SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00039900 LUI
        S.R8 = 0x49a000
        -- 0x00039904 ADDI
        S.R8 = BitAnd((S.R8 + (1540)), 0xFFFFFFFF)
        -- 0x00039908 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x0003990c SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00039910 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00039914 ADDI
        S.R14 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x00039918 ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003991c BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3992c else S.pc = 0x39920 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x398f8] = 10

EsoDoom.AotBlocks[0x39920] = function(S)
        -- 0x00039920 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00039924 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00039928 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39920 else S.pc = 0x3992c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39920] = 3

EsoDoom.AotBlocks[0x3992c] = function(S)
        -- 0x0003992c LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x00039930 BGE
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39944 else S.pc = 0x39934 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3992c] = 2

EsoDoom.AotBlocks[0x39934] = function(S)
        -- 0x00039934 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00039938 BLT
        do local a = S.R9; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3997c else S.pc = 0x3993c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39934] = 2

EsoDoom.AotBlocks[0x3993c] = function(S)
        -- 0x0003993c JAL
        S.R1 = 0x39940
        S.pc = 0x3dc74
        return
end
EsoDoom.AotBlockInsnCounts[0x3993c] = 1

EsoDoom.AotBlocks[0x39940] = function(S)
        -- 0x00039940 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x00039944 BGE
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39968 else S.pc = 0x39948 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39940] = 2

EsoDoom.AotBlocks[0x39944] = function(S)
        -- 0x00039944 BGE
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39968 else S.pc = 0x39948 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39944] = 1

EsoDoom.AotBlocks[0x39948] = function(S)
        -- 0x00039948 LW
        S.R11 = S.mem[(S.R8 + (8))] or 0
        -- 0x0003994c ADDI
        S.R10 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00039950 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00039954 BLT
        do local a = S.R9; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3997c else S.pc = 0x39958 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39948] = 4

EsoDoom.AotBlocks[0x39958] = function(S)
        -- 0x00039958 JAL
        S.R1 = 0x3995c
        S.pc = 0x3dc74
        return
end
EsoDoom.AotBlockInsnCounts[0x39958] = 1

EsoDoom.AotBlocks[0x3995c] = function(S)
        -- 0x0003995c LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00039960 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00039964 BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39948 else S.pc = 0x39968 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3995c] = 3

EsoDoom.AotBlocks[0x39968] = function(S)
        -- 0x00039968 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003996c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039970 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039974 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039978 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39968] = 5

EsoDoom.AotBlocks[0x3997c] = function(S)
        -- 0x0003997c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039980 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039984 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00039988 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003998c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039990 JAL
        S.pc = 0x3dc74
        return
end
EsoDoom.AotBlockInsnCounts[0x3997c] = 6

EsoDoom.AotBlocks[0x39994] = function(S)
        -- 0x00039994 LW
        S.R16 = S.mem[(S.R3 + (116))] or 0
        -- 0x00039998 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003999c LUI
        S.R15 = 0x49a000
        -- 0x000399a0 LUI
        S.R13 = 0x80000000
        -- 0x000399a4 LUI
        S.R14 = 0x49a000
        -- 0x000399a8 LUI
        S.R12 = 0x80000000
        -- 0x000399ac ADDI
        S.R15 = BitAnd((S.R15 + (1540)), 0xFFFFFFFF)
        -- 0x000399b0 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000399b4 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x000399b8 ADDI
        S.R14 = BitAnd((S.R14 + (1556)), 0xFFFFFFFF)
        -- 0x000399bc SW
        S.mem[(S.R15 + (8))] = S.R16
        -- 0x000399c0 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x000399c4 SW
        S.mem[(S.R15 + (4))] = S.R10
        -- 0x000399c8 SW
        S.mem[(S.R15 + (12))] = S.R13
        -- 0x000399cc SW
        S.mem[(S.R3 + (-104))] = S.R14
        -- 0x000399d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39994] = 16

EsoDoom.AotBlocks[0x399d4] = function(S)
        -- 0x000399d4 LW
        S.R14 = S.mem[(S.R10 + (8))] or 0
        -- 0x000399d8 LW
        S.R15 = S.mem[(S.R3 + (188))] or 0
        -- 0x000399dc BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39b20 else S.pc = 0x399e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x399d4] = 3

EsoDoom.AotBlocks[0x399e0] = function(S)
        -- 0x000399e0 LW
        S.R15 = S.mem[(S.R3 + (184))] or 0
        -- 0x000399e4 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x000399e8 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39b60 else S.pc = 0x399ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x399e0] = 3

EsoDoom.AotBlocks[0x399ec] = function(S)
        -- 0x000399ec ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000399f0 LUI
        S.R14 = 0x490000
        -- 0x000399f4 SLLI
        S.R13 = BitAnd((S.R13 * 16), 0xFFFFFFFF)
        -- 0x000399f8 ADDI
        S.R14 = BitAnd((S.R14 + (908)), 0xFFFFFFFF)
        -- 0x000399fc ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00039a00 LW
        S.R11 = S.mem[(S.R14 + (4))] or 0
        -- 0x00039a04 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039a08 LW
        S.R13 = S.mem[(S.R14 + (8))] or 0
        -- 0x00039a0c LW
        S.R16 = S.mem[(S.R14 + (12))] or 0
        -- 0x00039a10 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00039a14 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00039a18 ADD
        S.R14 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00039a1c ADD
        S.R11 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00039a20 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00039a24 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00039a28 LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039a2c SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00039a30 SLLI
        S.R13 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00039a34 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00039a38 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00039a3c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00039a40 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00039a44 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00039a48 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00039a4c LW
        S.R8 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039a50 LW
        S.R9 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039a54 JAL
        S.R1 = 0x39a58
        S.pc = 0x3bedc
        return
end
EsoDoom.AotBlockInsnCounts[0x399ec] = 27

EsoDoom.AotBlocks[0x399f0] = function(S)
        -- 0x000399f0 LUI
        S.R14 = 0x490000
        -- 0x000399f4 SLLI
        S.R13 = BitAnd((S.R13 * 16), 0xFFFFFFFF)
        -- 0x000399f8 ADDI
        S.R14 = BitAnd((S.R14 + (908)), 0xFFFFFFFF)
        -- 0x000399fc ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00039a00 LW
        S.R11 = S.mem[(S.R14 + (4))] or 0
        -- 0x00039a04 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039a08 LW
        S.R13 = S.mem[(S.R14 + (8))] or 0
        -- 0x00039a0c LW
        S.R16 = S.mem[(S.R14 + (12))] or 0
        -- 0x00039a10 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00039a14 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00039a18 ADD
        S.R14 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00039a1c ADD
        S.R11 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00039a20 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00039a24 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00039a28 LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039a2c SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00039a30 SLLI
        S.R13 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00039a34 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00039a38 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00039a3c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00039a40 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00039a44 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00039a48 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00039a4c LW
        S.R8 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039a50 LW
        S.R9 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039a54 JAL
        S.R1 = 0x39a58
        S.pc = 0x3bedc
        return
end
EsoDoom.AotBlockInsnCounts[0x399f0] = 26

EsoDoom.AotBlocks[0x39a58] = function(S)
        -- 0x00039a58 LW
        S.R13 = S.mem[(S.R3 + (176))] or 0
        -- 0x00039a5c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00039a60 SUB
        S.R15 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x00039a64 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00039a68 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00039a6c JAL
        S.R1 = 0x39a70
        S.pc = 0x3bedc
        return
end
EsoDoom.AotBlockInsnCounts[0x39a58] = 6

EsoDoom.AotBlocks[0x39a70] = function(S)
        -- 0x00039a70 LW
        S.R17 = S.mem[(S.R3 + (176))] or 0
        -- 0x00039a74 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039a78 SUB
        S.R14 = BitAnd((S.R17 - S.R10), 0xFFFFFFFF)
        -- 0x00039a7c ADD
        S.R11 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00039a80 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39b88 else S.pc = 0x39a84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39a70] = 5

EsoDoom.AotBlocks[0x39a84] = function(S)
        -- 0x00039a84 LW
        S.R13 = S.mem[(S.R3 + (156))] or 0
        -- 0x00039a88 ADD
        S.R16 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00039a8c SLLI
        S.R12 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00039a90 BGEU
        if S.R12 >= S.R16 then S.pc = 0x39aa0 else S.pc = 0x39a94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39a84] = 4

EsoDoom.AotBlocks[0x39a94] = function(S)
        -- 0x00039a94 SUB
        S.R16 = BitAnd((S.R16 - S.R12), 0xFFFFFFFF)
        -- 0x00039a98 BGEU
        if S.R16 >= S.R11 then S.pc = 0x39b70 else S.pc = 0x39a9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39a94] = 2

EsoDoom.AotBlocks[0x39a9c] = function(S)
        -- 0x00039a9c ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00039aa0 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00039aa4 BLTU
        if S.R12 < S.R14 then S.pc = 0x39ba0 else S.pc = 0x39aa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39a9c] = 3

EsoDoom.AotBlocks[0x39aa0] = function(S)
        -- 0x00039aa0 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00039aa4 BLTU
        if S.R12 < S.R14 then S.pc = 0x39ba0 else S.pc = 0x39aa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39aa0] = 2

EsoDoom.AotBlocks[0x39aa8] = function(S)
        -- 0x00039aa8 SUB
        S.R14 = BitAnd((S.R10 - S.R17), 0xFFFFFFFF)
        -- 0x00039aac LUI
        S.R13 = 0x40000000
        -- 0x00039ab0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00039ab4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00039ab8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00039abc SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 19), 0xFFFFFFFF)
        -- 0x00039ac0 LUI
        S.R13 = 0x4a2000
        -- 0x00039ac4 ADDI
        S.R13 = BitAnd((S.R13 + (1864)), 0xFFFFFFFF)
        -- 0x00039ac8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00039acc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00039ad0 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00039ad4 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00039ad8 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039adc LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00039ae0 BEQ
        if S.R12 == S.R13 then S.pc = 0x39b70 else S.pc = 0x39ae4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39aa8] = 15

EsoDoom.AotBlocks[0x39aac] = function(S)
        -- 0x00039aac LUI
        S.R13 = 0x40000000
        -- 0x00039ab0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00039ab4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00039ab8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00039abc SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 19), 0xFFFFFFFF)
        -- 0x00039ac0 LUI
        S.R13 = 0x4a2000
        -- 0x00039ac4 ADDI
        S.R13 = BitAnd((S.R13 + (1864)), 0xFFFFFFFF)
        -- 0x00039ac8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00039acc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00039ad0 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00039ad4 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00039ad8 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039adc LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00039ae0 BEQ
        if S.R12 == S.R13 then S.pc = 0x39b70 else S.pc = 0x39ae4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39aac] = 14

EsoDoom.AotBlocks[0x39ae4] = function(S)
        -- 0x00039ae4 LUI
        S.R15 = 0x49a000
        -- 0x00039ae8 ADDI
        S.R15 = BitAnd((S.R15 + (1540)), 0xFFFFFFFF)
        -- 0x00039aec LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00039af0 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00039af4 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39b04 else S.pc = 0x39af8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39ae4] = 5

EsoDoom.AotBlocks[0x39af8] = function(S)
        -- 0x00039af8 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x00039afc ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00039b00 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39af8 else S.pc = 0x39b04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39af8] = 3

EsoDoom.AotBlocks[0x39b04] = function(S)
        -- 0x00039b04 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039b08 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00039b0c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00039b10 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00039b14 SLT
        do local a = S.R12; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x00039b18 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00039b1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39b04] = 7

EsoDoom.AotBlocks[0x39b20] = function(S)
        -- 0x00039b20 LW
        S.R14 = S.mem[(S.R10 + (12))] or 0
        -- 0x00039b24 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39b44 else S.pc = 0x39b28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39b20] = 2

EsoDoom.AotBlocks[0x39b28] = function(S)
        -- 0x00039b28 LW
        S.R15 = S.mem[(S.R3 + (184))] or 0
        -- 0x00039b2c LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00039b30 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39bb8 else S.pc = 0x39b34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39b28] = 3

EsoDoom.AotBlocks[0x39b34] = function(S)
        -- 0x00039b34 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x00039b38 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39bc8 else S.pc = 0x39b3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39b34] = 2

EsoDoom.AotBlocks[0x39b3c] = function(S)
        -- 0x00039b3c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00039b40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39b3c] = 2

EsoDoom.AotBlocks[0x39b44] = function(S)
        -- 0x00039b44 LW
        S.R15 = S.mem[(S.R3 + (184))] or 0
        -- 0x00039b48 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00039b4c BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39bc0 else S.pc = 0x39b50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39b44] = 3

EsoDoom.AotBlocks[0x39b50] = function(S)
        -- 0x00039b50 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x00039b54 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39bd0 else S.pc = 0x39b58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39b50] = 2

EsoDoom.AotBlocks[0x39b58] = function(S)
        -- 0x00039b58 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00039b5c JAL
        S.pc = 0x399f0
        return
end
EsoDoom.AotBlockInsnCounts[0x39b58] = 2

EsoDoom.AotBlocks[0x39b60] = function(S)
        -- 0x00039b60 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x00039b64 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39bb0 else S.pc = 0x39b68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39b60] = 2

EsoDoom.AotBlocks[0x39b68] = function(S)
        -- 0x00039b68 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00039b6c JAL
        S.pc = 0x399f0
        return
end
EsoDoom.AotBlockInsnCounts[0x39b68] = 2

EsoDoom.AotBlocks[0x39b70] = function(S)
        -- 0x00039b70 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00039b74 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00039b78 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00039b7c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00039b80 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00039b84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39b70] = 6

EsoDoom.AotBlocks[0x39b88] = function(S)
        -- 0x00039b88 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00039b8c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00039b90 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00039b94 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00039b98 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00039b9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39b88] = 6

EsoDoom.AotBlocks[0x39ba0] = function(S)
        -- 0x00039ba0 SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00039ba4 BGEU
        if S.R14 >= S.R11 then S.pc = 0x39b70 else S.pc = 0x39ba8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39ba0] = 2

EsoDoom.AotBlocks[0x39ba8] = function(S)
        -- 0x00039ba8 SUB
        S.R14 = BitAnd((S.R0 - S.R13), 0xFFFFFFFF)
        -- 0x00039bac JAL
        S.pc = 0x39aac
        return
end
EsoDoom.AotBlockInsnCounts[0x39ba8] = 2

EsoDoom.AotBlocks[0x39bb0] = function(S)
        -- 0x00039bb0 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00039bb4 JAL
        S.pc = 0x399f0
        return
end
EsoDoom.AotBlockInsnCounts[0x39bb0] = 2

EsoDoom.AotBlocks[0x39bb8] = function(S)
        -- 0x00039bb8 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00039bbc JAL
        S.pc = 0x399f0
        return
end
EsoDoom.AotBlockInsnCounts[0x39bb8] = 2

EsoDoom.AotBlocks[0x39bc0] = function(S)
        -- 0x00039bc0 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00039bc4 JAL
        S.pc = 0x399f0
        return
end
EsoDoom.AotBlockInsnCounts[0x39bc0] = 2

EsoDoom.AotBlocks[0x39bc8] = function(S)
        -- 0x00039bc8 ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00039bcc JAL
        S.pc = 0x399f0
        return
end
EsoDoom.AotBlockInsnCounts[0x39bc8] = 2

EsoDoom.AotBlocks[0x39bd0] = function(S)
        -- 0x00039bd0 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00039bd4 JAL
        S.pc = 0x399f0
        return
end
EsoDoom.AotBlockInsnCounts[0x39bd0] = 2

EsoDoom.AotBlocks[0x39bd8] = function(S)
        -- 0x00039bd8 LW
        S.R15 = S.mem[(S.R3 + (-200))] or 0
        -- 0x00039bdc SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00039be0 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00039be4 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039be8 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00039bec LW
        S.R14 = S.mem[(S.R3 + (192))] or 0
        -- 0x00039bf0 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00039bf4 LW
        S.R16 = S.mem[(S.R10 + (0))] or 0
        -- 0x00039bf8 LW
        S.R13 = S.mem[(S.R3 + (180))] or 0
        -- 0x00039bfc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00039c00 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00039c04 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00039c08 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00039c0c SW
        S.mem[(S.R2 + (0))] = S.R26
        -- 0x00039c10 SW
        S.mem[(S.R3 + (192))] = S.R14
        -- 0x00039c14 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00039c18 SW
        S.mem[(S.R3 + (-92))] = S.R10
        -- 0x00039c1c LH
        do local a = S.R15 + (4); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R26 = h end
        -- 0x00039c20 LH
        do local a = S.R15 + (6); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R8 = h end
        -- 0x00039c24 LW
        S.R25 = S.mem[(S.R3 + (-184))] or 0
        -- 0x00039c28 BLT
        do local a = S.R16; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39df8 else S.pc = 0x39c2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39bd8] = 21

EsoDoom.AotBlocks[0x39c2c] = function(S)
        -- 0x00039c2c SW
        S.mem[(S.R3 + (252))] = S.R0
        -- 0x00039c30 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x00039c34 LH
        do local a = S.R10 + (10); local m = a % 4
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
        -- 0x00039c38 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39c4c else S.pc = 0x39c3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39c2c] = 4

EsoDoom.AotBlocks[0x39c30] = function(S)
        -- 0x00039c30 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x00039c34 LH
        do local a = S.R10 + (10); local m = a % 4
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
        -- 0x00039c38 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39c4c else S.pc = 0x39c3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39c30] = 3

EsoDoom.AotBlocks[0x39c3c] = function(S)
        -- 0x00039c3c LW
        S.R14 = S.mem[(S.R3 + (400))] or 0
        -- 0x00039c40 BEQ
        if S.R14 == S.R11 then S.pc = 0x39c4c else S.pc = 0x39c44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39c3c] = 2

EsoDoom.AotBlocks[0x39c44] = function(S)
        -- 0x00039c44 SW
        S.mem[(S.R3 + (248))] = S.R0
        -- 0x00039c48 JAL
        S.pc = 0x39c60
        return
end
EsoDoom.AotBlockInsnCounts[0x39c44] = 2

EsoDoom.AotBlocks[0x39c4c] = function(S)
        -- 0x00039c4c LH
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
          S.R12 = h end
        -- 0x00039c50 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00039c54 JAL
        S.R1 = 0x39c58
        S.pc = 0x3d0e8
        return
end
EsoDoom.AotBlockInsnCounts[0x39c4c] = 3

EsoDoom.AotBlocks[0x39c58] = function(S)
        -- 0x00039c58 SW
        S.mem[(S.R3 + (248))] = S.R10
        -- 0x00039c5c LW
        S.R10 = S.mem[(S.R3 + (-92))] or 0
        -- 0x00039c60 JAL
        S.R1 = 0x39c64
        S.pc = 0x3f1cc
        return
end
EsoDoom.AotBlockInsnCounts[0x39c58] = 3

EsoDoom.AotBlocks[0x39c60] = function(S)
        -- 0x00039c60 JAL
        S.R1 = 0x39c64
        S.pc = 0x3f1cc
        return
end
EsoDoom.AotBlockInsnCounts[0x39c60] = 1

EsoDoom.AotBlocks[0x39c64] = function(S)
        -- 0x00039c64 BEQ
        if S.R26 == S.R0 then S.pc = 0x39d84 else S.pc = 0x39c68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39c64] = 1

EsoDoom.AotBlocks[0x39c68] = function(S)
        -- 0x00039c68 SLLI
        S.R8 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00039c6c LUI
        S.R9 = 0x4a2000
        -- 0x00039c70 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00039c74 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00039c78 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00039c7c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00039c80 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00039c84 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00039c88 ADD
        S.R25 = BitAnd((S.R25 + S.R8), 0xFFFFFFFF)
        -- 0x00039c8c ADDI
        S.R9 = BitAnd((S.R9 + (1864)), 0xFFFFFFFF)
        -- 0x00039c90 LUI
        S.R18 = 0x40000000
        -- 0x00039c94 LW
        S.R15 = S.mem[(S.R25 + (0))] or 0
        -- 0x00039c98 SW
        S.mem[(S.R3 + (-80))] = S.R25
        -- 0x00039c9c LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x00039ca0 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039ca4 JAL
        S.R1 = 0x39ca8
        S.pc = 0x3bedc
        return
end
EsoDoom.AotBlockInsnCounts[0x39c68] = 16

EsoDoom.AotBlocks[0x39c94] = function(S)
        -- 0x00039c94 LW
        S.R15 = S.mem[(S.R25 + (0))] or 0
        -- 0x00039c98 SW
        S.mem[(S.R3 + (-80))] = S.R25
        -- 0x00039c9c LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x00039ca0 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039ca4 JAL
        S.R1 = 0x39ca8
        S.pc = 0x3bedc
        return
end
EsoDoom.AotBlockInsnCounts[0x39c94] = 5

EsoDoom.AotBlocks[0x39ca8] = function(S)
        -- 0x00039ca8 LW
        S.R15 = S.mem[(S.R25 + (4))] or 0
        -- 0x00039cac ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00039cb0 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x00039cb4 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039cb8 JAL
        S.R1 = 0x39cbc
        S.pc = 0x3bedc
        return
end
EsoDoom.AotBlockInsnCounts[0x39ca8] = 5

EsoDoom.AotBlocks[0x39cbc] = function(S)
        -- 0x00039cbc SUB
        S.R12 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00039cc0 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39d60 else S.pc = 0x39cc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39cbc] = 2

EsoDoom.AotBlocks[0x39cc4] = function(S)
        -- 0x00039cc4 LW
        S.R11 = S.mem[(S.R3 + (176))] or 0
        -- 0x00039cc8 LW
        S.R14 = S.mem[(S.R3 + (156))] or 0
        -- 0x00039ccc SW
        S.mem[(S.R3 + (356))] = S.R8
        -- 0x00039cd0 SUB
        S.R8 = BitAnd((S.R8 - S.R11), 0xFFFFFFFF)
        -- 0x00039cd4 ADD
        S.R15 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x00039cd8 SLLI
        S.R13 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00039cdc BGEU
        if S.R13 >= S.R15 then S.pc = 0x39cec else S.pc = 0x39ce0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39cc4] = 7

EsoDoom.AotBlocks[0x39ce0] = function(S)
        -- 0x00039ce0 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00039ce4 BGEU
        if S.R15 >= S.R12 then S.pc = 0x39d60 else S.pc = 0x39ce8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39ce0] = 2

EsoDoom.AotBlocks[0x39ce8] = function(S)
        -- 0x00039ce8 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00039cec ADD
        S.R15 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00039cf0 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00039cf4 BLTU
        if S.R13 < S.R15 then S.pc = 0x39da4 else S.pc = 0x39cf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39ce8] = 4

EsoDoom.AotBlocks[0x39cec] = function(S)
        -- 0x00039cec ADD
        S.R15 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00039cf0 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00039cf4 BLTU
        if S.R13 < S.R15 then S.pc = 0x39da4 else S.pc = 0x39cf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39cec] = 3

EsoDoom.AotBlocks[0x39cf8] = function(S)
        -- 0x00039cf8 SUB
        S.R15 = BitAnd((S.R10 - S.R11), 0xFFFFFFFF)
        -- 0x00039cfc ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00039d00 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00039d04 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 19), 0xFFFFFFFF)
        -- 0x00039d08 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00039d0c SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00039d10 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00039d14 ADD
        S.R8 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x00039d18 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00039d1c LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00039d20 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039d24 BEQ
        if S.R10 == S.R11 then S.pc = 0x39d60 else S.pc = 0x39d28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39cf8] = 12

EsoDoom.AotBlocks[0x39cfc] = function(S)
        -- 0x00039cfc ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00039d00 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00039d04 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 19), 0xFFFFFFFF)
        -- 0x00039d08 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00039d0c SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00039d10 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00039d14 ADD
        S.R8 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x00039d18 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00039d1c LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00039d20 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039d24 BEQ
        if S.R10 == S.R11 then S.pc = 0x39d60 else S.pc = 0x39d28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39cfc] = 11

EsoDoom.AotBlocks[0x39d28] = function(S)
        -- 0x00039d28 LW
        S.R15 = S.mem[(S.R25 + (28))] or 0
        -- 0x00039d2c SW
        S.mem[(S.R3 + (-96))] = S.R15
        -- 0x00039d30 BEQ
        if S.R15 == S.R0 then S.pc = 0x39db4 else S.pc = 0x39d34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39d28] = 3

EsoDoom.AotBlocks[0x39d34] = function(S)
        -- 0x00039d34 LW
        S.R14 = S.mem[(S.R3 + (-92))] or 0
        -- 0x00039d38 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x00039d3c LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039d40 BGE
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39db4 else S.pc = 0x39d44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39d34] = 4

EsoDoom.AotBlocks[0x39d44] = function(S)
        -- 0x00039d44 LW
        S.R17 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039d48 LW
        S.R16 = S.mem[(S.R14 + (4))] or 0
        -- 0x00039d4c BGE
        do local a = S.R17; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39db4 else S.pc = 0x39d50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39d44] = 3

EsoDoom.AotBlocks[0x39d50] = function(S)
        -- 0x00039d50 BNE
        if S.R13 ~= S.R16 then S.pc = 0x39d58 else S.pc = 0x39d54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39d50] = 1

EsoDoom.AotBlocks[0x39d54] = function(S)
        -- 0x00039d54 BEQ
        if S.R12 == S.R17 then S.pc = 0x39dc0 else S.pc = 0x39d58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39d54] = 1

EsoDoom.AotBlocks[0x39d58] = function(S)
        -- 0x00039d58 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00039d5c JAL
        S.R1 = 0x39d60
        S.pc = 0x398f8
        return
end
EsoDoom.AotBlockInsnCounts[0x39d58] = 2

EsoDoom.AotBlocks[0x39d60] = function(S)
        -- 0x00039d60 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x00039d64 ADDI
        S.R25 = BitAnd((S.R25 + (32)), 0xFFFFFFFF)
        -- 0x00039d68 BNE
        if S.R26 ~= S.R0 then S.pc = 0x39c94 else S.pc = 0x39d6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39d60] = 3

EsoDoom.AotBlocks[0x39d6c] = function(S)
        -- 0x00039d6c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00039d70 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00039d74 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00039d78 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00039d7c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00039d80 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039d84 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00039d88 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00039d8c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00039d90 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039d94 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039d98 LW
        S.R26 = S.mem[(S.R2 + (0))] or 0
        -- 0x00039d9c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00039da0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39d6c] = 14

EsoDoom.AotBlocks[0x39d84] = function(S)
        -- 0x00039d84 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00039d88 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00039d8c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00039d90 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039d94 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039d98 LW
        S.R26 = S.mem[(S.R2 + (0))] or 0
        -- 0x00039d9c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00039da0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39d84] = 8

EsoDoom.AotBlocks[0x39da4] = function(S)
        -- 0x00039da4 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00039da8 BGEU
        if S.R15 >= S.R12 then S.pc = 0x39d60 else S.pc = 0x39dac end
        return
end
EsoDoom.AotBlockInsnCounts[0x39da4] = 2

EsoDoom.AotBlocks[0x39dac] = function(S)
        -- 0x00039dac SUB
        S.R15 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00039db0 JAL
        S.pc = 0x39cfc
        return
end
EsoDoom.AotBlockInsnCounts[0x39dac] = 2

EsoDoom.AotBlocks[0x39db4] = function(S)
        -- 0x00039db4 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00039db8 JAL
        S.R1 = 0x39dbc
        S.pc = 0x397b4
        return
end
EsoDoom.AotBlockInsnCounts[0x39db4] = 2

EsoDoom.AotBlocks[0x39dbc] = function(S)
        -- 0x00039dbc JAL
        S.pc = 0x39d60
        return
end
EsoDoom.AotBlockInsnCounts[0x39dbc] = 1

EsoDoom.AotBlocks[0x39dc0] = function(S)
        -- 0x00039dc0 LH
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
          S.R12 = h end
        -- 0x00039dc4 LH
        do local a = S.R14 + (10); local m = a % 4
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
        -- 0x00039dc8 BNE
        if S.R12 ~= S.R13 then S.pc = 0x39d58 else S.pc = 0x39dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x39dc0] = 3

EsoDoom.AotBlocks[0x39dcc] = function(S)
        -- 0x00039dcc LH
        do local a = S.R15 + (8); local m = a % 4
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
        -- 0x00039dd0 LH
        do local a = S.R14 + (8); local m = a % 4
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
        -- 0x00039dd4 BNE
        if S.R12 ~= S.R13 then S.pc = 0x39d58 else S.pc = 0x39dd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39dcc] = 3

EsoDoom.AotBlocks[0x39dd8] = function(S)
        -- 0x00039dd8 LH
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
        -- 0x00039ddc LH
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
        -- 0x00039de0 BNE
        if S.R13 ~= S.R15 then S.pc = 0x39d58 else S.pc = 0x39de4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39dd8] = 3

EsoDoom.AotBlocks[0x39de4] = function(S)
        -- 0x00039de4 LW
        S.R15 = S.mem[(S.R3 + (-80))] or 0
        -- 0x00039de8 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x00039dec LH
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
          S.R15 = h end
        -- 0x00039df0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x39d58 else S.pc = 0x39df4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39de4] = 4

EsoDoom.AotBlocks[0x39df4] = function(S)
        -- 0x00039df4 JAL
        S.pc = 0x39d60
        return
end
EsoDoom.AotBlockInsnCounts[0x39df4] = 1

EsoDoom.AotBlocks[0x39df8] = function(S)
        -- 0x00039df8 LH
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
          S.R12 = h end
        -- 0x00039dfc LH
        do local a = S.R10 + (8); local m = a % 4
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
        -- 0x00039e00 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00039e04 JAL
        S.R1 = 0x39e08
        S.pc = 0x3d0e8
        return
end
EsoDoom.AotBlockInsnCounts[0x39df8] = 4

EsoDoom.AotBlocks[0x39e08] = function(S)
        -- 0x00039e08 SW
        S.mem[(S.R3 + (252))] = S.R10
        -- 0x00039e0c LW
        S.R13 = S.mem[(S.R3 + (180))] or 0
        -- 0x00039e10 LW
        S.R10 = S.mem[(S.R3 + (-92))] or 0
        -- 0x00039e14 JAL
        S.pc = 0x39c30
        return
end
EsoDoom.AotBlockInsnCounts[0x39e08] = 4

EsoDoom.AotBlocks[0x39e18] = function(S)
        -- 0x00039e18 SLLI
        S.R15 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00039e1c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39ed4 else S.pc = 0x39e20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39e18] = 2

EsoDoom.AotBlocks[0x39e20] = function(S)
        -- 0x00039e20 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00039e24 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00039e28 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00039e2c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00039e30 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00039e34 ADDI
        S.R15 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x00039e38 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00039e3c LW
        S.R12 = S.mem[(S.R3 + (-208))] or 0
        -- 0x00039e40 LW
        S.R11 = S.mem[(S.R3 + (184))] or 0
        -- 0x00039e44 LW
        S.R10 = S.mem[(S.R3 + (188))] or 0
        -- 0x00039e48 ADD
        S.R8 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00039e4c ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00039e50 JAL
        S.R1 = 0x39e54
        S.pc = 0x3bd74
        return
end
EsoDoom.AotBlockInsnCounts[0x39e20] = 13

EsoDoom.AotBlocks[0x39e34] = function(S)
        -- 0x00039e34 ADDI
        S.R15 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x00039e38 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00039e3c LW
        S.R12 = S.mem[(S.R3 + (-208))] or 0
        -- 0x00039e40 LW
        S.R11 = S.mem[(S.R3 + (184))] or 0
        -- 0x00039e44 LW
        S.R10 = S.mem[(S.R3 + (188))] or 0
        -- 0x00039e48 ADD
        S.R8 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00039e4c ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00039e50 JAL
        S.R1 = 0x39e54
        S.pc = 0x3bd74
        return
end
EsoDoom.AotBlockInsnCounts[0x39e34] = 8

EsoDoom.AotBlocks[0x39e54] = function(S)
        -- 0x00039e54 SLLI
        S.R15 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00039e58 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00039e5c XORI
        S.R9 = BitAnd(EsoDoom.BitXor(S.R10, 0x1), 0xFFFFFFFF)
        -- 0x00039e60 LHU
        do local a = S.R15 + (48); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x00039e64 JAL
        S.R1 = 0x39e68
        S.pc = 0x39e18
        return
end
EsoDoom.AotBlockInsnCounts[0x39e54] = 5

EsoDoom.AotBlocks[0x39e68] = function(S)
        -- 0x00039e68 ADDI
        S.R10 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00039e6c SLLI
        S.R10 = BitAnd((S.R10 * 16), 0xFFFFFFFF)
        -- 0x00039e70 ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x00039e74 ADDI
        S.R9 = BitAnd((S.R9 + (24)), 0xFFFFFFFF)
        -- 0x00039e78 JAL
        S.R1 = 0x39e7c
        S.pc = 0x399d4
        return
end
EsoDoom.AotBlockInsnCounts[0x39e68] = 5

EsoDoom.AotBlocks[0x39e7c] = function(S)
        -- 0x00039e7c SLLI
        S.R9 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x00039e80 ADD
        S.R12 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x00039e84 BEQ
        if S.R10 == S.R0 then S.pc = 0x39ebc else S.pc = 0x39e88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39e7c] = 3

EsoDoom.AotBlocks[0x39e88] = function(S)
        -- 0x00039e88 LHU
        do local a = S.R12 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x00039e8c SLLI
        S.R15 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00039e90 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00039e94 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39e34 else S.pc = 0x39e98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39e88] = 4

EsoDoom.AotBlocks[0x39e98] = function(S)
        -- 0x00039e98 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039e9c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039ea0 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039ea4 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00039ea8 LUI
        S.R15 = 0xffff8000
        -- 0x00039eac ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00039eb0 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00039eb4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039eb8 JAL
        S.pc = 0x39bd8
        return
end
EsoDoom.AotBlockInsnCounts[0x39e98] = 9

EsoDoom.AotBlocks[0x39ebc] = function(S)
        -- 0x00039ebc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039ec0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039ec4 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039ec8 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00039ecc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039ed0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39ebc] = 6

EsoDoom.AotBlocks[0x39ed4] = function(S)
        -- 0x00039ed4 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00039ed8 BNE
        if S.R10 ~= S.R15 then S.pc = 0x39ee4 else S.pc = 0x39edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x39ed4] = 2

EsoDoom.AotBlocks[0x39edc] = function(S)
        -- 0x00039edc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00039ee0 JAL
        S.pc = 0x39bd8
        return
end
EsoDoom.AotBlockInsnCounts[0x39edc] = 2

EsoDoom.AotBlocks[0x39ee4] = function(S)
        -- 0x00039ee4 LUI
        S.R15 = 0xffff8000
        -- 0x00039ee8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00039eec AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00039ef0 JAL
        S.pc = 0x39bd8
        return
end
EsoDoom.AotBlockInsnCounts[0x39ee4] = 4

EsoDoom.AotBlocks[0x39ef4] = function(S)
        -- 0x00039ef4 LW
        S.R15 = S.mem[(S.R3 + (-28))] or 0
        -- 0x00039ef8 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00039efc SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00039f00 SLLI
        S.R8 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00039f04 ADD
        S.R14 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x00039f08 LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x00039f0c LW
        S.R12 = S.mem[(S.R3 + (-40))] or 0
        -- 0x00039f10 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x00039f14 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039f18 LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039f1c ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x00039f20 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00039f24 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00039f28 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00039f2c ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00039f30 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x00039f34 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00039f38 JAL
        S.R1 = 0x39f3c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x39ef4] = 18

EsoDoom.AotBlocks[0x39f3c] = function(S)
        -- 0x00039f3c LH
        do local a = S.R9 + (20); local m = a % 4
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
        -- 0x00039f40 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00039f44 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a104 else S.pc = 0x39f48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39f3c] = 3

EsoDoom.AotBlocks[0x39f48] = function(S)
        -- 0x00039f48 LW
        S.R14 = S.mem[(S.R3 + (-32))] or 0
        -- 0x00039f4c LW
        S.R15 = S.mem[(S.R3 + (-36))] or 0
        -- 0x00039f50 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00039f54 ADD
        S.R14 = BitAnd((S.R14 + S.R8), 0xFFFFFFFF)
        -- 0x00039f58 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x00039f5c LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039f60 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039f64 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00039f68 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00039f6c SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00039f70 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00039f74 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00039f78 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00039f7c SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00039f80 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00039f84 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00039f88 ADDI
        S.R20 = BitAnd((S.R13 + (24)), 0xFFFFFFFF)
        -- 0x00039f8c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00039f90 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00039f94 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x00039f98 ADDI
        S.R23 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00039f9c LW
        S.R10 = S.mem[(S.R20 + (4))] or 0
        -- 0x00039fa0 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00039fa4 JAL
        S.R1 = 0x39fa8
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x39f48] = 24

EsoDoom.AotBlocks[0x39f9c] = function(S)
        -- 0x00039f9c LW
        S.R10 = S.mem[(S.R20 + (4))] or 0
        -- 0x00039fa0 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00039fa4 JAL
        S.R1 = 0x39fa8
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x39f9c] = 3

EsoDoom.AotBlocks[0x39fa8] = function(S)
        -- 0x00039fa8 LH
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
          S.R15 = h end
        -- 0x00039fac ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00039fb0 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00039fb4 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39fbc else S.pc = 0x39fb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39fa8] = 4

EsoDoom.AotBlocks[0x39fb8] = function(S)
        -- 0x00039fb8 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00039fbc LBU
        do local a = S.R19 + (1); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00039fc0 LBU
        do local a = S.R19 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00039fc4 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00039fc8 SLLI
        S.R9 = BitAnd((S.R9 * 256), 0xFFFFFFFF)
        -- 0x00039fcc OR
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, S.R12), 0xFFFFFFFF)
        -- 0x00039fd0 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00039fd4 LH
        do local a = S.R14 + (8); local m = a % 4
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
        -- 0x00039fd8 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00039fdc ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00039fe0 BGE
        do local a = S.R14; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39fe8 else S.pc = 0x39fe4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39fb8] = 11

EsoDoom.AotBlocks[0x39fbc] = function(S)
        -- 0x00039fbc LBU
        do local a = S.R19 + (1); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00039fc0 LBU
        do local a = S.R19 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00039fc4 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00039fc8 SLLI
        S.R9 = BitAnd((S.R9 * 256), 0xFFFFFFFF)
        -- 0x00039fcc OR
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, S.R12), 0xFFFFFFFF)
        -- 0x00039fd0 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00039fd4 LH
        do local a = S.R14 + (8); local m = a % 4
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
        -- 0x00039fd8 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00039fdc ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00039fe0 BGE
        do local a = S.R14; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39fe8 else S.pc = 0x39fe4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39fbc] = 10

EsoDoom.AotBlocks[0x39fe4] = function(S)
        -- 0x00039fe4 ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00039fe8 BGE
        do local a = S.R8; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a0c4 else S.pc = 0x39fec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39fe4] = 2

EsoDoom.AotBlocks[0x39fe8] = function(S)
        -- 0x00039fe8 BGE
        do local a = S.R8; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a0c4 else S.pc = 0x39fec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39fe8] = 1

EsoDoom.AotBlocks[0x39fec] = function(S)
        -- 0x00039fec SLLI
        S.R18 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x00039ff0 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039ff4 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00039ff8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039ffc SLLI
        S.R9 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x0003a000 ADD
        S.R27 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x0003a004 ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0003a008 ADD
        S.R18 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a00c JAL
        S.pc = 0x3a020
        return
end
EsoDoom.AotBlockInsnCounts[0x39fec] = 9

EsoDoom.AotBlocks[0x3a010] = function(S)
        -- 0x0003a010 ADDI
        S.R27 = BitAnd((S.R27 + (2)), 0xFFFFFFFF)
        -- 0x0003a014 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003a018 ADDI
        S.R18 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0003a01c BEQ
        if S.R9 == S.R27 then S.pc = 0x3a0c4 else S.pc = 0x3a020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a010] = 4

EsoDoom.AotBlocks[0x3a020] = function(S)
        -- 0x0003a020 LH
        do local a = S.R27 + (0); local m = a % 4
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
        -- 0x0003a024 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a010 else S.pc = 0x3a028 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a020] = 2

EsoDoom.AotBlocks[0x3a028] = function(S)
        -- 0x0003a028 SLLI
        S.R15 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0003a02c ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0003a030 LBU
        do local a = S.R15 + (9); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a034 LBU
        do local a = S.R15 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a038 LBU
        do local a = S.R15 + (10); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a03c LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a040 SLLI
        S.R12 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0003a044 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x0003a048 SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003a04c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0003a050 SLLI
        S.R25 = BitAnd((S.R25 * 16777216), 0xFFFFFFFF)
        -- 0x0003a054 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R15), 0xFFFFFFFF)
        -- 0x0003a058 ADD
        S.R25 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x0003a05c LBU
        do local a = S.R25 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a060 BEQ
        if S.R15 == S.R23 then S.pc = 0x3a010 else S.pc = 0x3a064 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a028] = 15

EsoDoom.AotBlocks[0x3a064] = function(S)
        -- 0x0003a064 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003a068 LHU
        do local a = S.R18 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R21 = h end
        -- 0x0003a06c LH
        do local a = S.R20 + (2); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R22 = h end
        -- 0x0003a070 LH
        do local a = S.R14 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R26 = h end
        -- 0x0003a074 LBU
        do local a = S.R25 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a078 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x0003a07c ADDI
        S.R11 = BitAnd((S.R25 + (3)), 0xFFFFFFFF)
        -- 0x0003a080 ADDI
        S.R28 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0003a084 ADD
        S.R14 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003a088 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a094 else S.pc = 0x3a08c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a064] = 10

EsoDoom.AotBlocks[0x3a074] = function(S)
        -- 0x0003a074 LBU
        do local a = S.R25 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a078 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x0003a07c ADDI
        S.R11 = BitAnd((S.R25 + (3)), 0xFFFFFFFF)
        -- 0x0003a080 ADDI
        S.R28 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0003a084 ADD
        S.R14 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003a088 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a094 else S.pc = 0x3a08c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a074] = 6

EsoDoom.AotBlocks[0x3a084] = function(S)
        -- 0x0003a084 ADD
        S.R14 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003a088 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a094 else S.pc = 0x3a08c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a084] = 2

EsoDoom.AotBlocks[0x3a08c] = function(S)
        -- 0x0003a08c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003a090 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a094 ADD
        S.R10 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x0003a098 ADD
        S.R10 = BitAnd((S.R24 + S.R10), 0xFFFFFFFF)
        -- 0x0003a09c BGE
        do local a = S.R26; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a0a4 else S.pc = 0x3a0a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a08c] = 5

EsoDoom.AotBlocks[0x3a094] = function(S)
        -- 0x0003a094 ADD
        S.R10 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x0003a098 ADD
        S.R10 = BitAnd((S.R24 + S.R10), 0xFFFFFFFF)
        -- 0x0003a09c BGE
        do local a = S.R26; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a0a4 else S.pc = 0x3a0a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a094] = 3

EsoDoom.AotBlocks[0x3a0a0] = function(S)
        -- 0x0003a0a0 SUB
        S.R12 = BitAnd((S.R26 - S.R15), 0xFFFFFFFF)
        -- 0x0003a0a4 BLT
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a130 else S.pc = 0x3a0a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a0a0] = 2

EsoDoom.AotBlocks[0x3a0a4] = function(S)
        -- 0x0003a0a4 BLT
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a130 else S.pc = 0x3a0a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a0a4] = 1

EsoDoom.AotBlocks[0x3a0a8] = function(S)
        -- 0x0003a0a8 ADD
        S.R25 = BitAnd((S.R25 + S.R28), 0xFFFFFFFF)
        -- 0x0003a0ac LBU
        do local a = S.R25 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a0b0 BNE
        if S.R15 ~= S.R23 then S.pc = 0x3a074 else S.pc = 0x3a0b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a0a8] = 3

EsoDoom.AotBlocks[0x3a0b4] = function(S)
        -- 0x0003a0b4 ADDI
        S.R27 = BitAnd((S.R27 + (2)), 0xFFFFFFFF)
        -- 0x0003a0b8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003a0bc ADDI
        S.R18 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0003a0c0 BNE
        if S.R9 ~= S.R27 then S.pc = 0x3a020 else S.pc = 0x3a0c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a0b4] = 4

EsoDoom.AotBlocks[0x3a0c4] = function(S)
        -- 0x0003a0c4 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003a0c8 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003a0cc ADDI
        S.R20 = BitAnd((S.R20 + (8)), 0xFFFFFFFF)
        -- 0x0003a0d0 LH
        do local a = S.R15 + (20); local m = a % 4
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
        -- 0x0003a0d4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003a0d8 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0003a0dc BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39f9c else S.pc = 0x3a0e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a0c4] = 7

EsoDoom.AotBlocks[0x3a0e0] = function(S)
        -- 0x0003a0e0 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003a0e4 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003a0e8 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003a0ec LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003a0f0 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003a0f4 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003a0f8 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003a0fc LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003a100 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003a104 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003a108 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003a10c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003a110 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0003a114 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003a118 LUI
        S.R12 = 0x6a000
        -- 0x0003a11c ADDI
        S.R12 = BitAnd((S.R12 + (-1332)), 0xFFFFFFFF)
        -- 0x0003a120 ADDI
        S.R13 = BitAnd((S.R0 + (285)), 0xFFFFFFFF)
        -- 0x0003a124 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003a128 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003a12c JAL
        S.pc = 0x4b240
        return
end
EsoDoom.AotBlockInsnCounts[0x3a0e0] = 20

EsoDoom.AotBlocks[0x3a104] = function(S)
        -- 0x0003a104 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003a108 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003a10c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003a110 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0003a114 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003a118 LUI
        S.R12 = 0x6a000
        -- 0x0003a11c ADDI
        S.R12 = BitAnd((S.R12 + (-1332)), 0xFFFFFFFF)
        -- 0x0003a120 ADDI
        S.R13 = BitAnd((S.R0 + (285)), 0xFFFFFFFF)
        -- 0x0003a124 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003a128 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003a12c JAL
        S.pc = 0x4b240
        return
end
EsoDoom.AotBlockInsnCounts[0x3a104] = 11

EsoDoom.AotBlocks[0x3a130] = function(S)
        -- 0x0003a130 JAL
        S.R1 = 0x3a134
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x3a130] = 1

EsoDoom.AotBlocks[0x3a134] = function(S)
        -- 0x0003a134 LBU
        do local a = S.R25 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a138 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003a13c ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x0003a140 LBU
        do local a = S.R25 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a144 BNE
        if S.R15 ~= S.R23 then S.pc = 0x3a074 else S.pc = 0x3a148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a134] = 5

EsoDoom.AotBlocks[0x3a148] = function(S)
        -- 0x0003a148 JAL
        S.pc = 0x3a010
        return
end
EsoDoom.AotBlockInsnCounts[0x3a148] = 1

EsoDoom.AotBlocks[0x3a14c] = function(S)
        -- 0x0003a14c LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x0003a150 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0003a154 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0003a158 SLLI
        S.R18 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003a15c ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a160 LW
        S.R12 = S.mem[(S.R3 + (-40))] or 0
        -- 0x0003a164 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0003a168 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0003a16c LW
        S.R22 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a170 LW
        S.R13 = S.mem[(S.R3 + (-28))] or 0
        -- 0x0003a174 LW
        S.R14 = S.mem[(S.R3 + (-32))] or 0
        -- 0x0003a178 LW
        S.R15 = S.mem[(S.R3 + (-36))] or 0
        -- 0x0003a17c SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0003a180 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0003a184 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0003a188 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0003a18c SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0003a190 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0003a194 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x0003a198 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a19c LH
        do local a = S.R22 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x0003a1a0 ADD
        S.R13 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x0003a1a4 SW
        S.mem[(S.R12 + (0))] = S.R0
        -- 0x0003a1a8 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a1ac ADD
        S.R14 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x0003a1b0 SW
        S.mem[(S.R13 + (0))] = S.R0
        -- 0x0003a1b4 ADDI
        S.R12 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x0003a1b8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a1bc LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a1c0 LW
        S.R9 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003a1c4 JAL
        S.R1 = 0x3a1c8
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a14c] = 31

EsoDoom.AotBlocks[0x3a1c8] = function(S)
        -- 0x0003a1c8 LH
        do local a = S.R22 + (8); local m = a % 4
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
        -- 0x0003a1cc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a1d0 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0003a1d4 JAL
        S.R1 = 0x3a1d8
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3a1c8] = 4

EsoDoom.AotBlocks[0x3a1d8] = function(S)
        -- 0x0003a1d8 LH
        do local a = S.R22 + (20); local m = a % 4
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
        -- 0x0003a1dc BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a2a0 else S.pc = 0x3a1e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a1d8] = 2

EsoDoom.AotBlocks[0x3a1e0] = function(S)
        -- 0x0003a1e0 ADDI
        S.R21 = BitAnd((S.R22 + (24)), 0xFFFFFFFF)
        -- 0x0003a1e4 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a1e8 LW
        S.R10 = S.mem[(S.R21 + (4))] or 0
        -- 0x0003a1ec ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003a1f0 JAL
        S.R1 = 0x3a1f4
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x3a1e0] = 5

EsoDoom.AotBlocks[0x3a1e8] = function(S)
        -- 0x0003a1e8 LW
        S.R10 = S.mem[(S.R21 + (4))] or 0
        -- 0x0003a1ec ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003a1f0 JAL
        S.R1 = 0x3a1f4
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x3a1e8] = 3

EsoDoom.AotBlocks[0x3a1f4] = function(S)
        -- 0x0003a1f4 LH
        do local a = S.R21 + (0); local m = a % 4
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
        -- 0x0003a1f8 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003a1fc BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a204 else S.pc = 0x3a200 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a1f4] = 3

EsoDoom.AotBlocks[0x3a200] = function(S)
        -- 0x0003a200 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a204 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a208 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a20c LH
        do local a = S.R22 + (8); local m = a % 4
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
        -- 0x0003a210 SLLI
        S.R6 = BitAnd((S.R6 * 256), 0xFFFFFFFF)
        -- 0x0003a214 OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, S.R14), 0xFFFFFFFF)
        -- 0x0003a218 SLLI
        S.R6 = BitAnd((S.R6 * 65536), 0xFFFFFFFF)
        -- 0x0003a21c SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x0003a220 ADD
        S.R6 = BitAnd((S.R6 + S.R11), 0xFFFFFFFF)
        -- 0x0003a224 BGE
        do local a = S.R15; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a22c else S.pc = 0x3a228 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a200] = 10

EsoDoom.AotBlocks[0x3a204] = function(S)
        -- 0x0003a204 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a208 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a20c LH
        do local a = S.R22 + (8); local m = a % 4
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
        -- 0x0003a210 SLLI
        S.R6 = BitAnd((S.R6 * 256), 0xFFFFFFFF)
        -- 0x0003a214 OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, S.R14), 0xFFFFFFFF)
        -- 0x0003a218 SLLI
        S.R6 = BitAnd((S.R6 * 65536), 0xFFFFFFFF)
        -- 0x0003a21c SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x0003a220 ADD
        S.R6 = BitAnd((S.R6 + S.R11), 0xFFFFFFFF)
        -- 0x0003a224 BGE
        do local a = S.R15; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a22c else S.pc = 0x3a228 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a204] = 9

EsoDoom.AotBlocks[0x3a228] = function(S)
        -- 0x0003a228 ADDI
        S.R6 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003a22c BGE
        do local a = S.R13; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a290 else S.pc = 0x3a230 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a228] = 2

EsoDoom.AotBlocks[0x3a22c] = function(S)
        -- 0x0003a22c BGE
        do local a = S.R13; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a290 else S.pc = 0x3a230 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a22c] = 1

EsoDoom.AotBlocks[0x3a230] = function(S)
        -- 0x0003a230 SLLI
        S.R16 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0003a234 ADD
        S.R17 = BitAnd((S.R9 + S.R16), 0xFFFFFFFF)
        -- 0x0003a238 SUB
        S.R11 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0003a23c ADD
        S.R16 = BitAnd((S.R8 + S.R16), 0xFFFFFFFF)
        -- 0x0003a240 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003a244 SLLI
        S.R14 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0003a248 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003a24c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003a250 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a254 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0003a258 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0003a25c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0003a260 SB
        do local a = S.R15 + (0)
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
        -- 0x0003a264 LW
        S.R15 = S.mem[(S.R21 + (4))] or 0
        -- 0x0003a268 ADDI
        S.R17 = BitAnd((S.R17 + (2)), 0xFFFFFFFF)
        -- 0x0003a26c ADDI
        S.R16 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x0003a270 SH
        do local a = S.R17 + (-2)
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
        -- 0x0003a274 LBU
        do local a = S.R14 + (9); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a278 LBU
        do local a = S.R14 + (8); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a27c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a280 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0003a284 ADDI
        S.R15 = BitAnd((S.R15 + (3)), 0xFFFFFFFF)
        -- 0x0003a288 SH
        do local a = S.R16 + (-2)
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
        -- 0x0003a28c BNE
        if S.R6 ~= S.R13 then S.pc = 0x3a240 else S.pc = 0x3a290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a230] = 24

EsoDoom.AotBlocks[0x3a240] = function(S)
        -- 0x0003a240 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003a244 SLLI
        S.R14 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0003a248 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003a24c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003a250 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a254 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0003a258 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0003a25c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0003a260 SB
        do local a = S.R15 + (0)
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
        -- 0x0003a264 LW
        S.R15 = S.mem[(S.R21 + (4))] or 0
        -- 0x0003a268 ADDI
        S.R17 = BitAnd((S.R17 + (2)), 0xFFFFFFFF)
        -- 0x0003a26c ADDI
        S.R16 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x0003a270 SH
        do local a = S.R17 + (-2)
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
        -- 0x0003a274 LBU
        do local a = S.R14 + (9); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a278 LBU
        do local a = S.R14 + (8); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a27c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a280 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0003a284 ADDI
        S.R15 = BitAnd((S.R15 + (3)), 0xFFFFFFFF)
        -- 0x0003a288 SH
        do local a = S.R16 + (-2)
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
        -- 0x0003a28c BNE
        if S.R6 ~= S.R13 then S.pc = 0x3a240 else S.pc = 0x3a290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a240] = 20

EsoDoom.AotBlocks[0x3a290] = function(S)
        -- 0x0003a290 LH
        do local a = S.R22 + (20); local m = a % 4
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
        -- 0x0003a294 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0003a298 ADDI
        S.R21 = BitAnd((S.R21 + (8)), 0xFFFFFFFF)
        -- 0x0003a29c BLT
        do local a = S.R23; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a1e8 else S.pc = 0x3a2a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a290] = 4

EsoDoom.AotBlocks[0x3a2a0] = function(S)
        -- 0x0003a2a0 LH
        do local a = S.R22 + (8); local m = a % 4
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
        -- 0x0003a2a4 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003a2a8 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a350 else S.pc = 0x3a2ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a2a0] = 3

EsoDoom.AotBlocks[0x3a2ac] = function(S)
        -- 0x0003a2ac LUI
        S.R23 = 0x6a000
        -- 0x0003a2b0 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0003a2b4 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x0003a2b8 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x0003a2bc ADDI
        S.R23 = BitAnd((S.R23 + (-1208)), 0xFFFFFFFF)
        -- 0x0003a2c0 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a2c4 ADDI
        S.R24 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a2c8 ADDI
        S.R26 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003a2cc LUI
        S.R25 = 0x10000
        -- 0x0003a2d0 JAL
        S.pc = 0x3a2f0
        return
end
EsoDoom.AotBlockInsnCounts[0x3a2ac] = 10

EsoDoom.AotBlocks[0x3a2d4] = function(S)
        -- 0x0003a2d4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003a2d8 LH
        do local a = S.R22 + (8); local m = a % 4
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
        -- 0x0003a2dc SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0003a2e0 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0003a2e4 ADDI
        S.R9 = BitAnd((S.R9 + (2)), 0xFFFFFFFF)
        -- 0x0003a2e8 ADDI
        S.R8 = BitAnd((S.R8 + (2)), 0xFFFFFFFF)
        -- 0x0003a2ec BGE
        do local a = S.R21; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a344 else S.pc = 0x3a2f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a2d4] = 7

EsoDoom.AotBlocks[0x3a2e0] = function(S)
        -- 0x0003a2e0 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0003a2e4 ADDI
        S.R9 = BitAnd((S.R9 + (2)), 0xFFFFFFFF)
        -- 0x0003a2e8 ADDI
        S.R8 = BitAnd((S.R8 + (2)), 0xFFFFFFFF)
        -- 0x0003a2ec BGE
        do local a = S.R21; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a344 else S.pc = 0x3a2f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a2e0] = 4

EsoDoom.AotBlocks[0x3a2f0] = function(S)
        -- 0x0003a2f0 ADD
        S.R15 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x0003a2f4 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a2f8 BEQ
        if S.R15 == S.R0 then S.pc = 0x3a380 else S.pc = 0x3a2fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a2f0] = 3

EsoDoom.AotBlocks[0x3a2fc] = function(S)
        -- 0x0003a2fc BEQ
        if S.R15 == S.R24 then S.pc = 0x3a2e0 else S.pc = 0x3a300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a2fc] = 1

EsoDoom.AotBlocks[0x3a300] = function(S)
        -- 0x0003a300 LW
        S.R14 = S.mem[(S.R3 + (-28))] or 0
        -- 0x0003a304 SH
        do local a = S.R9 + (0)
          local v = S.R26; local m = a % 4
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
        -- 0x0003a308 ADD
        S.R14 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x0003a30c LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003a310 SH
        do local a = S.R8 + (0)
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
        -- 0x0003a314 LH
        do local a = S.R22 + (10); local m = a % 4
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
        -- 0x0003a318 SUB
        S.R12 = BitAnd((S.R25 - S.R13), 0xFFFFFFFF)
        -- 0x0003a31c BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a2d4 else S.pc = 0x3a320 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a300] = 8

EsoDoom.AotBlocks[0x3a320] = function(S)
        -- 0x0003a320 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0003a324 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003a328 JAL
        S.R1 = 0x3a32c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3a320] = 3

EsoDoom.AotBlocks[0x3a32c] = function(S)
        -- 0x0003a32c LW
        S.R14 = S.mem[(S.R3 + (-28))] or 0
        -- 0x0003a330 LH
        do local a = S.R22 + (10); local m = a % 4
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
        -- 0x0003a334 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003a338 ADD
        S.R14 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x0003a33c LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003a340 JAL
        S.pc = 0x3a2d4
        return
end
EsoDoom.AotBlockInsnCounts[0x3a32c] = 6

EsoDoom.AotBlocks[0x3a344] = function(S)
        -- 0x0003a344 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003a348 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003a34c LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003a350 JAL
        S.R1 = 0x3a354
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a344] = 4

EsoDoom.AotBlocks[0x3a350] = function(S)
        -- 0x0003a350 JAL
        S.R1 = 0x3a354
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a350] = 1

EsoDoom.AotBlocks[0x3a354] = function(S)
        -- 0x0003a354 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003a358 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003a35c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003a360 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003a364 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003a368 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003a36c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003a370 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003a374 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003a378 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0003a37c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a354] = 11

EsoDoom.AotBlocks[0x3a380] = function(S)
        -- 0x0003a380 LUI
        S.R10 = 0x6a000
        -- 0x0003a384 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0003a388 ADDI
        S.R10 = BitAnd((S.R10 + (-1256)), 0xFFFFFFFF)
        -- 0x0003a38c JAL
        S.R1 = 0x3a390
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x3a380] = 4

EsoDoom.AotBlocks[0x3a390] = function(S)
        -- 0x0003a390 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003a394 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003a398 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003a39c JAL
        S.pc = 0x3a354
        return
end
EsoDoom.AotBlockInsnCounts[0x3a390] = 4

EsoDoom.AotBlocks[0x3a3a0] = function(S)
        -- 0x0003a3a0 LW
        S.R13 = S.mem[(S.R3 + (-20))] or 0
        -- 0x0003a3a4 SLLI
        S.R15 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003a3a8 LW
        S.R14 = S.mem[(S.R3 + (-32))] or 0
        -- 0x0003a3ac ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003a3b0 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003a3b4 LW
        S.R13 = S.mem[(S.R3 + (-36))] or 0
        -- 0x0003a3b8 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003a3bc LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003a3c0 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R12)
        -- 0x0003a3c4 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0003a3c8 ADD
        S.R12 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003a3cc ADD
        S.R13 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0003a3d0 LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003a3d4 LH
        do local a = S.R13 + (0); local m = a % 4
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
        -- 0x0003a3d8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003a3dc ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0003a3e0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003a3e4 LHU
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
        -- 0x0003a3e8 BLT
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a40c else S.pc = 0x3a3ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a3a0] = 19

EsoDoom.AotBlocks[0x3a3ec] = function(S)
        -- 0x0003a3ec LW
        S.R13 = S.mem[(S.R3 + (-40))] or 0
        -- 0x0003a3f0 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003a3f4 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003a3f8 BEQ
        if S.R13 == S.R0 then S.pc = 0x3a430 else S.pc = 0x3a3fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a3ec] = 4

EsoDoom.AotBlocks[0x3a3fc] = function(S)
        -- 0x0003a3fc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003a400 ADD
        S.R10 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003a404 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003a408 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a3fc] = 4

EsoDoom.AotBlocks[0x3a40c] = function(S)
        -- 0x0003a40c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003a410 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003a414 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0003a418 JAL
        S.R1 = 0x3a41c
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x3a40c] = 4

EsoDoom.AotBlocks[0x3a41c] = function(S)
        -- 0x0003a41c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003a420 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003a424 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003a428 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003a42c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a41c] = 5

EsoDoom.AotBlocks[0x3a430] = function(S)
        -- 0x0003a430 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0003a434 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0003a438 JAL
        S.R1 = 0x3a43c
        S.pc = 0x39ef4
        return
end
EsoDoom.AotBlockInsnCounts[0x3a430] = 3

EsoDoom.AotBlocks[0x3a43c] = function(S)
        -- 0x0003a43c LW
        S.R13 = S.mem[(S.R3 + (-40))] or 0
        -- 0x0003a440 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003a444 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003a448 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003a44c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a450 JAL
        S.pc = 0x3a3fc
        return
end
EsoDoom.AotBlockInsnCounts[0x3a43c] = 6

EsoDoom.AotBlocks[0x3a454] = function(S)
        -- 0x0003a454 ADDI
        S.R2 = BitAnd((S.R2 + (-112)), 0xFFFFFFFF)
        -- 0x0003a458 SW
        S.mem[(S.R2 + (84))] = S.R21
        -- 0x0003a45c LUI
        S.R21 = 0x6a000
        -- 0x0003a460 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a464 ADDI
        S.R10 = BitAnd((S.R21 + (-1168)), 0xFFFFFFFF)
        -- 0x0003a468 SW
        S.mem[(S.R2 + (108))] = S.R1
        -- 0x0003a46c SW
        S.mem[(S.R2 + (104))] = S.R8
        -- 0x0003a470 SW
        S.mem[(S.R2 + (100))] = S.R9
        -- 0x0003a474 SW
        S.mem[(S.R2 + (88))] = S.R20
        -- 0x0003a478 SW
        S.mem[(S.R2 + (96))] = S.R18
        -- 0x0003a47c SW
        S.mem[(S.R2 + (92))] = S.R19
        -- 0x0003a480 SW
        S.mem[(S.R2 + (60))] = S.R27
        -- 0x0003a484 SB
        do local a = S.R2 + (44)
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
        -- 0x0003a488 JAL
        S.R1 = 0x3a48c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x3a454] = 14

EsoDoom.AotBlocks[0x3a48c] = function(S)
        -- 0x0003a48c LW
        S.R20 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003a490 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a494 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a498 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a49c SLLI
        S.R10 = BitAnd((S.R20 * 4), 0xFFFFFFFF)
        -- 0x0003a4a0 JAL
        S.R1 = 0x3a4a4
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a48c] = 6

EsoDoom.AotBlocks[0x3a4a4] = function(S)
        -- 0x0003a4a4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a4a8 BGE
        do local a = S.R0; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a4e4 else S.pc = 0x3a4ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a4a4] = 2

EsoDoom.AotBlocks[0x3a4ac] = function(S)
        -- 0x0003a4ac ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0003a4b0 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a4b4 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a4b8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003a4bc ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0003a4c0 ADDI
        S.R10 = BitAnd((S.R2 + (36)), 0xFFFFFFFF)
        -- 0x0003a4c4 JAL
        S.R1 = 0x3a4c8
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3a4ac] = 7

EsoDoom.AotBlocks[0x3a4b8] = function(S)
        -- 0x0003a4b8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003a4bc ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0003a4c0 ADDI
        S.R10 = BitAnd((S.R2 + (36)), 0xFFFFFFFF)
        -- 0x0003a4c4 JAL
        S.R1 = 0x3a4c8
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3a4b8] = 4

EsoDoom.AotBlocks[0x3a4c8] = function(S)
        -- 0x0003a4c8 ADDI
        S.R10 = BitAnd((S.R2 + (36)), 0xFFFFFFFF)
        -- 0x0003a4cc JAL
        S.R1 = 0x3a4d0
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x3a4c8] = 2

EsoDoom.AotBlocks[0x3a4d0] = function(S)
        -- 0x0003a4d0 SW
        S.mem[(S.R19 + (0))] = S.R10
        -- 0x0003a4d4 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0003a4d8 ADDI
        S.R9 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x0003a4dc ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0003a4e0 BNE
        if S.R20 ~= S.R18 then S.pc = 0x3a4b8 else S.pc = 0x3a4e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a4d0] = 5

EsoDoom.AotBlocks[0x3a4e4] = function(S)
        -- 0x0003a4e4 ADDI
        S.R10 = BitAnd((S.R21 + (-1168)), 0xFFFFFFFF)
        -- 0x0003a4e8 JAL
        S.R1 = 0x3a4ec
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x3a4e4] = 2

EsoDoom.AotBlocks[0x3a4ec] = function(S)
        -- 0x0003a4ec LUI
        S.R9 = 0x6a000
        -- 0x0003a4f0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a4f4 ADDI
        S.R10 = BitAnd((S.R9 + (-1160)), 0xFFFFFFFF)
        -- 0x0003a4f8 JAL
        S.R1 = 0x3a4fc
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x3a4ec] = 4

EsoDoom.AotBlocks[0x3a4fc] = function(S)
        -- 0x0003a4fc ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a500 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0003a504 ADDI
        S.R10 = BitAnd((S.R9 + (-1160)), 0xFFFFFFFF)
        -- 0x0003a508 LW
        S.R9 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a50c SW
        S.mem[(S.R2 + (16))] = S.R9
        -- 0x0003a510 JAL
        S.R1 = 0x3a514
        S.pc = 0x4a4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x3a4fc] = 6

EsoDoom.AotBlocks[0x3a514] = function(S)
        -- 0x0003a514 JAL
        S.R1 = 0x3a518
        S.pc = 0x4a51c
        return
end
EsoDoom.AotBlockInsnCounts[0x3a514] = 1

EsoDoom.AotBlocks[0x3a518] = function(S)
        -- 0x0003a518 LUI
        S.R15 = 0x6a000
        -- 0x0003a51c SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0003a520 ADDI
        S.R10 = BitAnd((S.R15 + (-1148)), 0xFFFFFFFF)
        -- 0x0003a524 JAL
        S.R1 = 0x3a528
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x3a518] = 4

EsoDoom.AotBlocks[0x3a528] = function(S)
        -- 0x0003a528 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003a52c BNE
        if S.R10 ~= S.R15 then S.pc = 0x3a9b0 else S.pc = 0x3a530 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a528] = 2

EsoDoom.AotBlocks[0x3a530] = function(S)
        -- 0x0003a530 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003a534 SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x0003a538 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0003a53c SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a540 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a544 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a548 SW
        S.mem[(S.R3 + (-8))] = S.R15
        -- 0x0003a54c JAL
        S.R1 = 0x3a550
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a530] = 8

EsoDoom.AotBlocks[0x3a53c] = function(S)
        -- 0x0003a53c SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a540 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a544 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a548 SW
        S.mem[(S.R3 + (-8))] = S.R15
        -- 0x0003a54c JAL
        S.R1 = 0x3a550
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a53c] = 5

EsoDoom.AotBlocks[0x3a550] = function(S)
        -- 0x0003a550 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a554 SW
        S.mem[(S.R3 + (-12))] = S.R10
        -- 0x0003a558 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a55c SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a560 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a564 JAL
        S.R1 = 0x3a568
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a550] = 6

EsoDoom.AotBlocks[0x3a568] = function(S)
        -- 0x0003a568 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a56c SW
        S.mem[(S.R3 + (-32))] = S.R10
        -- 0x0003a570 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a574 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a578 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a57c JAL
        S.R1 = 0x3a580
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a568] = 6

EsoDoom.AotBlocks[0x3a580] = function(S)
        -- 0x0003a580 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a584 SW
        S.mem[(S.R3 + (-36))] = S.R10
        -- 0x0003a588 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a58c SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a590 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a594 JAL
        S.R1 = 0x3a598
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a580] = 6

EsoDoom.AotBlocks[0x3a598] = function(S)
        -- 0x0003a598 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a59c SW
        S.mem[(S.R3 + (-40))] = S.R10
        -- 0x0003a5a0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a5a4 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a5a8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a5ac JAL
        S.R1 = 0x3a5b0
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a598] = 6

EsoDoom.AotBlocks[0x3a5b0] = function(S)
        -- 0x0003a5b0 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a5b4 SW
        S.mem[(S.R3 + (-28))] = S.R10
        -- 0x0003a5b8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a5bc SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a5c0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a5c4 JAL
        S.R1 = 0x3a5c8
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a5b0] = 6

EsoDoom.AotBlocks[0x3a5c8] = function(S)
        -- 0x0003a5c8 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a5cc SW
        S.mem[(S.R3 + (-20))] = S.R10
        -- 0x0003a5d0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a5d4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a5d8 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a5dc JAL
        S.R1 = 0x3a5e0
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a5c8] = 6

EsoDoom.AotBlocks[0x3a5e0] = function(S)
        -- 0x0003a5e0 LUI
        S.R15 = 0x6a000
        -- 0x0003a5e4 SW
        S.mem[(S.R3 + (-24))] = S.R10
        -- 0x0003a5e8 ADDI
        S.R10 = BitAnd((S.R15 + (-1136)), 0xFFFFFFFF)
        -- 0x0003a5ec JAL
        S.R1 = 0x3a5f0
        S.pc = 0x4a4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x3a5e0] = 4

EsoDoom.AotBlocks[0x3a5f0] = function(S)
        -- 0x0003a5f0 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a5f4 LUI
        S.R10 = 0x6a000
        -- 0x0003a5f8 ADDI
        S.R10 = BitAnd((S.R10 + (-1128)), 0xFFFFFFFF)
        -- 0x0003a5fc JAL
        S.R1 = 0x3a600
        S.pc = 0x4a4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x3a5f0] = 4

EsoDoom.AotBlocks[0x3a600] = function(S)
        -- 0x0003a600 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a604 LW
        S.R20 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a608 JAL
        S.R1 = 0x3a60c
        S.pc = 0x1ba54
        return
end
EsoDoom.AotBlockInsnCounts[0x3a600] = 3

EsoDoom.AotBlocks[0x3a60c] = function(S)
        -- 0x0003a60c BNE
        if S.R10 ~= S.R0 then S.pc = 0x3a9e8 else S.pc = 0x3a610 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a60c] = 1

EsoDoom.AotBlocks[0x3a610] = function(S)
        -- 0x0003a610 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a614 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a854 else S.pc = 0x3a618 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a610] = 2

EsoDoom.AotBlocks[0x3a618] = function(S)
        -- 0x0003a618 LUI
        S.R15 = 0x6a000
        -- 0x0003a61c ADDI
        S.R15 = BitAnd((S.R15 + (-1080)), 0xFFFFFFFF)
        -- 0x0003a620 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0003a624 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003a628 LUI
        S.R14 = 0x6a000
        -- 0x0003a62c ADDI
        S.R14 = BitAnd((S.R14 + (-1120)), 0xFFFFFFFF)
        -- 0x0003a630 SW
        S.mem[(S.R2 + (80))] = S.R22
        -- 0x0003a634 SW
        S.mem[(S.R2 + (76))] = S.R23
        -- 0x0003a638 SW
        S.mem[(S.R2 + (72))] = S.R24
        -- 0x0003a63c SW
        S.mem[(S.R2 + (68))] = S.R25
        -- 0x0003a640 SW
        S.mem[(S.R2 + (64))] = S.R26
        -- 0x0003a644 SW
        S.mem[(S.R2 + (28))] = S.R14
        -- 0x0003a648 ADDI
        S.R20 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003a64c ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a650 ANDI
        S.R15 = EsoDoom.BitAnd(S.R9, 0x3f)
        -- 0x0003a654 BEQ
        if S.R15 == S.R0 then S.pc = 0x3a990 else S.pc = 0x3a658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a618] = 16

EsoDoom.AotBlocks[0x3a650] = function(S)
        -- 0x0003a650 ANDI
        S.R15 = EsoDoom.BitAnd(S.R9, 0x3f)
        -- 0x0003a654 BEQ
        if S.R15 == S.R0 then S.pc = 0x3a990 else S.pc = 0x3a658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a650] = 2

EsoDoom.AotBlocks[0x3a658] = function(S)
        -- 0x0003a658 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003a65c BNE
        if S.R15 ~= S.R9 then S.pc = 0x3a674 else S.pc = 0x3a660 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a658] = 2

EsoDoom.AotBlocks[0x3a660] = function(S)
        -- 0x0003a660 LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003a664 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003a668 ADDI
        S.R20 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003a66c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0003a670 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0003a674 LW
        S.R26 = S.mem[(S.R20 + (0))] or 0
        -- 0x0003a678 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003a67c BLT
        do local a = S.R15; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a99c else S.pc = 0x3a680 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a660] = 8

EsoDoom.AotBlocks[0x3a674] = function(S)
        -- 0x0003a674 LW
        S.R26 = S.mem[(S.R20 + (0))] or 0
        -- 0x0003a678 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003a67c BLT
        do local a = S.R15; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a99c else S.pc = 0x3a680 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a674] = 3

EsoDoom.AotBlocks[0x3a680] = function(S)
        -- 0x0003a680 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003a684 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a688 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a68c ADD
        S.R26 = BitAnd((S.R15 + S.R26), 0xFFFFFFFF)
        -- 0x0003a690 LBU
        do local a = S.R26 + (21); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a694 LBU
        do local a = S.R26 + (20); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a698 LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x0003a69c SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x0003a6a0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x0003a6a4 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0003a6a8 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0003a6ac ADDI
        S.R10 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x0003a6b0 SLLI
        S.R18 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0003a6b4 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003a6b8 ADD
        S.R22 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a6bc JAL
        S.R1 = 0x3a6c0
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a680] = 16

EsoDoom.AotBlocks[0x3a6c0] = function(S)
        -- 0x0003a6c0 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x0003a6c4 LBU
        do local a = S.R26 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a6c8 LBU
        do local a = S.R26 + (12); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a6cc ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0003a6d0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a6d4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0003a6d8 SH
        do local a = S.R10 + (8)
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
        -- 0x0003a6dc LBU
        do local a = S.R26 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a6e0 LBU
        do local a = S.R26 + (14); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a6e4 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003a6e8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a6ec OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0003a6f0 SH
        do local a = S.R10 + (10)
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
        -- 0x0003a6f4 LBU
        do local a = S.R26 + (21); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a6f8 LBU
        do local a = S.R26 + (20); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a6fc ADDI
        S.R25 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a700 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a704 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0003a708 SH
        do local a = S.R10 + (20)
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
        -- 0x0003a70c JAL
        S.R1 = 0x3a710
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x3a6c0] = 20

EsoDoom.AotBlocks[0x3a710] = function(S)
        -- 0x0003a710 LH
        do local a = S.R25 + (20); local m = a % 4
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
        -- 0x0003a714 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a7b0 else S.pc = 0x3a718 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a710] = 2

EsoDoom.AotBlocks[0x3a718] = function(S)
        -- 0x0003a718 ADDI
        S.R26 = BitAnd((S.R26 + (22)), 0xFFFFFFFF)
        -- 0x0003a71c ADDI
        S.R24 = BitAnd((S.R25 + (24)), 0xFFFFFFFF)
        -- 0x0003a720 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a724 ADDI
        S.R23 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003a728 LBU
        do local a = S.R26 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a72c LBU
        do local a = S.R26 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a730 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a734 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a738 SH
        do local a = S.R24 + (0)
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
        -- 0x0003a73c LBU
        do local a = S.R26 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a740 LBU
        do local a = S.R26 + (2); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a744 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a748 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a74c SH
        do local a = S.R24 + (2)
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
        -- 0x0003a750 LBU
        do local a = S.R26 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a754 LBU
        do local a = S.R26 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a758 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a75c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a760 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003a764 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003a768 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a76c ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003a770 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a774 SW
        S.mem[(S.R24 + (4))] = S.R15
        -- 0x0003a778 BEQ
        if S.R15 == S.R23 then S.pc = 0x3a794 else S.pc = 0x3a77c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a718] = 25

EsoDoom.AotBlocks[0x3a728] = function(S)
        -- 0x0003a728 LBU
        do local a = S.R26 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a72c LBU
        do local a = S.R26 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a730 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a734 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a738 SH
        do local a = S.R24 + (0)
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
        -- 0x0003a73c LBU
        do local a = S.R26 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a740 LBU
        do local a = S.R26 + (2); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a744 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a748 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a74c SH
        do local a = S.R24 + (2)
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
        -- 0x0003a750 LBU
        do local a = S.R26 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a754 LBU
        do local a = S.R26 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a758 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a75c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a760 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003a764 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003a768 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a76c ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003a770 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a774 SW
        S.mem[(S.R24 + (4))] = S.R15
        -- 0x0003a778 BEQ
        if S.R15 == S.R23 then S.pc = 0x3a794 else S.pc = 0x3a77c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a728] = 21

EsoDoom.AotBlocks[0x3a77c] = function(S)
        -- 0x0003a77c LH
        do local a = S.R25 + (20); local m = a % 4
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
        -- 0x0003a780 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0003a784 ADDI
        S.R26 = BitAnd((S.R26 + (10)), 0xFFFFFFFF)
        -- 0x0003a788 BGE
        do local a = S.R22; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a7b0 else S.pc = 0x3a78c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a77c] = 4

EsoDoom.AotBlocks[0x3a78c] = function(S)
        -- 0x0003a78c ADDI
        S.R24 = BitAnd((S.R24 + (8)), 0xFFFFFFFF)
        -- 0x0003a790 JAL
        S.pc = 0x3a728
        return
end
EsoDoom.AotBlockInsnCounts[0x3a78c] = 2

EsoDoom.AotBlocks[0x3a794] = function(S)
        -- 0x0003a794 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003a798 ADDI
        S.R11 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0003a79c ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0003a7a0 JAL
        S.R1 = 0x3a7a4
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3a794] = 4

EsoDoom.AotBlocks[0x3a7a4] = function(S)
        -- 0x0003a7a4 LH
        do local a = S.R25 + (20); local m = a % 4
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
        -- 0x0003a7a8 ADDI
        S.R26 = BitAnd((S.R26 + (10)), 0xFFFFFFFF)
        -- 0x0003a7ac BLT
        do local a = S.R22; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a78c else S.pc = 0x3a7b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a7a4] = 3

EsoDoom.AotBlocks[0x3a7b0] = function(S)
        -- 0x0003a7b0 LH
        do local a = S.R25 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x0003a7b4 LW
        S.R15 = S.mem[(S.R3 + (-32))] or 0
        -- 0x0003a7b8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a7bc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a7c0 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0003a7c4 ADD
        S.R22 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a7c8 JAL
        S.R1 = 0x3a7cc
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a7b0] = 7

EsoDoom.AotBlocks[0x3a7cc] = function(S)
        -- 0x0003a7cc SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x0003a7d0 LH
        do local a = S.R25 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x0003a7d4 LW
        S.R15 = S.mem[(S.R3 + (-36))] or 0
        -- 0x0003a7d8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a7dc SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0003a7e0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a7e4 ADD
        S.R22 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a7e8 JAL
        S.R1 = 0x3a7ec
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a7cc] = 8

EsoDoom.AotBlocks[0x3a7ec] = function(S)
        -- 0x0003a7ec LH
        do local a = S.R25 + (8); local m = a % 4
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
        -- 0x0003a7f0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a7f4 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x0003a7f8 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003a7fc BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a9a8 else S.pc = 0x3a800 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a7ec] = 5

EsoDoom.AotBlocks[0x3a800] = function(S)
        -- 0x0003a800 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003a804 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003a808 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a800 else S.pc = 0x3a80c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a800] = 3

EsoDoom.AotBlocks[0x3a80c] = function(S)
        -- 0x0003a80c ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003a810 LW
        S.R12 = S.mem[(S.R3 + (-20))] or 0
        -- 0x0003a814 LH
        do local a = S.R25 + (10); local m = a % 4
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
        -- 0x0003a818 LW
        S.R15 = S.mem[(S.R3 + (-24))] or 0
        -- 0x0003a81c ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x0003a820 SW
        S.mem[(S.R12 + (0))] = S.R14
        -- 0x0003a824 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a828 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0003a82c SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x0003a830 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a834 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003a838 ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0003a83c BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a650 else S.pc = 0x3a840 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a80c] = 13

EsoDoom.AotBlocks[0x3a810] = function(S)
        -- 0x0003a810 LW
        S.R12 = S.mem[(S.R3 + (-20))] or 0
        -- 0x0003a814 LH
        do local a = S.R25 + (10); local m = a % 4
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
        -- 0x0003a818 LW
        S.R15 = S.mem[(S.R3 + (-24))] or 0
        -- 0x0003a81c ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x0003a820 SW
        S.mem[(S.R12 + (0))] = S.R14
        -- 0x0003a824 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a828 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0003a82c SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x0003a830 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a834 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003a838 ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0003a83c BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a650 else S.pc = 0x3a840 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a810] = 12

EsoDoom.AotBlocks[0x3a840] = function(S)
        -- 0x0003a840 LW
        S.R22 = S.mem[(S.R2 + (80))] or 0
        -- 0x0003a844 LW
        S.R23 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003a848 LW
        S.R24 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003a84c LW
        S.R25 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003a850 LW
        S.R26 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003a854 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003a858 JAL
        S.R1 = 0x3a85c
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a840] = 7

EsoDoom.AotBlocks[0x3a854] = function(S)
        -- 0x0003a854 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003a858 JAL
        S.R1 = 0x3a85c
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a854] = 2

EsoDoom.AotBlocks[0x3a85c] = function(S)
        -- 0x0003a85c LUI
        S.R15 = 0x6a000
        -- 0x0003a860 ADDI
        S.R10 = BitAnd((S.R15 + (-1160)), 0xFFFFFFFF)
        -- 0x0003a864 JAL
        S.R1 = 0x3a868
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x3a85c] = 3

EsoDoom.AotBlocks[0x3a868] = function(S)
        -- 0x0003a868 LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003a86c BEQ
        if S.R15 == S.R0 then S.pc = 0x3a87c else S.pc = 0x3a870 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a868] = 2

EsoDoom.AotBlocks[0x3a870] = function(S)
        -- 0x0003a870 LUI
        S.R15 = 0x6a000
        -- 0x0003a874 ADDI
        S.R10 = BitAnd((S.R15 + (-1148)), 0xFFFFFFFF)
        -- 0x0003a878 JAL
        S.R1 = 0x3a87c
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x3a870] = 3

EsoDoom.AotBlocks[0x3a87c] = function(S)
        -- 0x0003a87c LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a880 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a89c else S.pc = 0x3a884 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a87c] = 2

EsoDoom.AotBlocks[0x3a884] = function(S)
        -- 0x0003a884 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a888 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003a88c JAL
        S.R1 = 0x3a890
        S.pc = 0x3a14c
        return
end
EsoDoom.AotBlockInsnCounts[0x3a884] = 3

EsoDoom.AotBlocks[0x3a888] = function(S)
        -- 0x0003a888 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003a88c JAL
        S.R1 = 0x3a890
        S.pc = 0x3a14c
        return
end
EsoDoom.AotBlockInsnCounts[0x3a888] = 2

EsoDoom.AotBlocks[0x3a890] = function(S)
        -- 0x0003a890 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a894 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003a898 BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a888 else S.pc = 0x3a89c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a890] = 3

EsoDoom.AotBlocks[0x3a89c] = function(S)
        -- 0x0003a89c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003a8a0 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a8a4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a8a8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a8ac JAL
        S.R1 = 0x3a8b0
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a89c] = 5

EsoDoom.AotBlocks[0x3a8b0] = function(S)
        -- 0x0003a8b0 LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a8b4 SW
        S.mem[(S.R3 + (-48))] = S.R10
        -- 0x0003a8b8 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a8d4 else S.pc = 0x3a8bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a8b0] = 3

EsoDoom.AotBlocks[0x3a8bc] = function(S)
        -- 0x0003a8bc ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a8c0 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0003a8c4 LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a8c8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003a8cc ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0003a8d0 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a8c0 else S.pc = 0x3a8d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a8bc] = 6

EsoDoom.AotBlocks[0x3a8c0] = function(S)
        -- 0x0003a8c0 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0003a8c4 LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a8c8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003a8cc ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0003a8d0 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a8c0 else S.pc = 0x3a8d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a8c0] = 5

EsoDoom.AotBlocks[0x3a8d4] = function(S)
        -- 0x0003a8d4 SLLI
        S.R10 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003a8d8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a8dc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a8e0 JAL
        S.R1 = 0x3a8e4
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3a8d4] = 4

EsoDoom.AotBlocks[0x3a8e4] = function(S)
        -- 0x0003a8e4 LW
        S.R12 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a8e8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a8ec SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0003a8f0 SW
        S.mem[(S.R3 + (-16))] = S.R10
        -- 0x0003a8f4 JAL
        S.R1 = 0x3a8f8
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3a8e4] = 5

EsoDoom.AotBlocks[0x3a8f8] = function(S)
        -- 0x0003a8f8 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a8fc BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a968 else S.pc = 0x3a900 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a8f8] = 2

EsoDoom.AotBlocks[0x3a900] = function(S)
        -- 0x0003a900 LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x0003a904 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a908 SLLI
        S.R8 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0003a90c ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003a910 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a914 SW
        S.mem[(S.R10 + (12))] = S.R9
        -- 0x0003a918 JAL
        S.R1 = 0x3a91c
        S.pc = 0x49dd8
        return
end
EsoDoom.AotBlockInsnCounts[0x3a900] = 7

EsoDoom.AotBlocks[0x3a908] = function(S)
        -- 0x0003a908 SLLI
        S.R8 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0003a90c ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003a910 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a914 SW
        S.mem[(S.R10 + (12))] = S.R9
        -- 0x0003a918 JAL
        S.R1 = 0x3a91c
        S.pc = 0x49dd8
        return
end
EsoDoom.AotBlockInsnCounts[0x3a908] = 5

EsoDoom.AotBlocks[0x3a91c] = function(S)
        -- 0x0003a91c LW
        S.R13 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a920 LW
        S.R14 = S.mem[(S.R3 + (-16))] or 0
        -- 0x0003a924 REMU
        do local a = S.R10; local b = S.R13; local r
          if b == 0 then r = a else r = a % b end
          S.R10 = r end
        -- 0x0003a928 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003a92c ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003a930 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003a934 BEQ
        if S.R15 == S.R0 then S.pc = 0x3a948 else S.pc = 0x3a938 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a91c] = 7

EsoDoom.AotBlocks[0x3a938] = function(S)
        -- 0x0003a938 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003a93c LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003a940 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3a938 else S.pc = 0x3a944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a938] = 3

EsoDoom.AotBlocks[0x3a944] = function(S)
        -- 0x0003a944 ADDI
        S.R14 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x0003a948 LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x0003a94c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003a950 ADD
        S.R8 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003a954 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003a958 SW
        S.mem[(S.R12 + (16))] = S.R0
        -- 0x0003a95c LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003a960 SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0003a964 BLT
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a908 else S.pc = 0x3a968 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a944] = 9

EsoDoom.AotBlocks[0x3a948] = function(S)
        -- 0x0003a948 LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x0003a94c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003a950 ADD
        S.R8 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003a954 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003a958 SW
        S.mem[(S.R12 + (16))] = S.R0
        -- 0x0003a95c LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003a960 SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0003a964 BLT
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a908 else S.pc = 0x3a968 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a948] = 8

EsoDoom.AotBlocks[0x3a968] = function(S)
        -- 0x0003a968 LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x0003a96c LW
        S.R8 = S.mem[(S.R2 + (104))] or 0
        -- 0x0003a970 LW
        S.R9 = S.mem[(S.R2 + (100))] or 0
        -- 0x0003a974 LW
        S.R18 = S.mem[(S.R2 + (96))] or 0
        -- 0x0003a978 LW
        S.R19 = S.mem[(S.R2 + (92))] or 0
        -- 0x0003a97c LW
        S.R20 = S.mem[(S.R2 + (88))] or 0
        -- 0x0003a980 LW
        S.R21 = S.mem[(S.R2 + (84))] or 0
        -- 0x0003a984 LW
        S.R27 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003a988 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x0003a98c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a968] = 10

EsoDoom.AotBlocks[0x3a990] = function(S)
        -- 0x0003a990 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003a994 JAL
        S.R1 = 0x3a998
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3a990] = 2

EsoDoom.AotBlocks[0x3a998] = function(S)
        -- 0x0003a998 JAL
        S.pc = 0x3a658
        return
end
EsoDoom.AotBlockInsnCounts[0x3a998] = 1

EsoDoom.AotBlocks[0x3a99c] = function(S)
        -- 0x0003a99c LW
        S.R10 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003a9a0 JAL
        S.R1 = 0x3a9a4
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3a99c] = 2

EsoDoom.AotBlocks[0x3a9a4] = function(S)
        -- 0x0003a9a4 JAL
        S.pc = 0x3a680
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9a4] = 1

EsoDoom.AotBlocks[0x3a9a8] = function(S)
        -- 0x0003a9a8 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a9ac JAL
        S.pc = 0x3a810
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9a8] = 2

EsoDoom.AotBlocks[0x3a9b0] = function(S)
        -- 0x0003a9b0 LUI
        S.R9 = 0x6a000
        -- 0x0003a9b4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a9b8 ADDI
        S.R10 = BitAnd((S.R9 + (-1148)), 0xFFFFFFFF)
        -- 0x0003a9bc JAL
        S.R1 = 0x3a9c0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9b0] = 4

EsoDoom.AotBlocks[0x3a9c0] = function(S)
        -- 0x0003a9c0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a9c4 SW
        S.mem[(S.R2 + (20))] = S.R10
        -- 0x0003a9c8 ADDI
        S.R10 = BitAnd((S.R9 + (-1148)), 0xFFFFFFFF)
        -- 0x0003a9cc LW
        S.R9 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a9d0 JAL
        S.R1 = 0x3a9d4
        S.pc = 0x4a4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9c0] = 5

EsoDoom.AotBlocks[0x3a9d4] = function(S)
        -- 0x0003a9d4 JAL
        S.R1 = 0x3a9d8
        S.pc = 0x4a51c
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9d4] = 1

EsoDoom.AotBlocks[0x3a9d8] = function(S)
        -- 0x0003a9d8 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003a9dc SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x0003a9e0 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0003a9e4 JAL
        S.pc = 0x3a53c
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9d8] = 4

EsoDoom.AotBlocks[0x3a9e8] = function(S)
        -- 0x0003a9e8 ADDI
        S.R15 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0003a9ec SUB
        S.R15 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x0003a9f0 ADDI
        S.R14 = BitAnd((S.R15 + (63)), 0xFFFFFFFF)
        -- 0x0003a9f4 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3aa60 else S.pc = 0x3a9f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9e8] = 4

EsoDoom.AotBlocks[0x3a9f8] = function(S)
        -- 0x0003a9f8 ADDI
        S.R15 = BitAnd((S.R20 + (63)), 0xFFFFFFFF)
        -- 0x0003a9fc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 6), 0xFFFFFFFF)
        -- 0x0003aa00 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3aa58 else S.pc = 0x3aa04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9f8] = 3

EsoDoom.AotBlocks[0x3aa04] = function(S)
        -- 0x0003aa04 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x0003aa08 ADDI
        S.R10 = BitAnd((S.R0 + (91)), 0xFFFFFFFF)
        -- 0x0003aa0c ADD
        S.R18 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003aa10 JAL
        S.R1 = 0x3aa14
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa04] = 4

