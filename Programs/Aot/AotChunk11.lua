-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x381d8] = function(S)
        -- 0x000381d8 LH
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
        -- 0x000381dc LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000381e0 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000381e4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000381e8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000381ec ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x000381f0 LUI
        S.R14 = 0x49a000
        -- 0x000381f4 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000381f8 LH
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
        -- 0x000381fc LH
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
        -- 0x00038200 LH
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
        -- 0x00038204 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00038208 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003820c JAL
        S.pc = 0x38224
        return
end
EsoDoom.AotBlockInsnCounts[0x381d8] = 14

EsoDoom.AotBlocks[0x38210] = function(S)
        -- 0x00038210 BEQ
        if S.R16 == S.R13 then S.pc = 0x38b44 else S.pc = 0x38214 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38210] = 1

EsoDoom.AotBlocks[0x38214] = function(S)
        -- 0x00038214 BEQ
        if S.R17 == S.R13 then S.pc = 0x38888 else S.pc = 0x38218 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38214] = 1

EsoDoom.AotBlocks[0x38218] = function(S)
        -- 0x00038218 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003821c ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00038220 BEQ
        if S.R15 == S.R11 then S.pc = 0x37550 else S.pc = 0x38224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38218] = 3

EsoDoom.AotBlocks[0x38224] = function(S)
        -- 0x00038224 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00038228 BNE
        if S.R10 ~= S.R13 then S.pc = 0x38210 else S.pc = 0x3822c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38224] = 2

EsoDoom.AotBlocks[0x3822c] = function(S)
        -- 0x0003822c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038230 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038234 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038238 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003823c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038240 SH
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
        -- 0x00038244 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x3822c] = 7

EsoDoom.AotBlocks[0x38248] = function(S)
        -- 0x00038248 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0003824c JAL
        S.pc = 0x37858
        return
end
EsoDoom.AotBlockInsnCounts[0x38248] = 2

EsoDoom.AotBlocks[0x38250] = function(S)
        -- 0x00038250 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00038254 JAL
        S.pc = 0x37858
        return
end
EsoDoom.AotBlockInsnCounts[0x38250] = 2

EsoDoom.AotBlocks[0x38258] = function(S)
        -- 0x00038258 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003825c ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00038260 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00038264 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00038268 JAL
        S.R1 = 0x3826c
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x38258] = 5

EsoDoom.AotBlocks[0x3826c] = function(S)
        -- 0x0003826c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038270 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00038274 BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x38278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3826c] = 3

EsoDoom.AotBlocks[0x38278] = function(S)
        -- 0x00038278 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x0003827c SH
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
        -- 0x00038280 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x38284 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x38278] = 3

EsoDoom.AotBlocks[0x38284] = function(S)
        -- 0x00038284 LH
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
        -- 0x00038288 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003828c SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00038290 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00038294 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00038298 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x0003829c LUI
        S.R14 = 0x49a000
        -- 0x000382a0 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000382a4 LH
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
        -- 0x000382a8 LH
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
        -- 0x000382ac LH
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
        -- 0x000382b0 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000382b4 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000382b8 JAL
        S.pc = 0x382d0
        return
end
EsoDoom.AotBlockInsnCounts[0x38284] = 14

EsoDoom.AotBlocks[0x382bc] = function(S)
        -- 0x000382bc BEQ
        if S.R16 == S.R13 then S.pc = 0x38b0c else S.pc = 0x382c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x382bc] = 1

EsoDoom.AotBlocks[0x382c0] = function(S)
        -- 0x000382c0 BEQ
        if S.R17 == S.R13 then S.pc = 0x38c40 else S.pc = 0x382c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x382c0] = 1

EsoDoom.AotBlocks[0x382c4] = function(S)
        -- 0x000382c4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000382c8 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000382cc BEQ
        if S.R15 == S.R11 then S.pc = 0x37550 else S.pc = 0x382d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x382c4] = 3

EsoDoom.AotBlocks[0x382d0] = function(S)
        -- 0x000382d0 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000382d4 BNE
        if S.R10 ~= S.R13 then S.pc = 0x382bc else S.pc = 0x382d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x382d0] = 2

EsoDoom.AotBlocks[0x382d8] = function(S)
        -- 0x000382d8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000382dc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000382e0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000382e4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000382e8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000382ec SH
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
        -- 0x000382f0 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x382d8] = 7

EsoDoom.AotBlocks[0x382f4] = function(S)
        -- 0x000382f4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000382f8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000382fc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00038300 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00038304 JAL
        S.R1 = 0x38308
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x382f4] = 5

EsoDoom.AotBlocks[0x38308] = function(S)
        -- 0x00038308 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003830c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00038310 BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x38314 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38308] = 3

EsoDoom.AotBlocks[0x38314] = function(S)
        -- 0x00038314 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00038318 SH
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
        -- 0x0003831c BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x38320 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x38314] = 3

EsoDoom.AotBlocks[0x38320] = function(S)
        -- 0x00038320 LH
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
        -- 0x00038324 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00038328 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0003832c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00038330 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00038334 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00038338 LUI
        S.R14 = 0x49a000
        -- 0x0003833c ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00038340 LH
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
        -- 0x00038344 LH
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
        -- 0x00038348 LH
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
        -- 0x0003834c SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00038350 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00038354 JAL
        S.pc = 0x3836c
        return
end
EsoDoom.AotBlockInsnCounts[0x38320] = 14

EsoDoom.AotBlocks[0x38358] = function(S)
        -- 0x00038358 BEQ
        if S.R16 == S.R13 then S.pc = 0x38c78 else S.pc = 0x3835c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38358] = 1

EsoDoom.AotBlocks[0x3835c] = function(S)
        -- 0x0003835c BEQ
        if S.R17 == S.R13 then S.pc = 0x38c5c else S.pc = 0x38360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3835c] = 1

EsoDoom.AotBlocks[0x38360] = function(S)
        -- 0x00038360 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00038364 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00038368 BEQ
        if S.R15 == S.R11 then S.pc = 0x37550 else S.pc = 0x3836c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38360] = 3

EsoDoom.AotBlocks[0x3836c] = function(S)
        -- 0x0003836c LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00038370 BNE
        if S.R10 ~= S.R13 then S.pc = 0x38358 else S.pc = 0x38374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3836c] = 2

EsoDoom.AotBlocks[0x38374] = function(S)
        -- 0x00038374 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038378 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003837c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038380 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038384 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038388 SH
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
        -- 0x0003838c JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38374] = 7

EsoDoom.AotBlocks[0x38390] = function(S)
        -- 0x00038390 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00038394 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00038398 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003839c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000383a0 JAL
        S.R1 = 0x383a4
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x38390] = 5

EsoDoom.AotBlocks[0x383a4] = function(S)
        -- 0x000383a4 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000383a8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000383ac BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x383b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x383a4] = 3

EsoDoom.AotBlocks[0x383b0] = function(S)
        -- 0x000383b0 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x000383b4 SH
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
        -- 0x000383b8 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x383bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x383b0] = 3

EsoDoom.AotBlocks[0x383bc] = function(S)
        -- 0x000383bc LH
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
        -- 0x000383c0 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000383c4 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000383c8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000383cc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000383d0 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x000383d4 LUI
        S.R14 = 0x49a000
        -- 0x000383d8 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000383dc LH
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
        -- 0x000383e0 LH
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
        -- 0x000383e4 LH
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
        -- 0x000383e8 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000383ec ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000383f0 JAL
        S.pc = 0x38408
        return
end
EsoDoom.AotBlockInsnCounts[0x383bc] = 14

EsoDoom.AotBlocks[0x383f4] = function(S)
        -- 0x000383f4 BEQ
        if S.R16 == S.R13 then S.pc = 0x38c94 else S.pc = 0x383f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x383f4] = 1

EsoDoom.AotBlocks[0x383f8] = function(S)
        -- 0x000383f8 BEQ
        if S.R17 == S.R13 then S.pc = 0x38ccc else S.pc = 0x383fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x383f8] = 1

EsoDoom.AotBlocks[0x383fc] = function(S)
        -- 0x000383fc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00038400 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00038404 BEQ
        if S.R15 == S.R11 then S.pc = 0x37550 else S.pc = 0x38408 end
        return
end
EsoDoom.AotBlockInsnCounts[0x383fc] = 3

EsoDoom.AotBlocks[0x38408] = function(S)
        -- 0x00038408 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003840c BNE
        if S.R10 ~= S.R13 then S.pc = 0x383f4 else S.pc = 0x38410 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38408] = 2

EsoDoom.AotBlocks[0x38410] = function(S)
        -- 0x00038410 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038414 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038418 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003841c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038420 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038424 SH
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
        -- 0x00038428 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38410] = 7

EsoDoom.AotBlocks[0x3842c] = function(S)
        -- 0x0003842c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00038430 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00038434 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00038438 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0003843c JAL
        S.R1 = 0x38440
        S.pc = 0x1ff24
        return
end
EsoDoom.AotBlockInsnCounts[0x3842c] = 5

EsoDoom.AotBlocks[0x38440] = function(S)
        -- 0x00038440 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038444 BNE
        if S.R10 ~= S.R0 then S.pc = 0x375a8 else S.pc = 0x38448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38440] = 2

EsoDoom.AotBlocks[0x38448] = function(S)
        -- 0x00038448 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003844c JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38448] = 2

EsoDoom.AotBlocks[0x38450] = function(S)
        -- 0x00038450 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00038454 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00038458 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003845c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00038460 JAL
        S.R1 = 0x38464
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x38450] = 5

EsoDoom.AotBlocks[0x38464] = function(S)
        -- 0x00038464 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038468 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003846c BNE
        if S.R10 ~= S.R0 then S.pc = 0x38474 else S.pc = 0x38470 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38464] = 3

EsoDoom.AotBlocks[0x38470] = function(S)
        -- 0x00038470 JAL
        S.pc = 0x37550
        return
end
EsoDoom.AotBlockInsnCounts[0x38470] = 1

EsoDoom.AotBlocks[0x38474] = function(S)
        -- 0x00038474 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00038478 SH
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
        -- 0x0003847c BLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x38484 else S.pc = 0x38480 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x38474] = 3

EsoDoom.AotBlocks[0x38480] = function(S)
        -- 0x00038480 JAL
        S.pc = 0x37550
        return
end
EsoDoom.AotBlockInsnCounts[0x38480] = 1

EsoDoom.AotBlocks[0x38484] = function(S)
        -- 0x00038484 LH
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
        -- 0x00038488 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003848c SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00038490 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00038494 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00038498 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x0003849c LUI
        S.R14 = 0x49a000
        -- 0x000384a0 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000384a4 LH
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
        -- 0x000384a8 LH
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
        -- 0x000384ac LH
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
        -- 0x000384b0 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000384b4 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000384b8 JAL
        S.pc = 0x384d4
        return
end
EsoDoom.AotBlockInsnCounts[0x38484] = 14

EsoDoom.AotBlocks[0x384bc] = function(S)
        -- 0x000384bc BEQ
        if S.R16 == S.R13 then S.pc = 0x38af0 else S.pc = 0x384c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x384bc] = 1

EsoDoom.AotBlocks[0x384c0] = function(S)
        -- 0x000384c0 BEQ
        if S.R17 == S.R13 then S.pc = 0x38d20 else S.pc = 0x384c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x384c0] = 1

EsoDoom.AotBlocks[0x384c4] = function(S)
        -- 0x000384c4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000384c8 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000384cc BNE
        if S.R15 ~= S.R11 then S.pc = 0x384d4 else S.pc = 0x384d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x384c4] = 3

EsoDoom.AotBlocks[0x384d0] = function(S)
        -- 0x000384d0 JAL
        S.pc = 0x37550
        return
end
EsoDoom.AotBlockInsnCounts[0x384d0] = 1

EsoDoom.AotBlocks[0x384d4] = function(S)
        -- 0x000384d4 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000384d8 BNE
        if S.R10 ~= S.R13 then S.pc = 0x384bc else S.pc = 0x384dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x384d4] = 2

EsoDoom.AotBlocks[0x384dc] = function(S)
        -- 0x000384dc XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000384e0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000384e4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000384e8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000384ec ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000384f0 SH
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
        -- 0x000384f4 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x384dc] = 7

EsoDoom.AotBlocks[0x384f8] = function(S)
        -- 0x000384f8 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000384fc JAL
        S.pc = 0x37858
        return
end
EsoDoom.AotBlockInsnCounts[0x384f8] = 2

EsoDoom.AotBlocks[0x38500] = function(S)
        -- 0x00038500 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00038504 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00038508 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003850c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00038510 JAL
        S.R1 = 0x38514
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x38500] = 5

EsoDoom.AotBlocks[0x38514] = function(S)
        -- 0x00038514 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038518 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003851c BNE
        if S.R10 ~= S.R0 then S.pc = 0x38524 else S.pc = 0x38520 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38514] = 3

EsoDoom.AotBlocks[0x38520] = function(S)
        -- 0x00038520 JAL
        S.pc = 0x37550
        return
end
EsoDoom.AotBlockInsnCounts[0x38520] = 1

EsoDoom.AotBlocks[0x38524] = function(S)
        -- 0x00038524 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00038528 SH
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
        -- 0x0003852c BLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x38534 else S.pc = 0x38530 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x38524] = 3

EsoDoom.AotBlocks[0x38530] = function(S)
        -- 0x00038530 JAL
        S.pc = 0x37550
        return
end
EsoDoom.AotBlockInsnCounts[0x38530] = 1

EsoDoom.AotBlocks[0x38534] = function(S)
        -- 0x00038534 LH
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
        -- 0x00038538 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003853c SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00038540 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00038544 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00038548 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x0003854c LUI
        S.R14 = 0x49a000
        -- 0x00038550 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00038554 LH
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
        -- 0x00038558 LH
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
        -- 0x0003855c LH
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
        -- 0x00038560 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00038564 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00038568 JAL
        S.pc = 0x38584
        return
end
EsoDoom.AotBlockInsnCounts[0x38534] = 14

EsoDoom.AotBlocks[0x3856c] = function(S)
        -- 0x0003856c BEQ
        if S.R16 == S.R13 then S.pc = 0x38ce8 else S.pc = 0x38570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3856c] = 1

EsoDoom.AotBlocks[0x38570] = function(S)
        -- 0x00038570 BEQ
        if S.R17 == S.R13 then S.pc = 0x38dac else S.pc = 0x38574 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38570] = 1

EsoDoom.AotBlocks[0x38574] = function(S)
        -- 0x00038574 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00038578 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0003857c BNE
        if S.R11 ~= S.R15 then S.pc = 0x38584 else S.pc = 0x38580 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38574] = 3

EsoDoom.AotBlocks[0x38580] = function(S)
        -- 0x00038580 JAL
        S.pc = 0x37550
        return
end
EsoDoom.AotBlockInsnCounts[0x38580] = 1

EsoDoom.AotBlocks[0x38584] = function(S)
        -- 0x00038584 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00038588 BNE
        if S.R10 ~= S.R13 then S.pc = 0x3856c else S.pc = 0x3858c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38584] = 2

EsoDoom.AotBlocks[0x3858c] = function(S)
        -- 0x0003858c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038590 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038594 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038598 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003859c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000385a0 SH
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
        -- 0x000385a4 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x3858c] = 7

EsoDoom.AotBlocks[0x385a8] = function(S)
        -- 0x000385a8 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000385ac ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000385b0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000385b4 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000385b8 JAL
        S.R1 = 0x385bc
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x385a8] = 5

EsoDoom.AotBlocks[0x385bc] = function(S)
        -- 0x000385bc LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000385c0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000385c4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x385cc else S.pc = 0x385c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x385bc] = 3

EsoDoom.AotBlocks[0x385c8] = function(S)
        -- 0x000385c8 JAL
        S.pc = 0x37550
        return
end
EsoDoom.AotBlockInsnCounts[0x385c8] = 1

EsoDoom.AotBlocks[0x385cc] = function(S)
        -- 0x000385cc LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x000385d0 SH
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
        -- 0x000385d4 BLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x385dc else S.pc = 0x385d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x385cc] = 3

EsoDoom.AotBlocks[0x385d8] = function(S)
        -- 0x000385d8 JAL
        S.pc = 0x37550
        return
end
EsoDoom.AotBlockInsnCounts[0x385d8] = 1

EsoDoom.AotBlocks[0x385dc] = function(S)
        -- 0x000385dc LH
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
        -- 0x000385e0 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000385e4 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000385e8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000385ec SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000385f0 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x000385f4 LUI
        S.R14 = 0x49a000
        -- 0x000385f8 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000385fc LH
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
        -- 0x00038600 LH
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
        -- 0x00038604 LH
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
        -- 0x00038608 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0003860c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00038610 JAL
        S.pc = 0x3862c
        return
end
EsoDoom.AotBlockInsnCounts[0x385dc] = 14

EsoDoom.AotBlocks[0x38614] = function(S)
        -- 0x00038614 BEQ
        if S.R16 == S.R13 then S.pc = 0x38d04 else S.pc = 0x38618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38614] = 1

EsoDoom.AotBlocks[0x38618] = function(S)
        -- 0x00038618 BEQ
        if S.R17 == S.R13 then S.pc = 0x38d3c else S.pc = 0x3861c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38618] = 1

EsoDoom.AotBlocks[0x3861c] = function(S)
        -- 0x0003861c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00038620 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00038624 BNE
        if S.R11 ~= S.R15 then S.pc = 0x3862c else S.pc = 0x38628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3861c] = 3

EsoDoom.AotBlocks[0x38624] = function(S)
        -- 0x00038624 BNE
        if S.R11 ~= S.R15 then S.pc = 0x3862c else S.pc = 0x38628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38624] = 1

EsoDoom.AotBlocks[0x38628] = function(S)
        -- 0x00038628 JAL
        S.pc = 0x37550
        return
end
EsoDoom.AotBlockInsnCounts[0x38628] = 1

EsoDoom.AotBlocks[0x3862c] = function(S)
        -- 0x0003862c LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00038630 BNE
        if S.R10 ~= S.R13 then S.pc = 0x38614 else S.pc = 0x38634 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3862c] = 2

EsoDoom.AotBlocks[0x38634] = function(S)
        -- 0x00038634 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038638 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003863c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038640 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038644 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038648 SH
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
        -- 0x0003864c JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38634] = 7

EsoDoom.AotBlocks[0x38650] = function(S)
        -- 0x00038650 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00038654 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00038658 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0003865c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00038660 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00038664 JAL
        S.R1 = 0x38668
        S.pc = 0x2b94c
        return
end
EsoDoom.AotBlockInsnCounts[0x38650] = 6

EsoDoom.AotBlocks[0x38668] = function(S)
        -- 0x00038668 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003866c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00038670 BNE
        if S.R10 ~= S.R0 then S.pc = 0x38678 else S.pc = 0x38674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38668] = 3

EsoDoom.AotBlocks[0x38674] = function(S)
        -- 0x00038674 JAL
        S.pc = 0x37550
        return
end
EsoDoom.AotBlockInsnCounts[0x38674] = 1

EsoDoom.AotBlocks[0x38678] = function(S)
        -- 0x00038678 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x0003867c SH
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
        -- 0x00038680 BLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x38688 else S.pc = 0x38684 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x38678] = 3

EsoDoom.AotBlocks[0x38684] = function(S)
        -- 0x00038684 JAL
        S.pc = 0x37550
        return
end
EsoDoom.AotBlockInsnCounts[0x38684] = 1

EsoDoom.AotBlocks[0x38688] = function(S)
        -- 0x00038688 LH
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
        -- 0x0003868c LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00038690 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00038694 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00038698 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003869c ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x000386a0 LUI
        S.R14 = 0x49a000
        -- 0x000386a4 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000386a8 LH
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
        -- 0x000386ac LH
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
        -- 0x000386b0 LH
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
        -- 0x000386b4 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000386b8 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000386bc JAL
        S.pc = 0x386d8
        return
end
EsoDoom.AotBlockInsnCounts[0x38688] = 14

EsoDoom.AotBlocks[0x386c0] = function(S)
        -- 0x000386c0 BEQ
        if S.R16 == S.R13 then S.pc = 0x388a4 else S.pc = 0x386c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x386c0] = 1

EsoDoom.AotBlocks[0x386c4] = function(S)
        -- 0x000386c4 BEQ
        if S.R17 == S.R13 then S.pc = 0x38850 else S.pc = 0x386c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x386c4] = 1

EsoDoom.AotBlocks[0x386c8] = function(S)
        -- 0x000386c8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000386cc ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000386d0 BNE
        if S.R11 ~= S.R15 then S.pc = 0x386d8 else S.pc = 0x386d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x386c8] = 3

EsoDoom.AotBlocks[0x386d4] = function(S)
        -- 0x000386d4 JAL
        S.pc = 0x37550
        return
end
EsoDoom.AotBlockInsnCounts[0x386d4] = 1

EsoDoom.AotBlocks[0x386d8] = function(S)
        -- 0x000386d8 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000386dc BNE
        if S.R10 ~= S.R13 then S.pc = 0x386c0 else S.pc = 0x386e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x386d8] = 2

EsoDoom.AotBlocks[0x386e0] = function(S)
        -- 0x000386e0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000386e4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000386e8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000386ec LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000386f0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000386f4 SH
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
        -- 0x000386f8 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x386e0] = 7

EsoDoom.AotBlocks[0x386fc] = function(S)
        -- 0x000386fc ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00038700 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00038704 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00038708 JAL
        S.R1 = 0x3870c
        S.pc = 0x26a14
        return
end
EsoDoom.AotBlockInsnCounts[0x386fc] = 4

EsoDoom.AotBlocks[0x3870c] = function(S)
        -- 0x0003870c LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038710 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038714 JAL
        S.R1 = 0x38718
        S.pc = 0x36d10
        return
end
EsoDoom.AotBlockInsnCounts[0x3870c] = 3

EsoDoom.AotBlocks[0x38714] = function(S)
        -- 0x00038714 JAL
        S.R1 = 0x38718
        S.pc = 0x36d10
        return
end
EsoDoom.AotBlockInsnCounts[0x38714] = 1

EsoDoom.AotBlocks[0x38718] = function(S)
        -- 0x00038718 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003871c JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38718] = 2

EsoDoom.AotBlocks[0x38720] = function(S)
        -- 0x00038720 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00038724 ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00038728 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0003872c JAL
        S.R1 = 0x38730
        S.pc = 0x26a14
        return
end
EsoDoom.AotBlockInsnCounts[0x38720] = 4

EsoDoom.AotBlocks[0x38730] = function(S)
        -- 0x00038730 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038734 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038738 JAL
        S.R1 = 0x3873c
        S.pc = 0x36d10
        return
end
EsoDoom.AotBlockInsnCounts[0x38730] = 3

EsoDoom.AotBlocks[0x3873c] = function(S)
        -- 0x0003873c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038740 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x3873c] = 2

EsoDoom.AotBlocks[0x38744] = function(S)
        -- 0x00038744 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00038748 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0003874c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00038750 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00038754 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00038758 JAL
        S.R1 = 0x3875c
        S.pc = 0x1ff24
        return
end
EsoDoom.AotBlockInsnCounts[0x38744] = 6

EsoDoom.AotBlocks[0x3875c] = function(S)
        -- 0x0003875c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038760 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00038764 BNE
        if S.R10 ~= S.R0 then S.pc = 0x3876c else S.pc = 0x38768 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3875c] = 3

EsoDoom.AotBlocks[0x38768] = function(S)
        -- 0x00038768 JAL
        S.pc = 0x37550
        return
end
EsoDoom.AotBlockInsnCounts[0x38768] = 1

EsoDoom.AotBlocks[0x3876c] = function(S)
        -- 0x0003876c LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00038770 SH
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
        -- 0x00038774 BLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3877c else S.pc = 0x38778 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3876c] = 3

EsoDoom.AotBlocks[0x38778] = function(S)
        -- 0x00038778 JAL
        S.pc = 0x37550
        return
end
EsoDoom.AotBlockInsnCounts[0x38778] = 1

EsoDoom.AotBlocks[0x3877c] = function(S)
        -- 0x0003877c LH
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
        -- 0x00038780 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00038784 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00038788 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003878c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00038790 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00038794 LUI
        S.R14 = 0x49a000
        -- 0x00038798 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x0003879c LH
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
        -- 0x000387a0 LH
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
        -- 0x000387a4 LH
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
        -- 0x000387a8 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000387ac ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000387b0 JAL
        S.pc = 0x387cc
        return
end
EsoDoom.AotBlockInsnCounts[0x3877c] = 14

EsoDoom.AotBlocks[0x387b4] = function(S)
        -- 0x000387b4 BEQ
        if S.R16 == S.R13 then S.pc = 0x38c24 else S.pc = 0x387b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x387b4] = 1

EsoDoom.AotBlocks[0x387b8] = function(S)
        -- 0x000387b8 BEQ
        if S.R17 == S.R13 then S.pc = 0x38c08 else S.pc = 0x387bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x387b8] = 1

EsoDoom.AotBlocks[0x387bc] = function(S)
        -- 0x000387bc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000387c0 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000387c4 BNE
        if S.R11 ~= S.R15 then S.pc = 0x387cc else S.pc = 0x387c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x387bc] = 3

EsoDoom.AotBlocks[0x387c8] = function(S)
        -- 0x000387c8 JAL
        S.pc = 0x37550
        return
end
EsoDoom.AotBlockInsnCounts[0x387c8] = 1

EsoDoom.AotBlocks[0x387cc] = function(S)
        -- 0x000387cc LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000387d0 BNE
        if S.R10 ~= S.R13 then S.pc = 0x387b4 else S.pc = 0x387d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x387cc] = 2

EsoDoom.AotBlocks[0x387d4] = function(S)
        -- 0x000387d4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000387d8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000387dc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000387e0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000387e4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000387e8 SH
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
        -- 0x000387ec JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x387d4] = 7

EsoDoom.AotBlocks[0x387f0] = function(S)
        -- 0x000387f0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000387f4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000387f8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000387fc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038800 SH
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
        -- 0x00038804 JAL
        S.pc = 0x37ddc
        return
end
EsoDoom.AotBlockInsnCounts[0x387f0] = 6

EsoDoom.AotBlocks[0x38808] = function(S)
        -- 0x00038808 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0003880c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038810 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038814 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038818 SH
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
        -- 0x0003881c JAL
        S.pc = 0x37840
        return
end
EsoDoom.AotBlockInsnCounts[0x38808] = 6

EsoDoom.AotBlocks[0x38820] = function(S)
        -- 0x00038820 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038824 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038828 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003882c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038830 SH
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
        -- 0x00038834 JAL
        S.pc = 0x37840
        return
end
EsoDoom.AotBlockInsnCounts[0x38820] = 6

EsoDoom.AotBlocks[0x38838] = function(S)
        -- 0x00038838 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0003883c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038840 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038844 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038848 SH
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
        -- 0x0003884c JAL
        S.pc = 0x37ddc
        return
end
EsoDoom.AotBlockInsnCounts[0x38838] = 6

EsoDoom.AotBlocks[0x38850] = function(S)
        -- 0x00038850 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038854 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038858 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003885c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038860 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038864 SH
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
        -- 0x00038868 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38850] = 7

EsoDoom.AotBlocks[0x3886c] = function(S)
        -- 0x0003886c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038870 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038874 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038878 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003887c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038880 SH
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
        -- 0x00038884 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x3886c] = 7

EsoDoom.AotBlocks[0x38888] = function(S)
        -- 0x00038888 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0003888c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038890 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038894 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038898 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003889c SH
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
        -- 0x000388a0 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38888] = 7

EsoDoom.AotBlocks[0x388a4] = function(S)
        -- 0x000388a4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000388a8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000388ac ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000388b0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000388b4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000388b8 SH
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
        -- 0x000388bc JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x388a4] = 7

EsoDoom.AotBlocks[0x388c0] = function(S)
        -- 0x000388c0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000388c4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000388c8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000388cc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000388d0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000388d4 SH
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
        -- 0x000388d8 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x388c0] = 7

EsoDoom.AotBlocks[0x388c8] = function(S)
        -- 0x000388c8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000388cc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000388d0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000388d4 SH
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
        -- 0x000388d8 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x388c8] = 5

EsoDoom.AotBlocks[0x388dc] = function(S)
        -- 0x000388dc XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000388e0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000388e4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000388e8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000388ec ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000388f0 SH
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
        -- 0x000388f4 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x388dc] = 7

EsoDoom.AotBlocks[0x388f8] = function(S)
        -- 0x000388f8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000388fc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038900 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038904 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038908 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003890c SH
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
        -- 0x00038910 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x388f8] = 7

EsoDoom.AotBlocks[0x38914] = function(S)
        -- 0x00038914 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038918 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003891c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038920 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038924 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038928 SH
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
        -- 0x0003892c JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38914] = 7

EsoDoom.AotBlocks[0x38930] = function(S)
        -- 0x00038930 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038934 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038938 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003893c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038940 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038944 SH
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
        -- 0x00038948 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38930] = 7

EsoDoom.AotBlocks[0x3894c] = function(S)
        -- 0x0003894c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038950 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038954 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038958 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003895c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038960 SH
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
        -- 0x00038964 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x3894c] = 7

EsoDoom.AotBlocks[0x38968] = function(S)
        -- 0x00038968 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0003896c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038970 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038974 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038978 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003897c SH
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
        -- 0x00038980 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38968] = 7

EsoDoom.AotBlocks[0x38984] = function(S)
        -- 0x00038984 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038988 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003898c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038990 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038994 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038998 SH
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
        -- 0x0003899c JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38984] = 7

EsoDoom.AotBlocks[0x389a0] = function(S)
        -- 0x000389a0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000389a4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000389a8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000389ac LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000389b0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000389b4 SH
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
        -- 0x000389b8 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x389a0] = 7

EsoDoom.AotBlocks[0x389bc] = function(S)
        -- 0x000389bc XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000389c0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000389c4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000389c8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000389cc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000389d0 SH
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
        -- 0x000389d4 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x389bc] = 7

EsoDoom.AotBlocks[0x389d8] = function(S)
        -- 0x000389d8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000389dc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000389e0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000389e4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000389e8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000389ec SH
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
        -- 0x000389f0 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x389d8] = 7

EsoDoom.AotBlocks[0x389f4] = function(S)
        -- 0x000389f4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000389f8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000389fc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038a00 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038a04 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038a08 SH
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
        -- 0x00038a0c JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x389f4] = 7

EsoDoom.AotBlocks[0x389fc] = function(S)
        -- 0x000389fc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038a00 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038a04 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038a08 SH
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
        -- 0x00038a0c JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x389fc] = 5

EsoDoom.AotBlocks[0x38a10] = function(S)
        -- 0x00038a10 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038a14 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038a18 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038a1c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038a20 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038a24 SH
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
        -- 0x00038a28 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38a10] = 7

EsoDoom.AotBlocks[0x38a2c] = function(S)
        -- 0x00038a2c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038a30 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038a34 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038a38 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038a3c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038a40 SH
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
        -- 0x00038a44 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38a2c] = 7

EsoDoom.AotBlocks[0x38a48] = function(S)
        -- 0x00038a48 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038a4c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038a50 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038a54 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038a58 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038a5c SH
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
        -- 0x00038a60 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38a48] = 7

EsoDoom.AotBlocks[0x38a64] = function(S)
        -- 0x00038a64 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038a68 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038a6c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038a70 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038a74 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038a78 SH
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
        -- 0x00038a7c JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38a64] = 7

EsoDoom.AotBlocks[0x38a80] = function(S)
        -- 0x00038a80 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038a84 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038a88 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038a8c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038a90 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038a94 SH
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
        -- 0x00038a98 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38a80] = 7

EsoDoom.AotBlocks[0x38a9c] = function(S)
        -- 0x00038a9c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038aa0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038aa4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038aa8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038aac ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038ab0 SH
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
        -- 0x00038ab4 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38a9c] = 7

EsoDoom.AotBlocks[0x38ab8] = function(S)
        -- 0x00038ab8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038abc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038ac0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038ac4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038ac8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038acc SH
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
        -- 0x00038ad0 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38ab8] = 7

EsoDoom.AotBlocks[0x38ad4] = function(S)
        -- 0x00038ad4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038ad8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038adc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038ae0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038ae4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038ae8 SH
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
        -- 0x00038aec JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38ad4] = 7

EsoDoom.AotBlocks[0x38af0] = function(S)
        -- 0x00038af0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038af4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038af8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038afc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038b00 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038b04 SH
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
        -- 0x00038b08 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38af0] = 7

EsoDoom.AotBlocks[0x38b0c] = function(S)
        -- 0x00038b0c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038b10 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038b14 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038b18 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038b1c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038b20 SH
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
        -- 0x00038b24 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38b0c] = 7

EsoDoom.AotBlocks[0x38b28] = function(S)
        -- 0x00038b28 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038b2c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038b30 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038b34 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038b38 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038b3c SH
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
        -- 0x00038b40 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38b28] = 7

EsoDoom.AotBlocks[0x38b44] = function(S)
        -- 0x00038b44 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038b48 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038b4c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038b50 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038b54 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038b58 SH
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
        -- 0x00038b5c JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38b44] = 7

EsoDoom.AotBlocks[0x38b60] = function(S)
        -- 0x00038b60 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038b64 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038b68 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038b6c LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00038b70 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038b74 SH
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
        -- 0x00038b78 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38b60] = 7

EsoDoom.AotBlocks[0x38b70] = function(S)
        -- 0x00038b70 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038b74 SH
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
        -- 0x00038b78 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38b70] = 3

EsoDoom.AotBlocks[0x38b7c] = function(S)
        -- 0x00038b7c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038b80 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038b84 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038b88 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038b8c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038b90 SH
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
        -- 0x00038b94 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38b7c] = 7

EsoDoom.AotBlocks[0x38b98] = function(S)
        -- 0x00038b98 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038b9c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038ba0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038ba4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038ba8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038bac SH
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
        -- 0x00038bb0 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38b98] = 7

EsoDoom.AotBlocks[0x38bb4] = function(S)
        -- 0x00038bb4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038bb8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038bbc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038bc0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038bc4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038bc8 SH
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
        -- 0x00038bcc JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38bb4] = 7

EsoDoom.AotBlocks[0x38bd0] = function(S)
        -- 0x00038bd0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038bd4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038bd8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038bdc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038be0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038be4 SH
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
        -- 0x00038be8 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38bd0] = 7

EsoDoom.AotBlocks[0x38bec] = function(S)
        -- 0x00038bec XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038bf0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038bf4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038bf8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038bfc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038c00 SH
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
        -- 0x00038c04 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38bec] = 7

EsoDoom.AotBlocks[0x38c08] = function(S)
        -- 0x00038c08 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038c0c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038c10 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038c14 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038c18 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038c1c SH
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
        -- 0x00038c20 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38c08] = 7

EsoDoom.AotBlocks[0x38c24] = function(S)
        -- 0x00038c24 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038c28 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038c2c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038c30 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038c34 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038c38 SH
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
        -- 0x00038c3c JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38c24] = 7

EsoDoom.AotBlocks[0x38c40] = function(S)
        -- 0x00038c40 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038c44 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038c48 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038c4c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038c50 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038c54 SH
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
        -- 0x00038c58 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38c40] = 7

EsoDoom.AotBlocks[0x38c5c] = function(S)
        -- 0x00038c5c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038c60 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038c64 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038c68 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038c6c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038c70 SH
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
        -- 0x00038c74 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38c5c] = 7

EsoDoom.AotBlocks[0x38c78] = function(S)
        -- 0x00038c78 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038c7c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038c80 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038c84 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038c88 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038c8c SH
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
        -- 0x00038c90 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38c78] = 7

EsoDoom.AotBlocks[0x38c94] = function(S)
        -- 0x00038c94 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038c98 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038c9c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038ca0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038ca4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038ca8 SH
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
        -- 0x00038cac JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38c94] = 7

EsoDoom.AotBlocks[0x38cb0] = function(S)
        -- 0x00038cb0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038cb4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038cb8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038cbc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038cc0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038cc4 SH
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
        -- 0x00038cc8 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38cb0] = 7

EsoDoom.AotBlocks[0x38ccc] = function(S)
        -- 0x00038ccc XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038cd0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038cd4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038cd8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038cdc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038ce0 SH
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
        -- 0x00038ce4 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38ccc] = 7

EsoDoom.AotBlocks[0x38ce8] = function(S)
        -- 0x00038ce8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038cec SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038cf0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038cf4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038cf8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038cfc SH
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
        -- 0x00038d00 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38ce8] = 7

EsoDoom.AotBlocks[0x38d04] = function(S)
        -- 0x00038d04 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038d08 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038d0c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038d10 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038d14 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038d18 SH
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
        -- 0x00038d1c JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38d04] = 7

EsoDoom.AotBlocks[0x38d20] = function(S)
        -- 0x00038d20 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038d24 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038d28 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038d2c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038d30 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038d34 SH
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
        -- 0x00038d38 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38d20] = 7

EsoDoom.AotBlocks[0x38d3c] = function(S)
        -- 0x00038d3c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038d40 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038d44 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038d48 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038d4c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038d50 SH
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
        -- 0x00038d54 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38d3c] = 7

EsoDoom.AotBlocks[0x38d58] = function(S)
        -- 0x00038d58 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038d5c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038d60 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038d64 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038d68 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038d6c SH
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
        -- 0x00038d70 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38d58] = 7

EsoDoom.AotBlocks[0x38d74] = function(S)
        -- 0x00038d74 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038d78 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038d7c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038d80 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038d84 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038d88 SH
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
        -- 0x00038d8c JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38d74] = 7

EsoDoom.AotBlocks[0x38d90] = function(S)
        -- 0x00038d90 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038d94 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038d98 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038d9c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038da0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038da4 SH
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
        -- 0x00038da8 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38d90] = 7

EsoDoom.AotBlocks[0x38dac] = function(S)
        -- 0x00038dac XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038db0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038db4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038db8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038dbc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038dc0 SH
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
        -- 0x00038dc4 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38dac] = 7

EsoDoom.AotBlocks[0x38dc8] = function(S)
        -- 0x00038dc8 LHU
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
        -- 0x00038dcc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x20)
        -- 0x00038dd0 BEQ
        if S.R15 == S.R0 then S.pc = 0x38dd8 else S.pc = 0x38dd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38dc8] = 3

EsoDoom.AotBlocks[0x38dd4] = function(S)
        -- 0x00038dd4 JAL
        S.pc = 0x374c8
        return
end
EsoDoom.AotBlockInsnCounts[0x38dd4] = 1

EsoDoom.AotBlocks[0x38dd8] = function(S)
        -- 0x00038dd8 LH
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
        -- 0x00038ddc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038de0 BNE
        if S.R15 ~= S.R14 then S.pc = 0x38de8 else S.pc = 0x38de4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38dd8] = 3

EsoDoom.AotBlocks[0x38de4] = function(S)
        -- 0x00038de4 JAL
        S.pc = 0x37544
        return
end
EsoDoom.AotBlockInsnCounts[0x38de4] = 1

EsoDoom.AotBlocks[0x38de8] = function(S)
        -- 0x00038de8 JAL
        S.pc = 0x37530
        return
end
EsoDoom.AotBlockInsnCounts[0x38de8] = 1

EsoDoom.AotBlocks[0x38dec] = function(S)
        -- 0x00038dec LW
        S.R13 = S.mem[(S.R12 + (104))] or 0
        -- 0x00038df0 LUI
        S.R15 = 0x10000
        -- 0x00038df4 AND
        S.R14 = EsoDoom.BitAnd(S.R13, S.R15)
        -- 0x00038df8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x38fdc else S.pc = 0x38dfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x38dec] = 4

EsoDoom.AotBlocks[0x38dfc] = function(S)
        -- 0x00038dfc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038e00 BEQ
        if S.R11 == S.R15 then S.pc = 0x38fdc else S.pc = 0x38e04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38dfc] = 2

EsoDoom.AotBlocks[0x38e04] = function(S)
        -- 0x00038e04 LW
        S.R6 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00038e08 BGE
        do local a = S.R0; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x38fdc else S.pc = 0x38e0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x38e04] = 2

EsoDoom.AotBlocks[0x38e0c] = function(S)
        -- 0x00038e0c LW
        S.R30 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00038e10 LUI
        S.R16 = 0x49a000
        -- 0x00038e14 LH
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
        -- 0x00038e18 ADDI
        S.R16 = BitAnd((S.R16 + (1528)), 0xFFFFFFFF)
        -- 0x00038e1c LUI
        S.R17 = 0x2b000
        -- 0x00038e20 LUI
        S.R10 = 0xba2e9000
        -- 0x00038e24 LW
        S.R31 = S.mem[(S.R16 + (4))] or 0
        -- 0x00038e28 ADDI
        S.R13 = BitAnd((S.R30 + (16)), 0xFFFFFFFF)
        -- 0x00038e2c ADDI
        S.R17 = BitAnd((S.R17 + (-1920)), 0xFFFFFFFF)
        -- 0x00038e30 ADDI
        S.R10 = BitAnd((S.R10 + (-1117)), 0xFFFFFFFF)
        -- 0x00038e34 ADDI
        S.R29 = BitAnd((S.R0 + (41)), 0xFFFFFFFF)
        -- 0x00038e38 JAL
        S.pc = 0x38e48
        return
end
EsoDoom.AotBlockInsnCounts[0x38e0c] = 12

EsoDoom.AotBlocks[0x38e1c] = function(S)
        -- 0x00038e1c LUI
        S.R17 = 0x2b000
        -- 0x00038e20 LUI
        S.R10 = 0xba2e9000
        -- 0x00038e24 LW
        S.R31 = S.mem[(S.R16 + (4))] or 0
        -- 0x00038e28 ADDI
        S.R13 = BitAnd((S.R30 + (16)), 0xFFFFFFFF)
        -- 0x00038e2c ADDI
        S.R17 = BitAnd((S.R17 + (-1920)), 0xFFFFFFFF)
        -- 0x00038e30 ADDI
        S.R10 = BitAnd((S.R10 + (-1117)), 0xFFFFFFFF)
        -- 0x00038e34 ADDI
        S.R29 = BitAnd((S.R0 + (41)), 0xFFFFFFFF)
        -- 0x00038e38 JAL
        S.pc = 0x38e48
        return
end
EsoDoom.AotBlockInsnCounts[0x38e1c] = 8

EsoDoom.AotBlocks[0x38e3c] = function(S)
        -- 0x00038e3c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00038e40 ADDI
        S.R13 = BitAnd((S.R13 + (88)), 0xFFFFFFFF)
        -- 0x00038e44 BEQ
        if S.R14 == S.R6 then S.pc = 0x38fdc else S.pc = 0x38e48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38e3c] = 3

EsoDoom.AotBlocks[0x38e48] = function(S)
        -- 0x00038e48 LH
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
        -- 0x00038e4c BNE
        if S.R15 ~= S.R28 then S.pc = 0x38e3c else S.pc = 0x38e50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38e48] = 2

EsoDoom.AotBlocks[0x38e50] = function(S)
        -- 0x00038e50 BEQ
        if S.R31 == S.R16 then S.pc = 0x38e3c else S.pc = 0x38e54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38e50] = 1

EsoDoom.AotBlocks[0x38e54] = function(S)
        -- 0x00038e54 ADDI
        S.R15 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x00038e58 JAL
        S.pc = 0x38e64
        return
end
EsoDoom.AotBlockInsnCounts[0x38e54] = 2

EsoDoom.AotBlocks[0x38e5c] = function(S)
        -- 0x00038e5c LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00038e60 BEQ
        if S.R15 == S.R16 then S.pc = 0x38e3c else S.pc = 0x38e64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38e5c] = 2

EsoDoom.AotBlocks[0x38e64] = function(S)
        -- 0x00038e64 LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x00038e68 BNE
        if S.R11 ~= S.R17 then S.pc = 0x38e5c else S.pc = 0x38e6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38e64] = 2

EsoDoom.AotBlocks[0x38e6c] = function(S)
        -- 0x00038e6c LW
        S.R11 = S.mem[(S.R15 + (88))] or 0
        -- 0x00038e70 BNE
        if S.R11 ~= S.R29 then S.pc = 0x38e5c else S.pc = 0x38e74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38e6c] = 2

EsoDoom.AotBlocks[0x38e74] = function(S)
        -- 0x00038e74 LW
        S.R11 = S.mem[(S.R15 + (52))] or 0
        -- 0x00038e78 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00038e7c SUB
        S.R11 = BitAnd((S.R11 - S.R30), 0xFFFFFFFF)
        -- 0x00038e80 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 3), 0xFFFFFFFF)
        -- 0x00038e84 MUL
        do local a = S.R11; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00038e88 BNE
        if S.R11 ~= S.R14 then S.pc = 0x38e5c else S.pc = 0x38e8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38e74] = 6

EsoDoom.AotBlocks[0x38e8c] = function(S)
        -- 0x00038e8c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00038e90 ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00038e94 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x00038e98 LW
        S.R12 = S.mem[(S.R15 + (16))] or 0
        -- 0x00038e9c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00038ea0 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x00038ea4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00038ea8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00038eac ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00038eb0 LW
        S.R15 = S.mem[(S.R14 + (16))] or 0
        -- 0x00038eb4 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00038eb8 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00038ebc ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00038ec0 LW
        S.R15 = S.mem[(S.R14 + (20))] or 0
        -- 0x00038ec4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00038ec8 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x00038ecc ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00038ed0 JAL
        S.R1 = 0x38ed4
        S.pc = 0x278fc
        return
end
EsoDoom.AotBlockInsnCounts[0x38e8c] = 18

EsoDoom.AotBlocks[0x38ed4] = function(S)
        -- 0x00038ed4 BEQ
        if S.R10 == S.R0 then S.pc = 0x38fe4 else S.pc = 0x38ed8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38ed4] = 1

EsoDoom.AotBlocks[0x38ed8] = function(S)
        -- 0x00038ed8 LW
        S.R12 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00038edc ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00038ee0 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00038ee4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038ee8 BEQ
        if S.R12 == S.R13 then S.pc = 0x38ef4 else S.pc = 0x38eec end
        return
end
EsoDoom.AotBlockInsnCounts[0x38ed8] = 5

EsoDoom.AotBlocks[0x38eec] = function(S)
        -- 0x00038eec LW
        S.R13 = S.mem[(S.R14 + (56))] or 0
        -- 0x00038ef0 SW
        S.mem[(S.R14 + (20))] = S.R13
        -- 0x00038ef4 LW
        S.R13 = S.mem[(S.R14 + (132))] or 0
        -- 0x00038ef8 BEQ
        if S.R13 == S.R0 then S.pc = 0x38f0c else S.pc = 0x38efc end
        return
end
EsoDoom.AotBlockInsnCounts[0x38eec] = 4

EsoDoom.AotBlocks[0x38ef4] = function(S)
        -- 0x00038ef4 LW
        S.R13 = S.mem[(S.R14 + (132))] or 0
        -- 0x00038ef8 BEQ
        if S.R13 == S.R0 then S.pc = 0x38f0c else S.pc = 0x38efc end
        return
end
EsoDoom.AotBlockInsnCounts[0x38ef4] = 2

EsoDoom.AotBlocks[0x38efc] = function(S)
        -- 0x00038efc LW
        S.R12 = S.mem[(S.R14 + (20))] or 0
        -- 0x00038f00 LW
        S.R11 = S.mem[(S.R13 + (28))] or 0
        -- 0x00038f04 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00038f08 SW
        S.mem[(S.R13 + (24))] = S.R12
        -- 0x00038f0c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00038f10 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00038f14 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00038f18 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00038f1c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00038f20 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00038f24 JAL
        S.R1 = 0x38f28
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x38efc] = 11

EsoDoom.AotBlocks[0x38f0c] = function(S)
        -- 0x00038f0c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00038f10 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00038f14 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00038f18 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00038f1c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00038f20 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00038f24 JAL
        S.R1 = 0x38f28
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x38f0c] = 7

EsoDoom.AotBlocks[0x38f28] = function(S)
        -- 0x00038f28 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00038f2c LW
        S.R11 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00038f30 LW
        S.R13 = S.mem[(S.R15 + (32))] or 0
        -- 0x00038f34 LUI
        S.R12 = 0x6e000
        -- 0x00038f38 ADDI
        S.R12 = BitAnd((S.R12 + (-1044)), 0xFFFFFFFF)
        -- 0x00038f3c SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 19), 0xFFFFFFFF)
        -- 0x00038f40 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00038f44 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00038f48 ADD
        S.R13 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00038f4c LW
        S.R16 = S.mem[(S.R12 + (0))] or 0
        -- 0x00038f50 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x00038f54 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00038f58 LW
        S.R17 = S.mem[(S.R15 + (16))] or 0
        -- 0x00038f5c LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00038f60 SLLI
        S.R11 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00038f64 SLLI
        S.R13 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00038f68 ADD
        S.R11 = BitAnd((S.R11 + S.R16), 0xFFFFFFFF)
        -- 0x00038f6c ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00038f70 LW
        S.R12 = S.mem[(S.R14 + (20))] or 0
        -- 0x00038f74 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00038f78 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00038f7c ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00038f80 ADD
        S.R11 = BitAnd((S.R11 + S.R17), 0xFFFFFFFF)
        -- 0x00038f84 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00038f88 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00038f8c SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x00038f90 JAL
        S.R1 = 0x38f94
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x38f28] = 27

EsoDoom.AotBlocks[0x38f94] = function(S)
        -- 0x00038f94 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00038f98 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038f9c LW
        S.R13 = S.mem[(S.R14 + (132))] or 0
        -- 0x00038fa0 BEQ
        if S.R13 == S.R0 then S.pc = 0x38fac else S.pc = 0x38fa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38f94] = 4

EsoDoom.AotBlocks[0x38fa4] = function(S)
        -- 0x00038fa4 ADDI
        S.R13 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x00038fa8 SW
        S.mem[(S.R14 + (124))] = S.R13
        -- 0x00038fac LW
        S.R15 = S.mem[(S.R15 + (32))] or 0
        -- 0x00038fb0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00038fb4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00038fb8 SW
        S.mem[(S.R14 + (80))] = S.R0
        -- 0x00038fbc SW
        S.mem[(S.R14 + (32))] = S.R15
        -- 0x00038fc0 SW
        S.mem[(S.R14 + (76))] = S.R0
        -- 0x00038fc4 SW
        S.mem[(S.R14 + (72))] = S.R0
        -- 0x00038fc8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00038fcc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00038fd0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038fd4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00038fd8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38fa4] = 14

EsoDoom.AotBlocks[0x38fac] = function(S)
        -- 0x00038fac LW
        S.R15 = S.mem[(S.R15 + (32))] or 0
        -- 0x00038fb0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00038fb4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00038fb8 SW
        S.mem[(S.R14 + (80))] = S.R0
        -- 0x00038fbc SW
        S.mem[(S.R14 + (32))] = S.R15
        -- 0x00038fc0 SW
        S.mem[(S.R14 + (76))] = S.R0
        -- 0x00038fc4 SW
        S.mem[(S.R14 + (72))] = S.R0
        -- 0x00038fc8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00038fcc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00038fd0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038fd4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00038fd8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38fac] = 12

EsoDoom.AotBlocks[0x38fdc] = function(S)
        -- 0x00038fdc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00038fe0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38fdc] = 2

EsoDoom.AotBlocks[0x38fe4] = function(S)
        -- 0x00038fe4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00038fe8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00038fec LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00038ff0 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00038ff4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00038ff8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00038ffc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38fe4] = 7

EsoDoom.AotBlocks[0x39000] = function(S)
        -- 0x00039000 LUI
        S.R15 = 0x49a000
        -- 0x00039004 ADDI
        S.R15 = BitAnd((S.R15 + (1528)), 0xFFFFFFFF)
        -- 0x00039008 SW
        S.mem[(S.R15 + (4))] = S.R15
        -- 0x0003900c SW
        S.mem[(S.R15 + (0))] = S.R15
        -- 0x00039010 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39000] = 5

EsoDoom.AotBlocks[0x39004] = function(S)
        -- 0x00039004 ADDI
        S.R15 = BitAnd((S.R15 + (1528)), 0xFFFFFFFF)
        -- 0x00039008 SW
        S.mem[(S.R15 + (4))] = S.R15
        -- 0x0003900c SW
        S.mem[(S.R15 + (0))] = S.R15
        -- 0x00039010 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39004] = 4

EsoDoom.AotBlocks[0x39014] = function(S)
        -- 0x00039014 LUI
        S.R15 = 0x49a000
        -- 0x00039018 ADDI
        S.R15 = BitAnd((S.R15 + (1528)), 0xFFFFFFFF)
        -- 0x0003901c LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039020 SW
        S.mem[(S.R14 + (4))] = S.R10
        -- 0x00039024 SW
        S.mem[(S.R10 + (0))] = S.R14
        -- 0x00039028 SW
        S.mem[(S.R10 + (4))] = S.R15
        -- 0x0003902c SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x00039030 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39014] = 8

EsoDoom.AotBlocks[0x39034] = function(S)
        -- 0x00039034 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00039038 SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x0003903c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39034] = 3

EsoDoom.AotBlocks[0x39040] = function(S)
        -- 0x00039040 LW
        S.R15 = S.mem[(S.R3 + (-736))] or 0
        -- 0x00039044 BNE
        if S.R15 ~= S.R0 then S.pc = 0x39140 else S.pc = 0x39048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39040] = 2

EsoDoom.AotBlocks[0x39048] = function(S)
        -- 0x00039048 LW
        S.R15 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0003904c BNE
        if S.R15 ~= S.R0 then S.pc = 0x39108 else S.pc = 0x39050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39048] = 2

EsoDoom.AotBlocks[0x39050] = function(S)
        -- 0x00039050 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00039054 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00039058 LUI
        S.R8 = 0x498000
        -- 0x0003905c ADDI
        S.R8 = BitAnd((S.R8 + (980)), 0xFFFFFFFF)
        -- 0x00039060 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00039064 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00039068 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0003906c SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00039070 BNE
        if S.R15 ~= S.R0 then S.pc = 0x39174 else S.pc = 0x39074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39050] = 9

EsoDoom.AotBlocks[0x39074] = function(S)
        -- 0x00039074 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x00039078 BNE
        if S.R15 ~= S.R0 then S.pc = 0x39164 else S.pc = 0x3907c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39074] = 2

EsoDoom.AotBlocks[0x3907c] = function(S)
        -- 0x0003907c LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00039080 BNE
        if S.R15 ~= S.R0 then S.pc = 0x39154 else S.pc = 0x39084 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3907c] = 2

EsoDoom.AotBlocks[0x39084] = function(S)
        -- 0x00039084 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00039088 BNE
        if S.R15 ~= S.R0 then S.pc = 0x39144 else S.pc = 0x3908c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39084] = 2

EsoDoom.AotBlocks[0x3908c] = function(S)
        -- 0x0003908c LUI
        S.R9 = 0x49a000
        -- 0x00039090 ADDI
        S.R9 = BitAnd((S.R9 + (1528)), 0xFFFFFFFF)
        -- 0x00039094 LW
        S.R8 = S.mem[(S.R9 + (4))] or 0
        -- 0x00039098 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003909c BNE
        if S.R8 ~= S.R9 then S.pc = 0x390b4 else S.pc = 0x390a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3908c] = 5

EsoDoom.AotBlocks[0x390a0] = function(S)
        -- 0x000390a0 JAL
        S.pc = 0x390dc
        return
end
EsoDoom.AotBlockInsnCounts[0x390a0] = 1

EsoDoom.AotBlocks[0x390a4] = function(S)
        -- 0x000390a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x390ac else S.pc = 0x390a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x390a4] = 1

EsoDoom.AotBlocks[0x390a8] = function(S)
        -- 0x000390a8 JALR
        do local t = S.R15 + (0); S.R1 = 0x390ac; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x390a8] = 1

EsoDoom.AotBlocks[0x390ac] = function(S)
        -- 0x000390ac LW
        S.R8 = S.mem[(S.R8 + (4))] or 0
        -- 0x000390b0 BEQ
        if S.R8 == S.R9 then S.pc = 0x390dc else S.pc = 0x390b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x390ac] = 2

EsoDoom.AotBlocks[0x390b4] = function(S)
        -- 0x000390b4 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x000390b8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000390bc BNE
        if S.R15 ~= S.R18 then S.pc = 0x390a4 else S.pc = 0x390c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x390b4] = 3

EsoDoom.AotBlocks[0x390c0] = function(S)
        -- 0x000390c0 LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x000390c4 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000390c8 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x000390cc SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x000390d0 JAL
        S.R1 = 0x390d4
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x390c0] = 5

EsoDoom.AotBlocks[0x390cc] = function(S)
        -- 0x000390cc SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x000390d0 JAL
        S.R1 = 0x390d4
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x390cc] = 2

EsoDoom.AotBlocks[0x390d4] = function(S)
        -- 0x000390d4 LW
        S.R8 = S.mem[(S.R8 + (4))] or 0
        -- 0x000390d8 BNE
        if S.R8 ~= S.R9 then S.pc = 0x390b4 else S.pc = 0x390dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x390d4] = 2

EsoDoom.AotBlocks[0x390dc] = function(S)
        -- 0x000390dc JAL
        S.R1 = 0x390e0
        S.pc = 0x36430
        return
end
EsoDoom.AotBlockInsnCounts[0x390dc] = 1

EsoDoom.AotBlocks[0x390e0] = function(S)
        -- 0x000390e0 JAL
        S.R1 = 0x390e4
        S.pc = 0x2a9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x390e0] = 1

EsoDoom.AotBlocks[0x390e4] = function(S)
        -- 0x000390e4 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x000390e8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000390ec LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000390f0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000390f4 SW
        S.mem[(S.R3 + (-112))] = S.R15
        -- 0x000390f8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000390fc LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00039100 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039104 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x390e4] = 9

EsoDoom.AotBlocks[0x39108] = function(S)
        -- 0x00039108 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0003910c LW
        S.R14 = S.mem[(S.R3 + (-816))] or 0
        -- 0x00039110 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00039114 BNE
        if S.R15 ~= S.R0 then S.pc = 0x39050 else S.pc = 0x39118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39108] = 4

EsoDoom.AotBlocks[0x39118] = function(S)
        -- 0x00039118 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0003911c LUI
        S.R15 = 0x498000
        -- 0x00039120 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00039124 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00039128 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003912c SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00039130 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00039134 LW
        S.R14 = S.mem[(S.R15 + (24))] or 0
        -- 0x00039138 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003913c BEQ
        if S.R14 == S.R15 then S.pc = 0x39050 else S.pc = 0x39140 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39118] = 10

EsoDoom.AotBlocks[0x39140] = function(S)
        -- 0x00039140 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39140] = 1

EsoDoom.AotBlocks[0x39144] = function(S)
        -- 0x00039144 LUI
        S.R10 = 0x498000
        -- 0x00039148 ADDI
        S.R10 = BitAnd((S.R10 + (692)), 0xFFFFFFFF)
        -- 0x0003914c JAL
        S.R1 = 0x39150
        S.pc = 0x395b8
        return
end
EsoDoom.AotBlockInsnCounts[0x39144] = 3

EsoDoom.AotBlocks[0x39150] = function(S)
        -- 0x00039150 JAL
        S.pc = 0x3908c
        return
end
EsoDoom.AotBlockInsnCounts[0x39150] = 1

EsoDoom.AotBlocks[0x39154] = function(S)
        -- 0x00039154 LUI
        S.R10 = 0x498000
        -- 0x00039158 ADDI
        S.R10 = BitAnd((S.R10 + (404)), 0xFFFFFFFF)
        -- 0x0003915c JAL
        S.R1 = 0x39160
        S.pc = 0x395b8
        return
end
EsoDoom.AotBlockInsnCounts[0x39154] = 3

EsoDoom.AotBlocks[0x39160] = function(S)
        -- 0x00039160 JAL
        S.pc = 0x39084
        return
end
EsoDoom.AotBlockInsnCounts[0x39160] = 1

EsoDoom.AotBlocks[0x39164] = function(S)
        -- 0x00039164 LUI
        S.R10 = 0x498000
        -- 0x00039168 ADDI
        S.R10 = BitAnd((S.R10 + (116)), 0xFFFFFFFF)
        -- 0x0003916c JAL
        S.R1 = 0x39170
        S.pc = 0x395b8
        return
end
EsoDoom.AotBlockInsnCounts[0x39164] = 3

EsoDoom.AotBlocks[0x39170] = function(S)
        -- 0x00039170 JAL
        S.pc = 0x3907c
        return
end
EsoDoom.AotBlockInsnCounts[0x39170] = 1

EsoDoom.AotBlocks[0x39174] = function(S)
        -- 0x00039174 LUI
        S.R10 = 0x498000
        -- 0x00039178 ADDI
        S.R10 = BitAnd((S.R10 + (-172)), 0xFFFFFFFF)
        -- 0x0003917c JAL
        S.R1 = 0x39180
        S.pc = 0x395b8
        return
end
EsoDoom.AotBlockInsnCounts[0x39174] = 3

EsoDoom.AotBlocks[0x39180] = function(S)
        -- 0x00039180 JAL
        S.pc = 0x39074
        return
end
EsoDoom.AotBlockInsnCounts[0x39180] = 1

EsoDoom.AotBlocks[0x39184] = function(S)
        -- 0x00039184 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00039188 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003918c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00039190 LW
        S.R11 = S.mem[(S.R15 + (72))] or 0
        -- 0x00039194 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00039198 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003919c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000391a0 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000391a4 JAL
        S.R1 = 0x391a8
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x39184] = 9

EsoDoom.AotBlocks[0x391a8] = function(S)
        -- 0x000391a8 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000391ac ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000391b0 LW
        S.R11 = S.mem[(S.R15 + (76))] or 0
        -- 0x000391b4 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000391b8 JAL
        S.R1 = 0x391bc
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x391a8] = 5

EsoDoom.AotBlocks[0x391bc] = function(S)
        -- 0x000391bc ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x000391c0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x000391c4 LUI
        S.R15 = 0x100000
        -- 0x000391c8 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x391d0 else S.pc = 0x391cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x391bc] = 4

EsoDoom.AotBlocks[0x391cc] = function(S)
        -- 0x000391cc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000391d0 LW
        S.R15 = S.mem[(S.R8 + (204))] or 0
        -- 0x000391d4 SW
        S.mem[(S.R8 + (36))] = S.R10
        -- 0x000391d8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x000391dc BNE
        if S.R15 ~= S.R0 then S.pc = 0x391e8 else S.pc = 0x391e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x391cc] = 5

EsoDoom.AotBlocks[0x391d0] = function(S)
        -- 0x000391d0 LW
        S.R15 = S.mem[(S.R8 + (204))] or 0
        -- 0x000391d4 SW
        S.mem[(S.R8 + (36))] = S.R10
        -- 0x000391d8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x000391dc BNE
        if S.R15 ~= S.R0 then S.pc = 0x391e8 else S.pc = 0x391e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x391d0] = 4

EsoDoom.AotBlocks[0x391e0] = function(S)
        -- 0x000391e0 LW
        S.R15 = S.mem[(S.R3 + (-108))] or 0
        -- 0x000391e4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x39210 else S.pc = 0x391e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x391e0] = 2

EsoDoom.AotBlocks[0x391e8] = function(S)
        -- 0x000391e8 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000391ec LW
        S.R14 = S.mem[(S.R8 + (28))] or 0
        -- 0x000391f0 LW
        S.R15 = S.mem[(S.R15 + (20))] or 0
        -- 0x000391f4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000391f8 SW
        S.mem[(S.R8 + (24))] = S.R15
        -- 0x000391fc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039200 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039204 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039208 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003920c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x391e8] = 10

EsoDoom.AotBlocks[0x391fc] = function(S)
        -- 0x000391fc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039200 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039204 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039208 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003920c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x391fc] = 5

EsoDoom.AotBlocks[0x39210] = function(S)
        -- 0x00039210 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00039214 ADDI
        S.R13 = BitAnd((S.R0 + (409)), 0xFFFFFFFF)
        -- 0x00039218 LUI
        S.R14 = 0x6e000
        -- 0x0003921c MUL
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00039220 ADDI
        S.R14 = BitAnd((S.R14 + (-1044)), 0xFFFFFFFF)
        -- 0x00039224 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00039228 ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003922c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00039230 SLLI
        S.R15 = BitAnd((S.R15 * 524288), 0xFFFFFFFF)
        -- 0x00039234 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 17), 0xFFFFFFFF)
        -- 0x00039238 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003923c LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039240 JAL
        S.R1 = 0x39244
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x39210] = 13

EsoDoom.AotBlocks[0x39244] = function(S)
        -- 0x00039244 LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x00039248 LW
        S.R15 = S.mem[(S.R8 + (28))] or 0
        -- 0x0003924c BNE
        if S.R14 ~= S.R0 then S.pc = 0x3926c else S.pc = 0x39250 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39244] = 3

EsoDoom.AotBlocks[0x39250] = function(S)
        -- 0x00039250 LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x00039254 LUI
        S.R13 = 0x290000
        -- 0x00039258 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003925c BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x392b4 else S.pc = 0x39260 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39250] = 4

EsoDoom.AotBlocks[0x39260] = function(S)
        -- 0x00039260 SW
        S.mem[(S.R8 + (28))] = S.R13
        -- 0x00039264 SW
        S.mem[(S.R8 + (32))] = S.R0
        -- 0x00039268 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003926c LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x00039270 LUI
        S.R14 = 0xfffc0000
        -- 0x00039274 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00039278 LW
        S.R12 = S.mem[(S.R13 + (20))] or 0
        -- 0x0003927c LW
        S.R13 = S.mem[(S.R13 + (60))] or 0
        -- 0x00039280 LUI
        S.R11 = 0xfffc0000
        -- 0x00039284 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00039288 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003928c SW
        S.mem[(S.R8 + (24))] = S.R15
        -- 0x00039290 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00039294 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x391fc else S.pc = 0x39298 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39260] = 14

EsoDoom.AotBlocks[0x3926c] = function(S)
        -- 0x0003926c LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x00039270 LUI
        S.R14 = 0xfffc0000
        -- 0x00039274 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00039278 LW
        S.R12 = S.mem[(S.R13 + (20))] or 0
        -- 0x0003927c LW
        S.R13 = S.mem[(S.R13 + (60))] or 0
        -- 0x00039280 LUI
        S.R11 = 0xfffc0000
        -- 0x00039284 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00039288 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003928c SW
        S.mem[(S.R8 + (24))] = S.R15
        -- 0x00039290 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00039294 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x391fc else S.pc = 0x39298 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3926c] = 11

EsoDoom.AotBlocks[0x39298] = function(S)
        -- 0x00039298 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0003929c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000392a0 SW
        S.mem[(S.R8 + (24))] = S.R13
        -- 0x000392a4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000392a8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000392ac ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000392b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39298] = 7

EsoDoom.AotBlocks[0x392b4] = function(S)
        -- 0x000392b4 LUI
        S.R13 = 0x148000
        -- 0x000392b8 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x392e0 else S.pc = 0x392bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x392b4] = 2

EsoDoom.AotBlocks[0x392bc] = function(S)
        -- 0x000392bc SW
        S.mem[(S.R8 + (28))] = S.R13
        -- 0x000392c0 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x392d8 else S.pc = 0x392c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x392bc] = 2

EsoDoom.AotBlocks[0x392c4] = function(S)
        -- 0x000392c4 LUI
        S.R15 = 0x4000
        -- 0x000392c8 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000392cc LUI
        S.R15 = 0x148000
        -- 0x000392d0 SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x000392d4 JAL
        S.pc = 0x3926c
        return
end
EsoDoom.AotBlockInsnCounts[0x392c4] = 5

EsoDoom.AotBlocks[0x392d0] = function(S)
        -- 0x000392d0 SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x000392d4 JAL
        S.pc = 0x3926c
        return
end
EsoDoom.AotBlockInsnCounts[0x392d0] = 2

EsoDoom.AotBlocks[0x392d8] = function(S)
        -- 0x000392d8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000392dc JAL
        S.pc = 0x392c4
        return
end
EsoDoom.AotBlockInsnCounts[0x392d8] = 2

EsoDoom.AotBlocks[0x392e0] = function(S)
        -- 0x000392e0 SW
        S.mem[(S.R8 + (28))] = S.R15
        -- 0x000392e4 BEQ
        if S.R14 == S.R0 then S.pc = 0x3926c else S.pc = 0x392e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x392e0] = 2

EsoDoom.AotBlocks[0x392e8] = function(S)
        -- 0x000392e8 LUI
        S.R13 = 0x4000
        -- 0x000392ec ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000392f0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x392d0 else S.pc = 0x392f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x392e8] = 3

EsoDoom.AotBlocks[0x392f4] = function(S)
        -- 0x000392f4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000392f8 SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x000392fc JAL
        S.pc = 0x3926c
        return
end
EsoDoom.AotBlockInsnCounts[0x392f4] = 3

EsoDoom.AotBlocks[0x39300] = function(S)
        -- 0x00039300 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00039304 LH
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
        -- 0x00039308 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003930c LW
        S.R12 = S.mem[(S.R15 + (32))] or 0
        -- 0x00039310 LW
        S.R16 = S.mem[(S.R15 + (20))] or 0
        -- 0x00039314 LW
        S.R11 = S.mem[(S.R15 + (56))] or 0
        -- 0x00039318 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003931c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00039320 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00039324 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x00039328 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003932c SLT
        do local a = S.R11; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = (a < b) and 1 or 0 end
        -- 0x00039330 LB
        do local a = S.R10 + (8); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R10 = v end
        -- 0x00039334 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x00039338 SW
        S.mem[(S.R3 + (-108))] = S.R12
        -- 0x0003933c BEQ
        if S.R10 == S.R0 then S.pc = 0x39368 else S.pc = 0x39340 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39300] = 16

EsoDoom.AotBlocks[0x39340] = function(S)
        -- 0x00039340 BGE
        do local a = S.R11; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39408 else S.pc = 0x39344 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39340] = 1

EsoDoom.AotBlocks[0x39344] = function(S)
        -- 0x00039344 LB
        do local a = S.R13 + (9); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R14 = v end
        -- 0x00039348 BEQ
        if S.R14 == S.R0 then S.pc = 0x39484 else S.pc = 0x3934c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39344] = 2

EsoDoom.AotBlocks[0x3934c] = function(S)
        -- 0x0003934c LW
        S.R13 = S.mem[(S.R15 + (100))] or 0
        -- 0x00039350 LUI
        S.R14 = 0x489000
        -- 0x00039354 ADDI
        S.R14 = BitAnd((S.R14 + (-1380)), 0xFFFFFFFF)
        -- 0x00039358 BEQ
        if S.R13 == S.R14 then S.pc = 0x39498 else S.pc = 0x3935c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3934c] = 4

EsoDoom.AotBlocks[0x3935c] = function(S)
        -- 0x0003935c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00039360 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00039364 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3935c] = 3

EsoDoom.AotBlocks[0x39368] = function(S)
        -- 0x00039368 LB
        do local a = S.R13 + (9); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R10 = v end
        -- 0x0003936c BEQ
        if S.R10 == S.R0 then S.pc = 0x3935c else S.pc = 0x39370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39368] = 2

EsoDoom.AotBlocks[0x39370] = function(S)
        -- 0x00039370 LW
        S.R14 = S.mem[(S.R3 + (-108))] or 0
        -- 0x00039374 BEQ
        if S.R14 == S.R0 then S.pc = 0x3934c else S.pc = 0x39378 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39370] = 2

EsoDoom.AotBlocks[0x39378] = function(S)
        -- 0x00039378 LW
        S.R14 = S.mem[(S.R15 + (32))] or 0
        -- 0x0003937c LUI
        S.R12 = 0xc0000000
        -- 0x00039380 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00039384 LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00039388 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 19), 0xFFFFFFFF)
        -- 0x0003938c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00039390 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00039394 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039398 SLLI
        S.R15 = BitAnd((S.R10 * 2048), 0xFFFFFFFF)
        -- 0x0003939c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000393a0 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000393a4 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x000393a8 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x000393ac JAL
        S.R1 = 0x393b0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x39378] = 14

EsoDoom.AotBlocks[0x393b0] = function(S)
        -- 0x000393b0 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x000393b4 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x000393b8 LUI
        S.R12 = 0x6e000
        -- 0x000393bc LW
        S.R17 = S.mem[(S.R13 + (0))] or 0
        -- 0x000393c0 ADDI
        S.R12 = BitAnd((S.R12 + (-1044)), 0xFFFFFFFF)
        -- 0x000393c4 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x000393c8 LW
        S.R16 = S.mem[(S.R17 + (72))] or 0
        -- 0x000393cc LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x000393d0 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x000393d4 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x000393d8 SW
        S.mem[(S.R17 + (72))] = S.R14
        -- 0x000393dc JAL
        S.R1 = 0x393e0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x393b0] = 12

EsoDoom.AotBlocks[0x393e0] = function(S)
        -- 0x000393e0 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x000393e4 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x000393e8 LW
        S.R14 = S.mem[(S.R15 + (76))] or 0
        -- 0x000393ec ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000393f0 SW
        S.mem[(S.R15 + (76))] = S.R14
        -- 0x000393f4 LB
        do local a = S.R13 + (8); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R14 = v end
        -- 0x000393f8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x3934c else S.pc = 0x393fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x393e0] = 7

EsoDoom.AotBlocks[0x393fc] = function(S)
        -- 0x000393fc LB
        do local a = S.R13 + (9); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R14 = v end
        -- 0x00039400 BNE
        if S.R14 ~= S.R0 then S.pc = 0x3934c else S.pc = 0x39404 end
        return
end
EsoDoom.AotBlockInsnCounts[0x393fc] = 2

EsoDoom.AotBlocks[0x39404] = function(S)
        -- 0x00039404 JAL
        S.pc = 0x3935c
        return
end
EsoDoom.AotBlockInsnCounts[0x39404] = 1

EsoDoom.AotBlocks[0x39408] = function(S)
        -- 0x00039408 LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0003940c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 19), 0xFFFFFFFF)
        -- 0x00039410 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00039414 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00039418 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003941c SLLI
        S.R15 = BitAnd((S.R10 * 2048), 0xFFFFFFFF)
        -- 0x00039420 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00039424 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00039428 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x0003942c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00039430 JAL
        S.R1 = 0x39434
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x39408] = 11

EsoDoom.AotBlocks[0x39434] = function(S)
        -- 0x00039434 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039438 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003943c LUI
        S.R12 = 0x6e000
        -- 0x00039440 LW
        S.R6 = S.mem[(S.R13 + (0))] or 0
        -- 0x00039444 ADDI
        S.R12 = BitAnd((S.R12 + (-1044)), 0xFFFFFFFF)
        -- 0x00039448 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0003944c LW
        S.R16 = S.mem[(S.R6 + (72))] or 0
        -- 0x00039450 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039454 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x00039458 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003945c SW
        S.mem[(S.R6 + (72))] = S.R14
        -- 0x00039460 JAL
        S.R1 = 0x39464
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x39434] = 12

EsoDoom.AotBlocks[0x39464] = function(S)
        -- 0x00039464 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039468 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003946c LW
        S.R14 = S.mem[(S.R15 + (76))] or 0
        -- 0x00039470 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00039474 SW
        S.mem[(S.R15 + (76))] = S.R14
        -- 0x00039478 LB
        do local a = S.R13 + (9); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R10 = v end
        -- 0x0003947c BNE
        if S.R10 ~= S.R0 then S.pc = 0x39370 else S.pc = 0x39480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39464] = 7

EsoDoom.AotBlocks[0x39480] = function(S)
        -- 0x00039480 LB
        do local a = S.R13 + (8); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R10 = v end
        -- 0x00039484 BEQ
        if S.R10 == S.R0 then S.pc = 0x3935c else S.pc = 0x39488 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39480] = 2

EsoDoom.AotBlocks[0x39484] = function(S)
        -- 0x00039484 BEQ
        if S.R10 == S.R0 then S.pc = 0x3935c else S.pc = 0x39488 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39484] = 1

EsoDoom.AotBlocks[0x39488] = function(S)
        -- 0x00039488 LW
        S.R13 = S.mem[(S.R15 + (100))] or 0
        -- 0x0003948c LUI
        S.R14 = 0x489000
        -- 0x00039490 ADDI
        S.R14 = BitAnd((S.R14 + (-1380)), 0xFFFFFFFF)
        -- 0x00039494 BNE
        if S.R13 ~= S.R14 then S.pc = 0x3935c else S.pc = 0x39498 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39488] = 4

EsoDoom.AotBlocks[0x39498] = function(S)
        -- 0x00039498 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003949c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000394a0 ADDI
        S.R11 = BitAnd((S.R0 + (150)), 0xFFFFFFFF)
        -- 0x000394a4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000394a8 JAL
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x39498] = 5

EsoDoom.AotBlocks[0x394ac] = function(S)
        -- 0x000394ac ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000394b0 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000394b4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000394b8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000394bc JAL
        S.R1 = 0x394c0
        S.pc = 0x2d480
        return
end
EsoDoom.AotBlockInsnCounts[0x394ac] = 5

EsoDoom.AotBlocks[0x394c0] = function(S)
        -- 0x000394c0 LW
        S.R15 = S.mem[(S.R8 + (28))] or 0
        -- 0x000394c4 LUI
        S.R14 = 0x60000
        -- 0x000394c8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x394d8 else S.pc = 0x394cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x394c0] = 3

EsoDoom.AotBlocks[0x394cc] = function(S)
        -- 0x000394cc LUI
        S.R14 = 0xffff0000
        -- 0x000394d0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000394d4 SW
        S.mem[(S.R8 + (28))] = S.R15
        -- 0x000394d8 LUI
        S.R14 = 0x60000
        -- 0x000394dc BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x394e4 else S.pc = 0x394e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x394cc] = 5

EsoDoom.AotBlocks[0x394d8] = function(S)
        -- 0x000394d8 LUI
        S.R14 = 0x60000
        -- 0x000394dc BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x394e4 else S.pc = 0x394e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x394d8] = 2

EsoDoom.AotBlocks[0x394e0] = function(S)
        -- 0x000394e0 SW
        S.mem[(S.R8 + (28))] = S.R14
        -- 0x000394e4 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x000394e8 SW
        S.mem[(S.R8 + (32))] = S.R0
        -- 0x000394ec LW
        S.R15 = S.mem[(S.R14 + (20))] or 0
        -- 0x000394f0 LW
        S.R14 = S.mem[(S.R14 + (56))] or 0
        -- 0x000394f4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000394f8 SLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x000394fc SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x00039500 SW
        S.mem[(S.R3 + (-108))] = S.R15
        -- 0x00039504 JAL
        S.R1 = 0x39508
        S.pc = 0x39184
        return
end
EsoDoom.AotBlockInsnCounts[0x394e0] = 10

EsoDoom.AotBlocks[0x394e4] = function(S)
        -- 0x000394e4 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x000394e8 SW
        S.mem[(S.R8 + (32))] = S.R0
        -- 0x000394ec LW
        S.R15 = S.mem[(S.R14 + (20))] or 0
        -- 0x000394f0 LW
        S.R14 = S.mem[(S.R14 + (56))] or 0
        -- 0x000394f4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000394f8 SLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x000394fc SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x00039500 SW
        S.mem[(S.R3 + (-108))] = S.R15
        -- 0x00039504 JAL
        S.R1 = 0x39508
        S.pc = 0x39184
        return
end
EsoDoom.AotBlockInsnCounts[0x394e4] = 9

EsoDoom.AotBlocks[0x39508] = function(S)
        -- 0x00039508 LW
        S.R15 = S.mem[(S.R8 + (236))] or 0
        -- 0x0003950c BEQ
        if S.R15 == S.R0 then S.pc = 0x39588 else S.pc = 0x39510 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39508] = 2

EsoDoom.AotBlocks[0x39510] = function(S)
        -- 0x00039510 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x00039514 BEQ
        if S.R15 == S.R14 then S.pc = 0x39588 else S.pc = 0x39518 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39510] = 2

EsoDoom.AotBlocks[0x39518] = function(S)
        -- 0x00039518 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003951c LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00039520 LW
        S.R11 = S.mem[(S.R14 + (16))] or 0
        -- 0x00039524 LW
        S.R10 = S.mem[(S.R14 + (12))] or 0
        -- 0x00039528 JAL
        S.R1 = 0x3952c
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x39518] = 5

EsoDoom.AotBlocks[0x3952c] = function(S)
        -- 0x0003952c LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x00039530 LUI
        S.R15 = 0xfc71c000
        -- 0x00039534 ADDI
        S.R15 = BitAnd((S.R15 + (1821)), 0xFFFFFFFF)
        -- 0x00039538 LW
        S.R13 = S.mem[(S.R12 + (32))] or 0
        -- 0x0003953c LUI
        S.R14 = 0xf8e39000
        -- 0x00039540 ADDI
        S.R14 = BitAnd((S.R14 + (-454)), 0xFFFFFFFF)
        -- 0x00039544 SUB
        S.R11 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x00039548 ADD
        S.R16 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003954c BLTU
        if S.R14 < S.R16 then S.pc = 0x3959c else S.pc = 0x39550 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3952c] = 9

EsoDoom.AotBlocks[0x39550] = function(S)
        -- 0x00039550 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x395ac else S.pc = 0x39554 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39550] = 1

EsoDoom.AotBlocks[0x39554] = function(S)
        -- 0x00039554 LUI
        S.R15 = 0x38e4000
        -- 0x00039558 ADDI
        S.R15 = BitAnd((S.R15 + (-1821)), 0xFFFFFFFF)
        -- 0x0003955c ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00039560 SW
        S.mem[(S.R12 + (32))] = S.R13
        -- 0x00039564 LBU
        do local a = S.R8 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00039568 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x0003956c BEQ
        if S.R15 == S.R0 then S.pc = 0x39578 else S.pc = 0x39570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39554] = 7

EsoDoom.AotBlocks[0x39564] = function(S)
        -- 0x00039564 LBU
        do local a = S.R8 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00039568 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x0003956c BEQ
        if S.R15 == S.R0 then S.pc = 0x39578 else S.pc = 0x39570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39564] = 3

EsoDoom.AotBlocks[0x39570] = function(S)
        -- 0x00039570 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00039574 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x00039578 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003957c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039580 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039584 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39570] = 6

EsoDoom.AotBlocks[0x39578] = function(S)
        -- 0x00039578 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003957c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039580 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039584 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39578] = 4

EsoDoom.AotBlocks[0x39588] = function(S)
        -- 0x00039588 LW
        S.R15 = S.mem[(S.R8 + (228))] or 0
        -- 0x0003958c BEQ
        if S.R15 == S.R0 then S.pc = 0x39564 else S.pc = 0x39590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39588] = 2

EsoDoom.AotBlocks[0x39590] = function(S)
        -- 0x00039590 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00039594 SW
        S.mem[(S.R8 + (228))] = S.R15
        -- 0x00039598 JAL
        S.pc = 0x39564
        return
end
EsoDoom.AotBlockInsnCounts[0x39590] = 3

EsoDoom.AotBlocks[0x3959c] = function(S)
        -- 0x0003959c LW
        S.R15 = S.mem[(S.R8 + (228))] or 0
        -- 0x000395a0 SW
        S.mem[(S.R12 + (32))] = S.R10
        -- 0x000395a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x39564 else S.pc = 0x395a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3959c] = 3

EsoDoom.AotBlocks[0x395a8] = function(S)
        -- 0x000395a8 JAL
        S.pc = 0x39590
        return
end
EsoDoom.AotBlockInsnCounts[0x395a8] = 1

EsoDoom.AotBlocks[0x395ac] = function(S)
        -- 0x000395ac ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000395b0 SW
        S.mem[(S.R12 + (32))] = S.R13
        -- 0x000395b4 JAL
        S.pc = 0x39564
        return
end
EsoDoom.AotBlockInsnCounts[0x395ac] = 3

EsoDoom.AotBlocks[0x395b8] = function(S)
        -- 0x000395b8 LW
        S.R13 = S.mem[(S.R10 + (204))] or 0
        -- 0x000395bc LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x000395c0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x000395c4 LW
        S.R15 = S.mem[(S.R14 + (104))] or 0
        -- 0x000395c8 BEQ
        if S.R13 == S.R0 then S.pc = 0x39744 else S.pc = 0x395cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x395b8] = 5

EsoDoom.AotBlocks[0x395cc] = function(S)
        -- 0x000395cc LUI
        S.R13 = 0x1000
        -- 0x000395d0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x000395d4 SW
        S.mem[(S.R14 + (104))] = S.R15
        -- 0x000395d8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x000395dc BEQ
        if S.R13 == S.R0 then S.pc = 0x395f0 else S.pc = 0x395e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x395cc] = 5

EsoDoom.AotBlocks[0x395d4] = function(S)
        -- 0x000395d4 SW
        S.mem[(S.R14 + (104))] = S.R15
        -- 0x000395d8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x000395dc BEQ
        if S.R13 == S.R0 then S.pc = 0x395f0 else S.pc = 0x395e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x395d4] = 3

EsoDoom.AotBlocks[0x395e0] = function(S)
        -- 0x000395e0 ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x000395e4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffff7f)
        -- 0x000395e8 SW
        S.mem[(S.R10 + (8))] = S.R13
        -- 0x000395ec SW
        S.mem[(S.R14 + (104))] = S.R15
        -- 0x000395f0 LW
        S.R13 = S.mem[(S.R10 + (4))] or 0
        -- 0x000395f4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000395f8 BEQ
        if S.R13 == S.R15 then S.pc = 0x3985c else S.pc = 0x395fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x395e0] = 7

EsoDoom.AotBlocks[0x395f0] = function(S)
        -- 0x000395f0 LW
        S.R13 = S.mem[(S.R10 + (4))] or 0
        -- 0x000395f4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000395f8 BEQ
        if S.R13 == S.R15 then S.pc = 0x3985c else S.pc = 0x395fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x395f0] = 3

EsoDoom.AotBlocks[0x395fc] = function(S)
        -- 0x000395fc LW
        S.R15 = S.mem[(S.R14 + (124))] or 0
        -- 0x00039600 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00039604 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00039608 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003960c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00039610 BEQ
        if S.R15 == S.R0 then S.pc = 0x397ac else S.pc = 0x39614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x395fc] = 6

EsoDoom.AotBlocks[0x39614] = function(S)
        -- 0x00039614 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00039618 SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x0003961c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00039620 JAL
        S.R1 = 0x39624
        S.pc = 0x39184
        return
end
EsoDoom.AotBlockInsnCounts[0x39614] = 4

EsoDoom.AotBlocks[0x3961c] = function(S)
        -- 0x0003961c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00039620 JAL
        S.R1 = 0x39624
        S.pc = 0x39184
        return
end
EsoDoom.AotBlockInsnCounts[0x3961c] = 2

EsoDoom.AotBlocks[0x39624] = function(S)
        -- 0x00039624 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00039628 LW
        S.R15 = S.mem[(S.R15 + (52))] or 0
        -- 0x0003962c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039630 LH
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
        -- 0x00039634 BNE
        if S.R15 ~= S.R0 then S.pc = 0x397a0 else S.pc = 0x39638 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39624] = 5

EsoDoom.AotBlocks[0x39638] = function(S)
        -- 0x00039638 LBU
        do local a = S.R8 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003963c SLLI
        S.R14 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x00039640 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 24), 0xFFFFFFFF)
        -- 0x00039644 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3976c else S.pc = 0x39648 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39638] = 4

EsoDoom.AotBlocks[0x39648] = function(S)
        -- 0x00039648 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x0003964c ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x00039650 BEQ
        if S.R14 == S.R0 then S.pc = 0x3967c else S.pc = 0x39654 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39648] = 3

EsoDoom.AotBlocks[0x39654] = function(S)
        -- 0x00039654 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00039658 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x0003965c BNE
        if S.R15 ~= S.R0 then S.pc = 0x397b4 else S.pc = 0x39660 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39654] = 3

EsoDoom.AotBlocks[0x39660] = function(S)
        -- 0x00039660 LW
        S.R15 = S.mem[(S.R8 + (156))] or 0
        -- 0x00039664 BNE
        if S.R15 ~= S.R0 then S.pc = 0x397fc else S.pc = 0x39668 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39660] = 2

EsoDoom.AotBlocks[0x39668] = function(S)
        -- 0x00039668 LW
        S.R14 = S.mem[(S.R8 + (128))] or 0
        -- 0x0003966c BEQ
        if S.R14 == S.R0 then S.pc = 0x3967c else S.pc = 0x39670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39668] = 2

EsoDoom.AotBlocks[0x39670] = function(S)
        -- 0x00039670 LW
        S.R14 = S.mem[(S.R8 + (120))] or 0
        -- 0x00039674 BEQ
        if S.R14 == S.R0 then S.pc = 0x3967c else S.pc = 0x39678 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39670] = 2

EsoDoom.AotBlocks[0x39678] = function(S)
        -- 0x00039678 SW
        S.mem[(S.R8 + (124))] = S.R15
        -- 0x0003967c BEQ
        if S.R13 == S.R0 then S.pc = 0x39770 else S.pc = 0x39680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39678] = 2

EsoDoom.AotBlocks[0x3967c] = function(S)
        -- 0x0003967c BEQ
        if S.R13 == S.R0 then S.pc = 0x39770 else S.pc = 0x39680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3967c] = 1

EsoDoom.AotBlocks[0x39680] = function(S)
        -- 0x00039680 LW
        S.R15 = S.mem[(S.R8 + (200))] or 0
        -- 0x00039684 BEQ
        if S.R15 == S.R0 then S.pc = 0x39848 else S.pc = 0x39688 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39680] = 2

EsoDoom.AotBlocks[0x39688] = function(S)
        -- 0x00039688 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003968c JAL
        S.R1 = 0x39690
        S.pc = 0x2d480
        return
end
EsoDoom.AotBlockInsnCounts[0x39688] = 2

EsoDoom.AotBlocks[0x39690] = function(S)
        -- 0x00039690 LW
        S.R15 = S.mem[(S.R8 + (56))] or 0
        -- 0x00039694 BEQ
        if S.R15 == S.R0 then S.pc = 0x396a0 else S.pc = 0x39698 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39690] = 2

EsoDoom.AotBlocks[0x39698] = function(S)
        -- 0x00039698 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003969c SW
        S.mem[(S.R8 + (56))] = S.R15
        -- 0x000396a0 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x000396a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x396b0 else S.pc = 0x396a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39698] = 4

EsoDoom.AotBlocks[0x396a0] = function(S)
        -- 0x000396a0 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x000396a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x396b0 else S.pc = 0x396a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x396a0] = 2

EsoDoom.AotBlocks[0x396a8] = function(S)
        -- 0x000396a8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000396ac SW
        S.mem[(S.R8 + (52))] = S.R15
        -- 0x000396b0 LW
        S.R14 = S.mem[(S.R8 + (60))] or 0
        -- 0x000396b4 BEQ
        if S.R14 == S.R0 then S.pc = 0x396dc else S.pc = 0x396b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x396a8] = 4

EsoDoom.AotBlocks[0x396b0] = function(S)
        -- 0x000396b0 LW
        S.R14 = S.mem[(S.R8 + (60))] or 0
        -- 0x000396b4 BEQ
        if S.R14 == S.R0 then S.pc = 0x396dc else S.pc = 0x396b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x396b0] = 2

EsoDoom.AotBlocks[0x396b8] = function(S)
        -- 0x000396b8 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000396bc SW
        S.mem[(S.R8 + (60))] = S.R14
        -- 0x000396c0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x396dc else S.pc = 0x396c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x396b8] = 3

EsoDoom.AotBlocks[0x396c4] = function(S)
        -- 0x000396c4 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x000396c8 LUI
        S.R13 = 0xfffc0000
        -- 0x000396cc ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000396d0 LW
        S.R14 = S.mem[(S.R12 + (104))] or 0
        -- 0x000396d4 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x000396d8 SW
        S.mem[(S.R12 + (104))] = S.R14
        -- 0x000396dc LW
        S.R14 = S.mem[(S.R8 + (72))] or 0
        -- 0x000396e0 BEQ
        if S.R14 == S.R0 then S.pc = 0x396ec else S.pc = 0x396e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x396c4] = 8

EsoDoom.AotBlocks[0x396dc] = function(S)
        -- 0x000396dc LW
        S.R14 = S.mem[(S.R8 + (72))] or 0
        -- 0x000396e0 BEQ
        if S.R14 == S.R0 then S.pc = 0x396ec else S.pc = 0x396e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x396dc] = 2

EsoDoom.AotBlocks[0x396e4] = function(S)
        -- 0x000396e4 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000396e8 SW
        S.mem[(S.R8 + (72))] = S.R14
        -- 0x000396ec LW
        S.R14 = S.mem[(S.R8 + (64))] or 0
        -- 0x000396f0 BEQ
        if S.R14 == S.R0 then S.pc = 0x396fc else S.pc = 0x396f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x396e4] = 4

EsoDoom.AotBlocks[0x396ec] = function(S)
        -- 0x000396ec LW
        S.R14 = S.mem[(S.R8 + (64))] or 0
        -- 0x000396f0 BEQ
        if S.R14 == S.R0 then S.pc = 0x396fc else S.pc = 0x396f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x396ec] = 2

EsoDoom.AotBlocks[0x396f4] = function(S)
        -- 0x000396f4 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000396f8 SW
        S.mem[(S.R8 + (64))] = S.R14
        -- 0x000396fc LW
        S.R14 = S.mem[(S.R8 + (228))] or 0
        -- 0x00039700 BEQ
        if S.R14 == S.R0 then S.pc = 0x3970c else S.pc = 0x39704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x396f4] = 4

EsoDoom.AotBlocks[0x396fc] = function(S)
        -- 0x000396fc LW
        S.R14 = S.mem[(S.R8 + (228))] or 0
        -- 0x00039700 BEQ
        if S.R14 == S.R0 then S.pc = 0x3970c else S.pc = 0x39704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x396fc] = 2

EsoDoom.AotBlocks[0x39704] = function(S)
        -- 0x00039704 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00039708 SW
        S.mem[(S.R8 + (228))] = S.R14
        -- 0x0003970c LW
        S.R14 = S.mem[(S.R8 + (232))] or 0
        -- 0x00039710 BEQ
        if S.R14 == S.R0 then S.pc = 0x3971c else S.pc = 0x39714 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39704] = 4

EsoDoom.AotBlocks[0x3970c] = function(S)
        -- 0x0003970c LW
        S.R14 = S.mem[(S.R8 + (232))] or 0
        -- 0x00039710 BEQ
        if S.R14 == S.R0 then S.pc = 0x3971c else S.pc = 0x39714 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3970c] = 2

EsoDoom.AotBlocks[0x39714] = function(S)
        -- 0x00039714 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00039718 SW
        S.mem[(S.R8 + (232))] = S.R14
        -- 0x0003971c BEQ
        if S.R15 == S.R0 then S.pc = 0x39778 else S.pc = 0x39720 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39714] = 3

EsoDoom.AotBlocks[0x3971c] = function(S)
        -- 0x0003971c BEQ
        if S.R15 == S.R0 then S.pc = 0x39778 else S.pc = 0x39720 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3971c] = 1

EsoDoom.AotBlocks[0x39720] = function(S)
        -- 0x00039720 ADDI
        S.R14 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x00039724 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39754 else S.pc = 0x39728 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39720] = 2

EsoDoom.AotBlocks[0x39728] = function(S)
        -- 0x00039728 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0003972c BNE
        if S.R15 ~= S.R0 then S.pc = 0x39754 else S.pc = 0x39730 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39728] = 2

EsoDoom.AotBlocks[0x39730] = function(S)
        -- 0x00039730 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039734 SW
        S.mem[(S.R8 + (244))] = S.R0
        -- 0x00039738 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003973c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039740 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39730] = 5

EsoDoom.AotBlocks[0x39744] = function(S)
        -- 0x00039744 LUI
        S.R13 = 0xfffff000
        -- 0x00039748 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0003974c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x00039750 JAL
        S.pc = 0x395d4
        return
end
EsoDoom.AotBlockInsnCounts[0x39744] = 4

EsoDoom.AotBlocks[0x39754] = function(S)
        -- 0x00039754 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00039758 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003975c SW
        S.mem[(S.R8 + (244))] = S.R15
        -- 0x00039760 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039764 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039768 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39754] = 6

EsoDoom.AotBlocks[0x3976c] = function(S)
        -- 0x0003976c SB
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
        -- 0x00039770 SW
        S.mem[(S.R8 + (200))] = S.R0
        -- 0x00039774 JAL
        S.pc = 0x39688
        return
end
EsoDoom.AotBlockInsnCounts[0x3976c] = 3

EsoDoom.AotBlocks[0x39770] = function(S)
        -- 0x00039770 SW
        S.mem[(S.R8 + (200))] = S.R0
        -- 0x00039774 JAL
        S.pc = 0x39688
        return
end
EsoDoom.AotBlockInsnCounts[0x39770] = 2

EsoDoom.AotBlocks[0x39778] = function(S)
        -- 0x00039778 LW
        S.R15 = S.mem[(S.R8 + (72))] or 0
        -- 0x0003977c BEQ
        if S.R15 == S.R0 then S.pc = 0x39730 else S.pc = 0x39780 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39778] = 2

EsoDoom.AotBlocks[0x39780] = function(S)
        -- 0x00039780 ADDI
        S.R14 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x00039784 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x397f0 else S.pc = 0x39788 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39780] = 2

EsoDoom.AotBlocks[0x39788] = function(S)
        -- 0x00039788 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003978c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039790 SW
        S.mem[(S.R8 + (244))] = S.R15
        -- 0x00039794 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039798 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003979c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39788] = 6

EsoDoom.AotBlocks[0x397a0] = function(S)
        -- 0x000397a0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000397a4 JAL
        S.R1 = 0x397a8
        S.pc = 0x362c0
        return
end
EsoDoom.AotBlockInsnCounts[0x397a0] = 2

EsoDoom.AotBlocks[0x397a8] = function(S)
        -- 0x000397a8 JAL
        S.pc = 0x39638
        return
end
EsoDoom.AotBlockInsnCounts[0x397a8] = 1

EsoDoom.AotBlocks[0x397ac] = function(S)
        -- 0x000397ac JAL
        S.R1 = 0x397b0
        S.pc = 0x39300
        return
end
EsoDoom.AotBlockInsnCounts[0x397ac] = 1

EsoDoom.AotBlocks[0x397b0] = function(S)
        -- 0x000397b0 JAL
        S.pc = 0x3961c
        return
end
EsoDoom.AotBlockInsnCounts[0x397b0] = 1

EsoDoom.AotBlocks[0x397b4] = function(S)
        -- 0x000397b4 LW
        S.R12 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000397b8 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000397bc BEQ
        if S.R12 == S.R14 then S.pc = 0x39824 else S.pc = 0x397c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x397b4] = 3

EsoDoom.AotBlocks[0x397c0] = function(S)
        -- 0x000397c0 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000397c4 ADD
        S.R14 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x000397c8 LW
        S.R14 = S.mem[(S.R14 + (128))] or 0
        -- 0x000397cc BEQ
        if S.R14 == S.R0 then S.pc = 0x3967c else S.pc = 0x397d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x397c0] = 4

EsoDoom.AotBlocks[0x397d0] = function(S)
        -- 0x000397d0 LW
        S.R14 = S.mem[(S.R8 + (120))] or 0
        -- 0x000397d4 BEQ
        if S.R14 == S.R15 then S.pc = 0x3967c else S.pc = 0x397d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x397d0] = 2

EsoDoom.AotBlocks[0x397d8] = function(S)
        -- 0x000397d8 ADDI
        S.R14 = BitAnd((S.R15 + (-5)), 0xFFFFFFFF)
        -- 0x000397dc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000397e0 BLTU
        if S.R11 < S.R14 then S.pc = 0x39678 else S.pc = 0x397e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x397d8] = 3

EsoDoom.AotBlocks[0x397e4] = function(S)
        -- 0x000397e4 BEQ
        if S.R12 == S.R0 then S.pc = 0x3967c else S.pc = 0x397e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x397e4] = 1

EsoDoom.AotBlocks[0x397e8] = function(S)
        -- 0x000397e8 SW
        S.mem[(S.R8 + (124))] = S.R15
        -- 0x000397ec JAL
        S.pc = 0x3967c
        return
end
EsoDoom.AotBlockInsnCounts[0x397e8] = 2

EsoDoom.AotBlocks[0x397f0] = function(S)
        -- 0x000397f0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x000397f4 BEQ
        if S.R15 == S.R0 then S.pc = 0x39730 else S.pc = 0x397f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x397f0] = 2

EsoDoom.AotBlocks[0x397f8] = function(S)
        -- 0x000397f8 JAL
        S.pc = 0x39788
        return
end
EsoDoom.AotBlockInsnCounts[0x397f8] = 1

EsoDoom.AotBlocks[0x397fc] = function(S)
        -- 0x000397fc LW
        S.R14 = S.mem[(S.R8 + (120))] or 0
        -- 0x00039800 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00039804 BNE
        if S.R14 ~= S.R15 then S.pc = 0x39678 else S.pc = 0x39808 end
        return
end
EsoDoom.AotBlockInsnCounts[0x397fc] = 3

EsoDoom.AotBlocks[0x39808] = function(S)
        -- 0x00039808 LW
        S.R15 = S.mem[(S.R8 + (56))] or 0
        -- 0x0003980c BEQ
        if S.R15 == S.R0 then S.pc = 0x3967c else S.pc = 0x39810 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39808] = 2

EsoDoom.AotBlocks[0x39810] = function(S)
        -- 0x00039810 LW
        S.R15 = S.mem[(S.R8 + (128))] or 0
        -- 0x00039814 BEQ
        if S.R15 == S.R0 then S.pc = 0x3967c else S.pc = 0x39818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39810] = 2

EsoDoom.AotBlocks[0x39818] = function(S)
        -- 0x00039818 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003981c SW
        S.mem[(S.R8 + (124))] = S.R15
        -- 0x00039820 JAL
        S.pc = 0x3967c
        return
end
EsoDoom.AotBlockInsnCounts[0x39818] = 3

EsoDoom.AotBlocks[0x39824] = function(S)
        -- 0x00039824 BNE
        if S.R15 ~= S.R12 then S.pc = 0x397c0 else S.pc = 0x39828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39824] = 1

EsoDoom.AotBlocks[0x39828] = function(S)
        -- 0x00039828 LW
        S.R14 = S.mem[(S.R8 + (160))] or 0
        -- 0x0003982c BEQ
        if S.R14 == S.R0 then S.pc = 0x39860 else S.pc = 0x39830 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39828] = 2

EsoDoom.AotBlocks[0x39830] = function(S)
        -- 0x00039830 LW
        S.R12 = S.mem[(S.R8 + (120))] or 0
        -- 0x00039834 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00039838 BEQ
        if S.R12 == S.R14 then S.pc = 0x39878 else S.pc = 0x3983c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39830] = 3

EsoDoom.AotBlocks[0x3983c] = function(S)
        -- 0x0003983c ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00039840 SW
        S.mem[(S.R8 + (124))] = S.R15
        -- 0x00039844 JAL
        S.pc = 0x3967c
        return
end
EsoDoom.AotBlockInsnCounts[0x3983c] = 3

EsoDoom.AotBlocks[0x39848] = function(S)
        -- 0x00039848 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003984c JAL
        S.R1 = 0x39850
        S.pc = 0x2844c
        return
end
EsoDoom.AotBlockInsnCounts[0x39848] = 2

EsoDoom.AotBlocks[0x39850] = function(S)
        -- 0x00039850 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00039854 SW
        S.mem[(S.R8 + (200))] = S.R15
        -- 0x00039858 JAL
        S.pc = 0x39688
        return
end
EsoDoom.AotBlockInsnCounts[0x39850] = 3

EsoDoom.AotBlocks[0x3985c] = function(S)
        -- 0x0003985c JAL
        S.pc = 0x394ac
        return
end
EsoDoom.AotBlockInsnCounts[0x3985c] = 1

EsoDoom.AotBlocks[0x39860] = function(S)
        -- 0x00039860 LW
        S.R14 = S.mem[(S.R8 + (136))] or 0
        -- 0x00039864 BEQ
        if S.R14 == S.R0 then S.pc = 0x3967c else S.pc = 0x39868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39860] = 2

EsoDoom.AotBlocks[0x39868] = function(S)
        -- 0x00039868 LW
        S.R14 = S.mem[(S.R8 + (120))] or 0
        -- 0x0003986c BEQ
        if S.R14 == S.R15 then S.pc = 0x3967c else S.pc = 0x39870 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39868] = 2

EsoDoom.AotBlocks[0x39870] = function(S)
        -- 0x00039870 SW
        S.mem[(S.R8 + (124))] = S.R15
        -- 0x00039874 JAL
        S.pc = 0x3967c
        return
end
EsoDoom.AotBlockInsnCounts[0x39870] = 2

EsoDoom.AotBlocks[0x39878] = function(S)
        -- 0x00039878 LW
        S.R14 = S.mem[(S.R8 + (136))] or 0
        -- 0x0003987c BEQ
        if S.R14 == S.R0 then S.pc = 0x3967c else S.pc = 0x39880 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39878] = 2

EsoDoom.AotBlocks[0x39880] = function(S)
        -- 0x00039880 SW
        S.mem[(S.R8 + (124))] = S.R15
        -- 0x00039884 JAL
        S.pc = 0x3967c
        return
end
EsoDoom.AotBlockInsnCounts[0x39880] = 2

EsoDoom.AotBlocks[0x39888] = function(S)
        -- 0x00039888 LUI
        S.R15 = 0x49a000
        -- 0x0003988c ADDI
        S.R15 = BitAnd((S.R15 + (1796)), 0xFFFFFFFF)
        -- 0x00039890 SW
        S.mem[(S.R3 + (-100))] = S.R15
        -- 0x00039894 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39888] = 4

EsoDoom.AotBlocks[0x39898] = function(S)
        -- 0x00039898 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003989c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000398a0 LUI
        S.R8 = 0x49a000
        -- 0x000398a4 ADDI
        S.R8 = BitAnd((S.R8 + (1540)), 0xFFFFFFFF)
        -- 0x000398a8 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x000398ac SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000398b0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x000398b4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000398b8 ADDI
        S.R14 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x000398bc ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000398c0 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000398c4 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x398d4 else S.pc = 0x398c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39898] = 12

EsoDoom.AotBlocks[0x398c8] = function(S)
        -- 0x000398c8 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x000398cc ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x000398d0 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x398c8 else S.pc = 0x398d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x398c8] = 3

EsoDoom.AotBlocks[0x398d4] = function(S)
        -- 0x000398d4 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x000398d8 BGE
        do local a = S.R9; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x398f4 else S.pc = 0x398dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x398d4] = 2

EsoDoom.AotBlocks[0x398dc] = function(S)
        -- 0x000398dc ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x000398e0 BLT
        do local a = S.R18; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39990 else S.pc = 0x398e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x398dc] = 2

EsoDoom.AotBlocks[0x398e4] = function(S)
        -- 0x000398e4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000398e8 JAL
        S.R1 = 0x398ec
        S.pc = 0x3dd58
        return
end
EsoDoom.AotBlockInsnCounts[0x398e4] = 2

EsoDoom.AotBlocks[0x398ec] = function(S)
        -- 0x000398ec LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x000398f0 SW
        S.mem[(S.R8 + (0))] = S.R9
        -- 0x000398f4 BGE
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39978 else S.pc = 0x398f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x398ec] = 3

EsoDoom.AotBlocks[0x398f4] = function(S)
        -- 0x000398f4 BGE
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39978 else S.pc = 0x398f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x398f4] = 1

EsoDoom.AotBlocks[0x398f8] = function(S)
        -- 0x000398f8 ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000398fc JAL
        S.pc = 0x39910
        return
end
EsoDoom.AotBlockInsnCounts[0x398f8] = 2

EsoDoom.AotBlocks[0x39900] = function(S)
        -- 0x00039900 JAL
        S.R1 = 0x39904
        S.pc = 0x3dd58
        return
end
EsoDoom.AotBlockInsnCounts[0x39900] = 1

EsoDoom.AotBlocks[0x39904] = function(S)
        -- 0x00039904 LW
        S.R15 = S.mem[(S.R9 + (12))] or 0
        -- 0x00039908 ADDI
        S.R9 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x0003990c BGE
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3992c else S.pc = 0x39910 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39904] = 3

EsoDoom.AotBlocks[0x39910] = function(S)
        -- 0x00039910 LW
        S.R11 = S.mem[(S.R9 + (8))] or 0
        -- 0x00039914 ADDI
        S.R10 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00039918 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0003991c BGE
        do local a = S.R18; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39900 else S.pc = 0x39920 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39910] = 4

EsoDoom.AotBlocks[0x39920] = function(S)
        -- 0x00039920 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00039924 JAL
        S.R1 = 0x39928
        S.pc = 0x3dd58
        return
end
EsoDoom.AotBlockInsnCounts[0x39920] = 2

EsoDoom.AotBlocks[0x39928] = function(S)
        -- 0x00039928 ADDI
        S.R15 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003992c SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x00039930 BEQ
        if S.R9 == S.R8 then S.pc = 0x39978 else S.pc = 0x39934 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39928] = 3

EsoDoom.AotBlocks[0x3992c] = function(S)
        -- 0x0003992c SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x00039930 BEQ
        if S.R9 == S.R8 then S.pc = 0x39978 else S.pc = 0x39934 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3992c] = 2

EsoDoom.AotBlocks[0x39934] = function(S)
        -- 0x00039934 LW
        S.R11 = S.mem[(S.R3 + (-104))] or 0
        -- 0x00039938 BEQ
        if S.R9 == S.R11 then S.pc = 0x39970 else S.pc = 0x3993c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39934] = 2

EsoDoom.AotBlocks[0x3993c] = function(S)
        -- 0x0003993c SUB
        S.R12 = BitAnd((S.R11 - S.R9), 0xFFFFFFFF)
        -- 0x00039940 ADD
        S.R12 = BitAnd((S.R8 + S.R12), 0xFFFFFFFF)
        -- 0x00039944 ADDI
        S.R14 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x00039948 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003994c LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039950 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00039954 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00039958 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x0003995c LW
        S.R13 = S.mem[(S.R14 + (-4))] or 0
        -- 0x00039960 SW
        S.mem[(S.R15 + (4))] = S.R13
        -- 0x00039964 BNE
        if S.R12 ~= S.R15 then S.pc = 0x3994c else S.pc = 0x39968 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3993c] = 11

EsoDoom.AotBlocks[0x3994c] = function(S)
        -- 0x0003994c LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039950 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00039954 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00039958 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x0003995c LW
        S.R13 = S.mem[(S.R14 + (-4))] or 0
        -- 0x00039960 SW
        S.mem[(S.R15 + (4))] = S.R13
        -- 0x00039964 BNE
        if S.R12 ~= S.R15 then S.pc = 0x3994c else S.pc = 0x39968 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3994c] = 7

EsoDoom.AotBlocks[0x39968] = function(S)
        -- 0x00039968 ADD
        S.R8 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x0003996c SUB
        S.R8 = BitAnd((S.R8 - S.R9), 0xFFFFFFFF)
        -- 0x00039970 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00039974 SW
        S.mem[(S.R3 + (-104))] = S.R8
        -- 0x00039978 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003997c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039980 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039984 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00039988 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003998c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39968] = 10

EsoDoom.AotBlocks[0x39970] = function(S)
        -- 0x00039970 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00039974 SW
        S.mem[(S.R3 + (-104))] = S.R8
        -- 0x00039978 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003997c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039980 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039984 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00039988 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003998c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39970] = 8

EsoDoom.AotBlocks[0x39978] = function(S)
        -- 0x00039978 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003997c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039980 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039984 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00039988 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003998c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39978] = 6

EsoDoom.AotBlocks[0x39990] = function(S)
        -- 0x00039990 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00039994 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00039998 JAL
        S.R1 = 0x3999c
        S.pc = 0x3dd58
        return
end
EsoDoom.AotBlockInsnCounts[0x39990] = 3

EsoDoom.AotBlocks[0x3999c] = function(S)
        -- 0x0003999c LW
        S.R12 = S.mem[(S.R3 + (-104))] or 0
        -- 0x000399a0 ADDI
        S.R14 = BitAnd((S.R12 + (8)), 0xFFFFFFFF)
        -- 0x000399a4 SW
        S.mem[(S.R3 + (-104))] = S.R14
        -- 0x000399a8 BEQ
        if S.R12 == S.R8 then S.pc = 0x399bc else S.pc = 0x399ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x3999c] = 4

EsoDoom.AotBlocks[0x399ac] = function(S)
        -- 0x000399ac SUB
        S.R12 = BitAnd((S.R12 - S.R8), 0xFFFFFFFF)
        -- 0x000399b0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000399b4 ADDI
        S.R10 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x000399b8 JAL
        S.R1 = 0x399bc
        S.pc = 0x547a0
        return
end
EsoDoom.AotBlockInsnCounts[0x399ac] = 4

EsoDoom.AotBlocks[0x399bc] = function(S)
        -- 0x000399bc SW
        S.mem[(S.R8 + (0))] = S.R9
        -- 0x000399c0 SW
        S.mem[(S.R8 + (4))] = S.R18
        -- 0x000399c4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000399c8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000399cc LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000399d0 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x000399d4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000399d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x399bc] = 8

EsoDoom.AotBlocks[0x399dc] = function(S)
        -- 0x000399dc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000399e0 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000399e4 LUI
        S.R8 = 0x49a000
        -- 0x000399e8 ADDI
        S.R8 = BitAnd((S.R8 + (1540)), 0xFFFFFFFF)
        -- 0x000399ec LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x000399f0 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000399f4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000399f8 ADDI
        S.R14 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x000399fc ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00039a00 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39a10 else S.pc = 0x39a04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x399dc] = 10

EsoDoom.AotBlocks[0x39a04] = function(S)
        -- 0x00039a04 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00039a08 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00039a0c BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39a04 else S.pc = 0x39a10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39a04] = 3

EsoDoom.AotBlocks[0x39a10] = function(S)
        -- 0x00039a10 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x00039a14 BGE
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39a28 else S.pc = 0x39a18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39a10] = 2

EsoDoom.AotBlocks[0x39a18] = function(S)
        -- 0x00039a18 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00039a1c BLT
        do local a = S.R9; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39a60 else S.pc = 0x39a20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39a18] = 2

EsoDoom.AotBlocks[0x39a20] = function(S)
        -- 0x00039a20 JAL
        S.R1 = 0x39a24
        S.pc = 0x3dd58
        return
end
EsoDoom.AotBlockInsnCounts[0x39a20] = 1

EsoDoom.AotBlocks[0x39a24] = function(S)
        -- 0x00039a24 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x00039a28 BGE
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39a4c else S.pc = 0x39a2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39a24] = 2

EsoDoom.AotBlocks[0x39a28] = function(S)
        -- 0x00039a28 BGE
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39a4c else S.pc = 0x39a2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39a28] = 1

EsoDoom.AotBlocks[0x39a2c] = function(S)
        -- 0x00039a2c LW
        S.R11 = S.mem[(S.R8 + (8))] or 0
        -- 0x00039a30 ADDI
        S.R10 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00039a34 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00039a38 BLT
        do local a = S.R9; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39a60 else S.pc = 0x39a3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39a2c] = 4

EsoDoom.AotBlocks[0x39a3c] = function(S)
        -- 0x00039a3c JAL
        S.R1 = 0x39a40
        S.pc = 0x3dd58
        return
end
EsoDoom.AotBlockInsnCounts[0x39a3c] = 1

EsoDoom.AotBlocks[0x39a40] = function(S)
        -- 0x00039a40 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00039a44 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00039a48 BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39a2c else S.pc = 0x39a4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39a40] = 3

EsoDoom.AotBlocks[0x39a4c] = function(S)
        -- 0x00039a4c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039a50 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039a54 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039a58 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039a5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39a4c] = 5

EsoDoom.AotBlocks[0x39a60] = function(S)
        -- 0x00039a60 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039a64 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039a68 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00039a6c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039a70 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039a74 JAL
        S.pc = 0x3dd58
        return
end
EsoDoom.AotBlockInsnCounts[0x39a60] = 6

EsoDoom.AotBlocks[0x39a78] = function(S)
        -- 0x00039a78 LW
        S.R16 = S.mem[(S.R3 + (116))] or 0
        -- 0x00039a7c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00039a80 LUI
        S.R15 = 0x49a000
        -- 0x00039a84 LUI
        S.R13 = 0x80000000
        -- 0x00039a88 LUI
        S.R14 = 0x49a000
        -- 0x00039a8c LUI
        S.R12 = 0x80000000
        -- 0x00039a90 ADDI
        S.R15 = BitAnd((S.R15 + (1540)), 0xFFFFFFFF)
        -- 0x00039a94 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00039a98 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00039a9c ADDI
        S.R14 = BitAnd((S.R14 + (1556)), 0xFFFFFFFF)
        -- 0x00039aa0 SW
        S.mem[(S.R15 + (8))] = S.R16
        -- 0x00039aa4 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x00039aa8 SW
        S.mem[(S.R15 + (4))] = S.R10
        -- 0x00039aac SW
        S.mem[(S.R15 + (12))] = S.R13
        -- 0x00039ab0 SW
        S.mem[(S.R3 + (-104))] = S.R14
        -- 0x00039ab4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39a78] = 16

EsoDoom.AotBlocks[0x39ab8] = function(S)
        -- 0x00039ab8 LW
        S.R14 = S.mem[(S.R10 + (8))] or 0
        -- 0x00039abc LW
        S.R15 = S.mem[(S.R3 + (188))] or 0
        -- 0x00039ac0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39c04 else S.pc = 0x39ac4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39ab8] = 3

EsoDoom.AotBlocks[0x39ac4] = function(S)
        -- 0x00039ac4 LW
        S.R15 = S.mem[(S.R3 + (184))] or 0
        -- 0x00039ac8 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00039acc BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39c44 else S.pc = 0x39ad0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39ac4] = 3

EsoDoom.AotBlocks[0x39ad0] = function(S)
        -- 0x00039ad0 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00039ad4 LUI
        S.R14 = 0x490000
        -- 0x00039ad8 SLLI
        S.R13 = BitAnd((S.R13 * 16), 0xFFFFFFFF)
        -- 0x00039adc ADDI
        S.R14 = BitAnd((S.R14 + (908)), 0xFFFFFFFF)
        -- 0x00039ae0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00039ae4 LW
        S.R11 = S.mem[(S.R14 + (4))] or 0
        -- 0x00039ae8 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039aec LW
        S.R13 = S.mem[(S.R14 + (8))] or 0
        -- 0x00039af0 LW
        S.R16 = S.mem[(S.R14 + (12))] or 0
        -- 0x00039af4 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00039af8 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00039afc ADD
        S.R14 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00039b00 ADD
        S.R11 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00039b04 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00039b08 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00039b0c LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039b10 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00039b14 SLLI
        S.R13 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00039b18 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00039b1c ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00039b20 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00039b24 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00039b28 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00039b2c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00039b30 LW
        S.R8 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039b34 LW
        S.R9 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039b38 JAL
        S.R1 = 0x39b3c
        S.pc = 0x3bfc0
        return
end
EsoDoom.AotBlockInsnCounts[0x39ad0] = 27

EsoDoom.AotBlocks[0x39ad4] = function(S)
        -- 0x00039ad4 LUI
        S.R14 = 0x490000
        -- 0x00039ad8 SLLI
        S.R13 = BitAnd((S.R13 * 16), 0xFFFFFFFF)
        -- 0x00039adc ADDI
        S.R14 = BitAnd((S.R14 + (908)), 0xFFFFFFFF)
        -- 0x00039ae0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00039ae4 LW
        S.R11 = S.mem[(S.R14 + (4))] or 0
        -- 0x00039ae8 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039aec LW
        S.R13 = S.mem[(S.R14 + (8))] or 0
        -- 0x00039af0 LW
        S.R16 = S.mem[(S.R14 + (12))] or 0
        -- 0x00039af4 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00039af8 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00039afc ADD
        S.R14 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00039b00 ADD
        S.R11 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00039b04 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00039b08 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00039b0c LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039b10 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00039b14 SLLI
        S.R13 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00039b18 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00039b1c ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00039b20 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00039b24 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00039b28 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00039b2c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00039b30 LW
        S.R8 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039b34 LW
        S.R9 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039b38 JAL
        S.R1 = 0x39b3c
        S.pc = 0x3bfc0
        return
end
EsoDoom.AotBlockInsnCounts[0x39ad4] = 26

EsoDoom.AotBlocks[0x39b3c] = function(S)
        -- 0x00039b3c LW
        S.R13 = S.mem[(S.R3 + (176))] or 0
        -- 0x00039b40 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00039b44 SUB
        S.R15 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x00039b48 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00039b4c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00039b50 JAL
        S.R1 = 0x39b54
        S.pc = 0x3bfc0
        return
end
EsoDoom.AotBlockInsnCounts[0x39b3c] = 6

EsoDoom.AotBlocks[0x39b54] = function(S)
        -- 0x00039b54 LW
        S.R17 = S.mem[(S.R3 + (176))] or 0
        -- 0x00039b58 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039b5c SUB
        S.R14 = BitAnd((S.R17 - S.R10), 0xFFFFFFFF)
        -- 0x00039b60 ADD
        S.R11 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00039b64 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39c6c else S.pc = 0x39b68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39b54] = 5

EsoDoom.AotBlocks[0x39b68] = function(S)
        -- 0x00039b68 LW
        S.R13 = S.mem[(S.R3 + (156))] or 0
        -- 0x00039b6c ADD
        S.R16 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00039b70 SLLI
        S.R12 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00039b74 BGEU
        if S.R12 >= S.R16 then S.pc = 0x39b84 else S.pc = 0x39b78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39b68] = 4

EsoDoom.AotBlocks[0x39b78] = function(S)
        -- 0x00039b78 SUB
        S.R16 = BitAnd((S.R16 - S.R12), 0xFFFFFFFF)
        -- 0x00039b7c BGEU
        if S.R16 >= S.R11 then S.pc = 0x39c54 else S.pc = 0x39b80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39b78] = 2

EsoDoom.AotBlocks[0x39b80] = function(S)
        -- 0x00039b80 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00039b84 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00039b88 BLTU
        if S.R12 < S.R14 then S.pc = 0x39c84 else S.pc = 0x39b8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39b80] = 3

EsoDoom.AotBlocks[0x39b84] = function(S)
        -- 0x00039b84 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00039b88 BLTU
        if S.R12 < S.R14 then S.pc = 0x39c84 else S.pc = 0x39b8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39b84] = 2

EsoDoom.AotBlocks[0x39b8c] = function(S)
        -- 0x00039b8c SUB
        S.R14 = BitAnd((S.R10 - S.R17), 0xFFFFFFFF)
        -- 0x00039b90 LUI
        S.R13 = 0x40000000
        -- 0x00039b94 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00039b98 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00039b9c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00039ba0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 19), 0xFFFFFFFF)
        -- 0x00039ba4 LUI
        S.R13 = 0x4a2000
        -- 0x00039ba8 ADDI
        S.R13 = BitAnd((S.R13 + (1864)), 0xFFFFFFFF)
        -- 0x00039bac SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00039bb0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00039bb4 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00039bb8 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00039bbc LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039bc0 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00039bc4 BEQ
        if S.R12 == S.R13 then S.pc = 0x39c54 else S.pc = 0x39bc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39b8c] = 15

EsoDoom.AotBlocks[0x39b90] = function(S)
        -- 0x00039b90 LUI
        S.R13 = 0x40000000
        -- 0x00039b94 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00039b98 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00039b9c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00039ba0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 19), 0xFFFFFFFF)
        -- 0x00039ba4 LUI
        S.R13 = 0x4a2000
        -- 0x00039ba8 ADDI
        S.R13 = BitAnd((S.R13 + (1864)), 0xFFFFFFFF)
        -- 0x00039bac SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00039bb0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00039bb4 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00039bb8 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00039bbc LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039bc0 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00039bc4 BEQ
        if S.R12 == S.R13 then S.pc = 0x39c54 else S.pc = 0x39bc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39b90] = 14

EsoDoom.AotBlocks[0x39bc8] = function(S)
        -- 0x00039bc8 LUI
        S.R15 = 0x49a000
        -- 0x00039bcc ADDI
        S.R15 = BitAnd((S.R15 + (1540)), 0xFFFFFFFF)
        -- 0x00039bd0 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00039bd4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00039bd8 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39be8 else S.pc = 0x39bdc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39bc8] = 5

EsoDoom.AotBlocks[0x39bdc] = function(S)
        -- 0x00039bdc LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x00039be0 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00039be4 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39bdc else S.pc = 0x39be8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39bdc] = 3

EsoDoom.AotBlocks[0x39be8] = function(S)
        -- 0x00039be8 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039bec LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00039bf0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00039bf4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00039bf8 SLT
        do local a = S.R12; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x00039bfc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00039c00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39be8] = 7

EsoDoom.AotBlocks[0x39c04] = function(S)
        -- 0x00039c04 LW
        S.R14 = S.mem[(S.R10 + (12))] or 0
        -- 0x00039c08 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39c28 else S.pc = 0x39c0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39c04] = 2

EsoDoom.AotBlocks[0x39c0c] = function(S)
        -- 0x00039c0c LW
        S.R15 = S.mem[(S.R3 + (184))] or 0
        -- 0x00039c10 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00039c14 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39c9c else S.pc = 0x39c18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39c0c] = 3

EsoDoom.AotBlocks[0x39c18] = function(S)
        -- 0x00039c18 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x00039c1c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39cac else S.pc = 0x39c20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39c18] = 2

EsoDoom.AotBlocks[0x39c20] = function(S)
        -- 0x00039c20 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00039c24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39c20] = 2

EsoDoom.AotBlocks[0x39c28] = function(S)
        -- 0x00039c28 LW
        S.R15 = S.mem[(S.R3 + (184))] or 0
        -- 0x00039c2c LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00039c30 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39ca4 else S.pc = 0x39c34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39c28] = 3

EsoDoom.AotBlocks[0x39c34] = function(S)
        -- 0x00039c34 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x00039c38 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39cb4 else S.pc = 0x39c3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39c34] = 2

EsoDoom.AotBlocks[0x39c3c] = function(S)
        -- 0x00039c3c ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00039c40 JAL
        S.pc = 0x39ad4
        return
end
EsoDoom.AotBlockInsnCounts[0x39c3c] = 2

EsoDoom.AotBlocks[0x39c44] = function(S)
        -- 0x00039c44 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x00039c48 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39c94 else S.pc = 0x39c4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39c44] = 2

EsoDoom.AotBlocks[0x39c4c] = function(S)
        -- 0x00039c4c ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00039c50 JAL
        S.pc = 0x39ad4
        return
end
EsoDoom.AotBlockInsnCounts[0x39c4c] = 2

EsoDoom.AotBlocks[0x39c54] = function(S)
        -- 0x00039c54 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00039c58 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00039c5c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00039c60 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00039c64 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00039c68 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39c54] = 6

EsoDoom.AotBlocks[0x39c6c] = function(S)
        -- 0x00039c6c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00039c70 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00039c74 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00039c78 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00039c7c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00039c80 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39c6c] = 6

EsoDoom.AotBlocks[0x39c84] = function(S)
        -- 0x00039c84 SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00039c88 BGEU
        if S.R14 >= S.R11 then S.pc = 0x39c54 else S.pc = 0x39c8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39c84] = 2

EsoDoom.AotBlocks[0x39c8c] = function(S)
        -- 0x00039c8c SUB
        S.R14 = BitAnd((S.R0 - S.R13), 0xFFFFFFFF)
        -- 0x00039c90 JAL
        S.pc = 0x39b90
        return
end
EsoDoom.AotBlockInsnCounts[0x39c8c] = 2

EsoDoom.AotBlocks[0x39c94] = function(S)
        -- 0x00039c94 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00039c98 JAL
        S.pc = 0x39ad4
        return
end
EsoDoom.AotBlockInsnCounts[0x39c94] = 2

EsoDoom.AotBlocks[0x39c9c] = function(S)
        -- 0x00039c9c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00039ca0 JAL
        S.pc = 0x39ad4
        return
end
EsoDoom.AotBlockInsnCounts[0x39c9c] = 2

EsoDoom.AotBlocks[0x39ca4] = function(S)
        -- 0x00039ca4 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00039ca8 JAL
        S.pc = 0x39ad4
        return
end
EsoDoom.AotBlockInsnCounts[0x39ca4] = 2

EsoDoom.AotBlocks[0x39cac] = function(S)
        -- 0x00039cac ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00039cb0 JAL
        S.pc = 0x39ad4
        return
end
EsoDoom.AotBlockInsnCounts[0x39cac] = 2

EsoDoom.AotBlocks[0x39cb4] = function(S)
        -- 0x00039cb4 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00039cb8 JAL
        S.pc = 0x39ad4
        return
end
EsoDoom.AotBlockInsnCounts[0x39cb4] = 2

EsoDoom.AotBlocks[0x39cbc] = function(S)
        -- 0x00039cbc LW
        S.R15 = S.mem[(S.R3 + (-200))] or 0
        -- 0x00039cc0 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00039cc4 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00039cc8 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039ccc ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00039cd0 LW
        S.R14 = S.mem[(S.R3 + (192))] or 0
        -- 0x00039cd4 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00039cd8 LW
        S.R16 = S.mem[(S.R10 + (0))] or 0
        -- 0x00039cdc LW
        S.R13 = S.mem[(S.R3 + (180))] or 0
        -- 0x00039ce0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00039ce4 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00039ce8 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00039cec SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00039cf0 SW
        S.mem[(S.R2 + (0))] = S.R26
        -- 0x00039cf4 SW
        S.mem[(S.R3 + (192))] = S.R14
        -- 0x00039cf8 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00039cfc SW
        S.mem[(S.R3 + (-92))] = S.R10
        -- 0x00039d00 LH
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
        -- 0x00039d04 LH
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
        -- 0x00039d08 LW
        S.R25 = S.mem[(S.R3 + (-184))] or 0
        -- 0x00039d0c BLT
        do local a = S.R16; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39edc else S.pc = 0x39d10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39cbc] = 21

EsoDoom.AotBlocks[0x39d10] = function(S)
        -- 0x00039d10 SW
        S.mem[(S.R3 + (252))] = S.R0
        -- 0x00039d14 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x00039d18 LH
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
        -- 0x00039d1c BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39d30 else S.pc = 0x39d20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39d10] = 4

EsoDoom.AotBlocks[0x39d14] = function(S)
        -- 0x00039d14 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x00039d18 LH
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
        -- 0x00039d1c BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39d30 else S.pc = 0x39d20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39d14] = 3

EsoDoom.AotBlocks[0x39d20] = function(S)
        -- 0x00039d20 LW
        S.R14 = S.mem[(S.R3 + (400))] or 0
        -- 0x00039d24 BEQ
        if S.R14 == S.R11 then S.pc = 0x39d30 else S.pc = 0x39d28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39d20] = 2

EsoDoom.AotBlocks[0x39d28] = function(S)
        -- 0x00039d28 SW
        S.mem[(S.R3 + (248))] = S.R0
        -- 0x00039d2c JAL
        S.pc = 0x39d44
        return
end
EsoDoom.AotBlockInsnCounts[0x39d28] = 2

EsoDoom.AotBlocks[0x39d30] = function(S)
        -- 0x00039d30 LH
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
        -- 0x00039d34 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00039d38 JAL
        S.R1 = 0x39d3c
        S.pc = 0x3d1cc
        return
end
EsoDoom.AotBlockInsnCounts[0x39d30] = 3

EsoDoom.AotBlocks[0x39d3c] = function(S)
        -- 0x00039d3c SW
        S.mem[(S.R3 + (248))] = S.R10
        -- 0x00039d40 LW
        S.R10 = S.mem[(S.R3 + (-92))] or 0
        -- 0x00039d44 JAL
        S.R1 = 0x39d48
        S.pc = 0x3f2b0
        return
end
EsoDoom.AotBlockInsnCounts[0x39d3c] = 3

EsoDoom.AotBlocks[0x39d44] = function(S)
        -- 0x00039d44 JAL
        S.R1 = 0x39d48
        S.pc = 0x3f2b0
        return
end
EsoDoom.AotBlockInsnCounts[0x39d44] = 1

EsoDoom.AotBlocks[0x39d48] = function(S)
        -- 0x00039d48 BEQ
        if S.R26 == S.R0 then S.pc = 0x39e68 else S.pc = 0x39d4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39d48] = 1

EsoDoom.AotBlocks[0x39d4c] = function(S)
        -- 0x00039d4c SLLI
        S.R8 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00039d50 LUI
        S.R9 = 0x4a2000
        -- 0x00039d54 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00039d58 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00039d5c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00039d60 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00039d64 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00039d68 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00039d6c ADD
        S.R25 = BitAnd((S.R25 + S.R8), 0xFFFFFFFF)
        -- 0x00039d70 ADDI
        S.R9 = BitAnd((S.R9 + (1864)), 0xFFFFFFFF)
        -- 0x00039d74 LUI
        S.R18 = 0x40000000
        -- 0x00039d78 LW
        S.R15 = S.mem[(S.R25 + (0))] or 0
        -- 0x00039d7c SW
        S.mem[(S.R3 + (-80))] = S.R25
        -- 0x00039d80 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x00039d84 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039d88 JAL
        S.R1 = 0x39d8c
        S.pc = 0x3bfc0
        return
end
EsoDoom.AotBlockInsnCounts[0x39d4c] = 16

EsoDoom.AotBlocks[0x39d78] = function(S)
        -- 0x00039d78 LW
        S.R15 = S.mem[(S.R25 + (0))] or 0
        -- 0x00039d7c SW
        S.mem[(S.R3 + (-80))] = S.R25
        -- 0x00039d80 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x00039d84 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039d88 JAL
        S.R1 = 0x39d8c
        S.pc = 0x3bfc0
        return
end
EsoDoom.AotBlockInsnCounts[0x39d78] = 5

EsoDoom.AotBlocks[0x39d8c] = function(S)
        -- 0x00039d8c LW
        S.R15 = S.mem[(S.R25 + (4))] or 0
        -- 0x00039d90 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00039d94 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x00039d98 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039d9c JAL
        S.R1 = 0x39da0
        S.pc = 0x3bfc0
        return
end
EsoDoom.AotBlockInsnCounts[0x39d8c] = 5

EsoDoom.AotBlocks[0x39da0] = function(S)
        -- 0x00039da0 SUB
        S.R12 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00039da4 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39e44 else S.pc = 0x39da8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39da0] = 2

EsoDoom.AotBlocks[0x39da8] = function(S)
        -- 0x00039da8 LW
        S.R11 = S.mem[(S.R3 + (176))] or 0
        -- 0x00039dac LW
        S.R14 = S.mem[(S.R3 + (156))] or 0
        -- 0x00039db0 SW
        S.mem[(S.R3 + (356))] = S.R8
        -- 0x00039db4 SUB
        S.R8 = BitAnd((S.R8 - S.R11), 0xFFFFFFFF)
        -- 0x00039db8 ADD
        S.R15 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x00039dbc SLLI
        S.R13 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00039dc0 BGEU
        if S.R13 >= S.R15 then S.pc = 0x39dd0 else S.pc = 0x39dc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39da8] = 7

EsoDoom.AotBlocks[0x39dc4] = function(S)
        -- 0x00039dc4 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00039dc8 BGEU
        if S.R15 >= S.R12 then S.pc = 0x39e44 else S.pc = 0x39dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x39dc4] = 2

EsoDoom.AotBlocks[0x39dcc] = function(S)
        -- 0x00039dcc ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00039dd0 ADD
        S.R15 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00039dd4 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00039dd8 BLTU
        if S.R13 < S.R15 then S.pc = 0x39e88 else S.pc = 0x39ddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x39dcc] = 4

EsoDoom.AotBlocks[0x39dd0] = function(S)
        -- 0x00039dd0 ADD
        S.R15 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00039dd4 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00039dd8 BLTU
        if S.R13 < S.R15 then S.pc = 0x39e88 else S.pc = 0x39ddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x39dd0] = 3

EsoDoom.AotBlocks[0x39ddc] = function(S)
        -- 0x00039ddc SUB
        S.R15 = BitAnd((S.R10 - S.R11), 0xFFFFFFFF)
        -- 0x00039de0 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00039de4 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00039de8 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 19), 0xFFFFFFFF)
        -- 0x00039dec SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00039df0 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00039df4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00039df8 ADD
        S.R8 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x00039dfc ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00039e00 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00039e04 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039e08 BEQ
        if S.R10 == S.R11 then S.pc = 0x39e44 else S.pc = 0x39e0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39ddc] = 12

EsoDoom.AotBlocks[0x39de0] = function(S)
        -- 0x00039de0 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00039de4 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00039de8 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 19), 0xFFFFFFFF)
        -- 0x00039dec SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00039df0 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00039df4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00039df8 ADD
        S.R8 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x00039dfc ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00039e00 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00039e04 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039e08 BEQ
        if S.R10 == S.R11 then S.pc = 0x39e44 else S.pc = 0x39e0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39de0] = 11

EsoDoom.AotBlocks[0x39e0c] = function(S)
        -- 0x00039e0c LW
        S.R15 = S.mem[(S.R25 + (28))] or 0
        -- 0x00039e10 SW
        S.mem[(S.R3 + (-96))] = S.R15
        -- 0x00039e14 BEQ
        if S.R15 == S.R0 then S.pc = 0x39e98 else S.pc = 0x39e18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39e0c] = 3

EsoDoom.AotBlocks[0x39e18] = function(S)
        -- 0x00039e18 LW
        S.R14 = S.mem[(S.R3 + (-92))] or 0
        -- 0x00039e1c LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x00039e20 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00039e24 BGE
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39e98 else S.pc = 0x39e28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39e18] = 4

EsoDoom.AotBlocks[0x39e28] = function(S)
        -- 0x00039e28 LW
        S.R17 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039e2c LW
        S.R16 = S.mem[(S.R14 + (4))] or 0
        -- 0x00039e30 BGE
        do local a = S.R17; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39e98 else S.pc = 0x39e34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39e28] = 3

EsoDoom.AotBlocks[0x39e34] = function(S)
        -- 0x00039e34 BNE
        if S.R13 ~= S.R16 then S.pc = 0x39e3c else S.pc = 0x39e38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39e34] = 1

EsoDoom.AotBlocks[0x39e38] = function(S)
        -- 0x00039e38 BEQ
        if S.R12 == S.R17 then S.pc = 0x39ea4 else S.pc = 0x39e3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39e38] = 1

EsoDoom.AotBlocks[0x39e3c] = function(S)
        -- 0x00039e3c ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00039e40 JAL
        S.R1 = 0x39e44
        S.pc = 0x399dc
        return
end
EsoDoom.AotBlockInsnCounts[0x39e3c] = 2

EsoDoom.AotBlocks[0x39e44] = function(S)
        -- 0x00039e44 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x00039e48 ADDI
        S.R25 = BitAnd((S.R25 + (32)), 0xFFFFFFFF)
        -- 0x00039e4c BNE
        if S.R26 ~= S.R0 then S.pc = 0x39d78 else S.pc = 0x39e50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39e44] = 3

EsoDoom.AotBlocks[0x39e50] = function(S)
        -- 0x00039e50 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00039e54 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00039e58 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00039e5c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00039e60 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00039e64 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039e68 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00039e6c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00039e70 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00039e74 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039e78 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039e7c LW
        S.R26 = S.mem[(S.R2 + (0))] or 0
        -- 0x00039e80 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00039e84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39e50] = 14

EsoDoom.AotBlocks[0x39e68] = function(S)
        -- 0x00039e68 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00039e6c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00039e70 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00039e74 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039e78 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039e7c LW
        S.R26 = S.mem[(S.R2 + (0))] or 0
        -- 0x00039e80 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00039e84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39e68] = 8

EsoDoom.AotBlocks[0x39e88] = function(S)
        -- 0x00039e88 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00039e8c BGEU
        if S.R15 >= S.R12 then S.pc = 0x39e44 else S.pc = 0x39e90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39e88] = 2

EsoDoom.AotBlocks[0x39e90] = function(S)
        -- 0x00039e90 SUB
        S.R15 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00039e94 JAL
        S.pc = 0x39de0
        return
end
EsoDoom.AotBlockInsnCounts[0x39e90] = 2

EsoDoom.AotBlocks[0x39e98] = function(S)
        -- 0x00039e98 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00039e9c JAL
        S.R1 = 0x39ea0
        S.pc = 0x39898
        return
end
EsoDoom.AotBlockInsnCounts[0x39e98] = 2

EsoDoom.AotBlocks[0x39ea0] = function(S)
        -- 0x00039ea0 JAL
        S.pc = 0x39e44
        return
end
EsoDoom.AotBlockInsnCounts[0x39ea0] = 1

EsoDoom.AotBlocks[0x39ea4] = function(S)
        -- 0x00039ea4 LH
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
        -- 0x00039ea8 LH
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
        -- 0x00039eac BNE
        if S.R12 ~= S.R13 then S.pc = 0x39e3c else S.pc = 0x39eb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39ea4] = 3

EsoDoom.AotBlocks[0x39eb0] = function(S)
        -- 0x00039eb0 LH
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
        -- 0x00039eb4 LH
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
        -- 0x00039eb8 BNE
        if S.R12 ~= S.R13 then S.pc = 0x39e3c else S.pc = 0x39ebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x39eb0] = 3

EsoDoom.AotBlocks[0x39ebc] = function(S)
        -- 0x00039ebc LH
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
        -- 0x00039ec0 LH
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
        -- 0x00039ec4 BNE
        if S.R13 ~= S.R15 then S.pc = 0x39e3c else S.pc = 0x39ec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39ebc] = 3

EsoDoom.AotBlocks[0x39ec8] = function(S)
        -- 0x00039ec8 LW
        S.R15 = S.mem[(S.R3 + (-80))] or 0
        -- 0x00039ecc LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x00039ed0 LH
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
        -- 0x00039ed4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x39e3c else S.pc = 0x39ed8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39ec8] = 4

EsoDoom.AotBlocks[0x39ed8] = function(S)
        -- 0x00039ed8 JAL
        S.pc = 0x39e44
        return
end
EsoDoom.AotBlockInsnCounts[0x39ed8] = 1

EsoDoom.AotBlocks[0x39edc] = function(S)
        -- 0x00039edc LH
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
        -- 0x00039ee0 LH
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
        -- 0x00039ee4 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00039ee8 JAL
        S.R1 = 0x39eec
        S.pc = 0x3d1cc
        return
end
EsoDoom.AotBlockInsnCounts[0x39edc] = 4

EsoDoom.AotBlocks[0x39eec] = function(S)
        -- 0x00039eec SW
        S.mem[(S.R3 + (252))] = S.R10
        -- 0x00039ef0 LW
        S.R13 = S.mem[(S.R3 + (180))] or 0
        -- 0x00039ef4 LW
        S.R10 = S.mem[(S.R3 + (-92))] or 0
        -- 0x00039ef8 JAL
        S.pc = 0x39d14
        return
end
EsoDoom.AotBlockInsnCounts[0x39eec] = 4

EsoDoom.AotBlocks[0x39efc] = function(S)
        -- 0x00039efc SLLI
        S.R15 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00039f00 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x39fb8 else S.pc = 0x39f04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39efc] = 2

EsoDoom.AotBlocks[0x39f04] = function(S)
        -- 0x00039f04 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00039f08 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00039f0c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00039f10 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00039f14 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00039f18 ADDI
        S.R15 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x00039f1c MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00039f20 LW
        S.R12 = S.mem[(S.R3 + (-208))] or 0
        -- 0x00039f24 LW
        S.R11 = S.mem[(S.R3 + (184))] or 0
        -- 0x00039f28 LW
        S.R10 = S.mem[(S.R3 + (188))] or 0
        -- 0x00039f2c ADD
        S.R8 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00039f30 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00039f34 JAL
        S.R1 = 0x39f38
        S.pc = 0x3be58
        return
end
EsoDoom.AotBlockInsnCounts[0x39f04] = 13

EsoDoom.AotBlocks[0x39f18] = function(S)
        -- 0x00039f18 ADDI
        S.R15 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x00039f1c MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00039f20 LW
        S.R12 = S.mem[(S.R3 + (-208))] or 0
        -- 0x00039f24 LW
        S.R11 = S.mem[(S.R3 + (184))] or 0
        -- 0x00039f28 LW
        S.R10 = S.mem[(S.R3 + (188))] or 0
        -- 0x00039f2c ADD
        S.R8 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00039f30 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00039f34 JAL
        S.R1 = 0x39f38
        S.pc = 0x3be58
        return
end
EsoDoom.AotBlockInsnCounts[0x39f18] = 8

EsoDoom.AotBlocks[0x39f38] = function(S)
        -- 0x00039f38 SLLI
        S.R15 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00039f3c ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00039f40 XORI
        S.R9 = BitAnd(EsoDoom.BitXor(S.R10, 0x1), 0xFFFFFFFF)
        -- 0x00039f44 LHU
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
        -- 0x00039f48 JAL
        S.R1 = 0x39f4c
        S.pc = 0x39efc
        return
end
EsoDoom.AotBlockInsnCounts[0x39f38] = 5

EsoDoom.AotBlocks[0x39f4c] = function(S)
        -- 0x00039f4c ADDI
        S.R10 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00039f50 SLLI
        S.R10 = BitAnd((S.R10 * 16), 0xFFFFFFFF)
        -- 0x00039f54 ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x00039f58 ADDI
        S.R9 = BitAnd((S.R9 + (24)), 0xFFFFFFFF)
        -- 0x00039f5c JAL
        S.R1 = 0x39f60
        S.pc = 0x39ab8
        return
end
EsoDoom.AotBlockInsnCounts[0x39f4c] = 5

EsoDoom.AotBlocks[0x39f60] = function(S)
        -- 0x00039f60 SLLI
        S.R9 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x00039f64 ADD
        S.R12 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x00039f68 BEQ
        if S.R10 == S.R0 then S.pc = 0x39fa0 else S.pc = 0x39f6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x39f60] = 3

EsoDoom.AotBlocks[0x39f6c] = function(S)
        -- 0x00039f6c LHU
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
        -- 0x00039f70 SLLI
        S.R15 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00039f74 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00039f78 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x39f18 else S.pc = 0x39f7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x39f6c] = 4

EsoDoom.AotBlocks[0x39f7c] = function(S)
        -- 0x00039f7c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039f80 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039f84 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039f88 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00039f8c LUI
        S.R15 = 0xffff8000
        -- 0x00039f90 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00039f94 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00039f98 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039f9c JAL
        S.pc = 0x39cbc
        return
end
EsoDoom.AotBlockInsnCounts[0x39f7c] = 9

EsoDoom.AotBlocks[0x39fa0] = function(S)
        -- 0x00039fa0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00039fa4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00039fa8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00039fac LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00039fb0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00039fb4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39fa0] = 6

EsoDoom.AotBlocks[0x39fb8] = function(S)
        -- 0x00039fb8 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00039fbc BNE
        if S.R10 ~= S.R15 then S.pc = 0x39fc8 else S.pc = 0x39fc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x39fb8] = 2

EsoDoom.AotBlocks[0x39fc0] = function(S)
        -- 0x00039fc0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00039fc4 JAL
        S.pc = 0x39cbc
        return
end
EsoDoom.AotBlockInsnCounts[0x39fc0] = 2

EsoDoom.AotBlocks[0x39fc8] = function(S)
        -- 0x00039fc8 LUI
        S.R15 = 0xffff8000
        -- 0x00039fcc ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00039fd0 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00039fd4 JAL
        S.pc = 0x39cbc
        return
end
EsoDoom.AotBlockInsnCounts[0x39fc8] = 4

EsoDoom.AotBlocks[0x39fd8] = function(S)
        -- 0x00039fd8 LW
        S.R15 = S.mem[(S.R3 + (-28))] or 0
        -- 0x00039fdc ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00039fe0 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00039fe4 SLLI
        S.R8 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00039fe8 ADD
        S.R14 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x00039fec LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x00039ff0 LW
        S.R12 = S.mem[(S.R3 + (-40))] or 0
        -- 0x00039ff4 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x00039ff8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00039ffc LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003a000 ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x0003a004 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a008 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0003a00c SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0003a010 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003a014 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0003a018 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0003a01c JAL
        S.R1 = 0x3a020
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x39fd8] = 18

EsoDoom.AotBlocks[0x3a020] = function(S)
        -- 0x0003a020 LH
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
        -- 0x0003a024 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a028 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a1e8 else S.pc = 0x3a02c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a020] = 3

EsoDoom.AotBlocks[0x3a02c] = function(S)
        -- 0x0003a02c LW
        S.R14 = S.mem[(S.R3 + (-32))] or 0
        -- 0x0003a030 LW
        S.R15 = S.mem[(S.R3 + (-36))] or 0
        -- 0x0003a034 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003a038 ADD
        S.R14 = BitAnd((S.R14 + S.R8), 0xFFFFFFFF)
        -- 0x0003a03c ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003a040 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003a044 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a048 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0003a04c SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0003a050 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0003a054 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0003a058 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0003a05c SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0003a060 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0003a064 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0003a068 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0003a06c ADDI
        S.R20 = BitAnd((S.R13 + (24)), 0xFFFFFFFF)
        -- 0x0003a070 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0003a074 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003a078 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0003a07c ADDI
        S.R23 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0003a080 LW
        S.R10 = S.mem[(S.R20 + (4))] or 0
        -- 0x0003a084 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003a088 JAL
        S.R1 = 0x3a08c
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3a02c] = 24

EsoDoom.AotBlocks[0x3a080] = function(S)
        -- 0x0003a080 LW
        S.R10 = S.mem[(S.R20 + (4))] or 0
        -- 0x0003a084 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003a088 JAL
        S.R1 = 0x3a08c
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3a080] = 3

EsoDoom.AotBlocks[0x3a084] = function(S)
        -- 0x0003a084 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003a088 JAL
        S.R1 = 0x3a08c
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3a084] = 2

EsoDoom.AotBlocks[0x3a08c] = function(S)
        -- 0x0003a08c LH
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
        -- 0x0003a090 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a094 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003a098 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a0a0 else S.pc = 0x3a09c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a08c] = 4

EsoDoom.AotBlocks[0x3a09c] = function(S)
        -- 0x0003a09c ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a0a0 LBU
        do local a = S.R19 + (1); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a0a4 LBU
        do local a = S.R19 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a0a8 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003a0ac SLLI
        S.R9 = BitAnd((S.R9 * 256), 0xFFFFFFFF)
        -- 0x0003a0b0 OR
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, S.R12), 0xFFFFFFFF)
        -- 0x0003a0b4 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x0003a0b8 LH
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
        -- 0x0003a0bc SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x0003a0c0 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0003a0c4 BGE
        do local a = S.R14; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a0cc else S.pc = 0x3a0c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a09c] = 11

EsoDoom.AotBlocks[0x3a0a0] = function(S)
        -- 0x0003a0a0 LBU
        do local a = S.R19 + (1); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a0a4 LBU
        do local a = S.R19 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a0a8 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003a0ac SLLI
        S.R9 = BitAnd((S.R9 * 256), 0xFFFFFFFF)
        -- 0x0003a0b0 OR
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, S.R12), 0xFFFFFFFF)
        -- 0x0003a0b4 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x0003a0b8 LH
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
        -- 0x0003a0bc SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x0003a0c0 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0003a0c4 BGE
        do local a = S.R14; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a0cc else S.pc = 0x3a0c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a0a0] = 10

EsoDoom.AotBlocks[0x3a0c8] = function(S)
        -- 0x0003a0c8 ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003a0cc BGE
        do local a = S.R8; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a1a8 else S.pc = 0x3a0d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a0c8] = 2

EsoDoom.AotBlocks[0x3a0cc] = function(S)
        -- 0x0003a0cc BGE
        do local a = S.R8; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a1a8 else S.pc = 0x3a0d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a0cc] = 1

EsoDoom.AotBlocks[0x3a0d0] = function(S)
        -- 0x0003a0d0 SLLI
        S.R18 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x0003a0d4 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003a0d8 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0003a0dc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003a0e0 SLLI
        S.R9 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x0003a0e4 ADD
        S.R27 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x0003a0e8 ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0003a0ec ADD
        S.R18 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a0f0 JAL
        S.pc = 0x3a104
        return
end
EsoDoom.AotBlockInsnCounts[0x3a0d0] = 9

EsoDoom.AotBlocks[0x3a0f4] = function(S)
        -- 0x0003a0f4 ADDI
        S.R27 = BitAnd((S.R27 + (2)), 0xFFFFFFFF)
        -- 0x0003a0f8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003a0fc ADDI
        S.R18 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0003a100 BEQ
        if S.R9 == S.R27 then S.pc = 0x3a1a8 else S.pc = 0x3a104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a0f4] = 4

EsoDoom.AotBlocks[0x3a104] = function(S)
        -- 0x0003a104 LH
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
        -- 0x0003a108 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a0f4 else S.pc = 0x3a10c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a104] = 2

EsoDoom.AotBlocks[0x3a10c] = function(S)
        -- 0x0003a10c SLLI
        S.R15 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0003a110 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0003a114 LBU
        do local a = S.R15 + (9); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a118 LBU
        do local a = S.R15 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a11c LBU
        do local a = S.R15 + (10); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a120 LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a124 SLLI
        S.R12 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0003a128 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x0003a12c SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003a130 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0003a134 SLLI
        S.R25 = BitAnd((S.R25 * 16777216), 0xFFFFFFFF)
        -- 0x0003a138 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R15), 0xFFFFFFFF)
        -- 0x0003a13c ADD
        S.R25 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x0003a140 LBU
        do local a = S.R25 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a144 BEQ
        if S.R15 == S.R23 then S.pc = 0x3a0f4 else S.pc = 0x3a148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a10c] = 15

EsoDoom.AotBlocks[0x3a130] = function(S)
        -- 0x0003a130 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0003a134 SLLI
        S.R25 = BitAnd((S.R25 * 16777216), 0xFFFFFFFF)
        -- 0x0003a138 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R15), 0xFFFFFFFF)
        -- 0x0003a13c ADD
        S.R25 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x0003a140 LBU
        do local a = S.R25 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a144 BEQ
        if S.R15 == S.R23 then S.pc = 0x3a0f4 else S.pc = 0x3a148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a130] = 6

EsoDoom.AotBlocks[0x3a148] = function(S)
        -- 0x0003a148 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003a14c LHU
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
        -- 0x0003a150 LH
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
        -- 0x0003a154 LH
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
        -- 0x0003a158 LBU
        do local a = S.R25 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a15c ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x0003a160 ADDI
        S.R11 = BitAnd((S.R25 + (3)), 0xFFFFFFFF)
        -- 0x0003a164 ADDI
        S.R28 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0003a168 ADD
        S.R14 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003a16c BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a178 else S.pc = 0x3a170 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a148] = 10

EsoDoom.AotBlocks[0x3a158] = function(S)
        -- 0x0003a158 LBU
        do local a = S.R25 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a15c ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x0003a160 ADDI
        S.R11 = BitAnd((S.R25 + (3)), 0xFFFFFFFF)
        -- 0x0003a164 ADDI
        S.R28 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0003a168 ADD
        S.R14 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003a16c BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a178 else S.pc = 0x3a170 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a158] = 6

EsoDoom.AotBlocks[0x3a170] = function(S)
        -- 0x0003a170 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003a174 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a178 ADD
        S.R10 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x0003a17c ADD
        S.R10 = BitAnd((S.R24 + S.R10), 0xFFFFFFFF)
        -- 0x0003a180 BGE
        do local a = S.R26; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a188 else S.pc = 0x3a184 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a170] = 5

EsoDoom.AotBlocks[0x3a178] = function(S)
        -- 0x0003a178 ADD
        S.R10 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x0003a17c ADD
        S.R10 = BitAnd((S.R24 + S.R10), 0xFFFFFFFF)
        -- 0x0003a180 BGE
        do local a = S.R26; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a188 else S.pc = 0x3a184 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a178] = 3

EsoDoom.AotBlocks[0x3a184] = function(S)
        -- 0x0003a184 SUB
        S.R12 = BitAnd((S.R26 - S.R15), 0xFFFFFFFF)
        -- 0x0003a188 BLT
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a214 else S.pc = 0x3a18c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a184] = 2

EsoDoom.AotBlocks[0x3a188] = function(S)
        -- 0x0003a188 BLT
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a214 else S.pc = 0x3a18c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a188] = 1

EsoDoom.AotBlocks[0x3a18c] = function(S)
        -- 0x0003a18c ADD
        S.R25 = BitAnd((S.R25 + S.R28), 0xFFFFFFFF)
        -- 0x0003a190 LBU
        do local a = S.R25 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a194 BNE
        if S.R15 ~= S.R23 then S.pc = 0x3a158 else S.pc = 0x3a198 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a18c] = 3

EsoDoom.AotBlocks[0x3a198] = function(S)
        -- 0x0003a198 ADDI
        S.R27 = BitAnd((S.R27 + (2)), 0xFFFFFFFF)
        -- 0x0003a19c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003a1a0 ADDI
        S.R18 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0003a1a4 BNE
        if S.R9 ~= S.R27 then S.pc = 0x3a104 else S.pc = 0x3a1a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a198] = 4

EsoDoom.AotBlocks[0x3a1a8] = function(S)
        -- 0x0003a1a8 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003a1ac LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003a1b0 ADDI
        S.R20 = BitAnd((S.R20 + (8)), 0xFFFFFFFF)
        -- 0x0003a1b4 LH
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
        -- 0x0003a1b8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003a1bc SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0003a1c0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a080 else S.pc = 0x3a1c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a1a8] = 7

EsoDoom.AotBlocks[0x3a1c4] = function(S)
        -- 0x0003a1c4 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003a1c8 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003a1cc LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003a1d0 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003a1d4 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003a1d8 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003a1dc LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003a1e0 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003a1e4 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003a1e8 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003a1ec LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003a1f0 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003a1f4 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0003a1f8 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003a1fc LUI
        S.R12 = 0x6a000
        -- 0x0003a200 ADDI
        S.R12 = BitAnd((S.R12 + (-1124)), 0xFFFFFFFF)
        -- 0x0003a204 ADDI
        S.R13 = BitAnd((S.R0 + (285)), 0xFFFFFFFF)
        -- 0x0003a208 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003a20c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003a210 JAL
        S.pc = 0x4b324
        return
end
EsoDoom.AotBlockInsnCounts[0x3a1c4] = 20

EsoDoom.AotBlocks[0x3a1e8] = function(S)
        -- 0x0003a1e8 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003a1ec LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003a1f0 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003a1f4 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0003a1f8 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003a1fc LUI
        S.R12 = 0x6a000
        -- 0x0003a200 ADDI
        S.R12 = BitAnd((S.R12 + (-1124)), 0xFFFFFFFF)
        -- 0x0003a204 ADDI
        S.R13 = BitAnd((S.R0 + (285)), 0xFFFFFFFF)
        -- 0x0003a208 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003a20c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003a210 JAL
        S.pc = 0x4b324
        return
end
EsoDoom.AotBlockInsnCounts[0x3a1e8] = 11

EsoDoom.AotBlocks[0x3a214] = function(S)
        -- 0x0003a214 JAL
        S.R1 = 0x3a218
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3a214] = 1

EsoDoom.AotBlocks[0x3a218] = function(S)
        -- 0x0003a218 LBU
        do local a = S.R25 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a21c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003a220 ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x0003a224 LBU
        do local a = S.R25 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a228 BNE
        if S.R15 ~= S.R23 then S.pc = 0x3a158 else S.pc = 0x3a22c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a218] = 5

EsoDoom.AotBlocks[0x3a22c] = function(S)
        -- 0x0003a22c JAL
        S.pc = 0x3a0f4
        return
end
EsoDoom.AotBlockInsnCounts[0x3a22c] = 1

EsoDoom.AotBlocks[0x3a230] = function(S)
        -- 0x0003a230 LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x0003a234 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0003a238 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0003a23c SLLI
        S.R18 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003a240 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a244 LW
        S.R12 = S.mem[(S.R3 + (-40))] or 0
        -- 0x0003a248 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0003a24c SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0003a250 LW
        S.R22 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a254 LW
        S.R13 = S.mem[(S.R3 + (-28))] or 0
        -- 0x0003a258 LW
        S.R14 = S.mem[(S.R3 + (-32))] or 0
        -- 0x0003a25c LW
        S.R15 = S.mem[(S.R3 + (-36))] or 0
        -- 0x0003a260 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0003a264 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0003a268 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0003a26c SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0003a270 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0003a274 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0003a278 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x0003a27c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a280 LH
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
        -- 0x0003a284 ADD
        S.R13 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x0003a288 SW
        S.mem[(S.R12 + (0))] = S.R0
        -- 0x0003a28c ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a290 ADD
        S.R14 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x0003a294 SW
        S.mem[(S.R13 + (0))] = S.R0
        -- 0x0003a298 ADDI
        S.R12 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x0003a29c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a2a0 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a2a4 LW
        S.R9 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003a2a8 JAL
        S.R1 = 0x3a2ac
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a230] = 31

EsoDoom.AotBlocks[0x3a2ac] = function(S)
        -- 0x0003a2ac LH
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
        -- 0x0003a2b0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a2b4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0003a2b8 JAL
        S.R1 = 0x3a2bc
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x3a2ac] = 4

EsoDoom.AotBlocks[0x3a2bc] = function(S)
        -- 0x0003a2bc LH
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
        -- 0x0003a2c0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a384 else S.pc = 0x3a2c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a2bc] = 2

EsoDoom.AotBlocks[0x3a2c4] = function(S)
        -- 0x0003a2c4 ADDI
        S.R21 = BitAnd((S.R22 + (24)), 0xFFFFFFFF)
        -- 0x0003a2c8 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a2cc LW
        S.R10 = S.mem[(S.R21 + (4))] or 0
        -- 0x0003a2d0 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003a2d4 JAL
        S.R1 = 0x3a2d8
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3a2c4] = 5

EsoDoom.AotBlocks[0x3a2cc] = function(S)
        -- 0x0003a2cc LW
        S.R10 = S.mem[(S.R21 + (4))] or 0
        -- 0x0003a2d0 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003a2d4 JAL
        S.R1 = 0x3a2d8
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3a2cc] = 3

EsoDoom.AotBlocks[0x3a2d8] = function(S)
        -- 0x0003a2d8 LH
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
        -- 0x0003a2dc ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003a2e0 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a2e8 else S.pc = 0x3a2e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a2d8] = 3

EsoDoom.AotBlocks[0x3a2e4] = function(S)
        -- 0x0003a2e4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a2e8 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a2ec LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a2f0 LH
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
        -- 0x0003a2f4 SLLI
        S.R6 = BitAnd((S.R6 * 256), 0xFFFFFFFF)
        -- 0x0003a2f8 OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, S.R14), 0xFFFFFFFF)
        -- 0x0003a2fc SLLI
        S.R6 = BitAnd((S.R6 * 65536), 0xFFFFFFFF)
        -- 0x0003a300 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x0003a304 ADD
        S.R6 = BitAnd((S.R6 + S.R11), 0xFFFFFFFF)
        -- 0x0003a308 BGE
        do local a = S.R15; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a310 else S.pc = 0x3a30c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a2e4] = 10

EsoDoom.AotBlocks[0x3a2e8] = function(S)
        -- 0x0003a2e8 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a2ec LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a2f0 LH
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
        -- 0x0003a2f4 SLLI
        S.R6 = BitAnd((S.R6 * 256), 0xFFFFFFFF)
        -- 0x0003a2f8 OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, S.R14), 0xFFFFFFFF)
        -- 0x0003a2fc SLLI
        S.R6 = BitAnd((S.R6 * 65536), 0xFFFFFFFF)
        -- 0x0003a300 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x0003a304 ADD
        S.R6 = BitAnd((S.R6 + S.R11), 0xFFFFFFFF)
        -- 0x0003a308 BGE
        do local a = S.R15; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a310 else S.pc = 0x3a30c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a2e8] = 9

EsoDoom.AotBlocks[0x3a30c] = function(S)
        -- 0x0003a30c ADDI
        S.R6 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003a310 BGE
        do local a = S.R13; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a374 else S.pc = 0x3a314 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a30c] = 2

EsoDoom.AotBlocks[0x3a310] = function(S)
        -- 0x0003a310 BGE
        do local a = S.R13; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a374 else S.pc = 0x3a314 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a310] = 1

EsoDoom.AotBlocks[0x3a314] = function(S)
        -- 0x0003a314 SLLI
        S.R16 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0003a318 ADD
        S.R17 = BitAnd((S.R9 + S.R16), 0xFFFFFFFF)
        -- 0x0003a31c SUB
        S.R11 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0003a320 ADD
        S.R16 = BitAnd((S.R8 + S.R16), 0xFFFFFFFF)
        -- 0x0003a324 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003a328 SLLI
        S.R14 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0003a32c ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003a330 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003a334 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a338 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0003a33c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0003a340 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0003a344 SB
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
        -- 0x0003a348 LW
        S.R15 = S.mem[(S.R21 + (4))] or 0
        -- 0x0003a34c ADDI
        S.R17 = BitAnd((S.R17 + (2)), 0xFFFFFFFF)
        -- 0x0003a350 ADDI
        S.R16 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x0003a354 SH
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
        -- 0x0003a358 LBU
        do local a = S.R14 + (9); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a35c LBU
        do local a = S.R14 + (8); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a360 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a364 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0003a368 ADDI
        S.R15 = BitAnd((S.R15 + (3)), 0xFFFFFFFF)
        -- 0x0003a36c SH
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
        -- 0x0003a370 BNE
        if S.R6 ~= S.R13 then S.pc = 0x3a324 else S.pc = 0x3a374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a314] = 24

EsoDoom.AotBlocks[0x3a324] = function(S)
        -- 0x0003a324 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003a328 SLLI
        S.R14 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0003a32c ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003a330 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003a334 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a338 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0003a33c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0003a340 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0003a344 SB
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
        -- 0x0003a348 LW
        S.R15 = S.mem[(S.R21 + (4))] or 0
        -- 0x0003a34c ADDI
        S.R17 = BitAnd((S.R17 + (2)), 0xFFFFFFFF)
        -- 0x0003a350 ADDI
        S.R16 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x0003a354 SH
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
        -- 0x0003a358 LBU
        do local a = S.R14 + (9); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a35c LBU
        do local a = S.R14 + (8); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a360 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a364 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0003a368 ADDI
        S.R15 = BitAnd((S.R15 + (3)), 0xFFFFFFFF)
        -- 0x0003a36c SH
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
        -- 0x0003a370 BNE
        if S.R6 ~= S.R13 then S.pc = 0x3a324 else S.pc = 0x3a374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a324] = 20

EsoDoom.AotBlocks[0x3a374] = function(S)
        -- 0x0003a374 LH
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
        -- 0x0003a378 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0003a37c ADDI
        S.R21 = BitAnd((S.R21 + (8)), 0xFFFFFFFF)
        -- 0x0003a380 BLT
        do local a = S.R23; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a2cc else S.pc = 0x3a384 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a374] = 4

EsoDoom.AotBlocks[0x3a384] = function(S)
        -- 0x0003a384 LH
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
        -- 0x0003a388 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003a38c BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a434 else S.pc = 0x3a390 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a384] = 3

EsoDoom.AotBlocks[0x3a390] = function(S)
        -- 0x0003a390 LUI
        S.R23 = 0x6a000
        -- 0x0003a394 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0003a398 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x0003a39c SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x0003a3a0 ADDI
        S.R23 = BitAnd((S.R23 + (-980)), 0xFFFFFFFF)
        -- 0x0003a3a4 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a3a8 ADDI
        S.R24 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a3ac ADDI
        S.R26 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003a3b0 LUI
        S.R25 = 0x10000
        -- 0x0003a3b4 JAL
        S.pc = 0x3a3d4
        return
end
EsoDoom.AotBlockInsnCounts[0x3a390] = 10

EsoDoom.AotBlocks[0x3a3b8] = function(S)
        -- 0x0003a3b8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003a3bc LH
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
        -- 0x0003a3c0 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0003a3c4 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0003a3c8 ADDI
        S.R9 = BitAnd((S.R9 + (2)), 0xFFFFFFFF)
        -- 0x0003a3cc ADDI
        S.R8 = BitAnd((S.R8 + (2)), 0xFFFFFFFF)
        -- 0x0003a3d0 BGE
        do local a = S.R21; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a428 else S.pc = 0x3a3d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a3b8] = 7

EsoDoom.AotBlocks[0x3a3c4] = function(S)
        -- 0x0003a3c4 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0003a3c8 ADDI
        S.R9 = BitAnd((S.R9 + (2)), 0xFFFFFFFF)
        -- 0x0003a3cc ADDI
        S.R8 = BitAnd((S.R8 + (2)), 0xFFFFFFFF)
        -- 0x0003a3d0 BGE
        do local a = S.R21; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a428 else S.pc = 0x3a3d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a3c4] = 4

EsoDoom.AotBlocks[0x3a3d4] = function(S)
        -- 0x0003a3d4 ADD
        S.R15 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x0003a3d8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a3dc BEQ
        if S.R15 == S.R0 then S.pc = 0x3a464 else S.pc = 0x3a3e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a3d4] = 3

EsoDoom.AotBlocks[0x3a3e0] = function(S)
        -- 0x0003a3e0 BEQ
        if S.R15 == S.R24 then S.pc = 0x3a3c4 else S.pc = 0x3a3e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a3e0] = 1

EsoDoom.AotBlocks[0x3a3e4] = function(S)
        -- 0x0003a3e4 LW
        S.R14 = S.mem[(S.R3 + (-28))] or 0
        -- 0x0003a3e8 SH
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
        -- 0x0003a3ec ADD
        S.R14 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x0003a3f0 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003a3f4 SH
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
        -- 0x0003a3f8 LH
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
        -- 0x0003a3fc SUB
        S.R12 = BitAnd((S.R25 - S.R13), 0xFFFFFFFF)
        -- 0x0003a400 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a3b8 else S.pc = 0x3a404 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a3e4] = 8

EsoDoom.AotBlocks[0x3a404] = function(S)
        -- 0x0003a404 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0003a408 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003a40c JAL
        S.R1 = 0x3a410
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3a404] = 3

EsoDoom.AotBlocks[0x3a410] = function(S)
        -- 0x0003a410 LW
        S.R14 = S.mem[(S.R3 + (-28))] or 0
        -- 0x0003a414 LH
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
        -- 0x0003a418 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003a41c ADD
        S.R14 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x0003a420 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003a424 JAL
        S.pc = 0x3a3b8
        return
end
EsoDoom.AotBlockInsnCounts[0x3a410] = 6

EsoDoom.AotBlocks[0x3a428] = function(S)
        -- 0x0003a428 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003a42c LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003a430 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003a434 JAL
        S.R1 = 0x3a438
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x3a428] = 4

EsoDoom.AotBlocks[0x3a434] = function(S)
        -- 0x0003a434 JAL
        S.R1 = 0x3a438
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x3a434] = 1

EsoDoom.AotBlocks[0x3a438] = function(S)
        -- 0x0003a438 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003a43c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003a440 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003a444 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003a448 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003a44c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003a450 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003a454 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003a458 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003a45c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0003a460 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a438] = 11

EsoDoom.AotBlocks[0x3a464] = function(S)
        -- 0x0003a464 LUI
        S.R10 = 0x6a000
        -- 0x0003a468 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0003a46c ADDI
        S.R10 = BitAnd((S.R10 + (-1028)), 0xFFFFFFFF)
        -- 0x0003a470 JAL
        S.R1 = 0x3a474
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x3a464] = 4

EsoDoom.AotBlocks[0x3a474] = function(S)
        -- 0x0003a474 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003a478 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003a47c LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003a480 JAL
        S.pc = 0x3a438
        return
end
EsoDoom.AotBlockInsnCounts[0x3a474] = 4

EsoDoom.AotBlocks[0x3a484] = function(S)
        -- 0x0003a484 LW
        S.R13 = S.mem[(S.R3 + (-20))] or 0
        -- 0x0003a488 SLLI
        S.R15 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003a48c LW
        S.R14 = S.mem[(S.R3 + (-32))] or 0
        -- 0x0003a490 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003a494 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003a498 LW
        S.R13 = S.mem[(S.R3 + (-36))] or 0
        -- 0x0003a49c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003a4a0 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003a4a4 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R12)
        -- 0x0003a4a8 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0003a4ac ADD
        S.R12 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003a4b0 ADD
        S.R13 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0003a4b4 LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003a4b8 LH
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
        -- 0x0003a4bc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003a4c0 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0003a4c4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003a4c8 LHU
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
        -- 0x0003a4cc BLT
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a4f0 else S.pc = 0x3a4d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a484] = 19

EsoDoom.AotBlocks[0x3a4d0] = function(S)
        -- 0x0003a4d0 LW
        S.R13 = S.mem[(S.R3 + (-40))] or 0
        -- 0x0003a4d4 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003a4d8 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003a4dc BEQ
        if S.R13 == S.R0 then S.pc = 0x3a514 else S.pc = 0x3a4e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a4d0] = 4

EsoDoom.AotBlocks[0x3a4e0] = function(S)
        -- 0x0003a4e0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003a4e4 ADD
        S.R10 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003a4e8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003a4ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a4e0] = 4

EsoDoom.AotBlocks[0x3a4f0] = function(S)
        -- 0x0003a4f0 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003a4f4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003a4f8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0003a4fc JAL
        S.R1 = 0x3a500
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3a4f0] = 4

EsoDoom.AotBlocks[0x3a500] = function(S)
        -- 0x0003a500 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003a504 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003a508 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003a50c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003a510 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a500] = 5

EsoDoom.AotBlocks[0x3a514] = function(S)
        -- 0x0003a514 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0003a518 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0003a51c JAL
        S.R1 = 0x3a520
        S.pc = 0x39fd8
        return
end
EsoDoom.AotBlockInsnCounts[0x3a514] = 3

EsoDoom.AotBlocks[0x3a520] = function(S)
        -- 0x0003a520 LW
        S.R13 = S.mem[(S.R3 + (-40))] or 0
        -- 0x0003a524 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003a528 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003a52c ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003a530 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a534 JAL
        S.pc = 0x3a4e0
        return
end
EsoDoom.AotBlockInsnCounts[0x3a520] = 6

EsoDoom.AotBlocks[0x3a538] = function(S)
        -- 0x0003a538 ADDI
        S.R2 = BitAnd((S.R2 + (-112)), 0xFFFFFFFF)
        -- 0x0003a53c SW
        S.mem[(S.R2 + (84))] = S.R21
        -- 0x0003a540 LUI
        S.R21 = 0x6a000
        -- 0x0003a544 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a548 ADDI
        S.R10 = BitAnd((S.R21 + (-940)), 0xFFFFFFFF)
        -- 0x0003a54c SW
        S.mem[(S.R2 + (108))] = S.R1
        -- 0x0003a550 SW
        S.mem[(S.R2 + (104))] = S.R8
        -- 0x0003a554 SW
        S.mem[(S.R2 + (100))] = S.R9
        -- 0x0003a558 SW
        S.mem[(S.R2 + (88))] = S.R20
        -- 0x0003a55c SW
        S.mem[(S.R2 + (96))] = S.R18
        -- 0x0003a560 SW
        S.mem[(S.R2 + (92))] = S.R19
        -- 0x0003a564 SW
        S.mem[(S.R2 + (60))] = S.R27
        -- 0x0003a568 SB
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
        -- 0x0003a56c JAL
        S.R1 = 0x3a570
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x3a538] = 14

EsoDoom.AotBlocks[0x3a570] = function(S)
        -- 0x0003a570 LW
        S.R20 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003a574 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a578 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a57c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a580 SLLI
        S.R10 = BitAnd((S.R20 * 4), 0xFFFFFFFF)
        -- 0x0003a584 JAL
        S.R1 = 0x3a588
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a570] = 6

EsoDoom.AotBlocks[0x3a588] = function(S)
        -- 0x0003a588 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a58c BGE
        do local a = S.R0; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a5c8 else S.pc = 0x3a590 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a588] = 2

EsoDoom.AotBlocks[0x3a590] = function(S)
        -- 0x0003a590 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0003a594 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a598 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a59c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003a5a0 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0003a5a4 ADDI
        S.R10 = BitAnd((S.R2 + (36)), 0xFFFFFFFF)
        -- 0x0003a5a8 JAL
        S.R1 = 0x3a5ac
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x3a590] = 7

EsoDoom.AotBlocks[0x3a59c] = function(S)
        -- 0x0003a59c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003a5a0 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0003a5a4 ADDI
        S.R10 = BitAnd((S.R2 + (36)), 0xFFFFFFFF)
        -- 0x0003a5a8 JAL
        S.R1 = 0x3a5ac
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x3a59c] = 4

EsoDoom.AotBlocks[0x3a5ac] = function(S)
        -- 0x0003a5ac ADDI
        S.R10 = BitAnd((S.R2 + (36)), 0xFFFFFFFF)
        -- 0x0003a5b0 JAL
        S.R1 = 0x3a5b4
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x3a5ac] = 2

EsoDoom.AotBlocks[0x3a5b4] = function(S)
        -- 0x0003a5b4 SW
        S.mem[(S.R19 + (0))] = S.R10
        -- 0x0003a5b8 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0003a5bc ADDI
        S.R9 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x0003a5c0 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0003a5c4 BNE
        if S.R20 ~= S.R18 then S.pc = 0x3a59c else S.pc = 0x3a5c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a5b4] = 5

EsoDoom.AotBlocks[0x3a5c8] = function(S)
        -- 0x0003a5c8 ADDI
        S.R10 = BitAnd((S.R21 + (-940)), 0xFFFFFFFF)
        -- 0x0003a5cc JAL
        S.R1 = 0x3a5d0
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x3a5c8] = 2

EsoDoom.AotBlocks[0x3a5d0] = function(S)
        -- 0x0003a5d0 LUI
        S.R9 = 0x6a000
        -- 0x0003a5d4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a5d8 ADDI
        S.R10 = BitAnd((S.R9 + (-932)), 0xFFFFFFFF)
        -- 0x0003a5dc JAL
        S.R1 = 0x3a5e0
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x3a5d0] = 4

EsoDoom.AotBlocks[0x3a5e0] = function(S)
        -- 0x0003a5e0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a5e4 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0003a5e8 ADDI
        S.R10 = BitAnd((S.R9 + (-932)), 0xFFFFFFFF)
        -- 0x0003a5ec LW
        S.R9 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a5f0 SW
        S.mem[(S.R2 + (16))] = S.R9
        -- 0x0003a5f4 JAL
        S.R1 = 0x3a5f8
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3a5e0] = 6

EsoDoom.AotBlocks[0x3a5f8] = function(S)
        -- 0x0003a5f8 JAL
        S.R1 = 0x3a5fc
        S.pc = 0x4a600
        return
end
EsoDoom.AotBlockInsnCounts[0x3a5f8] = 1

EsoDoom.AotBlocks[0x3a5fc] = function(S)
        -- 0x0003a5fc LUI
        S.R15 = 0x6a000
        -- 0x0003a600 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0003a604 ADDI
        S.R10 = BitAnd((S.R15 + (-920)), 0xFFFFFFFF)
        -- 0x0003a608 JAL
        S.R1 = 0x3a60c
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x3a5fc] = 4

EsoDoom.AotBlocks[0x3a60c] = function(S)
        -- 0x0003a60c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003a610 BNE
        if S.R10 ~= S.R15 then S.pc = 0x3aa94 else S.pc = 0x3a614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a60c] = 2

EsoDoom.AotBlocks[0x3a614] = function(S)
        -- 0x0003a614 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003a618 SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x0003a61c SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0003a620 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a624 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a628 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a62c SW
        S.mem[(S.R3 + (-8))] = S.R15
        -- 0x0003a630 JAL
        S.R1 = 0x3a634
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a614] = 8

EsoDoom.AotBlocks[0x3a620] = function(S)
        -- 0x0003a620 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a624 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a628 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a62c SW
        S.mem[(S.R3 + (-8))] = S.R15
        -- 0x0003a630 JAL
        S.R1 = 0x3a634
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a620] = 5

EsoDoom.AotBlocks[0x3a634] = function(S)
        -- 0x0003a634 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a638 SW
        S.mem[(S.R3 + (-12))] = S.R10
        -- 0x0003a63c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a640 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a644 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a648 JAL
        S.R1 = 0x3a64c
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a634] = 6

EsoDoom.AotBlocks[0x3a64c] = function(S)
        -- 0x0003a64c LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a650 SW
        S.mem[(S.R3 + (-32))] = S.R10
        -- 0x0003a654 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a658 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a65c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a660 JAL
        S.R1 = 0x3a664
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a64c] = 6

EsoDoom.AotBlocks[0x3a664] = function(S)
        -- 0x0003a664 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a668 SW
        S.mem[(S.R3 + (-36))] = S.R10
        -- 0x0003a66c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a670 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a674 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a678 JAL
        S.R1 = 0x3a67c
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a664] = 6

EsoDoom.AotBlocks[0x3a67c] = function(S)
        -- 0x0003a67c LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a680 SW
        S.mem[(S.R3 + (-40))] = S.R10
        -- 0x0003a684 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a688 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a68c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a690 JAL
        S.R1 = 0x3a694
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a67c] = 6

EsoDoom.AotBlocks[0x3a694] = function(S)
        -- 0x0003a694 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a698 SW
        S.mem[(S.R3 + (-28))] = S.R10
        -- 0x0003a69c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a6a0 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a6a4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a6a8 JAL
        S.R1 = 0x3a6ac
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a694] = 6

EsoDoom.AotBlocks[0x3a6ac] = function(S)
        -- 0x0003a6ac LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a6b0 SW
        S.mem[(S.R3 + (-20))] = S.R10
        -- 0x0003a6b4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a6b8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a6bc SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a6c0 JAL
        S.R1 = 0x3a6c4
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a6ac] = 6

EsoDoom.AotBlocks[0x3a6c4] = function(S)
        -- 0x0003a6c4 LUI
        S.R15 = 0x6a000
        -- 0x0003a6c8 SW
        S.mem[(S.R3 + (-24))] = S.R10
        -- 0x0003a6cc ADDI
        S.R10 = BitAnd((S.R15 + (-908)), 0xFFFFFFFF)
        -- 0x0003a6d0 JAL
        S.R1 = 0x3a6d4
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3a6c4] = 4

EsoDoom.AotBlocks[0x3a6d4] = function(S)
        -- 0x0003a6d4 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a6d8 LUI
        S.R10 = 0x6a000
        -- 0x0003a6dc ADDI
        S.R10 = BitAnd((S.R10 + (-900)), 0xFFFFFFFF)
        -- 0x0003a6e0 JAL
        S.R1 = 0x3a6e4
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3a6d4] = 4

EsoDoom.AotBlocks[0x3a6e4] = function(S)
        -- 0x0003a6e4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a6e8 LW
        S.R20 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a6ec JAL
        S.R1 = 0x3a6f0
        S.pc = 0x1bb38
        return
end
EsoDoom.AotBlockInsnCounts[0x3a6e4] = 3

EsoDoom.AotBlocks[0x3a6f0] = function(S)
        -- 0x0003a6f0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x3aacc else S.pc = 0x3a6f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a6f0] = 1

EsoDoom.AotBlocks[0x3a6f4] = function(S)
        -- 0x0003a6f4 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a6f8 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a938 else S.pc = 0x3a6fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a6f4] = 2

EsoDoom.AotBlocks[0x3a6fc] = function(S)
        -- 0x0003a6fc LUI
        S.R15 = 0x6a000
        -- 0x0003a700 ADDI
        S.R15 = BitAnd((S.R15 + (-852)), 0xFFFFFFFF)
        -- 0x0003a704 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0003a708 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003a70c LUI
        S.R14 = 0x6a000
        -- 0x0003a710 ADDI
        S.R14 = BitAnd((S.R14 + (-892)), 0xFFFFFFFF)
        -- 0x0003a714 SW
        S.mem[(S.R2 + (80))] = S.R22
        -- 0x0003a718 SW
        S.mem[(S.R2 + (76))] = S.R23
        -- 0x0003a71c SW
        S.mem[(S.R2 + (72))] = S.R24
        -- 0x0003a720 SW
        S.mem[(S.R2 + (68))] = S.R25
        -- 0x0003a724 SW
        S.mem[(S.R2 + (64))] = S.R26
        -- 0x0003a728 SW
        S.mem[(S.R2 + (28))] = S.R14
        -- 0x0003a72c ADDI
        S.R20 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003a730 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a734 ANDI
        S.R15 = EsoDoom.BitAnd(S.R9, 0x3f)
        -- 0x0003a738 BEQ
        if S.R15 == S.R0 then S.pc = 0x3aa74 else S.pc = 0x3a73c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a6fc] = 16

EsoDoom.AotBlocks[0x3a734] = function(S)
        -- 0x0003a734 ANDI
        S.R15 = EsoDoom.BitAnd(S.R9, 0x3f)
        -- 0x0003a738 BEQ
        if S.R15 == S.R0 then S.pc = 0x3aa74 else S.pc = 0x3a73c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a734] = 2

EsoDoom.AotBlocks[0x3a73c] = function(S)
        -- 0x0003a73c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003a740 BNE
        if S.R15 ~= S.R9 then S.pc = 0x3a758 else S.pc = 0x3a744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a73c] = 2

EsoDoom.AotBlocks[0x3a744] = function(S)
        -- 0x0003a744 LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003a748 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003a74c ADDI
        S.R20 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003a750 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0003a754 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0003a758 LW
        S.R26 = S.mem[(S.R20 + (0))] or 0
        -- 0x0003a75c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003a760 BLT
        do local a = S.R15; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3aa80 else S.pc = 0x3a764 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a744] = 8

EsoDoom.AotBlocks[0x3a758] = function(S)
        -- 0x0003a758 LW
        S.R26 = S.mem[(S.R20 + (0))] or 0
        -- 0x0003a75c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003a760 BLT
        do local a = S.R15; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3aa80 else S.pc = 0x3a764 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a758] = 3

EsoDoom.AotBlocks[0x3a764] = function(S)
        -- 0x0003a764 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003a768 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a76c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a770 ADD
        S.R26 = BitAnd((S.R15 + S.R26), 0xFFFFFFFF)
        -- 0x0003a774 LBU
        do local a = S.R26 + (21); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a778 LBU
        do local a = S.R26 + (20); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a77c LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x0003a780 SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x0003a784 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x0003a788 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0003a78c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0003a790 ADDI
        S.R10 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x0003a794 SLLI
        S.R18 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0003a798 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003a79c ADD
        S.R22 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a7a0 JAL
        S.R1 = 0x3a7a4
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a764] = 16

EsoDoom.AotBlocks[0x3a7a4] = function(S)
        -- 0x0003a7a4 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x0003a7a8 LBU
        do local a = S.R26 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a7ac LBU
        do local a = S.R26 + (12); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a7b0 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0003a7b4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a7b8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0003a7bc SH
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
        -- 0x0003a7c0 LBU
        do local a = S.R26 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a7c4 LBU
        do local a = S.R26 + (14); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a7c8 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003a7cc SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a7d0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0003a7d4 SH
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
        -- 0x0003a7d8 LBU
        do local a = S.R26 + (21); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a7dc LBU
        do local a = S.R26 + (20); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a7e0 ADDI
        S.R25 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a7e4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a7e8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0003a7ec SH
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
        -- 0x0003a7f0 JAL
        S.R1 = 0x3a7f4
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3a7a4] = 20

EsoDoom.AotBlocks[0x3a7f4] = function(S)
        -- 0x0003a7f4 LH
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
        -- 0x0003a7f8 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a894 else S.pc = 0x3a7fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a7f4] = 2

EsoDoom.AotBlocks[0x3a7fc] = function(S)
        -- 0x0003a7fc ADDI
        S.R26 = BitAnd((S.R26 + (22)), 0xFFFFFFFF)
        -- 0x0003a800 ADDI
        S.R24 = BitAnd((S.R25 + (24)), 0xFFFFFFFF)
        -- 0x0003a804 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a808 ADDI
        S.R23 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003a80c LBU
        do local a = S.R26 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a810 LBU
        do local a = S.R26 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a814 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a818 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a81c SH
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
        -- 0x0003a820 LBU
        do local a = S.R26 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a824 LBU
        do local a = S.R26 + (2); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a828 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a82c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a830 SH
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
        -- 0x0003a834 LBU
        do local a = S.R26 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a838 LBU
        do local a = S.R26 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a83c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a840 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a844 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003a848 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003a84c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a850 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003a854 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a858 SW
        S.mem[(S.R24 + (4))] = S.R15
        -- 0x0003a85c BEQ
        if S.R15 == S.R23 then S.pc = 0x3a878 else S.pc = 0x3a860 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a7fc] = 25

EsoDoom.AotBlocks[0x3a80c] = function(S)
        -- 0x0003a80c LBU
        do local a = S.R26 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a810 LBU
        do local a = S.R26 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a814 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a818 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a81c SH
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
        -- 0x0003a820 LBU
        do local a = S.R26 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a824 LBU
        do local a = S.R26 + (2); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a828 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a82c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a830 SH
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
        -- 0x0003a834 LBU
        do local a = S.R26 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a838 LBU
        do local a = S.R26 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a83c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a840 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a844 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003a848 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003a84c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a850 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003a854 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a858 SW
        S.mem[(S.R24 + (4))] = S.R15
        -- 0x0003a85c BEQ
        if S.R15 == S.R23 then S.pc = 0x3a878 else S.pc = 0x3a860 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a80c] = 21

EsoDoom.AotBlocks[0x3a860] = function(S)
        -- 0x0003a860 LH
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
        -- 0x0003a864 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0003a868 ADDI
        S.R26 = BitAnd((S.R26 + (10)), 0xFFFFFFFF)
        -- 0x0003a86c BGE
        do local a = S.R22; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a894 else S.pc = 0x3a870 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a860] = 4

EsoDoom.AotBlocks[0x3a870] = function(S)
        -- 0x0003a870 ADDI
        S.R24 = BitAnd((S.R24 + (8)), 0xFFFFFFFF)
        -- 0x0003a874 JAL
        S.pc = 0x3a80c
        return
end
EsoDoom.AotBlockInsnCounts[0x3a870] = 2

EsoDoom.AotBlocks[0x3a878] = function(S)
        -- 0x0003a878 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003a87c ADDI
        S.R11 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0003a880 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0003a884 JAL
        S.R1 = 0x3a888
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3a878] = 4

EsoDoom.AotBlocks[0x3a888] = function(S)
        -- 0x0003a888 LH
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
        -- 0x0003a88c ADDI
        S.R26 = BitAnd((S.R26 + (10)), 0xFFFFFFFF)
        -- 0x0003a890 BLT
        do local a = S.R22; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a870 else S.pc = 0x3a894 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a888] = 3

EsoDoom.AotBlocks[0x3a894] = function(S)
        -- 0x0003a894 LH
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
        -- 0x0003a898 LW
        S.R15 = S.mem[(S.R3 + (-32))] or 0
        -- 0x0003a89c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a8a0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a8a4 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0003a8a8 ADD
        S.R22 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a8ac JAL
        S.R1 = 0x3a8b0
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a894] = 7

EsoDoom.AotBlocks[0x3a8b0] = function(S)
        -- 0x0003a8b0 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x0003a8b4 LH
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
        -- 0x0003a8b8 LW
        S.R15 = S.mem[(S.R3 + (-36))] or 0
        -- 0x0003a8bc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a8c0 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0003a8c4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a8c8 ADD
        S.R22 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a8cc JAL
        S.R1 = 0x3a8d0
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a8b0] = 8

EsoDoom.AotBlocks[0x3a8d0] = function(S)
        -- 0x0003a8d0 LH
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
        -- 0x0003a8d4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a8d8 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x0003a8dc ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003a8e0 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3aa8c else S.pc = 0x3a8e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a8d0] = 5

EsoDoom.AotBlocks[0x3a8e4] = function(S)
        -- 0x0003a8e4 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003a8e8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003a8ec BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a8e4 else S.pc = 0x3a8f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a8e4] = 3

EsoDoom.AotBlocks[0x3a8f0] = function(S)
        -- 0x0003a8f0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003a8f4 LW
        S.R12 = S.mem[(S.R3 + (-20))] or 0
        -- 0x0003a8f8 LH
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
        -- 0x0003a8fc LW
        S.R15 = S.mem[(S.R3 + (-24))] or 0
        -- 0x0003a900 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x0003a904 SW
        S.mem[(S.R12 + (0))] = S.R14
        -- 0x0003a908 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a90c SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0003a910 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x0003a914 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a918 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003a91c ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0003a920 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a734 else S.pc = 0x3a924 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a8f0] = 13

EsoDoom.AotBlocks[0x3a8f4] = function(S)
        -- 0x0003a8f4 LW
        S.R12 = S.mem[(S.R3 + (-20))] or 0
        -- 0x0003a8f8 LH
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
        -- 0x0003a8fc LW
        S.R15 = S.mem[(S.R3 + (-24))] or 0
        -- 0x0003a900 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x0003a904 SW
        S.mem[(S.R12 + (0))] = S.R14
        -- 0x0003a908 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a90c SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0003a910 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x0003a914 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a918 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003a91c ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0003a920 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a734 else S.pc = 0x3a924 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a8f4] = 12

EsoDoom.AotBlocks[0x3a924] = function(S)
        -- 0x0003a924 LW
        S.R22 = S.mem[(S.R2 + (80))] or 0
        -- 0x0003a928 LW
        S.R23 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003a92c LW
        S.R24 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003a930 LW
        S.R25 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003a934 LW
        S.R26 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003a938 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003a93c JAL
        S.R1 = 0x3a940
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x3a924] = 7

EsoDoom.AotBlocks[0x3a938] = function(S)
        -- 0x0003a938 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003a93c JAL
        S.R1 = 0x3a940
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x3a938] = 2

EsoDoom.AotBlocks[0x3a940] = function(S)
        -- 0x0003a940 LUI
        S.R15 = 0x6a000
        -- 0x0003a944 ADDI
        S.R10 = BitAnd((S.R15 + (-932)), 0xFFFFFFFF)
        -- 0x0003a948 JAL
        S.R1 = 0x3a94c
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x3a940] = 3

EsoDoom.AotBlocks[0x3a94c] = function(S)
        -- 0x0003a94c LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003a950 BEQ
        if S.R15 == S.R0 then S.pc = 0x3a960 else S.pc = 0x3a954 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a94c] = 2

EsoDoom.AotBlocks[0x3a954] = function(S)
        -- 0x0003a954 LUI
        S.R15 = 0x6a000
        -- 0x0003a958 ADDI
        S.R10 = BitAnd((S.R15 + (-920)), 0xFFFFFFFF)
        -- 0x0003a95c JAL
        S.R1 = 0x3a960
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x3a954] = 3

EsoDoom.AotBlocks[0x3a960] = function(S)
        -- 0x0003a960 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a964 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a980 else S.pc = 0x3a968 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a960] = 2

EsoDoom.AotBlocks[0x3a968] = function(S)
        -- 0x0003a968 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a96c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003a970 JAL
        S.R1 = 0x3a974
        S.pc = 0x3a230
        return
end
EsoDoom.AotBlockInsnCounts[0x3a968] = 3

EsoDoom.AotBlocks[0x3a96c] = function(S)
        -- 0x0003a96c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003a970 JAL
        S.R1 = 0x3a974
        S.pc = 0x3a230
        return
end
EsoDoom.AotBlockInsnCounts[0x3a96c] = 2

EsoDoom.AotBlocks[0x3a974] = function(S)
        -- 0x0003a974 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a978 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003a97c BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a96c else S.pc = 0x3a980 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a974] = 3

EsoDoom.AotBlocks[0x3a980] = function(S)
        -- 0x0003a980 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003a984 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a988 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a98c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a990 JAL
        S.R1 = 0x3a994
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a980] = 5

EsoDoom.AotBlocks[0x3a994] = function(S)
        -- 0x0003a994 LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a998 SW
        S.mem[(S.R3 + (-48))] = S.R10
        -- 0x0003a99c BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a9b8 else S.pc = 0x3a9a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a994] = 3

EsoDoom.AotBlocks[0x3a9a0] = function(S)
        -- 0x0003a9a0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a9a4 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0003a9a8 LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a9ac ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003a9b0 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0003a9b4 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a9a4 else S.pc = 0x3a9b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9a0] = 6

EsoDoom.AotBlocks[0x3a9a4] = function(S)
        -- 0x0003a9a4 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0003a9a8 LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a9ac ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003a9b0 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0003a9b4 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a9a4 else S.pc = 0x3a9b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9a4] = 5

EsoDoom.AotBlocks[0x3a9b8] = function(S)
        -- 0x0003a9b8 SLLI
        S.R10 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003a9bc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a9c0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a9c4 JAL
        S.R1 = 0x3a9c8
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9b8] = 4

EsoDoom.AotBlocks[0x3a9c8] = function(S)
        -- 0x0003a9c8 LW
        S.R12 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a9cc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a9d0 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0003a9d4 SW
        S.mem[(S.R3 + (-16))] = S.R10
        -- 0x0003a9d8 JAL
        S.R1 = 0x3a9dc
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9c8] = 5

EsoDoom.AotBlocks[0x3a9dc] = function(S)
        -- 0x0003a9dc LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a9e0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3aa4c else S.pc = 0x3a9e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9dc] = 2

EsoDoom.AotBlocks[0x3a9e4] = function(S)
        -- 0x0003a9e4 LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x0003a9e8 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a9ec SLLI
        S.R8 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0003a9f0 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003a9f4 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a9f8 SW
        S.mem[(S.R10 + (12))] = S.R9
        -- 0x0003a9fc JAL
        S.R1 = 0x3aa00
        S.pc = 0x49ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9e4] = 7

EsoDoom.AotBlocks[0x3a9ec] = function(S)
        -- 0x0003a9ec SLLI
        S.R8 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0003a9f0 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003a9f4 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a9f8 SW
        S.mem[(S.R10 + (12))] = S.R9
        -- 0x0003a9fc JAL
        S.R1 = 0x3aa00
        S.pc = 0x49ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9ec] = 5

EsoDoom.AotBlocks[0x3aa00] = function(S)
        -- 0x0003aa00 LW
        S.R13 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003aa04 LW
        S.R14 = S.mem[(S.R3 + (-16))] or 0
        -- 0x0003aa08 REMU
        do local a = S.R10; local b = S.R13; local r
          if b == 0 then r = a else r = a % b end
          S.R10 = r end
        -- 0x0003aa0c SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003aa10 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003aa14 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003aa18 BEQ
        if S.R15 == S.R0 then S.pc = 0x3aa2c else S.pc = 0x3aa1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa00] = 7

EsoDoom.AotBlocks[0x3aa1c] = function(S)
        -- 0x0003aa1c ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003aa20 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003aa24 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3aa1c else S.pc = 0x3aa28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa1c] = 3

EsoDoom.AotBlocks[0x3aa28] = function(S)
        -- 0x0003aa28 ADDI
        S.R14 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x0003aa2c LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x0003aa30 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003aa34 ADD
        S.R8 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003aa38 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003aa3c SW
        S.mem[(S.R12 + (16))] = S.R0
        -- 0x0003aa40 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003aa44 SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0003aa48 BLT
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a9ec else S.pc = 0x3aa4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa28] = 9

EsoDoom.AotBlocks[0x3aa2c] = function(S)
        -- 0x0003aa2c LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x0003aa30 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003aa34 ADD
        S.R8 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003aa38 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003aa3c SW
        S.mem[(S.R12 + (16))] = S.R0
        -- 0x0003aa40 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003aa44 SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0003aa48 BLT
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a9ec else S.pc = 0x3aa4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa2c] = 8

EsoDoom.AotBlocks[0x3aa4c] = function(S)
        -- 0x0003aa4c LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x0003aa50 LW
        S.R8 = S.mem[(S.R2 + (104))] or 0
        -- 0x0003aa54 LW
        S.R9 = S.mem[(S.R2 + (100))] or 0
        -- 0x0003aa58 LW
        S.R18 = S.mem[(S.R2 + (96))] or 0
        -- 0x0003aa5c LW
        S.R19 = S.mem[(S.R2 + (92))] or 0
        -- 0x0003aa60 LW
        S.R20 = S.mem[(S.R2 + (88))] or 0
        -- 0x0003aa64 LW
        S.R21 = S.mem[(S.R2 + (84))] or 0
        -- 0x0003aa68 LW
        S.R27 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003aa6c ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x0003aa70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa4c] = 10

EsoDoom.AotBlocks[0x3aa74] = function(S)
        -- 0x0003aa74 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003aa78 JAL
        S.R1 = 0x3aa7c
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa74] = 2

EsoDoom.AotBlocks[0x3aa7c] = function(S)
        -- 0x0003aa7c JAL
        S.pc = 0x3a73c
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa7c] = 1

EsoDoom.AotBlocks[0x3aa80] = function(S)
        -- 0x0003aa80 LW
        S.R10 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003aa84 JAL
        S.R1 = 0x3aa88
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa80] = 2

EsoDoom.AotBlocks[0x3aa88] = function(S)
        -- 0x0003aa88 JAL
        S.pc = 0x3a764
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa88] = 1

EsoDoom.AotBlocks[0x3aa8c] = function(S)
        -- 0x0003aa8c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003aa90 JAL
        S.pc = 0x3a8f4
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa8c] = 2

EsoDoom.AotBlocks[0x3aa94] = function(S)
        -- 0x0003aa94 LUI
        S.R9 = 0x6a000
        -- 0x0003aa98 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003aa9c ADDI
        S.R10 = BitAnd((S.R9 + (-920)), 0xFFFFFFFF)
        -- 0x0003aaa0 JAL
        S.R1 = 0x3aaa4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa94] = 4

EsoDoom.AotBlocks[0x3aaa4] = function(S)
        -- 0x0003aaa4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003aaa8 SW
        S.mem[(S.R2 + (20))] = S.R10
        -- 0x0003aaac ADDI
        S.R10 = BitAnd((S.R9 + (-920)), 0xFFFFFFFF)
        -- 0x0003aab0 LW
        S.R9 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003aab4 JAL
        S.R1 = 0x3aab8
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3aaa4] = 5

EsoDoom.AotBlocks[0x3aab8] = function(S)
        -- 0x0003aab8 JAL
        S.R1 = 0x3aabc
        S.pc = 0x4a600
        return
end
EsoDoom.AotBlockInsnCounts[0x3aab8] = 1

EsoDoom.AotBlocks[0x3aabc] = function(S)
        -- 0x0003aabc LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003aac0 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x0003aac4 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0003aac8 JAL
        S.pc = 0x3a620
        return
end
EsoDoom.AotBlockInsnCounts[0x3aabc] = 4

EsoDoom.AotBlocks[0x3aacc] = function(S)
        -- 0x0003aacc ADDI
        S.R15 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0003aad0 SUB
        S.R15 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x0003aad4 ADDI
        S.R14 = BitAnd((S.R15 + (63)), 0xFFFFFFFF)
        -- 0x0003aad8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ab44 else S.pc = 0x3aadc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aacc] = 4

EsoDoom.AotBlocks[0x3aadc] = function(S)
        -- 0x0003aadc ADDI
        S.R15 = BitAnd((S.R20 + (63)), 0xFFFFFFFF)
        -- 0x0003aae0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 6), 0xFFFFFFFF)
        -- 0x0003aae4 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ab3c else S.pc = 0x3aae8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aadc] = 3

EsoDoom.AotBlocks[0x3aae8] = function(S)
        -- 0x0003aae8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x0003aaec ADDI
        S.R10 = BitAnd((S.R0 + (91)), 0xFFFFFFFF)
        -- 0x0003aaf0 ADD
        S.R18 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003aaf4 JAL
        S.R1 = 0x3aaf8
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x3aae8] = 4

EsoDoom.AotBlocks[0x3aaf8] = function(S)
        -- 0x0003aaf8 ADDI
        S.R15 = BitAnd((S.R0 + (-8)), 0xFFFFFFFF)
        -- 0x0003aafc BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ab58 else S.pc = 0x3ab00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aaf8] = 2

EsoDoom.AotBlocks[0x3ab00] = function(S)
        -- 0x0003ab00 ADDI
        S.R9 = BitAnd((S.R18 + (8)), 0xFFFFFFFF)
        -- 0x0003ab04 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ab08 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0003ab0c ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0003ab10 JAL
        S.R1 = 0x3ab14
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab00] = 5

EsoDoom.AotBlocks[0x3ab08] = function(S)
        -- 0x0003ab08 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0003ab0c ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0003ab10 JAL
        S.R1 = 0x3ab14
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab08] = 3

EsoDoom.AotBlocks[0x3ab14] = function(S)
        -- 0x0003ab14 BGE
        do local a = S.R9; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ab08 else S.pc = 0x3ab18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab14] = 1

EsoDoom.AotBlocks[0x3ab18] = function(S)
        -- 0x0003ab18 ADDI
        S.R10 = BitAnd((S.R0 + (93)), 0xFFFFFFFF)
        -- 0x0003ab1c JAL
        S.R1 = 0x3ab20
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab18] = 2

EsoDoom.AotBlocks[0x3ab20] = function(S)
        -- 0x0003ab20 ADDI
        S.R9 = BitAnd((S.R18 + (9)), 0xFFFFFFFF)
        -- 0x0003ab24 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ab28 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003ab2c ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0003ab30 JAL
        S.R1 = 0x3ab34
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab20] = 5

EsoDoom.AotBlocks[0x3ab28] = function(S)
        -- 0x0003ab28 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003ab2c ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0003ab30 JAL
        S.R1 = 0x3ab34
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab28] = 3

EsoDoom.AotBlocks[0x3ab34] = function(S)
        -- 0x0003ab34 BGE
        do local a = S.R9; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ab28 else S.pc = 0x3ab38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab34] = 1

EsoDoom.AotBlocks[0x3ab38] = function(S)
        -- 0x0003ab38 JAL
        S.pc = 0x3a6f4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab38] = 1

EsoDoom.AotBlocks[0x3ab3c] = function(S)
        -- 0x0003ab3c ADDI
        S.R15 = BitAnd((S.R20 + (126)), 0xFFFFFFFF)
        -- 0x0003ab40 JAL
        S.pc = 0x3aae8
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab3c] = 2

EsoDoom.AotBlocks[0x3ab44] = function(S)
        -- 0x0003ab44 ADDI
        S.R14 = BitAnd((S.R15 + (126)), 0xFFFFFFFF)
        -- 0x0003ab48 ADDI
        S.R15 = BitAnd((S.R20 + (63)), 0xFFFFFFFF)
        -- 0x0003ab4c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 6), 0xFFFFFFFF)
        -- 0x0003ab50 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3aae8 else S.pc = 0x3ab54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab44] = 4

EsoDoom.AotBlocks[0x3ab54] = function(S)
        -- 0x0003ab54 JAL
        S.pc = 0x3ab3c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab54] = 1

EsoDoom.AotBlocks[0x3ab58] = function(S)
        -- 0x0003ab58 ADDI
        S.R10 = BitAnd((S.R0 + (93)), 0xFFFFFFFF)
        -- 0x0003ab5c JAL
        S.R1 = 0x3ab60
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab58] = 2

EsoDoom.AotBlocks[0x3ab60] = function(S)
        -- 0x0003ab60 ADDI
        S.R15 = BitAnd((S.R0 + (-9)), 0xFFFFFFFF)
        -- 0x0003ab64 BNE
        if S.R18 ~= S.R15 then S.pc = 0x3a6f4 else S.pc = 0x3ab68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab60] = 2

EsoDoom.AotBlocks[0x3ab68] = function(S)
        -- 0x0003ab68 JAL
        S.pc = 0x3ab20
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab68] = 1

EsoDoom.AotBlocks[0x3ab6c] = function(S)
        -- 0x0003ab6c LUI
        S.R10 = 0x6a000
        -- 0x0003ab70 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003ab74 ADDI
        S.R10 = BitAnd((S.R10 + (-908)), 0xFFFFFFFF)
        -- 0x0003ab78 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003ab7c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003ab80 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0003ab84 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0003ab88 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0003ab8c SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0003ab90 JAL
        S.R1 = 0x3ab94
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab6c] = 10

EsoDoom.AotBlocks[0x3ab94] = function(S)
        -- 0x0003ab94 LUI
        S.R14 = 0x6a000
        -- 0x0003ab98 ADDI
        S.R15 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0003ab9c ADDI
        S.R10 = BitAnd((S.R14 + (-900)), 0xFFFFFFFF)
        -- 0x0003aba0 SW
        S.mem[(S.R3 + (4))] = S.R15
        -- 0x0003aba4 JAL
        S.R1 = 0x3aba8
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab94] = 5

EsoDoom.AotBlocks[0x3aba8] = function(S)
        -- 0x0003aba8 LW
        S.R15 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003abac ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003abb0 SW
        S.mem[(S.R3 + (0))] = S.R10
        -- 0x0003abb4 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003abb8 ADDI
        S.R15 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0003abbc SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003abc0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003abc4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003abc8 SW
        S.mem[(S.R3 + (-4))] = S.R15
        -- 0x0003abcc JAL
        S.R1 = 0x3abd0
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3aba8] = 10

EsoDoom.AotBlocks[0x3abd0] = function(S)
        -- 0x0003abd0 LW
        S.R15 = S.mem[(S.R3 + (-4))] or 0
        -- 0x0003abd4 SW
        S.mem[(S.R3 + (-52))] = S.R10
        -- 0x0003abd8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003abdc SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003abe0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003abe4 JAL
        S.R1 = 0x3abe8
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3abd0] = 6

EsoDoom.AotBlocks[0x3abe8] = function(S)
        -- 0x0003abe8 LW
        S.R15 = S.mem[(S.R3 + (-4))] or 0
        -- 0x0003abec SW
        S.mem[(S.R3 + (-56))] = S.R10
        -- 0x0003abf0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003abf4 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003abf8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003abfc JAL
        S.R1 = 0x3ac00
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3abe8] = 6

EsoDoom.AotBlocks[0x3ac00] = function(S)
        -- 0x0003ac00 LW
        S.R15 = S.mem[(S.R3 + (-4))] or 0
        -- 0x0003ac04 SW
        S.mem[(S.R3 + (-60))] = S.R10
        -- 0x0003ac08 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3acb0 else S.pc = 0x3ac0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac00] = 3

EsoDoom.AotBlocks[0x3ac0c] = function(S)
        -- 0x0003ac0c SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x0003ac10 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ac14 JAL
        S.pc = 0x3ac98
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac0c] = 3

EsoDoom.AotBlocks[0x3ac18] = function(S)
        -- 0x0003ac18 LW
        S.R10 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003ac1c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003ac20 ADD
        S.R10 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x0003ac24 JAL
        S.R1 = 0x3ac28
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac18] = 4

EsoDoom.AotBlocks[0x3ac28] = function(S)
        -- 0x0003ac28 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ac2c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ac30 LW
        S.R14 = S.mem[(S.R3 + (-52))] or 0
        -- 0x0003ac34 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003ac38 SLLI
        S.R13 = BitAnd((S.R21 * 4), 0xFFFFFFFF)
        -- 0x0003ac3c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0003ac40 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003ac44 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003ac48 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0003ac4c LBU
        do local a = S.R10 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ac50 LBU
        do local a = S.R10 + (4); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ac54 LW
        S.R14 = S.mem[(S.R3 + (-56))] or 0
        -- 0x0003ac58 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003ac5c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0003ac60 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003ac64 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003ac68 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0003ac6c LBU
        do local a = S.R10 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ac70 LBU
        do local a = S.R10 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ac74 LW
        S.R14 = S.mem[(S.R3 + (-60))] or 0
        -- 0x0003ac78 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003ac7c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0003ac80 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003ac84 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003ac88 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0003ac8c LW
        S.R15 = S.mem[(S.R3 + (-4))] or 0
        -- 0x0003ac90 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0003ac94 BGE
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3acac else S.pc = 0x3ac98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac28] = 28

EsoDoom.AotBlocks[0x3ac98] = function(S)
        -- 0x0003ac98 ANDI
        S.R15 = EsoDoom.BitAnd(S.R21, 0x3f)
        -- 0x0003ac9c BNE
        if S.R15 ~= S.R0 then S.pc = 0x3ac18 else S.pc = 0x3aca0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac98] = 2

EsoDoom.AotBlocks[0x3aca0] = function(S)
        -- 0x0003aca0 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003aca4 JAL
        S.R1 = 0x3aca8
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x3aca0] = 2

EsoDoom.AotBlocks[0x3aca8] = function(S)
        -- 0x0003aca8 JAL
        S.pc = 0x3ac18
        return
end
EsoDoom.AotBlockInsnCounts[0x3aca8] = 1

EsoDoom.AotBlocks[0x3acac] = function(S)
        -- 0x0003acac LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003acb0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003acb4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003acb8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003acbc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003acc0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003acc4 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003acc8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003accc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3acac] = 9

EsoDoom.AotBlocks[0x3acb0] = function(S)
        -- 0x0003acb0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003acb4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003acb8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003acbc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003acc0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003acc4 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003acc8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003accc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3acb0] = 8

EsoDoom.AotBlocks[0x3acd0] = function(S)
        -- 0x0003acd0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003acd4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003acd8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003acdc JAL
        S.R1 = 0x3ace0
        S.pc = 0x3a538
        return
end
EsoDoom.AotBlockInsnCounts[0x3acd0] = 4

EsoDoom.AotBlocks[0x3ace0] = function(S)
        -- 0x0003ace0 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003ace4 JAL
        S.R1 = 0x3ace8
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ace0] = 2

EsoDoom.AotBlocks[0x3ace8] = function(S)
        -- 0x0003ace8 LUI
        S.R10 = 0x6a000
        -- 0x0003acec ADDI
        S.R10 = BitAnd((S.R10 + (-808)), 0xFFFFFFFF)
        -- 0x0003acf0 JAL
        S.R1 = 0x3acf4
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ace8] = 3

EsoDoom.AotBlocks[0x3acf4] = function(S)
        -- 0x0003acf4 LUI
        S.R14 = 0x6a000
        -- 0x0003acf8 ADDI
        S.R15 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0003acfc ADDI
        S.R10 = BitAnd((S.R14 + (-800)), 0xFFFFFFFF)
        -- 0x0003ad00 SW
        S.mem[(S.R3 + (16))] = S.R15
        -- 0x0003ad04 JAL
        S.R1 = 0x3ad08
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3acf4] = 5

EsoDoom.AotBlocks[0x3ad08] = function(S)
        -- 0x0003ad08 LW
        S.R14 = S.mem[(S.R3 + (16))] or 0
        -- 0x0003ad0c ADDI
        S.R15 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003ad10 SW
        S.mem[(S.R3 + (12))] = S.R15
        -- 0x0003ad14 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0003ad18 ADDI
        S.R10 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003ad1c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003ad20 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003ad24 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ad28 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003ad2c SW
        S.mem[(S.R3 + (8))] = S.R15
        -- 0x0003ad30 JAL
        S.R1 = 0x3ad34
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad08] = 11

EsoDoom.AotBlocks[0x3ad34] = function(S)
        -- 0x0003ad34 LW
        S.R15 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003ad38 SW
        S.mem[(S.R3 + (-44))] = S.R10
        -- 0x0003ad3c BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ad58 else S.pc = 0x3ad40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad34] = 3

EsoDoom.AotBlocks[0x3ad40] = function(S)
        -- 0x0003ad40 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ad44 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0003ad48 LW
        S.R14 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003ad4c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003ad50 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0003ad54 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ad44 else S.pc = 0x3ad58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad40] = 6

EsoDoom.AotBlocks[0x3ad44] = function(S)
        -- 0x0003ad44 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0003ad48 LW
        S.R14 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003ad4c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003ad50 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0003ad54 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ad44 else S.pc = 0x3ad58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad44] = 5

EsoDoom.AotBlocks[0x3ad58] = function(S)
        -- 0x0003ad58 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003ad5c JAL
        S.R1 = 0x3ad60
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad58] = 2

EsoDoom.AotBlocks[0x3ad60] = function(S)
        -- 0x0003ad60 JAL
        S.R1 = 0x3ad64
        S.pc = 0x3ab6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad60] = 1

EsoDoom.AotBlocks[0x3ad64] = function(S)
        -- 0x0003ad64 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003ad68 JAL
        S.R1 = 0x3ad6c
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad64] = 2

EsoDoom.AotBlocks[0x3ad6c] = function(S)
        -- 0x0003ad6c LUI
        S.R10 = 0x6a000
        -- 0x0003ad70 ADDI
        S.R10 = BitAnd((S.R10 + (-792)), 0xFFFFFFFF)
        -- 0x0003ad74 JAL
        S.R1 = 0x3ad78
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad6c] = 3

EsoDoom.AotBlocks[0x3ad78] = function(S)
        -- 0x0003ad78 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003ad7c JAL
        S.R1 = 0x3ad80
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad78] = 2

EsoDoom.AotBlocks[0x3ad80] = function(S)
        -- 0x0003ad80 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ad84 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003ad88 SW
        S.mem[(S.R3 + (-64))] = S.R10
        -- 0x0003ad8c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003ad90 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad80] = 5

EsoDoom.AotBlocks[0x3ad94] = function(S)
        -- 0x0003ad94 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0003ad98 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0003ad9c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0003ada0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ada4 JAL
        S.R1 = 0x3ada8
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad94] = 5

EsoDoom.AotBlocks[0x3ada8] = function(S)
        -- 0x0003ada8 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003adac ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003adb0 BEQ
        if S.R10 == S.R14 then S.pc = 0x3adcc else S.pc = 0x3adb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ada8] = 3

EsoDoom.AotBlocks[0x3adb4] = function(S)
        -- 0x0003adb4 LW
        S.R10 = S.mem[(S.R3 + (16))] or 0
        -- 0x0003adb8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003adbc LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003adc0 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003adc4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003adc8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3adb4] = 6

EsoDoom.AotBlocks[0x3adcc] = function(S)
        -- 0x0003adcc SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0003add0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003add4 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x0003add8 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003addc SB
        do local a = S.R2 + (28)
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
        -- 0x0003ade0 JAL
        S.R1 = 0x3ade4
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3adcc] = 6

EsoDoom.AotBlocks[0x3ade4] = function(S)
        -- 0x0003ade4 LUI
        S.R10 = 0x6a000
        -- 0x0003ade8 ADDI
        S.R11 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x0003adec ADDI
        S.R10 = BitAnd((S.R10 + (-780)), 0xFFFFFFFF)
        -- 0x0003adf0 JAL
        S.R1 = 0x3adf4
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3ade4] = 4

EsoDoom.AotBlocks[0x3adf4] = function(S)
        -- 0x0003adf4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003adf8 LW
        S.R10 = S.mem[(S.R3 + (16))] or 0
        -- 0x0003adfc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003ae00 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003ae04 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003ae08 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003ae0c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3adf4] = 7

EsoDoom.AotBlocks[0x3ae10] = function(S)
        -- 0x0003ae10 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ae14 ADDI
        S.R15 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0003ae18 BEQ
        if S.R14 == S.R15 then S.pc = 0x3ae88 else S.pc = 0x3ae1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae10] = 3

EsoDoom.AotBlocks[0x3ae1c] = function(S)
        -- 0x0003ae1c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003ae20 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003ae24 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0003ae28 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003ae2c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ae30 JAL
        S.R1 = 0x3ae34
        S.pc = 0x49ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae1c] = 6

EsoDoom.AotBlocks[0x3ae34] = function(S)
        -- 0x0003ae34 LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003ae38 LW
        S.R15 = S.mem[(S.R3 + (-16))] or 0
        -- 0x0003ae3c REMU
        do local a = S.R10; local b = S.R14; local r
          if b == 0 then r = a else r = a % b end
          S.R10 = r end
        -- 0x0003ae40 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003ae44 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003ae48 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003ae4c BNE
        if S.R8 ~= S.R0 then S.pc = 0x3ae5c else S.pc = 0x3ae50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae34] = 7

EsoDoom.AotBlocks[0x3ae50] = function(S)
        -- 0x0003ae50 JAL
        S.pc = 0x3ae90
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae50] = 1

EsoDoom.AotBlocks[0x3ae54] = function(S)
        -- 0x0003ae54 LW
        S.R8 = S.mem[(S.R8 + (16))] or 0
        -- 0x0003ae58 BEQ
        if S.R8 == S.R0 then S.pc = 0x3ae90 else S.pc = 0x3ae5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae54] = 2

EsoDoom.AotBlocks[0x3ae5c] = function(S)
        -- 0x0003ae5c ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003ae60 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ae64 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003ae68 JAL
        S.R1 = 0x3ae6c
        S.pc = 0x541a0
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae5c] = 4

EsoDoom.AotBlocks[0x3ae6c] = function(S)
        -- 0x0003ae6c BNE
        if S.R10 ~= S.R0 then S.pc = 0x3ae54 else S.pc = 0x3ae70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae6c] = 1

EsoDoom.AotBlocks[0x3ae70] = function(S)
        -- 0x0003ae70 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003ae74 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ae78 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003ae7c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003ae80 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003ae84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae70] = 6

EsoDoom.AotBlocks[0x3ae88] = function(S)
        -- 0x0003ae88 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ae8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae88] = 2

EsoDoom.AotBlocks[0x3ae90] = function(S)
        -- 0x0003ae90 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ae94 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003ae98 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003ae9c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003aea0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003aea4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae90] = 6

EsoDoom.AotBlocks[0x3aea8] = function(S)
        -- 0x0003aea8 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003aeac ADDI
        S.R15 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0003aeb0 BEQ
        if S.R14 == S.R15 then S.pc = 0x3af28 else S.pc = 0x3aeb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aea8] = 3

EsoDoom.AotBlocks[0x3aeb4] = function(S)
        -- 0x0003aeb4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003aeb8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003aebc SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0003aec0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003aec4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003aec8 JAL
        S.R1 = 0x3aecc
        S.pc = 0x49ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x3aeb4] = 6

EsoDoom.AotBlocks[0x3aecc] = function(S)
        -- 0x0003aecc LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003aed0 LW
        S.R15 = S.mem[(S.R3 + (-16))] or 0
        -- 0x0003aed4 REMU
        do local a = S.R10; local b = S.R14; local r
          if b == 0 then r = a else r = a % b end
          S.R10 = r end
        -- 0x0003aed8 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003aedc ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003aee0 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003aee4 BNE
        if S.R8 ~= S.R0 then S.pc = 0x3aef4 else S.pc = 0x3aee8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aecc] = 7

EsoDoom.AotBlocks[0x3aee8] = function(S)
        -- 0x0003aee8 JAL
        S.pc = 0x3af30
        return
end
EsoDoom.AotBlockInsnCounts[0x3aee8] = 1

EsoDoom.AotBlocks[0x3aeec] = function(S)
        -- 0x0003aeec LW
        S.R8 = S.mem[(S.R8 + (16))] or 0
        -- 0x0003aef0 BEQ
        if S.R8 == S.R0 then S.pc = 0x3af30 else S.pc = 0x3aef4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aeec] = 2

EsoDoom.AotBlocks[0x3aef4] = function(S)
        -- 0x0003aef4 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003aef8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003aefc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003af00 JAL
        S.R1 = 0x3af04
        S.pc = 0x541a0
        return
end
EsoDoom.AotBlockInsnCounts[0x3aef4] = 4

EsoDoom.AotBlocks[0x3af04] = function(S)
        -- 0x0003af04 BNE
        if S.R10 ~= S.R0 then S.pc = 0x3aeec else S.pc = 0x3af08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af04] = 1

EsoDoom.AotBlocks[0x3af08] = function(S)
        -- 0x0003af08 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003af0c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003af10 BEQ
        if S.R10 == S.R15 then S.pc = 0x3af30 else S.pc = 0x3af14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af08] = 3

EsoDoom.AotBlocks[0x3af14] = function(S)
        -- 0x0003af14 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003af18 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003af1c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003af20 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003af24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af14] = 5

EsoDoom.AotBlocks[0x3af28] = function(S)
        -- 0x0003af28 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003af2c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af28] = 2

EsoDoom.AotBlocks[0x3af30] = function(S)
        -- 0x0003af30 LUI
        S.R10 = 0x6a000
        -- 0x0003af34 ADDI
        S.R10 = BitAnd((S.R10 + (-748)), 0xFFFFFFFF)
        -- 0x0003af38 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003af3c JAL
        S.R1 = 0x3af40
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3af30] = 4

EsoDoom.AotBlocks[0x3af40] = function(S)
        -- 0x0003af40 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003af44 JAL
        S.pc = 0x3af14
        return
end
EsoDoom.AotBlockInsnCounts[0x3af40] = 2

EsoDoom.AotBlocks[0x3af48] = function(S)
        -- 0x0003af48 LW
        S.R15 = S.mem[(S.R3 + (-816))] or 0
        -- 0x0003af4c BEQ
        if S.R15 == S.R0 then S.pc = 0x3af54 else S.pc = 0x3af50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af48] = 2

EsoDoom.AotBlocks[0x3af50] = function(S)
        -- 0x0003af50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af50] = 1

EsoDoom.AotBlocks[0x3af54] = function(S)
        -- 0x0003af54 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0003af58 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0003af5c LW
        S.R10 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003af60 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003af64 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003af68 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0003af6c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0003af70 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0003af74 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0003af78 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0003af7c SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0003af80 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0003af84 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0003af88 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0003af8c SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x0003af90 JAL
        S.R1 = 0x3af94
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3af54] = 16

EsoDoom.AotBlocks[0x3af5c] = function(S)
        -- 0x0003af5c LW
        S.R10 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003af60 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003af64 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003af68 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0003af6c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0003af70 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0003af74 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0003af78 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0003af7c SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0003af80 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0003af84 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0003af88 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0003af8c SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x0003af90 JAL
        S.R1 = 0x3af94
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3af5c] = 14

EsoDoom.AotBlocks[0x3af94] = function(S)
        -- 0x0003af94 LW
        S.R12 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003af98 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003af9c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003afa0 JAL
        S.R1 = 0x3afa4
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x3af94] = 4

EsoDoom.AotBlocks[0x3afa4] = function(S)
        -- 0x0003afa4 LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0003afa8 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3aff0 else S.pc = 0x3afac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3afa4] = 2

EsoDoom.AotBlocks[0x3afac] = function(S)
        -- 0x0003afac ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003afb0 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003afb4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003afb8 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003afbc ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0003afc0 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003afc4 LH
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
        -- 0x0003afc8 ADD
        S.R14 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0003afcc SB
        do local a = S.R14 + (0)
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
        -- 0x0003afd0 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003afd4 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003afd8 LH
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
          S.R14 = h end
        -- 0x0003afdc ADDI
        S.R15 = BitAnd((S.R15 + (88)), 0xFFFFFFFF)
        -- 0x0003afe0 ADD
        S.R14 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0003afe4 SB
        do local a = S.R14 + (0)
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
        -- 0x0003afe8 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0003afec BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3afb8 else S.pc = 0x3aff0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3afac] = 17

EsoDoom.AotBlocks[0x3afb8] = function(S)
        -- 0x0003afb8 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003afbc ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0003afc0 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003afc4 LH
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
        -- 0x0003afc8 ADD
        S.R14 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0003afcc SB
        do local a = S.R14 + (0)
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
        -- 0x0003afd0 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003afd4 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003afd8 LH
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
          S.R14 = h end
        -- 0x0003afdc ADDI
        S.R15 = BitAnd((S.R15 + (88)), 0xFFFFFFFF)
        -- 0x0003afe0 ADD
        S.R14 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0003afe4 SB
        do local a = S.R14 + (0)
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
        -- 0x0003afe8 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0003afec BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3afb8 else S.pc = 0x3aff0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3afb8] = 14

EsoDoom.AotBlocks[0x3aff0] = function(S)
        -- 0x0003aff0 LW
        S.R14 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003aff4 SW
        S.mem[(S.R3 + (-68))] = S.R0
        -- 0x0003aff8 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003affc BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b014 else S.pc = 0x3b000 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aff0] = 4

EsoDoom.AotBlocks[0x3b000] = function(S)
        -- 0x0003b000 ADD
        S.R15 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x0003b004 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b008 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3b294 else S.pc = 0x3b00c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b000] = 3

EsoDoom.AotBlocks[0x3b00c] = function(S)
        -- 0x0003b00c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003b010 BLT
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b000 else S.pc = 0x3b014 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b00c] = 2

EsoDoom.AotBlocks[0x3b014] = function(S)
        -- 0x0003b014 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003b018 JAL
        S.R1 = 0x3b01c
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x3b014] = 2

EsoDoom.AotBlocks[0x3b01c] = function(S)
        -- 0x0003b01c LW
        S.R10 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003b020 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b024 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b028 JAL
        S.R1 = 0x3b02c
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3b01c] = 4

EsoDoom.AotBlocks[0x3b02c] = function(S)
        -- 0x0003b02c LW
        S.R12 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003b030 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b034 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003b038 JAL
        S.R1 = 0x3b03c
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x3b02c] = 4

EsoDoom.AotBlocks[0x3b03c] = function(S)
        -- 0x0003b03c LW
        S.R15 = S.mem[(S.R3 + (-220))] or 0
        -- 0x0003b040 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b09c else S.pc = 0x3b044 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b03c] = 2

EsoDoom.AotBlocks[0x3b044] = function(S)
        -- 0x0003b044 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b048 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b04c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b050 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003b054 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0003b058 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b05c LH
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
        -- 0x0003b060 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003b064 SB
        do local a = S.R14 + (0)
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
        -- 0x0003b068 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003b06c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b070 LH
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
          S.R14 = h end
        -- 0x0003b074 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003b078 SB
        do local a = S.R14 + (0)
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
        -- 0x0003b07c LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003b080 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b084 LH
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
          S.R14 = h end
        -- 0x0003b088 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x0003b08c ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003b090 SB
        do local a = S.R14 + (0)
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
        -- 0x0003b094 LW
        S.R14 = S.mem[(S.R3 + (-220))] or 0
        -- 0x0003b098 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b050 else S.pc = 0x3b09c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b044] = 22

EsoDoom.AotBlocks[0x3b050] = function(S)
        -- 0x0003b050 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003b054 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0003b058 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b05c LH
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
        -- 0x0003b060 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003b064 SB
        do local a = S.R14 + (0)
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
        -- 0x0003b068 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003b06c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b070 LH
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
          S.R14 = h end
        -- 0x0003b074 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003b078 SB
        do local a = S.R14 + (0)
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
        -- 0x0003b07c LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003b080 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b084 LH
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
          S.R14 = h end
        -- 0x0003b088 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x0003b08c ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003b090 SB
        do local a = S.R14 + (0)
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
        -- 0x0003b094 LW
        S.R14 = S.mem[(S.R3 + (-220))] or 0
        -- 0x0003b098 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b050 else S.pc = 0x3b09c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b050] = 19

EsoDoom.AotBlocks[0x3b09c] = function(S)
        -- 0x0003b09c LW
        S.R15 = S.mem[(S.R3 + (396))] or 0
        -- 0x0003b0a0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b0a4 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003b0a8 SB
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
        -- 0x0003b0ac LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003b0b0 SW
        S.mem[(S.R3 + (-72))] = S.R0
        -- 0x0003b0b4 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b0b8 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b140 else S.pc = 0x3b0bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b09c] = 8

EsoDoom.AotBlocks[0x3b0bc] = function(S)
        -- 0x0003b0bc JAL
        S.pc = 0x3b0c8
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0bc] = 1

EsoDoom.AotBlocks[0x3b0c0] = function(S)
        -- 0x0003b0c0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003b0c4 BGE
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b140 else S.pc = 0x3b0c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0c0] = 2

EsoDoom.AotBlocks[0x3b0c8] = function(S)
        -- 0x0003b0c8 ADD
        S.R15 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0003b0cc LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b0d0 BEQ
        if S.R15 == S.R0 then S.pc = 0x3b0c0 else S.pc = 0x3b0d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0c8] = 3

EsoDoom.AotBlocks[0x3b0d4] = function(S)
        -- 0x0003b0d4 LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x0003b0d8 SLLI
        S.R13 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0003b0dc ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b0e0 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b0e4 LH
        do local a = S.R8 + (20); local m = a % 4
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
        -- 0x0003b0e8 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b0c0 else S.pc = 0x3b0ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0d4] = 6

EsoDoom.AotBlocks[0x3b0ec] = function(S)
        -- 0x0003b0ec ADDI
        S.R22 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x0003b0f0 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b0f4 LW
        S.R10 = S.mem[(S.R22 + (0))] or 0
        -- 0x0003b0f8 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003b0fc LW
        S.R13 = S.mem[(S.R3 + (-72))] or 0
        -- 0x0003b100 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b104 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b108 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b10c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b110 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003b114 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b118 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0003b11c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b120 SW
        S.mem[(S.R3 + (-72))] = S.R15
        -- 0x0003b124 JAL
        S.R1 = 0x3b128
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0ec] = 15

EsoDoom.AotBlocks[0x3b0f4] = function(S)
        -- 0x0003b0f4 LW
        S.R10 = S.mem[(S.R22 + (0))] or 0
        -- 0x0003b0f8 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003b0fc LW
        S.R13 = S.mem[(S.R3 + (-72))] or 0
        -- 0x0003b100 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b104 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b108 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b10c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b110 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003b114 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b118 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0003b11c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b120 SW
        S.mem[(S.R3 + (-72))] = S.R15
        -- 0x0003b124 JAL
        S.R1 = 0x3b128
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0f4] = 13

EsoDoom.AotBlocks[0x3b128] = function(S)
        -- 0x0003b128 LH
        do local a = S.R8 + (20); local m = a % 4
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
        -- 0x0003b12c ADDI
        S.R22 = BitAnd((S.R22 + (8)), 0xFFFFFFFF)
        -- 0x0003b130 BLT
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b0f4 else S.pc = 0x3b134 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b128] = 3

EsoDoom.AotBlocks[0x3b134] = function(S)
        -- 0x0003b134 LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003b138 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003b13c BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b0c8 else S.pc = 0x3b140 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b134] = 3

EsoDoom.AotBlocks[0x3b140] = function(S)
        -- 0x0003b140 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003b144 JAL
        S.R1 = 0x3b148
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x3b140] = 2

EsoDoom.AotBlocks[0x3b148] = function(S)
        -- 0x0003b148 LW
        S.R10 = S.mem[(S.R3 + (432))] or 0
        -- 0x0003b14c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b150 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b154 JAL
        S.R1 = 0x3b158
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3b148] = 4

EsoDoom.AotBlocks[0x3b158] = function(S)
        -- 0x0003b158 LW
        S.R12 = S.mem[(S.R3 + (432))] or 0
        -- 0x0003b15c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b160 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003b164 JAL
        S.R1 = 0x3b168
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x3b158] = 4

EsoDoom.AotBlocks[0x3b168] = function(S)
        -- 0x0003b168 LUI
        S.R13 = 0x49a000
        -- 0x0003b16c ADDI
        S.R13 = BitAnd((S.R13 + (1528)), 0xFFFFFFFF)
        -- 0x0003b170 LW
        S.R15 = S.mem[(S.R13 + (4))] or 0
        -- 0x0003b174 BEQ
        if S.R15 == S.R13 then S.pc = 0x3b194 else S.pc = 0x3b178 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b168] = 4

EsoDoom.AotBlocks[0x3b178] = function(S)
        -- 0x0003b178 LUI
        S.R12 = 0x2b000
        -- 0x0003b17c ADDI
        S.R12 = BitAnd((S.R12 + (-1920)), 0xFFFFFFFF)
        -- 0x0003b180 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b184 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0003b188 BEQ
        if S.R14 == S.R12 then S.pc = 0x3b2d8 else S.pc = 0x3b18c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b178] = 5

EsoDoom.AotBlocks[0x3b184] = function(S)
        -- 0x0003b184 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0003b188 BEQ
        if S.R14 == S.R12 then S.pc = 0x3b2d8 else S.pc = 0x3b18c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b184] = 2

EsoDoom.AotBlocks[0x3b18c] = function(S)
        -- 0x0003b18c LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003b190 BNE
        if S.R15 ~= S.R13 then S.pc = 0x3b184 else S.pc = 0x3b194 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b18c] = 2

EsoDoom.AotBlocks[0x3b194] = function(S)
        -- 0x0003b194 LW
        S.R14 = S.mem[(S.R3 + (432))] or 0
        -- 0x0003b198 SW
        S.mem[(S.R3 + (-76))] = S.R0
        -- 0x0003b19c ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b1a0 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b25c else S.pc = 0x3b1a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b194] = 4

EsoDoom.AotBlocks[0x3b1a4] = function(S)
        -- 0x0003b1a4 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x0003b1a8 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x0003b1ac JAL
        S.pc = 0x3b1b8
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1a4] = 3

EsoDoom.AotBlocks[0x3b1b0] = function(S)
        -- 0x0003b1b0 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x0003b1b4 BGE
        do local a = S.R19; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b254 else S.pc = 0x3b1b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1b0] = 2

EsoDoom.AotBlocks[0x3b1b8] = function(S)
        -- 0x0003b1b8 ADD
        S.R15 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x0003b1bc LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b1c0 BEQ
        if S.R15 == S.R0 then S.pc = 0x3b1b0 else S.pc = 0x3b1c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1b8] = 3

EsoDoom.AotBlocks[0x3b1c4] = function(S)
        -- 0x0003b1c4 LW
        S.R15 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003b1c8 SLLI
        S.R20 = BitAnd((S.R19 * 8), 0xFFFFFFFF)
        -- 0x0003b1cc ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0003b1d0 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b1d4 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b1b0 else S.pc = 0x3b1d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1c4] = 5

EsoDoom.AotBlocks[0x3b1d8] = function(S)
        -- 0x0003b1d8 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b1dc ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b1e0 LW
        S.R8 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003b1e4 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0003b1e8 ADDI
        S.R24 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0003b1ec ADDI
        S.R8 = BitAnd((S.R8 + (20)), 0xFFFFFFFF)
        -- 0x0003b1f0 LH
        do local a = S.R24 + (0); local m = a % 4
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
        -- 0x0003b1f4 LW
        S.R15 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003b1f8 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003b1fc LW
        S.R13 = S.mem[(S.R3 + (-76))] or 0
        -- 0x0003b200 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003b204 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b208 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b20c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b210 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b214 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003b218 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b21c ADDI
        S.R24 = BitAnd((S.R24 + (2)), 0xFFFFFFFF)
        -- 0x0003b220 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b224 SW
        S.mem[(S.R3 + (-76))] = S.R15
        -- 0x0003b228 JAL
        S.R1 = 0x3b22c
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1d8] = 21

EsoDoom.AotBlocks[0x3b1e0] = function(S)
        -- 0x0003b1e0 LW
        S.R8 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003b1e4 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0003b1e8 ADDI
        S.R24 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0003b1ec ADDI
        S.R8 = BitAnd((S.R8 + (20)), 0xFFFFFFFF)
        -- 0x0003b1f0 LH
        do local a = S.R24 + (0); local m = a % 4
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
        -- 0x0003b1f4 LW
        S.R15 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003b1f8 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003b1fc LW
        S.R13 = S.mem[(S.R3 + (-76))] or 0
        -- 0x0003b200 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003b204 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b208 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b20c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b210 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b214 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003b218 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b21c ADDI
        S.R24 = BitAnd((S.R24 + (2)), 0xFFFFFFFF)
        -- 0x0003b220 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b224 SW
        S.mem[(S.R3 + (-76))] = S.R15
        -- 0x0003b228 JAL
        S.R1 = 0x3b22c
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1e0] = 19

EsoDoom.AotBlocks[0x3b1f0] = function(S)
        -- 0x0003b1f0 LH
        do local a = S.R24 + (0); local m = a % 4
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
        -- 0x0003b1f4 LW
        S.R15 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003b1f8 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003b1fc LW
        S.R13 = S.mem[(S.R3 + (-76))] or 0
        -- 0x0003b200 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003b204 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b208 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b20c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b210 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b214 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003b218 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b21c ADDI
        S.R24 = BitAnd((S.R24 + (2)), 0xFFFFFFFF)
        -- 0x0003b220 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b224 SW
        S.mem[(S.R3 + (-76))] = S.R15
        -- 0x0003b228 JAL
        S.R1 = 0x3b22c
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1f0] = 15

EsoDoom.AotBlocks[0x3b22c] = function(S)
        -- 0x0003b22c BNE
        if S.R8 ~= S.R24 then S.pc = 0x3b1f0 else S.pc = 0x3b230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b22c] = 1

EsoDoom.AotBlocks[0x3b230] = function(S)
        -- 0x0003b230 LW
        S.R15 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003b234 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003b238 ADDI
        S.R18 = BitAnd((S.R18 + (28)), 0xFFFFFFFF)
        -- 0x0003b23c ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0003b240 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b244 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b1e0 else S.pc = 0x3b248 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b230] = 6

