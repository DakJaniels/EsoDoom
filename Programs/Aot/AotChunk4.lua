-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x1e270] = function(S)
        -- 0x0001e270 LW
        S.R14 = S.mem[(S.R3 + (-1012))] or 0
        -- 0x0001e274 BEQ
        if S.R14 == S.R0 then S.pc = 0x1e28c else S.pc = 0x1e278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e270] = 2

EsoDoom.AotBlocks[0x1e278] = function(S)
        -- 0x0001e278 LW
        S.R14 = S.mem[(S.R3 + (-1624))] or 0
        -- 0x0001e27c BNE
        if S.R14 ~= S.R15 then S.pc = 0x1e28c else S.pc = 0x1e280 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e278] = 2

EsoDoom.AotBlocks[0x1e280] = function(S)
        -- 0x0001e280 JAL
        S.R1 = 0x1e284
        S.pc = 0x17f98
        return
end
EsoDoom.AotBlockInsnCounts[0x1e280] = 1

EsoDoom.AotBlocks[0x1e284] = function(S)
        -- 0x0001e284 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e288 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e284] = 2

EsoDoom.AotBlocks[0x1e28c] = function(S)
        -- 0x0001e28c BEQ
        if S.R15 == S.R0 then S.pc = 0x1e298 else S.pc = 0x1e290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e28c] = 1

EsoDoom.AotBlocks[0x1e290] = function(S)
        -- 0x0001e290 LW
        S.R14 = S.mem[(S.R3 + (-596))] or 0
        -- 0x0001e294 BEQ
        if S.R14 == S.R15 then S.pc = 0x1e280 else S.pc = 0x1e298 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e290] = 2

EsoDoom.AotBlocks[0x1e298] = function(S)
        -- 0x0001e298 LW
        S.R11 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001e29c BNE
        if S.R11 ~= S.R0 then S.pc = 0x1e3f4 else S.pc = 0x1e2a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e298] = 2

EsoDoom.AotBlocks[0x1e2a0] = function(S)
        -- 0x0001e2a0 LW
        S.R13 = S.mem[(S.R3 + (-1672))] or 0
        -- 0x0001e2a4 BEQ
        if S.R13 == S.R15 then S.pc = 0x1e65c else S.pc = 0x1e2a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2a0] = 2

EsoDoom.AotBlocks[0x1e2a8] = function(S)
        -- 0x0001e2a8 LW
        S.R13 = S.mem[(S.R3 + (-1668))] or 0
        -- 0x0001e2ac BEQ
        if S.R13 == S.R15 then S.pc = 0x1e768 else S.pc = 0x1e2b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2a8] = 2

EsoDoom.AotBlocks[0x1e2b0] = function(S)
        -- 0x0001e2b0 LW
        S.R13 = S.mem[(S.R3 + (-1624))] or 0
        -- 0x0001e2b4 BEQ
        if S.R13 == S.R15 then S.pc = 0x1e930 else S.pc = 0x1e2b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2b0] = 2

EsoDoom.AotBlocks[0x1e2b8] = function(S)
        -- 0x0001e2b8 LW
        S.R13 = S.mem[(S.R3 + (-1628))] or 0
        -- 0x0001e2bc BEQ
        if S.R13 == S.R15 then S.pc = 0x1e9a4 else S.pc = 0x1e2c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2b8] = 2

EsoDoom.AotBlocks[0x1e2c0] = function(S)
        -- 0x0001e2c0 LW
        S.R13 = S.mem[(S.R3 + (-1632))] or 0
        -- 0x0001e2c4 BEQ
        if S.R13 == S.R15 then S.pc = 0x1e9f0 else S.pc = 0x1e2c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2c0] = 2

EsoDoom.AotBlocks[0x1e2c8] = function(S)
        -- 0x0001e2c8 LW
        S.R13 = S.mem[(S.R3 + (-1636))] or 0
        -- 0x0001e2cc BEQ
        if S.R13 == S.R15 then S.pc = 0x1ea9c else S.pc = 0x1e2d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2c8] = 2

EsoDoom.AotBlocks[0x1e2d0] = function(S)
        -- 0x0001e2d0 LW
        S.R13 = S.mem[(S.R3 + (-1640))] or 0
        -- 0x0001e2d4 BEQ
        if S.R13 == S.R15 then S.pc = 0x1eabc else S.pc = 0x1e2d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2d0] = 2

EsoDoom.AotBlocks[0x1e2d8] = function(S)
        -- 0x0001e2d8 LW
        S.R13 = S.mem[(S.R3 + (-1644))] or 0
        -- 0x0001e2dc BEQ
        if S.R13 == S.R15 then S.pc = 0x1eacc else S.pc = 0x1e2e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2d8] = 2

EsoDoom.AotBlocks[0x1e2e0] = function(S)
        -- 0x0001e2e0 LW
        S.R13 = S.mem[(S.R3 + (-1648))] or 0
        -- 0x0001e2e4 BEQ
        if S.R13 == S.R15 then S.pc = 0x1eb7c else S.pc = 0x1e2e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2e0] = 2

EsoDoom.AotBlocks[0x1e2e8] = function(S)
        -- 0x0001e2e8 LW
        S.R13 = S.mem[(S.R3 + (-1652))] or 0
        -- 0x0001e2ec BEQ
        if S.R13 == S.R15 then S.pc = 0x1ea38 else S.pc = 0x1e2f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2e8] = 2

EsoDoom.AotBlocks[0x1e2f0] = function(S)
        -- 0x0001e2f0 LW
        S.R13 = S.mem[(S.R3 + (-1656))] or 0
        -- 0x0001e2f4 BEQ
        if S.R13 == S.R15 then S.pc = 0x1ebac else S.pc = 0x1e2f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2f0] = 2

EsoDoom.AotBlocks[0x1e2f8] = function(S)
        -- 0x0001e2f8 LW
        S.R13 = S.mem[(S.R3 + (-1660))] or 0
        -- 0x0001e2fc BEQ
        if S.R13 == S.R15 then S.pc = 0x1ebd4 else S.pc = 0x1e300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2f8] = 2

EsoDoom.AotBlocks[0x1e300] = function(S)
        -- 0x0001e300 LW
        S.R13 = S.mem[(S.R3 + (-1664))] or 0
        -- 0x0001e304 BEQ
        if S.R13 == S.R15 then S.pc = 0x1eb00 else S.pc = 0x1e308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e300] = 2

EsoDoom.AotBlocks[0x1e308] = function(S)
        -- 0x0001e308 LW
        S.R13 = S.mem[(S.R3 + (-1588))] or 0
        -- 0x0001e30c BNE
        if S.R13 ~= S.R15 then S.pc = 0x1df48 else S.pc = 0x1e310 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e308] = 2

EsoDoom.AotBlocks[0x1e310] = function(S)
        -- 0x0001e310 LUI
        S.R15 = 0x490000
        -- 0x0001e314 ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
        -- 0x0001e318 LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R11 = h end
        -- 0x0001e31c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e320 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001e324 SH
        do local a = S.R3 + (-540)
          local v = S.R11; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x0001e328 SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001e32c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e330 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e310] = 9

EsoDoom.AotBlocks[0x1e334] = function(S)
        -- 0x0001e334 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001e338 JAL
        S.pc = 0x1df68
        return
end
EsoDoom.AotBlockInsnCounts[0x1e334] = 2

EsoDoom.AotBlocks[0x1e33c] = function(S)
        -- 0x0001e33c LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001e340 JAL
        S.pc = 0x1df70
        return
end
EsoDoom.AotBlockInsnCounts[0x1e33c] = 2

EsoDoom.AotBlocks[0x1e344] = function(S)
        -- 0x0001e344 LUI
        S.R17 = 0x1d000
        -- 0x0001e348 ADDI
        S.R17 = BitAnd((S.R17 + (1504)), 0xFFFFFFFF)
        -- 0x0001e34c LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x0001e350 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffb)
        -- 0x0001e354 BEQ
        if S.R15 == S.R0 then S.pc = 0x1e4e4 else S.pc = 0x1e358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e344] = 5

EsoDoom.AotBlocks[0x1e34c] = function(S)
        -- 0x0001e34c LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x0001e350 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffb)
        -- 0x0001e354 BEQ
        if S.R15 == S.R0 then S.pc = 0x1e4e4 else S.pc = 0x1e358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e34c] = 3

EsoDoom.AotBlocks[0x1e358] = function(S)
        -- 0x0001e358 LUI
        S.R15 = 0x484000
        -- 0x0001e35c ADDI
        S.R13 = BitAnd((S.R15 + (524)), 0xFFFFFFFF)
        -- 0x0001e360 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x0001e364 LUI
        S.R12 = 0x80000000
        -- 0x0001e368 ADDI
        S.R12 = BitAnd((S.R12 + (7)), 0xFFFFFFFF)
        -- 0x0001e36c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R12)
        -- 0x0001e370 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1e380 else S.pc = 0x1e374 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e358] = 7

EsoDoom.AotBlocks[0x1e360] = function(S)
        -- 0x0001e360 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x0001e364 LUI
        S.R12 = 0x80000000
        -- 0x0001e368 ADDI
        S.R12 = BitAnd((S.R12 + (7)), 0xFFFFFFFF)
        -- 0x0001e36c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R12)
        -- 0x0001e370 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1e380 else S.pc = 0x1e374 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e360] = 5

EsoDoom.AotBlocks[0x1e374] = function(S)
        -- 0x0001e374 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001e378 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xfffffff8), 0xFFFFFFFF)
        -- 0x0001e37c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001e380 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001e384 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0001e388 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001e38c LUI
        S.R12 = 0x69000
        -- 0x0001e390 LUI
        S.R15 = 0x499000
        -- 0x0001e394 ADDI
        S.R12 = BitAnd((S.R12 + (-900)), 0xFFFFFFFF)
        -- 0x0001e398 ADDI
        S.R10 = BitAnd((S.R15 + (-1356)), 0xFFFFFFFF)
        -- 0x0001e39c ADDI
        S.R11 = BitAnd((S.R0 + (160)), 0xFFFFFFFF)
        -- 0x0001e3a0 SW
        S.mem[(S.R2 + (24))] = S.R6
        -- 0x0001e3a4 SW
        S.mem[(S.R2 + (20))] = S.R17
        -- 0x0001e3a8 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x0001e3ac SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0001e3b0 JAL
        S.R1 = 0x1e3b4
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e374] = 16

EsoDoom.AotBlocks[0x1e380] = function(S)
        -- 0x0001e380 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001e384 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0001e388 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001e38c LUI
        S.R12 = 0x69000
        -- 0x0001e390 LUI
        S.R15 = 0x499000
        -- 0x0001e394 ADDI
        S.R12 = BitAnd((S.R12 + (-900)), 0xFFFFFFFF)
        -- 0x0001e398 ADDI
        S.R10 = BitAnd((S.R15 + (-1356)), 0xFFFFFFFF)
        -- 0x0001e39c ADDI
        S.R11 = BitAnd((S.R0 + (160)), 0xFFFFFFFF)
        -- 0x0001e3a0 SW
        S.mem[(S.R2 + (24))] = S.R6
        -- 0x0001e3a4 SW
        S.mem[(S.R2 + (20))] = S.R17
        -- 0x0001e3a8 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x0001e3ac SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0001e3b0 JAL
        S.R1 = 0x1e3b4
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e380] = 13

EsoDoom.AotBlocks[0x1e3b4] = function(S)
        -- 0x0001e3b4 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e3b8 LW
        S.R17 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001e3bc LW
        S.R6 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001e3c0 LW
        S.R11 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001e3c4 LW
        S.R16 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e3c8 LUI
        S.R15 = 0x499000
        -- 0x0001e3cc ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e3d0 ADDI
        S.R15 = BitAnd((S.R15 + (-1356)), 0xFFFFFFFF)
        -- 0x0001e3d4 SW
        S.mem[(S.R3 + (-512))] = S.R13
        -- 0x0001e3d8 SW
        S.mem[(S.R3 + (-516))] = S.R17
        -- 0x0001e3dc SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001e3e0 SW
        S.mem[(S.R3 + (-500))] = S.R13
        -- 0x0001e3e4 SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001e3e8 SW
        S.mem[(S.R3 + (-508))] = S.R11
        -- 0x0001e3ec ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e3f0 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e3b4] = 16

EsoDoom.AotBlocks[0x1e3f4] = function(S)
        -- 0x0001e3f4 LW
        S.R11 = S.mem[(S.R3 + (-1596))] or 0
        -- 0x0001e3f8 BEQ
        if S.R11 == S.R15 then S.pc = 0x1e7cc else S.pc = 0x1e3fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e3f4] = 2

EsoDoom.AotBlocks[0x1e3fc] = function(S)
        -- 0x0001e3fc LW
        S.R11 = S.mem[(S.R3 + (-1592))] or 0
        -- 0x0001e400 BEQ
        if S.R11 == S.R15 then S.pc = 0x1e830 else S.pc = 0x1e404 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e3fc] = 2

EsoDoom.AotBlocks[0x1e404] = function(S)
        -- 0x0001e404 LW
        S.R11 = S.mem[(S.R3 + (-1600))] or 0
        -- 0x0001e408 BEQ
        if S.R11 == S.R15 then S.pc = 0x1e880 else S.pc = 0x1e40c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e404] = 2

EsoDoom.AotBlocks[0x1e40c] = function(S)
        -- 0x0001e40c LW
        S.R11 = S.mem[(S.R3 + (-1604))] or 0
        -- 0x0001e410 BEQ
        if S.R11 == S.R15 then S.pc = 0x1e8c0 else S.pc = 0x1e414 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e40c] = 2

EsoDoom.AotBlocks[0x1e414] = function(S)
        -- 0x0001e414 LW
        S.R11 = S.mem[(S.R3 + (-1612))] or 0
        -- 0x0001e418 BEQ
        if S.R11 == S.R15 then S.pc = 0x1e95c else S.pc = 0x1e41c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e414] = 2

EsoDoom.AotBlocks[0x1e41c] = function(S)
        -- 0x0001e41c LW
        S.R11 = S.mem[(S.R3 + (-1588))] or 0
        -- 0x0001e420 BEQ
        if S.R11 == S.R15 then S.pc = 0x1ea84 else S.pc = 0x1e424 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e41c] = 2

EsoDoom.AotBlocks[0x1e424] = function(S)
        -- 0x0001e424 LW
        S.R14 = S.mem[(S.R3 + (-1608))] or 0
        -- 0x0001e428 BEQ
        if S.R14 == S.R15 then S.pc = 0x1ead8 else S.pc = 0x1e42c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e424] = 2

EsoDoom.AotBlocks[0x1e42c] = function(S)
        -- 0x0001e42c BNE
        if S.R13 ~= S.R0 then S.pc = 0x1e44c else S.pc = 0x1e430 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e42c] = 1

EsoDoom.AotBlocks[0x1e430] = function(S)
        -- 0x0001e430 ADDI
        S.R14 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0001e434 BEQ
        if S.R15 == S.R14 then S.pc = 0x1e44c else S.pc = 0x1e438 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e430] = 2

EsoDoom.AotBlocks[0x1e438] = function(S)
        -- 0x0001e438 ADDI
        S.R14 = BitAnd((S.R0 + (186)), 0xFFFFFFFF)
        -- 0x0001e43c BEQ
        if S.R15 == S.R14 then S.pc = 0x1e44c else S.pc = 0x1e440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e438] = 2

EsoDoom.AotBlocks[0x1e440] = function(S)
        -- 0x0001e440 ADDI
        S.R15 = BitAnd((S.R15 + (-197)), 0xFFFFFFFF)
        -- 0x0001e444 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e448 BLTU
        if S.R14 < S.R15 then S.pc = 0x1df48 else S.pc = 0x1e44c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e440] = 3

EsoDoom.AotBlocks[0x1e44c] = function(S)
        -- 0x0001e44c LW
        S.R6 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001e450 LH
        do local a = S.R3 + (-540); local m = a % 4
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
        -- 0x0001e454 LH
        do local a = S.R6 + (0); local m = a % 4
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
        -- 0x0001e458 ADDI
        S.R14 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x0001e45c BGE
        do local a = S.R14; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1e900 else S.pc = 0x1e460 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e44c] = 5

EsoDoom.AotBlocks[0x1e460] = function(S)
        -- 0x0001e460 LW
        S.R15 = S.mem[(S.R6 + (8))] or 0
        -- 0x0001e464 SLLI
        S.R10 = BitAnd((S.R17 * 4), 0xFFFFFFFF)
        -- 0x0001e468 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x0001e46c SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0001e470 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001e474 ADDI
        S.R15 = BitAnd((S.R15 + (36)), 0xFFFFFFFF)
        -- 0x0001e478 JAL
        S.pc = 0x1e484
        return
end
EsoDoom.AotBlockInsnCounts[0x1e460] = 7

EsoDoom.AotBlocks[0x1e47c] = function(S)
        -- 0x0001e47c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001e480 BEQ
        if S.R16 == S.R14 then S.pc = 0x1e900 else S.pc = 0x1e484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e47c] = 2

EsoDoom.AotBlocks[0x1e484] = function(S)
        -- 0x0001e484 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001e488 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x0001e48c BNE
        if S.R10 ~= S.R13 then S.pc = 0x1e47c else S.pc = 0x1e490 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e484] = 3

EsoDoom.AotBlocks[0x1e490] = function(S)
        -- 0x0001e490 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001e494 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e498 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e490] = 3

EsoDoom.AotBlocks[0x1e49c] = function(S)
        -- 0x0001e49c LW
        S.R14 = S.mem[(S.R3 + (-528))] or 0
        -- 0x0001e4a0 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1dfe4 else S.pc = 0x1e4a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e49c] = 2

EsoDoom.AotBlocks[0x1e4a4] = function(S)
        -- 0x0001e4a4 LW
        S.R11 = S.mem[(S.R3 + (-524))] or 0
        -- 0x0001e4a8 LUI
        S.R15 = 0x499000
        -- 0x0001e4ac ADDI
        S.R15 = BitAnd((S.R15 + (-1196)), 0xFFFFFFFF)
        -- 0x0001e4b0 SLLI
        S.R13 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0001e4b4 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0001e4b8 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0001e4bc ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0001e4c0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001e4c4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001e4c8 SW
        S.mem[(S.R3 + (-528))] = S.R14
        -- 0x0001e4cc SB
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
        -- 0x0001e4d0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e4d4 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e4a4] = 13

EsoDoom.AotBlocks[0x1e4d8] = function(S)
        -- 0x0001e4d8 LUI
        S.R17 = 0x1d000
        -- 0x0001e4dc ADDI
        S.R17 = BitAnd((S.R17 + (1504)), 0xFFFFFFFF)
        -- 0x0001e4e0 JAL
        S.pc = 0x1e34c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e4d8] = 3

EsoDoom.AotBlocks[0x1e4e4] = function(S)
        -- 0x0001e4e4 LUI
        S.R15 = 0x484000
        -- 0x0001e4e8 ADDI
        S.R13 = BitAnd((S.R15 + (556)), 0xFFFFFFFF)
        -- 0x0001e4ec JAL
        S.pc = 0x1e360
        return
end
EsoDoom.AotBlockInsnCounts[0x1e4e4] = 3

EsoDoom.AotBlocks[0x1e4f0] = function(S)
        -- 0x0001e4f0 SW
        S.mem[(S.R3 + (-520))] = S.R0
        -- 0x0001e4f4 LW
        S.R14 = S.mem[(S.R3 + (-524))] or 0
        -- 0x0001e4f8 LUI
        S.R10 = 0x499000
        -- 0x0001e4fc ADDI
        S.R10 = BitAnd((S.R10 + (-1196)), 0xFFFFFFFF)
        -- 0x0001e500 SLLI
        S.R15 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0001e504 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001e508 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001e50c LUI
        S.R11 = 0x499000
        -- 0x0001e510 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001e514 ADDI
        S.R11 = BitAnd((S.R11 + (-956)), 0xFFFFFFFF)
        -- 0x0001e518 ADDI
        S.R12 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0001e51c JAL
        S.R1 = 0x1e520
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1e4f0] = 12

EsoDoom.AotBlocks[0x1e520] = function(S)
        -- 0x0001e520 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e524 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e520] = 2

EsoDoom.AotBlocks[0x1e528] = function(S)
        -- 0x0001e528 LW
        S.R10 = S.mem[(S.R3 + (-524))] or 0
        -- 0x0001e52c LUI
        S.R11 = 0x499000
        -- 0x0001e530 ADDI
        S.R11 = BitAnd((S.R11 + (-1196)), 0xFFFFFFFF)
        -- 0x0001e534 SLLI
        S.R15 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0001e538 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001e53c SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001e540 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001e544 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001e548 SW
        S.mem[(S.R3 + (-520))] = S.R0
        -- 0x0001e54c BEQ
        if S.R15 == S.R0 then S.pc = 0x1dfe4 else S.pc = 0x1e550 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e528] = 10

EsoDoom.AotBlocks[0x1e550] = function(S)
        -- 0x0001e550 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0001e554 JAL
        S.R1 = 0x1e558
        S.pc = 0x186dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e550] = 2

EsoDoom.AotBlocks[0x1e558] = function(S)
        -- 0x0001e558 LW
        S.R13 = S.mem[(S.R3 + (-496))] or 0
        -- 0x0001e55c SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001e560 ADDI
        S.R14 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0001e564 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e568 BNE
        if S.R13 ~= S.R14 then S.pc = 0x1dfe4 else S.pc = 0x1e56c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e558] = 5

EsoDoom.AotBlocks[0x1e56c] = function(S)
        -- 0x0001e56c SW
        S.mem[(S.R3 + (-496))] = S.R10
        -- 0x0001e570 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e574 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e56c] = 3

EsoDoom.AotBlocks[0x1e578] = function(S)
        -- 0x0001e578 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001e57c JAL
        S.pc = 0x1df7c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e578] = 2

EsoDoom.AotBlocks[0x1e580] = function(S)
        -- 0x0001e580 LW
        S.R15 = S.mem[(S.R3 + (-1608))] or 0
        -- 0x0001e584 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e588 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e58c JAL
        S.R1 = 0x1e590
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e580] = 4

EsoDoom.AotBlocks[0x1e590] = function(S)
        -- 0x0001e590 ADDI
        S.R13 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x0001e594 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e598 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e59c SW
        S.mem[(S.R3 + (-556))] = S.R13
        -- 0x0001e5a0 JAL
        S.pc = 0x1e238
        return
end
EsoDoom.AotBlockInsnCounts[0x1e590] = 5

EsoDoom.AotBlocks[0x1e5a4] = function(S)
        -- 0x0001e5a4 LW
        S.R15 = S.mem[(S.R3 + (-1612))] or 0
        -- 0x0001e5a8 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e5ac SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e5b0 JAL
        S.R1 = 0x1e5b4
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e5a4] = 4

EsoDoom.AotBlocks[0x1e5b4] = function(S)
        -- 0x0001e5b4 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e5b8 ADDI
        S.R11 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x0001e5bc LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001e5c0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e5c4 SW
        S.mem[(S.R3 + (-556))] = S.R11
        -- 0x0001e5c8 JAL
        S.pc = 0x1e230
        return
end
EsoDoom.AotBlockInsnCounts[0x1e5b4] = 6

EsoDoom.AotBlocks[0x1e5cc] = function(S)
        -- 0x0001e5cc LW
        S.R15 = S.mem[(S.R3 + (-1612))] or 0
        -- 0x0001e5d0 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e5d4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e5d8 JAL
        S.R1 = 0x1e5dc
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e5cc] = 4

EsoDoom.AotBlocks[0x1e5dc] = function(S)
        -- 0x0001e5dc LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e5e0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e5e4 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001e5e8 ADDI
        S.R14 = BitAnd((S.R10 + (15)), 0xFFFFFFFF)
        -- 0x0001e5ec SW
        S.mem[(S.R3 + (-560))] = S.R14
        -- 0x0001e5f0 JAL
        S.pc = 0x1e1cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e5dc] = 6

EsoDoom.AotBlocks[0x1e5f4] = function(S)
        -- 0x0001e5f4 LW
        S.R15 = S.mem[(S.R3 + (-1600))] or 0
        -- 0x0001e5f8 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e5fc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e600 JAL
        S.R1 = 0x1e604
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e5f4] = 4

EsoDoom.AotBlocks[0x1e604] = function(S)
        -- 0x0001e604 LW
        S.R13 = S.mem[(S.R3 + (-576))] or 0
        -- 0x0001e608 ADDI
        S.R12 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x0001e60c ADDI
        S.R13 = BitAnd((S.R13 + (-30)), 0xFFFFFFFF)
        -- 0x0001e610 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e614 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e618 SW
        S.mem[(S.R3 + (-560))] = S.R12
        -- 0x0001e61c SW
        S.mem[(S.R3 + (-572))] = S.R13
        -- 0x0001e620 SW
        S.mem[(S.R3 + (-576))] = S.R13
        -- 0x0001e624 JAL
        S.pc = 0x1e1c0
        return
end
EsoDoom.AotBlockInsnCounts[0x1e604] = 9

EsoDoom.AotBlocks[0x1e628] = function(S)
        -- 0x0001e628 LW
        S.R15 = S.mem[(S.R3 + (-1596))] or 0
        -- 0x0001e62c SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e630 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e634 JAL
        S.R1 = 0x1e638
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e628] = 4

EsoDoom.AotBlocks[0x1e638] = function(S)
        -- 0x0001e638 LW
        S.R13 = S.mem[(S.R3 + (-568))] or 0
        -- 0x0001e63c ADDI
        S.R10 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x0001e640 SW
        S.mem[(S.R3 + (-560))] = S.R10
        -- 0x0001e644 ADDI
        S.R13 = BitAnd((S.R13 + (-30)), 0xFFFFFFFF)
        -- 0x0001e648 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e64c LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e650 SW
        S.mem[(S.R3 + (-564))] = S.R13
        -- 0x0001e654 SW
        S.mem[(S.R3 + (-568))] = S.R13
        -- 0x0001e658 JAL
        S.pc = 0x1e19c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e638] = 9

EsoDoom.AotBlocks[0x1e648] = function(S)
        -- 0x0001e648 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e64c LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e650 SW
        S.mem[(S.R3 + (-564))] = S.R13
        -- 0x0001e654 SW
        S.mem[(S.R3 + (-568))] = S.R13
        -- 0x0001e658 JAL
        S.pc = 0x1e19c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e648] = 5

EsoDoom.AotBlocks[0x1e65c] = function(S)
        -- 0x0001e65c LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x0001e660 LW
        S.R14 = S.mem[(S.R3 + (-656))] or 0
        -- 0x0001e664 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0001e668 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1df48 else S.pc = 0x1e66c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e65c] = 4

EsoDoom.AotBlocks[0x1e66c] = function(S)
        -- 0x0001e66c LW
        S.R15 = S.mem[(S.R3 + (-492))] or 0
        -- 0x0001e670 LW
        S.R10 = S.mem[(S.R3 + (-1404))] or 0
        -- 0x0001e674 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1e688 else S.pc = 0x1e678 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e66c] = 3

EsoDoom.AotBlocks[0x1e678] = function(S)
        -- 0x0001e678 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0001e67c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001e680 SW
        S.mem[(S.R3 + (-1404))] = S.R10
        -- 0x0001e684 SW
        S.mem[(S.R3 + (-492))] = S.R15
        -- 0x0001e688 LW
        S.R11 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001e68c JAL
        S.R1 = 0x1e690
        S.pc = 0x3c648
        return
end
EsoDoom.AotBlockInsnCounts[0x1e678] = 6

EsoDoom.AotBlocks[0x1e688] = function(S)
        -- 0x0001e688 LW
        S.R11 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001e68c JAL
        S.R1 = 0x1e690
        S.pc = 0x3c648
        return
end
EsoDoom.AotBlockInsnCounts[0x1e688] = 2

EsoDoom.AotBlocks[0x1e690] = function(S)
        -- 0x0001e690 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e694 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e690] = 2

EsoDoom.AotBlocks[0x1e698] = function(S)
        -- 0x0001e698 LW
        S.R15 = S.mem[(S.R3 + (-1600))] or 0
        -- 0x0001e69c SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e6a0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e6a4 JAL
        S.R1 = 0x1e6a8
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e698] = 4

EsoDoom.AotBlocks[0x1e6a8] = function(S)
        -- 0x0001e6a8 ADDI
        S.R13 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x0001e6ac LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e6b0 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e6b4 SW
        S.mem[(S.R3 + (-556))] = S.R13
        -- 0x0001e6b8 JAL
        S.pc = 0x1e224
        return
end
EsoDoom.AotBlockInsnCounts[0x1e6a8] = 5

EsoDoom.AotBlocks[0x1e6bc] = function(S)
        -- 0x0001e6bc LW
        S.R15 = S.mem[(S.R3 + (-1592))] or 0
        -- 0x0001e6c0 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e6c4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e6c8 JAL
        S.R1 = 0x1e6cc
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e6bc] = 4

EsoDoom.AotBlocks[0x1e6c4] = function(S)
        -- 0x0001e6c4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e6c8 JAL
        S.R1 = 0x1e6cc
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e6c4] = 2

EsoDoom.AotBlocks[0x1e6cc] = function(S)
        -- 0x0001e6cc ADDI
        S.R13 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x0001e6d0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e6d4 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e6d8 SW
        S.mem[(S.R3 + (-556))] = S.R13
        -- 0x0001e6dc JAL
        S.pc = 0x1e218
        return
end
EsoDoom.AotBlockInsnCounts[0x1e6cc] = 5

EsoDoom.AotBlocks[0x1e6e0] = function(S)
        -- 0x0001e6e0 LW
        S.R15 = S.mem[(S.R3 + (-1604))] or 0
        -- 0x0001e6e4 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e6e8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e6ec JAL
        S.R1 = 0x1e6f0
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e6e0] = 4

EsoDoom.AotBlocks[0x1e6f0] = function(S)
        -- 0x0001e6f0 ADDI
        S.R13 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x0001e6f4 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e6f8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e6fc SW
        S.mem[(S.R3 + (-556))] = S.R13
        -- 0x0001e700 JAL
        S.pc = 0x1e224
        return
end
EsoDoom.AotBlockInsnCounts[0x1e6f0] = 5

EsoDoom.AotBlocks[0x1e704] = function(S)
        -- 0x0001e704 LW
        S.R15 = S.mem[(S.R3 + (-1596))] or 0
        -- 0x0001e708 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e70c JAL
        S.pc = 0x1e6c4
        return
end
EsoDoom.AotBlockInsnCounts[0x1e704] = 3

EsoDoom.AotBlocks[0x1e710] = function(S)
        -- 0x0001e710 LW
        S.R15 = S.mem[(S.R3 + (-1592))] or 0
        -- 0x0001e714 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e718 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e71c JAL
        S.R1 = 0x1e720
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e710] = 4

EsoDoom.AotBlocks[0x1e720] = function(S)
        -- 0x0001e720 LW
        S.R13 = S.mem[(S.R3 + (-568))] or 0
        -- 0x0001e724 ADDI
        S.R10 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x0001e728 SW
        S.mem[(S.R3 + (-560))] = S.R10
        -- 0x0001e72c ADDI
        S.R13 = BitAnd((S.R13 + (30)), 0xFFFFFFFF)
        -- 0x0001e730 JAL
        S.pc = 0x1e648
        return
end
EsoDoom.AotBlockInsnCounts[0x1e720] = 5

EsoDoom.AotBlocks[0x1e734] = function(S)
        -- 0x0001e734 LW
        S.R15 = S.mem[(S.R3 + (-1604))] or 0
        -- 0x0001e738 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e73c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e740 JAL
        S.R1 = 0x1e744
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e734] = 4

EsoDoom.AotBlocks[0x1e744] = function(S)
        -- 0x0001e744 LW
        S.R13 = S.mem[(S.R3 + (-576))] or 0
        -- 0x0001e748 ADDI
        S.R12 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x0001e74c ADDI
        S.R13 = BitAnd((S.R13 + (30)), 0xFFFFFFFF)
        -- 0x0001e750 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e754 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e758 SW
        S.mem[(S.R3 + (-560))] = S.R12
        -- 0x0001e75c SW
        S.mem[(S.R3 + (-572))] = S.R13
        -- 0x0001e760 SW
        S.mem[(S.R3 + (-576))] = S.R13
        -- 0x0001e764 JAL
        S.pc = 0x1e1c0
        return
end
EsoDoom.AotBlockInsnCounts[0x1e744] = 9

EsoDoom.AotBlocks[0x1e768] = function(S)
        -- 0x0001e768 LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x0001e76c LW
        S.R14 = S.mem[(S.R3 + (-656))] or 0
        -- 0x0001e770 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0001e774 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1df48 else S.pc = 0x1e778 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e768] = 4

EsoDoom.AotBlocks[0x1e778] = function(S)
        -- 0x0001e778 LW
        S.R14 = S.mem[(S.R3 + (-492))] or 0
        -- 0x0001e77c ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0001e780 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1eb64 else S.pc = 0x1e784 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e778] = 3

EsoDoom.AotBlocks[0x1e784] = function(S)
        -- 0x0001e784 LW
        S.R10 = S.mem[(S.R3 + (-1404))] or 0
        -- 0x0001e788 LW
        S.R11 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001e78c JAL
        S.R1 = 0x1e790
        S.pc = 0x3c648
        return
end
EsoDoom.AotBlockInsnCounts[0x1e784] = 3

EsoDoom.AotBlocks[0x1e790] = function(S)
        -- 0x0001e790 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e794 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e790] = 2

EsoDoom.AotBlocks[0x1e798] = function(S)
        -- 0x0001e798 ADDI
        S.R14 = BitAnd((S.R0 + (175)), 0xFFFFFFFF)
        -- 0x0001e79c BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1dfe4 else S.pc = 0x1e7a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e798] = 2

EsoDoom.AotBlocks[0x1e7a0] = function(S)
        -- 0x0001e7a0 ADD
        S.R14 = BitAnd((S.R31 + S.R5), 0xFFFFFFFF)
        -- 0x0001e7a4 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0001e7a8 ADD
        S.R29 = BitAnd((S.R29 + S.R14), 0xFFFFFFFF)
        -- 0x0001e7ac ADD
        S.R14 = BitAnd((S.R29 + S.R28), 0xFFFFFFFF)
        -- 0x0001e7b0 ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0001e7b4 SB
        do local a = S.R14 + (0)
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
        -- 0x0001e7b8 ADD
        S.R29 = BitAnd((S.R29 + S.R28), 0xFFFFFFFF)
        -- 0x0001e7bc SB
        do local a = S.R29 + (0)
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
        -- 0x0001e7c0 SW
        S.mem[(S.R3 + (-528))] = S.R28
        -- 0x0001e7c4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e7c8 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e7a0] = 11

EsoDoom.AotBlocks[0x1e7cc] = function(S)
        -- 0x0001e7cc LW
        S.R14 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001e7d0 LH
        do local a = S.R3 + (-540); local m = a % 4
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
        -- 0x0001e7d4 LH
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
          S.R13 = h end
        -- 0x0001e7d8 LW
        S.R10 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001e7dc ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001e7e0 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0001e7e4 ADDI
        S.R14 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001e7e8 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1e818 else S.pc = 0x1e7ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e7cc] = 8

EsoDoom.AotBlocks[0x1e7e4] = function(S)
        -- 0x0001e7e4 ADDI
        S.R14 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001e7e8 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1e818 else S.pc = 0x1e7ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e7e4] = 2

EsoDoom.AotBlocks[0x1e7ec] = function(S)
        -- 0x0001e7ec SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0001e7f0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001e7f4 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001e7f8 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001e7fc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001e800 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001e804 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0001e808 LH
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
          S.R14 = h end
        -- 0x0001e80c BEQ
        if S.R14 == S.R12 then S.pc = 0x1e7e4 else S.pc = 0x1e810 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e7ec] = 9

EsoDoom.AotBlocks[0x1e810] = function(S)
        -- 0x0001e810 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e814 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e810] = 2

EsoDoom.AotBlocks[0x1e818] = function(S)
        -- 0x0001e818 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001e81c LH
        do local a = S.R10 + (0); local m = a % 4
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
        -- 0x0001e820 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001e824 BEQ
        if S.R14 == S.R12 then S.pc = 0x1e7e4 else S.pc = 0x1e828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e818] = 4

EsoDoom.AotBlocks[0x1e828] = function(S)
        -- 0x0001e828 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e82c JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e828] = 2

EsoDoom.AotBlocks[0x1e830] = function(S)
        -- 0x0001e830 LW
        S.R10 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001e834 LH
        do local a = S.R3 + (-540); local m = a % 4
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
        -- 0x0001e838 LW
        S.R12 = S.mem[(S.R10 + (8))] or 0
        -- 0x0001e83c ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001e840 JAL
        S.pc = 0x1e870
        return
end
EsoDoom.AotBlockInsnCounts[0x1e830] = 5

EsoDoom.AotBlocks[0x1e844] = function(S)
        -- 0x0001e844 LHU
        do local a = S.R10 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0001e848 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001e84c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001e850 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001e854 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001e858 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001e85c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001e860 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001e864 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0001e868 LH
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
          S.R14 = h end
        -- 0x0001e86c BNE
        if S.R14 ~= S.R13 then S.pc = 0x1dfe4 else S.pc = 0x1e870 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e844] = 11

EsoDoom.AotBlocks[0x1e850] = function(S)
        -- 0x0001e850 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001e854 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001e858 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001e85c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001e860 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001e864 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0001e868 LH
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
          S.R14 = h end
        -- 0x0001e86c BNE
        if S.R14 ~= S.R13 then S.pc = 0x1dfe4 else S.pc = 0x1e870 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e850] = 8

EsoDoom.AotBlocks[0x1e85c] = function(S)
        -- 0x0001e85c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001e860 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001e864 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0001e868 LH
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
          S.R14 = h end
        -- 0x0001e86c BNE
        if S.R14 ~= S.R13 then S.pc = 0x1dfe4 else S.pc = 0x1e870 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e85c] = 5

EsoDoom.AotBlocks[0x1e870] = function(S)
        -- 0x0001e870 ADDI
        S.R14 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001e874 BEQ
        if S.R15 == S.R0 then S.pc = 0x1e844 else S.pc = 0x1e878 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e870] = 2

EsoDoom.AotBlocks[0x1e878] = function(S)
        -- 0x0001e878 SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0001e87c JAL
        S.pc = 0x1e850
        return
end
EsoDoom.AotBlockInsnCounts[0x1e878] = 2

EsoDoom.AotBlocks[0x1e880] = function(S)
        -- 0x0001e880 LH
        do local a = S.R3 + (-540); local m = a % 4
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
        -- 0x0001e884 LW
        S.R14 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001e888 SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0001e88c LW
        S.R14 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001e890 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001e894 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001e898 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001e89c LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001e8a0 BEQ
        if S.R14 == S.R0 then S.pc = 0x1dfe4 else S.pc = 0x1e8a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e880] = 9

EsoDoom.AotBlocks[0x1e8a4] = function(S)
        -- 0x0001e8a4 LH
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
          S.R13 = h end
        -- 0x0001e8a8 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001e8ac BNE
        if S.R13 ~= S.R15 then S.pc = 0x1dfe4 else S.pc = 0x1e8b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e8a4] = 3

EsoDoom.AotBlocks[0x1e8b0] = function(S)
        -- 0x0001e8b0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001e8b4 JALR
        do local t = S.R14 + (0); S.R1 = 0x1e8b8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e8b0] = 2

EsoDoom.AotBlocks[0x1e8c0] = function(S)
        -- 0x0001e8c0 LH
        do local a = S.R3 + (-540); local m = a % 4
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
        -- 0x0001e8c4 LW
        S.R14 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001e8c8 SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0001e8cc LW
        S.R14 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001e8d0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001e8d4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001e8d8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001e8dc LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001e8e0 BEQ
        if S.R14 == S.R0 then S.pc = 0x1dfe4 else S.pc = 0x1e8e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e8c0] = 9

EsoDoom.AotBlocks[0x1e8e4] = function(S)
        -- 0x0001e8e4 LH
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
          S.R13 = h end
        -- 0x0001e8e8 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001e8ec BNE
        if S.R13 ~= S.R15 then S.pc = 0x1dfe4 else S.pc = 0x1e8f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e8e4] = 3

EsoDoom.AotBlocks[0x1e8f0] = function(S)
        -- 0x0001e8f0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e8f4 JALR
        do local t = S.R14 + (0); S.R1 = 0x1e8f8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e8f0] = 2

EsoDoom.AotBlocks[0x1e900] = function(S)
        -- 0x0001e900 BLT
        do local a = S.R17; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1df48 else S.pc = 0x1e904 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e900] = 1

EsoDoom.AotBlocks[0x1e904] = function(S)
        -- 0x0001e904 LW
        S.R15 = S.mem[(S.R6 + (8))] or 0
        -- 0x0001e908 ADDI
        S.R15 = BitAnd((S.R15 + (16)), 0xFFFFFFFF)
        -- 0x0001e90c JAL
        S.pc = 0x1e918
        return
end
EsoDoom.AotBlockInsnCounts[0x1e904] = 3

EsoDoom.AotBlocks[0x1e910] = function(S)
        -- 0x0001e910 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0001e914 BLT
        do local a = S.R17; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1df48 else S.pc = 0x1e918 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e910] = 2

EsoDoom.AotBlocks[0x1e918] = function(S)
        -- 0x0001e918 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001e91c ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x0001e920 BNE
        if S.R14 ~= S.R13 then S.pc = 0x1e910 else S.pc = 0x1e924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e918] = 3

EsoDoom.AotBlocks[0x1e924] = function(S)
        -- 0x0001e924 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001e928 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e92c JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e924] = 3

EsoDoom.AotBlocks[0x1e930] = function(S)
        -- 0x0001e930 LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001e934 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e938 SW
        S.mem[(S.R3 + (-536))] = S.R15
        -- 0x0001e93c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001e940 BEQ
        if S.R13 == S.R15 then S.pc = 0x1ebb8 else S.pc = 0x1e944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e930] = 5

EsoDoom.AotBlocks[0x1e944] = function(S)
        -- 0x0001e944 LUI
        S.R15 = 0x490000
        -- 0x0001e948 ADDI
        S.R15 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001e94c SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001e950 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001e954 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e958 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e944] = 6

EsoDoom.AotBlocks[0x1e94c] = function(S)
        -- 0x0001e94c SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001e950 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001e954 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e958 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e94c] = 4

EsoDoom.AotBlocks[0x1e95c] = function(S)
        -- 0x0001e95c LH
        do local a = S.R3 + (-540); local m = a % 4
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
        -- 0x0001e960 LW
        S.R13 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001e964 SLLI
        S.R14 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0001e968 LW
        S.R15 = S.mem[(S.R13 + (8))] or 0
        -- 0x0001e96c ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0001e970 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001e974 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001e978 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001e97c BEQ
        if S.R14 == S.R0 then S.pc = 0x1dfe4 else S.pc = 0x1e980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e95c] = 9

EsoDoom.AotBlocks[0x1e980] = function(S)
        -- 0x0001e980 LH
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
          S.R12 = h end
        -- 0x0001e984 BEQ
        if S.R12 == S.R0 then S.pc = 0x1dfe4 else S.pc = 0x1e988 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e980] = 2

EsoDoom.AotBlocks[0x1e988] = function(S)
        -- 0x0001e988 SH
        do local a = S.R13 + (20)
          local v = S.R10; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x0001e98c LH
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
          S.R13 = h end
        -- 0x0001e990 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001e994 BEQ
        if S.R13 == S.R15 then S.pc = 0x1e8f0 else S.pc = 0x1e998 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e988] = 4

EsoDoom.AotBlocks[0x1e998] = function(S)
        -- 0x0001e998 JALR
        do local t = S.R14 + (0); S.R1 = 0x1e99c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e998] = 1

EsoDoom.AotBlocks[0x1e9a4] = function(S)
        -- 0x0001e9a4 LUI
        S.R15 = 0x490000
        -- 0x0001e9a8 ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
        -- 0x0001e9ac LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R17 = h end
        -- 0x0001e9b0 LW
        S.R10 = S.mem[(S.R3 + (-748))] or 0
        -- 0x0001e9b4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e9b8 SH
        do local a = S.R3 + (-540)
          local v = S.R17; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x0001e9bc SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001e9c0 SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001e9c4 BEQ
        if S.R10 == S.R0 then S.pc = 0x1ebc4 else S.pc = 0x1e9c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e9a4] = 9

EsoDoom.AotBlocks[0x1e9c8] = function(S)
        -- 0x0001e9c8 LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x0001e9cc BNE
        if S.R15 ~= S.R0 then S.pc = 0x1dfe4 else S.pc = 0x1e9d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e9c8] = 2

EsoDoom.AotBlocks[0x1e9d0] = function(S)
        -- 0x0001e9d0 LUI
        S.R15 = 0x490000
        -- 0x0001e9d4 ADDI
        S.R15 = BitAnd((S.R15 + (-1872)), 0xFFFFFFFF)
        -- 0x0001e9d8 LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x0001e9dc SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001e9e0 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001e9e4 JAL
        S.R1 = 0x1e9e8
        S.pc = 0x1dbd0
        return
end
EsoDoom.AotBlockInsnCounts[0x1e9d0] = 6

EsoDoom.AotBlocks[0x1e9e8] = function(S)
        -- 0x0001e9e8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e9ec JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e9e8] = 2

EsoDoom.AotBlocks[0x1e9f0] = function(S)
        -- 0x0001e9f0 LUI
        S.R15 = 0x490000
        -- 0x0001e9f4 ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
        -- 0x0001e9f8 LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R17 = h end
        -- 0x0001e9fc LW
        S.R10 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001ea00 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ea04 SH
        do local a = S.R3 + (-540)
          local v = S.R17; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x0001ea08 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001ea0c SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001ea10 BEQ
        if S.R10 == S.R0 then S.pc = 0x1eb8c else S.pc = 0x1ea14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e9f0] = 9

EsoDoom.AotBlocks[0x1ea14] = function(S)
        -- 0x0001ea14 LUI
        S.R15 = 0x69000
        -- 0x0001ea18 SW
        S.mem[(S.R3 + (-500))] = S.R13
        -- 0x0001ea1c ADDI
        S.R15 = BitAnd((S.R15 + (-324)), 0xFFFFFFFF)
        -- 0x0001ea20 SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001ea24 SW
        S.mem[(S.R3 + (-508))] = S.R13
        -- 0x0001ea28 SW
        S.mem[(S.R3 + (-516))] = S.R0
        -- 0x0001ea2c SW
        S.mem[(S.R3 + (-512))] = S.R0
        -- 0x0001ea30 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ea34 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ea14] = 9

EsoDoom.AotBlocks[0x1ea20] = function(S)
        -- 0x0001ea20 SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001ea24 SW
        S.mem[(S.R3 + (-508))] = S.R13
        -- 0x0001ea28 SW
        S.mem[(S.R3 + (-516))] = S.R0
        -- 0x0001ea2c SW
        S.mem[(S.R3 + (-512))] = S.R0
        -- 0x0001ea30 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ea34 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ea20] = 6

EsoDoom.AotBlocks[0x1ea30] = function(S)
        -- 0x0001ea30 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ea34 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ea30] = 2

EsoDoom.AotBlocks[0x1ea38] = function(S)
        -- 0x0001ea38 LW
        S.R13 = S.mem[(S.R3 + (-1400))] or 0
        -- 0x0001ea3c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ea40 SUB
        S.R11 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0001ea44 SW
        S.mem[(S.R3 + (-1400))] = S.R11
        -- 0x0001ea48 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001ea4c BEQ
        if S.R13 == S.R15 then S.pc = 0x1ebe4 else S.pc = 0x1ea50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ea38] = 6

EsoDoom.AotBlocks[0x1ea50] = function(S)
        -- 0x0001ea50 LUI
        S.R15 = 0x69000
        -- 0x0001ea54 ADDI
        S.R15 = BitAnd((S.R15 + (-968)), 0xFFFFFFFF)
        -- 0x0001ea58 SLLI
        S.R13 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0001ea5c ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0001ea60 LUI
        S.R14 = 0x498000
        -- 0x0001ea64 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x0001ea68 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x0001ea6c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0001ea70 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ea74 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001ea78 SW
        S.mem[(S.R3 + (-672))] = S.R12
        -- 0x0001ea7c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ea80 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ea50] = 13

EsoDoom.AotBlocks[0x1ea58] = function(S)
        -- 0x0001ea58 SLLI
        S.R13 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0001ea5c ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0001ea60 LUI
        S.R14 = 0x498000
        -- 0x0001ea64 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x0001ea68 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x0001ea6c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0001ea70 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ea74 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001ea78 SW
        S.mem[(S.R3 + (-672))] = S.R12
        -- 0x0001ea7c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ea80 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ea58] = 11

EsoDoom.AotBlocks[0x1ea84] = function(S)
        -- 0x0001ea84 SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001ea88 LW
        S.R15 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001ea8c LHU
        do local a = S.R3 + (-540); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x0001ea90 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ea94 SH
        do local a = S.R15 + (20)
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
        -- 0x0001ea98 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ea84] = 6

EsoDoom.AotBlocks[0x1ea9c] = function(S)
        -- 0x0001ea9c LUI
        S.R15 = 0x490000
        -- 0x0001eaa0 ADDI
        S.R15 = BitAnd((S.R15 + (-1584)), 0xFFFFFFFF)
        -- 0x0001eaa4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eaa8 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001eaac SW
        S.mem[(S.R3 + (-536))] = S.R12
        -- 0x0001eab0 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001eab4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eab8 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ea9c] = 8

EsoDoom.AotBlocks[0x1eabc] = function(S)
        -- 0x0001eabc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001eac0 JAL
        S.R1 = 0x1eac4
        S.pc = 0x1d014
        return
end
EsoDoom.AotBlockInsnCounts[0x1eabc] = 2

EsoDoom.AotBlocks[0x1eac4] = function(S)
        -- 0x0001eac4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eac8 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1eac4] = 2

EsoDoom.AotBlocks[0x1eacc] = function(S)
        -- 0x0001eacc JAL
        S.R1 = 0x1ead0
        S.pc = 0x1dd68
        return
end
EsoDoom.AotBlockInsnCounts[0x1eacc] = 1

EsoDoom.AotBlocks[0x1ead0] = function(S)
        -- 0x0001ead0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ead4 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ead0] = 2

EsoDoom.AotBlocks[0x1ead8] = function(S)
        -- 0x0001ead8 LW
        S.R12 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001eadc LHU
        do local a = S.R3 + (-540); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R11 = h end
        -- 0x0001eae0 LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x0001eae4 SH
        do local a = S.R12 + (20)
          local v = S.R11; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x0001eae8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1dfe4 else S.pc = 0x1eaec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ead8] = 5

EsoDoom.AotBlocks[0x1eaec] = function(S)
        -- 0x0001eaec LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R12 = h end
        -- 0x0001eaf0 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001eaf4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eaf8 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001eafc JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1eaec] = 5

EsoDoom.AotBlocks[0x1eb00] = function(S)
        -- 0x0001eb00 LW
        S.R15 = S.mem[(S.R3 + (740))] or 0
        -- 0x0001eb04 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001eb08 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001eb0c BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1ebf0 else S.pc = 0x1eb10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1eb00] = 4

EsoDoom.AotBlocks[0x1eb10] = function(S)
        -- 0x0001eb10 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001eb14 LW
        S.R17 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001eb18 ADDI
        S.R13 = BitAnd((S.R0 + (26)), 0xFFFFFFFF)
        -- 0x0001eb1c ADDI
        S.R14 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x0001eb20 MUL
        do local a = S.R17; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001eb24 SW
        S.mem[(S.R3 + (740))] = S.R15
        -- 0x0001eb28 LUI
        S.R14 = 0x498000
        -- 0x0001eb2c LUI
        S.R16 = 0x490000
        -- 0x0001eb30 ADDI
        S.R16 = BitAnd((S.R16 + (-836)), 0xFFFFFFFF)
        -- 0x0001eb34 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x0001eb38 LUI
        S.R10 = 0x64000
        -- 0x0001eb3c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001eb40 ADDI
        S.R10 = BitAnd((S.R10 + (-400)), 0xFFFFFFFF)
        -- 0x0001eb44 MUL
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001eb48 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x0001eb4c ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0001eb50 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001eb54 JAL
        S.R1 = 0x1eb58
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1eb10] = 18

EsoDoom.AotBlocks[0x1eb14] = function(S)
        -- 0x0001eb14 LW
        S.R17 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001eb18 ADDI
        S.R13 = BitAnd((S.R0 + (26)), 0xFFFFFFFF)
        -- 0x0001eb1c ADDI
        S.R14 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x0001eb20 MUL
        do local a = S.R17; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001eb24 SW
        S.mem[(S.R3 + (740))] = S.R15
        -- 0x0001eb28 LUI
        S.R14 = 0x498000
        -- 0x0001eb2c LUI
        S.R16 = 0x490000
        -- 0x0001eb30 ADDI
        S.R16 = BitAnd((S.R16 + (-836)), 0xFFFFFFFF)
        -- 0x0001eb34 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x0001eb38 LUI
        S.R10 = 0x64000
        -- 0x0001eb3c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001eb40 ADDI
        S.R10 = BitAnd((S.R10 + (-400)), 0xFFFFFFFF)
        -- 0x0001eb44 MUL
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001eb48 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x0001eb4c ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0001eb50 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001eb54 JAL
        S.R1 = 0x1eb58
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1eb14] = 17

EsoDoom.AotBlocks[0x1eb58] = function(S)
        -- 0x0001eb58 JAL
        S.R1 = 0x1eb5c
        S.pc = 0x4b628
        return
end
EsoDoom.AotBlockInsnCounts[0x1eb58] = 1

EsoDoom.AotBlocks[0x1eb5c] = function(S)
        -- 0x0001eb5c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eb60 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1eb5c] = 2

EsoDoom.AotBlocks[0x1eb64] = function(S)
        -- 0x0001eb64 LW
        S.R13 = S.mem[(S.R3 + (-1404))] or 0
        -- 0x0001eb68 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001eb6c SW
        S.mem[(S.R3 + (-492))] = S.R14
        -- 0x0001eb70 ADDI
        S.R14 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001eb74 SW
        S.mem[(S.R3 + (-1404))] = S.R14
        -- 0x0001eb78 JAL
        S.pc = 0x1e784
        return
end
EsoDoom.AotBlockInsnCounts[0x1eb64] = 6

EsoDoom.AotBlocks[0x1eb7c] = function(S)
        -- 0x0001eb7c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001eb80 JAL
        S.R1 = 0x1eb84
        S.pc = 0x1d084
        return
end
EsoDoom.AotBlockInsnCounts[0x1eb7c] = 2

EsoDoom.AotBlocks[0x1eb84] = function(S)
        -- 0x0001eb84 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eb88 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1eb84] = 2

EsoDoom.AotBlocks[0x1eb8c] = function(S)
        -- 0x0001eb8c LUI
        S.R15 = 0x490000
        -- 0x0001eb90 ADDI
        S.R15 = BitAnd((S.R15 + (-1728)), 0xFFFFFFFF)
        -- 0x0001eb94 LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x0001eb98 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001eb9c SH
        do local a = S.R3 + (-540)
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
        -- 0x0001eba0 JAL
        S.R1 = 0x1eba4
        S.pc = 0x1dbd0
        return
end
EsoDoom.AotBlockInsnCounts[0x1eb8c] = 6

EsoDoom.AotBlocks[0x1eb90] = function(S)
        -- 0x0001eb90 ADDI
        S.R15 = BitAnd((S.R15 + (-1728)), 0xFFFFFFFF)
        -- 0x0001eb94 LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x0001eb98 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001eb9c SH
        do local a = S.R3 + (-540)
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
        -- 0x0001eba0 JAL
        S.R1 = 0x1eba4
        S.pc = 0x1dbd0
        return
end
EsoDoom.AotBlockInsnCounts[0x1eb90] = 5

EsoDoom.AotBlocks[0x1eba4] = function(S)
        -- 0x0001eba4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eba8 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1eba4] = 2

EsoDoom.AotBlocks[0x1ebac] = function(S)
        -- 0x0001ebac JAL
        S.R1 = 0x1ebb0
        S.pc = 0x1de5c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ebac] = 1

EsoDoom.AotBlocks[0x1ebb0] = function(S)
        -- 0x0001ebb0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ebb4 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ebb0] = 2

EsoDoom.AotBlocks[0x1ebb8] = function(S)
        -- 0x0001ebb8 LUI
        S.R15 = 0x490000
        -- 0x0001ebbc ADDI
        S.R15 = BitAnd((S.R15 + (-1480)), 0xFFFFFFFF)
        -- 0x0001ebc0 JAL
        S.pc = 0x1e94c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ebb8] = 3

EsoDoom.AotBlocks[0x1ebc4] = function(S)
        -- 0x0001ebc4 LUI
        S.R15 = 0x69000
        -- 0x0001ebc8 SW
        S.mem[(S.R3 + (-500))] = S.R13
        -- 0x0001ebcc ADDI
        S.R15 = BitAnd((S.R15 + (-268)), 0xFFFFFFFF)
        -- 0x0001ebd0 JAL
        S.pc = 0x1ea20
        return
end
EsoDoom.AotBlockInsnCounts[0x1ebc4] = 4

EsoDoom.AotBlocks[0x1ebd4] = function(S)
        -- 0x0001ebd4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ebd8 JAL
        S.R1 = 0x1ebdc
        S.pc = 0x1cdd4
        return
end
EsoDoom.AotBlockInsnCounts[0x1ebd4] = 2

EsoDoom.AotBlocks[0x1ebdc] = function(S)
        -- 0x0001ebdc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ebe0 JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ebdc] = 2

EsoDoom.AotBlocks[0x1ebe4] = function(S)
        -- 0x0001ebe4 LUI
        S.R15 = 0x69000
        -- 0x0001ebe8 ADDI
        S.R15 = BitAnd((S.R15 + (-984)), 0xFFFFFFFF)
        -- 0x0001ebec JAL
        S.pc = 0x1ea58
        return
end
EsoDoom.AotBlockInsnCounts[0x1ebe4] = 3

EsoDoom.AotBlocks[0x1ebf0] = function(S)
        -- 0x0001ebf0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ebf4 JAL
        S.pc = 0x1eb14
        return
end
EsoDoom.AotBlockInsnCounts[0x1ebf0] = 2

EsoDoom.AotBlocks[0x1ebf8] = function(S)
        -- 0x0001ebf8 LW
        S.R15 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001ebfc BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ec1c else S.pc = 0x1ec00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ebf8] = 2

EsoDoom.AotBlocks[0x1ec00] = function(S)
        -- 0x0001ec00 LUI
        S.R15 = 0x490000
        -- 0x0001ec04 ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
        -- 0x0001ec08 LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R11 = h end
        -- 0x0001ec0c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ec10 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001ec14 SH
        do local a = S.R3 + (-540)
          local v = S.R11; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x0001ec18 SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001ec1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec00] = 8

EsoDoom.AotBlocks[0x1ec1c] = function(S)
        -- 0x0001ec1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec1c] = 1

EsoDoom.AotBlocks[0x1ec20] = function(S)
        -- 0x0001ec20 LW
        S.R15 = S.mem[(S.R3 + (-500))] or 0
        -- 0x0001ec24 ADDI
        S.R2 = BitAnd((S.R2 + (-160)), 0xFFFFFFFF)
        -- 0x0001ec28 SW
        S.mem[(S.R2 + (156))] = S.R1
        -- 0x0001ec2c SW
        S.mem[(S.R3 + (-532))] = S.R0
        -- 0x0001ec30 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1edd4 else S.pc = 0x1ec34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec20] = 5

EsoDoom.AotBlocks[0x1ec34] = function(S)
        -- 0x0001ec34 LW
        S.R15 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001ec38 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ed7c else S.pc = 0x1ec3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec34] = 2

EsoDoom.AotBlocks[0x1ec3c] = function(S)
        -- 0x0001ec3c SW
        S.mem[(S.R2 + (140))] = S.R19
        -- 0x0001ec40 LW
        S.R13 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001ec44 SW
        S.mem[(S.R2 + (152))] = S.R8
        -- 0x0001ec48 SW
        S.mem[(S.R2 + (144))] = S.R18
        -- 0x0001ec4c LW
        S.R15 = S.mem[(S.R13 + (12))] or 0
        -- 0x0001ec50 SW
        S.mem[(S.R2 + (136))] = S.R20
        -- 0x0001ec54 SW
        S.mem[(S.R2 + (132))] = S.R21
        -- 0x0001ec58 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ec64 else S.pc = 0x1ec5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec3c] = 8

EsoDoom.AotBlocks[0x1ec5c] = function(S)
        -- 0x0001ec5c JALR
        do local t = S.R15 + (0); S.R1 = 0x1ec60; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec5c] = 1

EsoDoom.AotBlocks[0x1ec64] = function(S)
        -- 0x0001ec64 LH
        do local a = S.R13 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R18 = h end
        -- 0x0001ec68 LH
        do local a = S.R13 + (18); local m = a % 4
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
        -- 0x0001ec6c LH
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
          S.R20 = h end
        -- 0x0001ec70 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001ec74 SH
        do local a = S.R3 + (-580)
          local v = S.R18; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x0001ec78 SH
        do local a = S.R3 + (-578)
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
        -- 0x0001ec7c BEQ
        if S.R20 == S.R0 then S.pc = 0x1ecc4 else S.pc = 0x1ec80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec64] = 7

EsoDoom.AotBlocks[0x1ec80] = function(S)
        -- 0x0001ec80 LW
        S.R12 = S.mem[(S.R13 + (8))] or 0
        -- 0x0001ec84 SW
        S.mem[(S.R2 + (148))] = S.R9
        -- 0x0001ec88 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ec8c SLLI
        S.R10 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0001ec90 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x0001ec94 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0001ec98 ADD
        S.R10 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x0001ec9c LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001eca0 ADDI
        S.R14 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0001eca4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ed88 else S.pc = 0x1eca8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec80] = 10

EsoDoom.AotBlocks[0x1ec8c] = function(S)
        -- 0x0001ec8c SLLI
        S.R10 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0001ec90 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x0001ec94 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0001ec98 ADD
        S.R10 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x0001ec9c LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001eca0 ADDI
        S.R14 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0001eca4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ed88 else S.pc = 0x1eca8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec8c] = 7

EsoDoom.AotBlocks[0x1eca8] = function(S)
        -- 0x0001eca8 SLLI
        S.R8 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0001ecac SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0001ecb0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001ecb4 SH
        do local a = S.R3 + (-578)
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
        -- 0x0001ecb8 BNE
        if S.R20 ~= S.R9 then S.pc = 0x1ec8c else S.pc = 0x1ecbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1eca8] = 5

EsoDoom.AotBlocks[0x1ecbc] = function(S)
        -- 0x0001ecbc LH
        do local a = S.R13 + (18); local m = a % 4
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
        -- 0x0001ecc0 LW
        S.R9 = S.mem[(S.R2 + (148))] or 0
        -- 0x0001ecc4 LH
        do local a = S.R3 + (-544); local m = a % 4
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
        -- 0x0001ecc8 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0001eccc ADDI
        S.R14 = BitAnd((S.R3 + (-1412)), 0xFFFFFFFF)
        -- 0x0001ecd0 LH
        do local a = S.R3 + (-540); local m = a % 4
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
        -- 0x0001ecd4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0001ecd8 LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001ecdc SLLI
        S.R15 = BitAnd((S.R15 * 16), 0xFFFFFFFF)
        -- 0x0001ece0 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001ece4 ADDI
        S.R8 = BitAnd((S.R8 + (-5)), 0xFFFFFFFF)
        -- 0x0001ece8 ADD
        S.R8 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0001ecec JAL
        S.R1 = 0x1ecf0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1ecbc] = 13

EsoDoom.AotBlocks[0x1ecc4] = function(S)
        -- 0x0001ecc4 LH
        do local a = S.R3 + (-544); local m = a % 4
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
        -- 0x0001ecc8 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0001eccc ADDI
        S.R14 = BitAnd((S.R3 + (-1412)), 0xFFFFFFFF)
        -- 0x0001ecd0 LH
        do local a = S.R3 + (-540); local m = a % 4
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
        -- 0x0001ecd4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0001ecd8 LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001ecdc SLLI
        S.R15 = BitAnd((S.R15 * 16), 0xFFFFFFFF)
        -- 0x0001ece0 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001ece4 ADDI
        S.R8 = BitAnd((S.R8 + (-5)), 0xFFFFFFFF)
        -- 0x0001ece8 ADD
        S.R8 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0001ecec JAL
        S.R1 = 0x1ecf0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1ecc4] = 11

EsoDoom.AotBlocks[0x1ecf0] = function(S)
        -- 0x0001ecf0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001ecf4 LW
        S.R8 = S.mem[(S.R2 + (152))] or 0
        -- 0x0001ecf8 LW
        S.R19 = S.mem[(S.R2 + (140))] or 0
        -- 0x0001ecfc LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0001ed00 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0001ed04 LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x0001ed08 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001ed0c ADDI
        S.R10 = BitAnd((S.R18 + (-32)), 0xFFFFFFFF)
        -- 0x0001ed10 LW
        S.R18 = S.mem[(S.R2 + (144))] or 0
        -- 0x0001ed14 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0001ed18 JAL
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ecf0] = 11

EsoDoom.AotBlocks[0x1ed1c] = function(S)
        -- 0x0001ed1c LH
        do local a = S.R3 + (-578); local m = a % 4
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
        -- 0x0001ed20 LW
        S.R14 = S.mem[(S.R27 + (0))] or 0
        -- 0x0001ed24 LW
        S.R9 = S.mem[(S.R3 + (-504))] or 0
        -- 0x0001ed28 LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ed2c LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ed30 ADD
        S.R19 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x0001ed34 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001ed38 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0001ed3c LBU
        do local a = S.R19 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ed40 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0001ed44 SH
        do local a = S.R3 + (-578)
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
        -- 0x0001ed48 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1ee94 else S.pc = 0x1ed4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ed1c] = 12

EsoDoom.AotBlocks[0x1ed20] = function(S)
        -- 0x0001ed20 LW
        S.R14 = S.mem[(S.R27 + (0))] or 0
        -- 0x0001ed24 LW
        S.R9 = S.mem[(S.R3 + (-504))] or 0
        -- 0x0001ed28 LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ed2c LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ed30 ADD
        S.R19 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x0001ed34 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001ed38 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0001ed3c LBU
        do local a = S.R19 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ed40 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0001ed44 SH
        do local a = S.R3 + (-578)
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
        -- 0x0001ed48 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1ee94 else S.pc = 0x1ed4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ed20] = 11

EsoDoom.AotBlocks[0x1ed4c] = function(S)
        -- 0x0001ed4c LW
        S.R8 = S.mem[(S.R2 + (152))] or 0
        -- 0x0001ed50 LW
        S.R9 = S.mem[(S.R2 + (148))] or 0
        -- 0x0001ed54 LW
        S.R18 = S.mem[(S.R2 + (144))] or 0
        -- 0x0001ed58 LW
        S.R19 = S.mem[(S.R2 + (140))] or 0
        -- 0x0001ed5c LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0001ed60 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0001ed64 LW
        S.R22 = S.mem[(S.R2 + (128))] or 0
        -- 0x0001ed68 LW
        S.R23 = S.mem[(S.R2 + (124))] or 0
        -- 0x0001ed6c LW
        S.R24 = S.mem[(S.R2 + (120))] or 0
        -- 0x0001ed70 LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0001ed74 LW
        S.R26 = S.mem[(S.R2 + (112))] or 0
        -- 0x0001ed78 LW
        S.R27 = S.mem[(S.R2 + (108))] or 0
        -- 0x0001ed7c LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x0001ed80 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0001ed84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ed4c] = 15

EsoDoom.AotBlocks[0x1ed7c] = function(S)
        -- 0x0001ed7c LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x0001ed80 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0001ed84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ed7c] = 3

EsoDoom.AotBlocks[0x1ed88] = function(S)
        -- 0x0001ed88 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001ed8c ADDI
        S.R10 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x0001ed90 JAL
        S.R1 = 0x1ed94
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1ed88] = 3

EsoDoom.AotBlocks[0x1ed94] = function(S)
        -- 0x0001ed94 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001ed98 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001ed9c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001eda0 JAL
        S.R1 = 0x1eda4
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ed94] = 4

EsoDoom.AotBlocks[0x1eda4] = function(S)
        -- 0x0001eda4 LHU
        do local a = S.R3 + (-578); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R8 = h end
        -- 0x0001eda8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001edac ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001edb0 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0001edb4 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x0001edb8 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0001edbc SH
        do local a = S.R3 + (-578)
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
        -- 0x0001edc0 LH
        do local a = S.R3 + (-580); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R18 = h end
        -- 0x0001edc4 LW
        S.R13 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001edc8 BEQ
        if S.R9 == S.R20 then S.pc = 0x1ecbc else S.pc = 0x1edcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1eda4] = 10

EsoDoom.AotBlocks[0x1edcc] = function(S)
        -- 0x0001edcc LW
        S.R12 = S.mem[(S.R13 + (8))] or 0
        -- 0x0001edd0 JAL
        S.pc = 0x1ec8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1edcc] = 2

EsoDoom.AotBlocks[0x1edd4] = function(S)
        -- 0x0001edd4 SW
        S.mem[(S.R2 + (108))] = S.R27
        -- 0x0001edd8 LUI
        S.R27 = 0x499000
        -- 0x0001eddc ADDI
        S.R27 = BitAnd((S.R27 + (-1732)), 0xFFFFFFFF)
        -- 0x0001ede0 LW
        S.R15 = S.mem[(S.R27 + (0))] or 0
        -- 0x0001ede4 SW
        S.mem[(S.R2 + (148))] = S.R9
        -- 0x0001ede8 SW
        S.mem[(S.R2 + (152))] = S.R8
        -- 0x0001edec SW
        S.mem[(S.R2 + (132))] = S.R21
        -- 0x0001edf0 LBU
        do local a = S.R15 + (3); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001edf4 LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001edf8 LW
        S.R9 = S.mem[(S.R3 + (-504))] or 0
        -- 0x0001edfc SLLI
        S.R8 = BitAnd((S.R8 * 256), 0xFFFFFFFF)
        -- 0x0001ee00 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x0001ee04 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x0001ee08 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001ee0c SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0001ee10 JAL
        S.R1 = 0x1ee14
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1edd4] = 16

EsoDoom.AotBlocks[0x1ede0] = function(S)
        -- 0x0001ede0 LW
        S.R15 = S.mem[(S.R27 + (0))] or 0
        -- 0x0001ede4 SW
        S.mem[(S.R2 + (148))] = S.R9
        -- 0x0001ede8 SW
        S.mem[(S.R2 + (152))] = S.R8
        -- 0x0001edec SW
        S.mem[(S.R2 + (132))] = S.R21
        -- 0x0001edf0 LBU
        do local a = S.R15 + (3); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001edf4 LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001edf8 LW
        S.R9 = S.mem[(S.R3 + (-504))] or 0
        -- 0x0001edfc SLLI
        S.R8 = BitAnd((S.R8 * 256), 0xFFFFFFFF)
        -- 0x0001ee00 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x0001ee04 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x0001ee08 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001ee0c SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0001ee10 JAL
        S.R1 = 0x1ee14
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ede0] = 13

EsoDoom.AotBlocks[0x1ee14] = function(S)
        -- 0x0001ee14 BEQ
        if S.R10 == S.R0 then S.pc = 0x1f064 else S.pc = 0x1ee18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ee14] = 1

EsoDoom.AotBlocks[0x1ee18] = function(S)
        -- 0x0001ee18 ADD
        S.R13 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0001ee1c ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001ee20 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001ee24 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001ee28 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ee2c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001ee30 BEQ
        if S.R14 == S.R12 then S.pc = 0x1f010 else S.pc = 0x1ee34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ee18] = 7

EsoDoom.AotBlocks[0x1ee28] = function(S)
        -- 0x0001ee28 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ee2c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001ee30 BEQ
        if S.R14 == S.R12 then S.pc = 0x1f010 else S.pc = 0x1ee34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ee28] = 3

EsoDoom.AotBlocks[0x1ee34] = function(S)
        -- 0x0001ee34 BNE
        if S.R13 ~= S.R15 then S.pc = 0x1ee28 else S.pc = 0x1ee38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ee34] = 1

EsoDoom.AotBlocks[0x1ee38] = function(S)
        -- 0x0001ee38 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x0001ee3c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0001ee40 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0001ee44 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0001ee48 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ee4c ADDI
        S.R15 = BitAnd((S.R15 + (100)), 0xFFFFFFFF)
        -- 0x0001ee50 SH
        do local a = S.R3 + (-578)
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
        -- 0x0001ee54 BEQ
        if S.R14 == S.R0 then S.pc = 0x1f06c else S.pc = 0x1ee58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ee38] = 8

EsoDoom.AotBlocks[0x1ee58] = function(S)
        -- 0x0001ee58 SW
        S.mem[(S.R2 + (112))] = S.R26
        -- 0x0001ee5c LUI
        S.R26 = 0x47c000
        -- 0x0001ee60 SW
        S.mem[(S.R2 + (144))] = S.R18
        -- 0x0001ee64 SW
        S.mem[(S.R2 + (140))] = S.R19
        -- 0x0001ee68 SW
        S.mem[(S.R2 + (120))] = S.R24
        -- 0x0001ee6c SW
        S.mem[(S.R2 + (116))] = S.R25
        -- 0x0001ee70 SW
        S.mem[(S.R2 + (136))] = S.R20
        -- 0x0001ee74 SW
        S.mem[(S.R2 + (128))] = S.R22
        -- 0x0001ee78 SW
        S.mem[(S.R2 + (124))] = S.R23
        -- 0x0001ee7c ADDI
        S.R26 = BitAnd((S.R26 + (1409)), 0xFFFFFFFF)
        -- 0x0001ee80 ADDI
        S.R19 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001ee84 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ee88 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001ee8c ADDI
        S.R25 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001ee90 ADDI
        S.R24 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001ee94 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001ee98 JAL
        S.R1 = 0x1ee9c
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ee58] = 17

EsoDoom.AotBlocks[0x1ee94] = function(S)
        -- 0x0001ee94 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001ee98 JAL
        S.R1 = 0x1ee9c
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ee94] = 2

EsoDoom.AotBlocks[0x1ee9c] = function(S)
        -- 0x0001ee9c ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001eea0 JAL
        S.pc = 0x1eeb0
        return
end
EsoDoom.AotBlockInsnCounts[0x1ee9c] = 2

EsoDoom.AotBlocks[0x1eea4] = function(S)
        -- 0x0001eea4 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001eea8 BEQ
        if S.R15 == S.R25 then S.pc = 0x1f028 else S.pc = 0x1eeac end
        return
end
EsoDoom.AotBlockInsnCounts[0x1eea4] = 2

EsoDoom.AotBlocks[0x1eeac] = function(S)
        -- 0x0001eeac ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001eeb0 ADD
        S.R15 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0001eeb4 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0001eeb8 BNE
        if S.R10 ~= S.R8 then S.pc = 0x1eea4 else S.pc = 0x1eebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1eeac] = 4

EsoDoom.AotBlocks[0x1eeb0] = function(S)
        -- 0x0001eeb0 ADD
        S.R15 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0001eeb4 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0001eeb8 BNE
        if S.R10 ~= S.R8 then S.pc = 0x1eea4 else S.pc = 0x1eebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1eeb0] = 3

EsoDoom.AotBlocks[0x1eebc] = function(S)
        -- 0x0001eebc ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001eec0 ADDI
        S.R12 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x0001eec4 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001eec8 JAL
        S.R1 = 0x1eecc
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1eebc] = 4

EsoDoom.AotBlocks[0x1eecc] = function(S)
        -- 0x0001eecc ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001eed0 JAL
        S.R1 = 0x1eed4
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1eecc] = 2

EsoDoom.AotBlocks[0x1eed4] = function(S)
        -- 0x0001eed4 ADD
        S.R18 = BitAnd((S.R18 + S.R10), 0xFFFFFFFF)
        -- 0x0001eed8 BEQ
        if S.R10 == S.R0 then S.pc = 0x1f05c else S.pc = 0x1eedc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1eed4] = 2

EsoDoom.AotBlocks[0x1eedc] = function(S)
        -- 0x0001eedc ADDI
        S.R15 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x0001eee0 ADD
        S.R10 = BitAnd((S.R15 + S.R2), 0xFFFFFFFF)
        -- 0x0001eee4 ADDI
        S.R14 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001eee8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001eeec ADDI
        S.R16 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x0001eef0 JAL
        S.pc = 0x1ef00
        return
end
EsoDoom.AotBlockInsnCounts[0x1eedc] = 6

EsoDoom.AotBlocks[0x1eef4] = function(S)
        -- 0x0001eef4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001eef8 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0001eefc BEQ
        if S.R14 == S.R10 then S.pc = 0x1ef50 else S.pc = 0x1ef00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1eef4] = 3

EsoDoom.AotBlocks[0x1ef00] = function(S)
        -- 0x0001ef00 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ef04 ADD
        S.R12 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x0001ef08 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ef0c ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x3)
        -- 0x0001ef10 BNE
        if S.R12 ~= S.R24 then S.pc = 0x1ef18 else S.pc = 0x1ef14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ef00] = 5

EsoDoom.AotBlocks[0x1ef14] = function(S)
        -- 0x0001ef14 ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0001ef18 ADDI
        S.R15 = BitAnd((S.R15 + (-33)), 0xFFFFFFFF)
        -- 0x0001ef1c SLLI
        S.R12 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001ef20 ADD
        S.R12 = BitAnd((S.R27 + S.R12), 0xFFFFFFFF)
        -- 0x0001ef24 BLTU
        if S.R16 < S.R15 then S.pc = 0x1eef4 else S.pc = 0x1ef28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ef14] = 5

EsoDoom.AotBlocks[0x1ef18] = function(S)
        -- 0x0001ef18 ADDI
        S.R15 = BitAnd((S.R15 + (-33)), 0xFFFFFFFF)
        -- 0x0001ef1c SLLI
        S.R12 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001ef20 ADD
        S.R12 = BitAnd((S.R27 + S.R12), 0xFFFFFFFF)
        -- 0x0001ef24 BLTU
        if S.R16 < S.R15 then S.pc = 0x1eef4 else S.pc = 0x1ef28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ef18] = 4

EsoDoom.AotBlocks[0x1ef28] = function(S)
        -- 0x0001ef28 LW
        S.R12 = S.mem[(S.R12 + (0))] or 0
        -- 0x0001ef2c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001ef30 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ef34 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ef38 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001ef3c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0001ef40 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001ef44 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001ef48 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001ef4c BNE
        if S.R14 ~= S.R10 then S.pc = 0x1ef00 else S.pc = 0x1ef50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ef28] = 10

EsoDoom.AotBlocks[0x1ef50] = function(S)
        -- 0x0001ef50 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x0001ef54 ADD
        S.R9 = BitAnd((S.R9 + S.R11), 0xFFFFFFFF)
        -- 0x0001ef58 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 1), 0xFFFFFFFF)
        -- 0x0001ef5c SUB
        S.R9 = BitAnd((S.R0 - S.R9), 0xFFFFFFFF)
        -- 0x0001ef60 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ef64 ADDI
        S.R9 = BitAnd((S.R9 + (160)), 0xFFFFFFFF)
        -- 0x0001ef68 LBU
        do local a = S.R2 + (16); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ef6c SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x0001ef70 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x0001ef74 SH
        do local a = S.R3 + (-580)
          local v = S.R9; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x0001ef78 LH
        do local a = S.R3 + (-578); local m = a % 4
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
        -- 0x0001ef7c ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001ef80 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ed20 else S.pc = 0x1ef84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ef50] = 13

EsoDoom.AotBlocks[0x1ef84] = function(S)
        -- 0x0001ef84 ADDI
        S.R22 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0001ef88 ADDI
        S.R6 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001ef8c ADDI
        S.R23 = BitAnd((S.R2 + (17)), 0xFFFFFFFF)
        -- 0x0001ef90 ADDI
        S.R19 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x0001ef94 ADDI
        S.R20 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001ef98 JAL
        S.pc = 0x1efd8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ef84] = 6

EsoDoom.AotBlocks[0x1ef9c] = function(S)
        -- 0x0001ef9c LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001efa0 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001efa4 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001efa8 SLLI
        S.R8 = BitAnd((S.R8 * 256), 0xFFFFFFFF)
        -- 0x0001efac OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x0001efb0 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x0001efb4 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0001efb8 ADD
        S.R8 = BitAnd((S.R8 + S.R6), 0xFFFFFFFF)
        -- 0x0001efbc BLT
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1ed1c else S.pc = 0x1efc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ef9c] = 9

EsoDoom.AotBlocks[0x1efbc] = function(S)
        -- 0x0001efbc BLT
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1ed1c else S.pc = 0x1efc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1efbc] = 1

EsoDoom.AotBlocks[0x1efc0] = function(S)
        -- 0x0001efc0 JAL
        S.R1 = 0x1efc4
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1efc0] = 1

EsoDoom.AotBlocks[0x1efc4] = function(S)
        -- 0x0001efc4 ADDI
        S.R6 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001efc8 LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001efcc ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0001efd0 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001efd4 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ed1c else S.pc = 0x1efd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1efc4] = 5

EsoDoom.AotBlocks[0x1efc8] = function(S)
        -- 0x0001efc8 LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001efcc ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0001efd0 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001efd4 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ed1c else S.pc = 0x1efd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1efc8] = 4

EsoDoom.AotBlocks[0x1efd8] = function(S)
        -- 0x0001efd8 ADD
        S.R12 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x0001efdc ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0001efe0 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0001efe4 BEQ
        if S.R15 == S.R25 then S.pc = 0x1f01c else S.pc = 0x1efe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1efd8] = 4

EsoDoom.AotBlocks[0x1efe8] = function(S)
        -- 0x0001efe8 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001efec ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x3)
        -- 0x0001eff0 BNE
        if S.R12 ~= S.R24 then S.pc = 0x1eff8 else S.pc = 0x1eff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1efe8] = 3

EsoDoom.AotBlocks[0x1eff4] = function(S)
        -- 0x0001eff4 ADDI
        S.R14 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0001eff8 ADDI
        S.R15 = BitAnd((S.R14 + (-33)), 0xFFFFFFFF)
        -- 0x0001effc SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001f000 ADD
        S.R14 = BitAnd((S.R27 + S.R14), 0xFFFFFFFF)
        -- 0x0001f004 BGEU
        if S.R19 >= S.R15 then S.pc = 0x1ef9c else S.pc = 0x1f008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1eff4] = 5

EsoDoom.AotBlocks[0x1eff8] = function(S)
        -- 0x0001eff8 ADDI
        S.R15 = BitAnd((S.R14 + (-33)), 0xFFFFFFFF)
        -- 0x0001effc SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001f000 ADD
        S.R14 = BitAnd((S.R27 + S.R14), 0xFFFFFFFF)
        -- 0x0001f004 BGEU
        if S.R19 >= S.R15 then S.pc = 0x1ef9c else S.pc = 0x1f008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1eff8] = 4

EsoDoom.AotBlocks[0x1f004] = function(S)
        -- 0x0001f004 BGEU
        if S.R19 >= S.R15 then S.pc = 0x1ef9c else S.pc = 0x1f008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f004] = 1

EsoDoom.AotBlocks[0x1f008] = function(S)
        -- 0x0001f008 ADDI
        S.R6 = BitAnd((S.R6 + (4)), 0xFFFFFFFF)
        -- 0x0001f00c JAL
        S.pc = 0x1efc8
        return
end
EsoDoom.AotBlockInsnCounts[0x1f008] = 2

EsoDoom.AotBlocks[0x1f010] = function(S)
        -- 0x0001f010 ADD
        S.R11 = BitAnd((S.R11 + S.R8), 0xFFFFFFFF)
        -- 0x0001f014 BNE
        if S.R13 ~= S.R15 then S.pc = 0x1ee28 else S.pc = 0x1f018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f010] = 2

EsoDoom.AotBlocks[0x1f018] = function(S)
        -- 0x0001f018 JAL
        S.pc = 0x1ee38
        return
end
EsoDoom.AotBlockInsnCounts[0x1f018] = 1

EsoDoom.AotBlocks[0x1f01c] = function(S)
        -- 0x0001f01c ADDI
        S.R22 = BitAnd((S.R22 + (12)), 0xFFFFFFFF)
        -- 0x0001f020 ADDI
        S.R6 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001f024 JAL
        S.pc = 0x1efc8
        return
end
EsoDoom.AotBlockInsnCounts[0x1f01c] = 3

EsoDoom.AotBlocks[0x1f028] = function(S)
        -- 0x0001f028 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001f02c ADDI
        S.R12 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x0001f030 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001f034 JAL
        S.R1 = 0x1f038
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1f028] = 4

EsoDoom.AotBlocks[0x1f038] = function(S)
        -- 0x0001f038 ADDI
        S.R15 = BitAnd((S.R0 + (79)), 0xFFFFFFFF)
        -- 0x0001f03c ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001f040 BLTU
        if S.R15 < S.R8 then S.pc = 0x1f04c else S.pc = 0x1f044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f038] = 3

EsoDoom.AotBlocks[0x1f044] = function(S)
        -- 0x0001f044 ADD
        S.R15 = BitAnd((S.R8 + S.R2), 0xFFFFFFFF)
        -- 0x0001f048 SB
        do local a = S.R15 + (16)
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
        -- 0x0001f04c ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001f050 ADD
        S.R18 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0001f054 JAL
        S.R1 = 0x1f058
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f044] = 5

EsoDoom.AotBlocks[0x1f04c] = function(S)
        -- 0x0001f04c ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001f050 ADD
        S.R18 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0001f054 JAL
        S.R1 = 0x1f058
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f04c] = 3

EsoDoom.AotBlocks[0x1f058] = function(S)
        -- 0x0001f058 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1eedc else S.pc = 0x1f05c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f058] = 1

EsoDoom.AotBlocks[0x1f05c] = function(S)
        -- 0x0001f05c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f060 JAL
        S.pc = 0x1ef50
        return
end
EsoDoom.AotBlockInsnCounts[0x1f05c] = 2

EsoDoom.AotBlocks[0x1f064] = function(S)
        -- 0x0001f064 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f068 JAL
        S.pc = 0x1ee38
        return
end
EsoDoom.AotBlockInsnCounts[0x1f064] = 2

EsoDoom.AotBlocks[0x1f06c] = function(S)
        -- 0x0001f06c LW
        S.R8 = S.mem[(S.R2 + (152))] or 0
        -- 0x0001f070 LW
        S.R9 = S.mem[(S.R2 + (148))] or 0
        -- 0x0001f074 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0001f078 LW
        S.R27 = S.mem[(S.R2 + (108))] or 0
        -- 0x0001f07c JAL
        S.pc = 0x1ed7c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f06c] = 5

EsoDoom.AotBlocks[0x1f080] = function(S)
        -- 0x0001f080 LHU
        do local a = S.R3 + (-542); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0001f084 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001f088 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001f08c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001f090 SH
        do local a = S.R3 + (-542)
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
        -- 0x0001f094 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1f09c else S.pc = 0x1f098 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f080] = 6

EsoDoom.AotBlocks[0x1f098] = function(S)
        -- 0x0001f098 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f098] = 1

EsoDoom.AotBlocks[0x1f09c] = function(S)
        -- 0x0001f09c LHU
        do local a = S.R3 + (-544); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0001f0a0 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001f0a4 SH
        do local a = S.R3 + (-542)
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
        -- 0x0001f0a8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0001f0ac SH
        do local a = S.R3 + (-544)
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
        -- 0x0001f0b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f09c] = 6

EsoDoom.AotBlocks[0x1f0b4] = function(S)
        -- 0x0001f0b4 LUI
        S.R15 = 0x490000
        -- 0x0001f0b8 ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
        -- 0x0001f0bc LW
        S.R14 = S.mem[(S.R3 + (-1404))] or 0
        -- 0x0001f0c0 LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R5 = h end
        -- 0x0001f0c4 LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001f0c8 ADDI
        S.R14 = BitAnd((S.R14 + (-3)), 0xFFFFFFFF)
        -- 0x0001f0cc ADDI
        S.R28 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001f0d0 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001f0d4 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001f0d8 ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001f0dc SW
        S.mem[(S.R3 + (-492))] = S.R14
        -- 0x0001f0e0 SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001f0e4 SH
        do local a = S.R3 + (-544)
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
        -- 0x0001f0e8 SH
        do local a = S.R3 + (-542)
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
        -- 0x0001f0ec SW
        S.mem[(S.R3 + (-500))] = S.R0
        -- 0x0001f0f0 SW
        S.mem[(S.R3 + (-504))] = S.R0
        -- 0x0001f0f4 SW
        S.mem[(S.R3 + (-508))] = S.R0
        -- 0x0001f0f8 SW
        S.mem[(S.R3 + (-496))] = S.R11
        -- 0x0001f0fc ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001f100 BNE
        if S.R13 ~= S.R14 then S.pc = 0x1f154 else S.pc = 0x1f104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f0b4] = 20

EsoDoom.AotBlocks[0x1f104] = function(S)
        -- 0x0001f104 LUI
        S.R14 = 0x490000
        -- 0x0001f108 ADDI
        S.R14 = BitAnd((S.R14 + (-956)), 0xFFFFFFFF)
        -- 0x0001f10c LHU
        do local a = S.R15 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R12 = h end
        -- 0x0001f110 LHU
        do local a = S.R15 + (18); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0001f114 LW
        S.R28 = S.mem[(S.R14 + (100))] or 0
        -- 0x0001f118 LW
        S.R6 = S.mem[(S.R14 + (104))] or 0
        -- 0x0001f11c LW
        S.R17 = S.mem[(S.R14 + (108))] or 0
        -- 0x0001f120 LW
        S.R16 = S.mem[(S.R14 + (112))] or 0
        -- 0x0001f124 LW
        S.R10 = S.mem[(S.R14 + (116))] or 0
        -- 0x0001f128 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x0001f12c ADDI
        S.R13 = BitAnd((S.R13 + (8)), 0xFFFFFFFF)
        -- 0x0001f130 LUI
        S.R11 = 0x490000
        -- 0x0001f134 SW
        S.mem[(S.R14 + (80))] = S.R28
        -- 0x0001f138 SW
        S.mem[(S.R14 + (84))] = S.R6
        -- 0x0001f13c SW
        S.mem[(S.R14 + (88))] = S.R17
        -- 0x0001f140 SW
        S.mem[(S.R14 + (92))] = S.R16
        -- 0x0001f144 SW
        S.mem[(S.R14 + (96))] = S.R10
        -- 0x0001f148 SH
        do local a = S.R15 + (0)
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
        -- 0x0001f14c SH
        do local a = S.R15 + (18)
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
        -- 0x0001f150 SW
        S.mem[(S.R11 + (-1204))] = S.R15
        -- 0x0001f154 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001f158 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001f15c BLTU
        if S.R15 < S.R14 then S.pc = 0x1f170 else S.pc = 0x1f160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f104] = 23

EsoDoom.AotBlocks[0x1f154] = function(S)
        -- 0x0001f154 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001f158 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001f15c BLTU
        if S.R15 < S.R14 then S.pc = 0x1f170 else S.pc = 0x1f160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f154] = 3

EsoDoom.AotBlocks[0x1f160] = function(S)
        -- 0x0001f160 LUI
        S.R14 = 0x490000
        -- 0x0001f164 LHU
        do local a = S.R14 + (-1084); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0001f168 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001f16c SH
        do local a = S.R14 + (-1084)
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
        -- 0x0001f170 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f160] = 5

EsoDoom.AotBlocks[0x1f170] = function(S)
        -- 0x0001f170 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f170] = 1

EsoDoom.AotBlocks[0x1f174] = function(S)
        -- 0x0001f174 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001f178 LUI
        S.R15 = 0x67000
        -- 0x0001f17c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001f180 ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f184 ADDI
        S.R11 = BitAnd((S.R15 + (-1780)), 0xFFFFFFFF)
        -- 0x0001f188 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001f18c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001f190 ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0001f194 JAL
        S.R1 = 0x1f198
        S.pc = 0x523c8
        return
end
EsoDoom.AotBlockInsnCounts[0x1f174] = 9

EsoDoom.AotBlocks[0x1f198] = function(S)
        -- 0x0001f198 BEQ
        if S.R10 == S.R0 then S.pc = 0x1f1dc else S.pc = 0x1f19c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f198] = 1

EsoDoom.AotBlocks[0x1f19c] = function(S)
        -- 0x0001f19c ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f1a0 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f1a4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001f1a8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f1ac SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0001f1b0 JAL
        S.R1 = 0x1f1b4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x1f19c] = 6

EsoDoom.AotBlocks[0x1f1b4] = function(S)
        -- 0x0001f1b4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f1b8 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f1bc JAL
        S.R1 = 0x1f1c0
        S.pc = 0x51a58
        return
end
EsoDoom.AotBlockInsnCounts[0x1f1b4] = 3

EsoDoom.AotBlocks[0x1f1c0] = function(S)
        -- 0x0001f1c0 SLT
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0001f1c4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001f1c8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001f1cc LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001f1d0 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x0001f1d4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001f1d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f1c0] = 7

EsoDoom.AotBlocks[0x1f1dc] = function(S)
        -- 0x0001f1dc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001f1e0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001f1e4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001f1e8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f1ec ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001f1f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f1dc] = 6

EsoDoom.AotBlocks[0x1f1f4] = function(S)
        -- 0x0001f1f4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001f1f8 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0001f1fc ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f200 ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f204 LUI
        S.R11 = 0x69000
        -- 0x0001f208 ADDI
        S.R11 = BitAnd((S.R11 + (76)), 0xFFFFFFFF)
        -- 0x0001f20c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001f210 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001f214 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f218 JAL
        S.R1 = 0x1f21c
        S.pc = 0x533c4
        return
end
EsoDoom.AotBlockInsnCounts[0x1f1f4] = 10

EsoDoom.AotBlocks[0x1f21c] = function(S)
        -- 0x0001f21c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f220 BNE
        if S.R10 ~= S.R15 then S.pc = 0x1f23c else S.pc = 0x1f224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f21c] = 2

EsoDoom.AotBlocks[0x1f224] = function(S)
        -- 0x0001f224 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f228 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001f22c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001f230 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f234 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001f238 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f224] = 6

EsoDoom.AotBlocks[0x1f23c] = function(S)
        -- 0x0001f23c LUI
        S.R11 = 0x69000
        -- 0x0001f240 ADDI
        S.R11 = BitAnd((S.R11 + (84)), 0xFFFFFFFF)
        -- 0x0001f244 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001f248 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f24c JAL
        S.R1 = 0x1f250
        S.pc = 0x533c4
        return
end
EsoDoom.AotBlockInsnCounts[0x1f23c] = 5

EsoDoom.AotBlocks[0x1f250] = function(S)
        -- 0x0001f250 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f254 BEQ
        if S.R10 == S.R15 then S.pc = 0x1f224 else S.pc = 0x1f258 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f250] = 2

EsoDoom.AotBlocks[0x1f258] = function(S)
        -- 0x0001f258 LUI
        S.R11 = 0x69000
        -- 0x0001f25c ADDI
        S.R11 = BitAnd((S.R11 + (92)), 0xFFFFFFFF)
        -- 0x0001f260 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001f264 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f268 JAL
        S.R1 = 0x1f26c
        S.pc = 0x533c4
        return
end
EsoDoom.AotBlockInsnCounts[0x1f258] = 5

EsoDoom.AotBlocks[0x1f26c] = function(S)
        -- 0x0001f26c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f270 BEQ
        if S.R10 == S.R15 then S.pc = 0x1f224 else S.pc = 0x1f274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f26c] = 2

EsoDoom.AotBlocks[0x1f274] = function(S)
        -- 0x0001f274 LUI
        S.R11 = 0x69000
        -- 0x0001f278 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001f27c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f280 ADDI
        S.R11 = BitAnd((S.R11 + (100)), 0xFFFFFFFF)
        -- 0x0001f284 JAL
        S.R1 = 0x1f288
        S.pc = 0x533c4
        return
end
EsoDoom.AotBlockInsnCounts[0x1f274] = 5

EsoDoom.AotBlocks[0x1f288] = function(S)
        -- 0x0001f288 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f28c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001f290 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0001f294 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001f298 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x0001f29c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001f2a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f288] = 7

EsoDoom.AotBlocks[0x1f2a4] = function(S)
        -- 0x0001f2a4 BNE
        if S.R12 ~= S.R0 then S.pc = 0x1f2b0 else S.pc = 0x1f2a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f2a4] = 1

EsoDoom.AotBlocks[0x1f2a8] = function(S)
        -- 0x0001f2a8 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0001f2ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f2a8] = 2

EsoDoom.AotBlocks[0x1f2b0] = function(S)
        -- 0x0001f2b0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001f2b4 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001f2b8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001f2bc ADD
        S.R13 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0001f2c0 SB
        do local a = S.R13 + (0)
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
        -- 0x0001f2c4 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0001f2c8 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0001f2cc JAL
        S.R1 = 0x1f2d0
        S.pc = 0x541f0
        return
end
EsoDoom.AotBlockInsnCounts[0x1f2b0] = 8

EsoDoom.AotBlocks[0x1f2d0] = function(S)
        -- 0x0001f2d0 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001f2d4 JAL
        S.R1 = 0x1f2d8
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f2d0] = 2

EsoDoom.AotBlocks[0x1f2d8] = function(S)
        -- 0x0001f2d8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f2dc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001f2e0 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001f2e4 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001f2e8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001f2ec SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x0001f2f0 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0001f2f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f2d8] = 8

EsoDoom.AotBlocks[0x1f2f8] = function(S)
        -- 0x0001f2f8 ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x0001f2fc SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0001f300 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0001f304 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0001f308 SW
        S.mem[(S.R2 + (84))] = S.R15
        -- 0x0001f30c SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0001f310 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0001f314 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0001f318 SW
        S.mem[(S.R2 + (68))] = S.R11
        -- 0x0001f31c SW
        S.mem[(S.R2 + (72))] = S.R12
        -- 0x0001f320 SW
        S.mem[(S.R2 + (76))] = S.R13
        -- 0x0001f324 SW
        S.mem[(S.R2 + (80))] = S.R14
        -- 0x0001f328 SW
        S.mem[(S.R2 + (88))] = S.R16
        -- 0x0001f32c SW
        S.mem[(S.R2 + (92))] = S.R17
        -- 0x0001f330 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f334 JAL
        S.R1 = 0x1f338
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f2f8] = 16

EsoDoom.AotBlocks[0x1f338] = function(S)
        -- 0x0001f338 LW
        S.R15 = S.mem[(S.R2 + (68))] or 0
        -- 0x0001f33c ADDI
        S.R9 = BitAnd((S.R2 + (68)), 0xFFFFFFFF)
        -- 0x0001f340 SW
        S.mem[(S.R2 + (28))] = S.R9
        -- 0x0001f344 ADDI
        S.R8 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0001f348 BEQ
        if S.R15 == S.R0 then S.pc = 0x1f410 else S.pc = 0x1f34c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f338] = 5

EsoDoom.AotBlocks[0x1f34c] = function(S)
        -- 0x0001f34c ADDI
        S.R18 = BitAnd((S.R2 + (72)), 0xFFFFFFFF)
        -- 0x0001f350 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001f354 JAL
        S.R1 = 0x1f358
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f34c] = 3

EsoDoom.AotBlocks[0x1f350] = function(S)
        -- 0x0001f350 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001f354 JAL
        S.R1 = 0x1f358
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f350] = 2

EsoDoom.AotBlocks[0x1f358] = function(S)
        -- 0x0001f358 LW
        S.R15 = S.mem[(S.R18 + (0))] or 0
        -- 0x0001f35c ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x0001f360 ADD
        S.R8 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0001f364 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1f350 else S.pc = 0x1f368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f358] = 4

EsoDoom.AotBlocks[0x1f368] = function(S)
        -- 0x0001f368 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f36c JAL
        S.R1 = 0x1f370
        S.pc = 0x4bc18
        return
end
EsoDoom.AotBlockInsnCounts[0x1f368] = 2

EsoDoom.AotBlocks[0x1f370] = function(S)
        -- 0x0001f370 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f374 BEQ
        if S.R10 == S.R0 then S.pc = 0x1f428 else S.pc = 0x1f378 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f370] = 2

EsoDoom.AotBlocks[0x1f378] = function(S)
        -- 0x0001f378 BNE
        if S.R8 ~= S.R0 then S.pc = 0x1f3f4 else S.pc = 0x1f37c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f378] = 1

EsoDoom.AotBlocks[0x1f37c] = function(S)
        -- 0x0001f37c SW
        S.mem[(S.R2 + (28))] = S.R9
        -- 0x0001f380 LW
        S.R18 = S.mem[(S.R9 + (0))] or 0
        -- 0x0001f384 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001f388 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001f38c BEQ
        if S.R18 == S.R0 then S.pc = 0x1f3d0 else S.pc = 0x1f390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f37c] = 5

EsoDoom.AotBlocks[0x1f380] = function(S)
        -- 0x0001f380 LW
        S.R18 = S.mem[(S.R9 + (0))] or 0
        -- 0x0001f384 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001f388 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001f38c BEQ
        if S.R18 == S.R0 then S.pc = 0x1f3d0 else S.pc = 0x1f390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f380] = 4

EsoDoom.AotBlocks[0x1f390] = function(S)
        -- 0x0001f390 JAL
        S.R1 = 0x1f394
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f390] = 1

EsoDoom.AotBlocks[0x1f394] = function(S)
        -- 0x0001f394 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f398 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001f39c BGEU
        if S.R8 >= S.R10 then S.pc = 0x1f3a4 else S.pc = 0x1f3a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f394] = 3

EsoDoom.AotBlocks[0x1f3a0] = function(S)
        -- 0x0001f3a0 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f3a4 SUB
        S.R12 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0001f3a8 ADD
        S.R10 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0001f3ac ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001f3b0 ADD
        S.R14 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0001f3b4 BEQ
        if S.R8 == S.R15 then S.pc = 0x1f380 else S.pc = 0x1f3b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f3a0] = 6

EsoDoom.AotBlocks[0x1f3a4] = function(S)
        -- 0x0001f3a4 SUB
        S.R12 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0001f3a8 ADD
        S.R10 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0001f3ac ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001f3b0 ADD
        S.R14 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0001f3b4 BEQ
        if S.R8 == S.R15 then S.pc = 0x1f380 else S.pc = 0x1f3b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f3a4] = 5

EsoDoom.AotBlocks[0x1f3b8] = function(S)
        -- 0x0001f3b8 SB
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
        -- 0x0001f3bc ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001f3c0 JAL
        S.R1 = 0x1f3c4
        S.pc = 0x541f0
        return
end
EsoDoom.AotBlockInsnCounts[0x1f3b8] = 3

EsoDoom.AotBlocks[0x1f3c4] = function(S)
        -- 0x0001f3c4 LW
        S.R18 = S.mem[(S.R9 + (-4))] or 0
        -- 0x0001f3c8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001f3cc BNE
        if S.R18 ~= S.R0 then S.pc = 0x1f390 else S.pc = 0x1f3d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f3c4] = 3

EsoDoom.AotBlocks[0x1f3d0] = function(S)
        -- 0x0001f3d0 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001f3d4 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001f3d8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001f3dc LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001f3e0 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001f3e4 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001f3e8 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001f3ec ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0001f3f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f3d0] = 9

EsoDoom.AotBlocks[0x1f3f4] = function(S)
        -- 0x0001f3f4 ADDI
        S.R12 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001f3f8 ADD
        S.R15 = BitAnd((S.R19 + S.R12), 0xFFFFFFFF)
        -- 0x0001f3fc ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0001f400 SB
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
        -- 0x0001f404 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001f408 JAL
        S.R1 = 0x1f40c
        S.pc = 0x541f0
        return
end
EsoDoom.AotBlockInsnCounts[0x1f3f4] = 6

EsoDoom.AotBlocks[0x1f3f8] = function(S)
        -- 0x0001f3f8 ADD
        S.R15 = BitAnd((S.R19 + S.R12), 0xFFFFFFFF)
        -- 0x0001f3fc ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0001f400 SB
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
        -- 0x0001f404 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001f408 JAL
        S.R1 = 0x1f40c
        S.pc = 0x541f0
        return
end
EsoDoom.AotBlockInsnCounts[0x1f3f8] = 5

EsoDoom.AotBlocks[0x1f40c] = function(S)
        -- 0x0001f40c JAL
        S.pc = 0x1f37c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f40c] = 1

EsoDoom.AotBlocks[0x1f410] = function(S)
        -- 0x0001f410 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0001f414 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f418 JAL
        S.R1 = 0x1f41c
        S.pc = 0x4bc18
        return
end
EsoDoom.AotBlockInsnCounts[0x1f410] = 3

EsoDoom.AotBlocks[0x1f41c] = function(S)
        -- 0x0001f41c LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f420 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f424 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1f3f8 else S.pc = 0x1f428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f41c] = 3

EsoDoom.AotBlocks[0x1f428] = function(S)
        -- 0x0001f428 LUI
        S.R10 = 0x69000
        -- 0x0001f42c ADDI
        S.R10 = BitAnd((S.R10 + (104)), 0xFFFFFFFF)
        -- 0x0001f430 JAL
        S.R1 = 0x1f434
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x1f428] = 3

EsoDoom.AotBlocks[0x1f434] = function(S)
        -- 0x0001f434 JAL
        S.pc = 0x1f3d0
        return
end
EsoDoom.AotBlockInsnCounts[0x1f434] = 1

EsoDoom.AotBlocks[0x1f438] = function(S)
        -- 0x0001f438 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f43c LUI
        S.R11 = 0x69000
        -- 0x0001f440 LUI
        S.R10 = 0x69000
        -- 0x0001f444 ADDI
        S.R11 = BitAnd((S.R11 + (152)), 0xFFFFFFFF)
        -- 0x0001f448 ADDI
        S.R10 = BitAnd((S.R10 + (156)), 0xFFFFFFFF)
        -- 0x0001f44c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f450 JAL
        S.pc = 0x1f2f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1f438] = 7

EsoDoom.AotBlocks[0x1f454] = function(S)
        -- 0x0001f454 BNE
        if S.R11 ~= S.R0 then S.pc = 0x1f460 else S.pc = 0x1f458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f454] = 1

EsoDoom.AotBlocks[0x1f458] = function(S)
        -- 0x0001f458 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f45c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f458] = 2

EsoDoom.AotBlocks[0x1f460] = function(S)
        -- 0x0001f460 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001f464 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001f468 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001f46c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f470 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0001f474 JAL
        S.R1 = 0x1f478
        S.pc = 0x535a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1f460] = 6

EsoDoom.AotBlocks[0x1f478] = function(S)
        -- 0x0001f478 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f47c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1f484 else S.pc = 0x1f480 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f478] = 2

EsoDoom.AotBlocks[0x1f480] = function(S)
        -- 0x0001f480 BLTU
        if S.R10 < S.R15 then S.pc = 0x1f490 else S.pc = 0x1f484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f480] = 1

EsoDoom.AotBlocks[0x1f484] = function(S)
        -- 0x0001f484 ADDI
        S.R10 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001f488 ADD
        S.R14 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0001f48c SB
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
        -- 0x0001f490 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001f494 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001f498 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001f49c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f484] = 7

EsoDoom.AotBlocks[0x1f490] = function(S)
        -- 0x0001f490 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001f494 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001f498 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001f49c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f490] = 4

EsoDoom.AotBlocks[0x1f4a0] = function(S)
        -- 0x0001f4a0 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0001f4a4 ADDI
        S.R6 = BitAnd((S.R2 + (60)), 0xFFFFFFFF)
        -- 0x0001f4a8 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0001f4ac SW
        S.mem[(S.R2 + (60))] = S.R13
        -- 0x0001f4b0 SW
        S.mem[(S.R2 + (64))] = S.R14
        -- 0x0001f4b4 SW
        S.mem[(S.R2 + (68))] = S.R15
        -- 0x0001f4b8 SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x0001f4bc SW
        S.mem[(S.R2 + (76))] = S.R17
        -- 0x0001f4c0 SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x0001f4c4 BNE
        if S.R11 ~= S.R0 then S.pc = 0x1f4d8 else S.pc = 0x1f4c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f4a0] = 10

EsoDoom.AotBlocks[0x1f4c8] = function(S)
        -- 0x0001f4c8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001f4cc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f4d0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0001f4d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f4c8] = 4

EsoDoom.AotBlocks[0x1f4d8] = function(S)
        -- 0x0001f4d8 ADDI
        S.R13 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0001f4dc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0001f4e0 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0001f4e4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f4e8 JAL
        S.R1 = 0x1f4ec
        S.pc = 0x535a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1f4d8] = 5

EsoDoom.AotBlocks[0x1f4ec] = function(S)
        -- 0x0001f4ec LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f4f0 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1f4f8 else S.pc = 0x1f4f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f4ec] = 2

EsoDoom.AotBlocks[0x1f4f4] = function(S)
        -- 0x0001f4f4 BLTU
        if S.R10 < S.R15 then S.pc = 0x1f514 else S.pc = 0x1f4f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f4f4] = 1

EsoDoom.AotBlocks[0x1f4f8] = function(S)
        -- 0x0001f4f8 ADDI
        S.R10 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001f4fc ADD
        S.R14 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0001f500 SB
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
        -- 0x0001f504 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001f508 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001f50c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0001f510 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f4f8] = 7

EsoDoom.AotBlocks[0x1f514] = function(S)
        -- 0x0001f514 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001f518 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001f51c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0001f520 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f514] = 4

EsoDoom.AotBlocks[0x1f524] = function(S)
        -- 0x0001f524 LW
        S.R15 = S.mem[(S.R3 + (-484))] or 0
        -- 0x0001f528 LUI
        S.R14 = 0x6b000
        -- 0x0001f52c ADDI
        S.R14 = BitAnd((S.R14 + (-596)), 0xFFFFFFFF)
        -- 0x0001f530 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001f534 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0001f538 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001f53c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001f540 SW
        S.mem[(S.R3 + (-484))] = S.R15
        -- 0x0001f544 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f524] = 9

EsoDoom.AotBlocks[0x1f548] = function(S)
        -- 0x0001f548 LW
        S.R15 = S.mem[(S.R3 + (-480))] or 0
        -- 0x0001f54c LUI
        S.R14 = 0x6b000
        -- 0x0001f550 ADDI
        S.R14 = BitAnd((S.R14 + (-596)), 0xFFFFFFFF)
        -- 0x0001f554 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001f558 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0001f55c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001f560 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001f564 SW
        S.mem[(S.R3 + (-480))] = S.R15
        -- 0x0001f568 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f548] = 9

EsoDoom.AotBlocks[0x1f56c] = function(S)
        -- 0x0001f56c SW
        S.mem[(S.R3 + (-484))] = S.R0
        -- 0x0001f570 SW
        S.mem[(S.R3 + (-480))] = S.R0
        -- 0x0001f574 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f56c] = 3

EsoDoom.AotBlocks[0x1f578] = function(S)
        -- 0x0001f578 LW
        S.R15 = S.mem[(S.R10 + (36))] or 0
        -- 0x0001f57c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001f580 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001f584 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001f588 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f58c BEQ
        if S.R15 == S.R17 then S.pc = 0x1f5ec else S.pc = 0x1f590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f578] = 6

EsoDoom.AotBlocks[0x1f590] = function(S)
        -- 0x0001f590 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f594 BEQ
        if S.R15 == S.R14 then S.pc = 0x1f5a4 else S.pc = 0x1f598 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f590] = 2

EsoDoom.AotBlocks[0x1f598] = function(S)
        -- 0x0001f598 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001f59c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001f5a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f598] = 3

EsoDoom.AotBlocks[0x1f5a4] = function(S)
        -- 0x0001f5a4 LW
        S.R12 = S.mem[(S.R10 + (24))] or 0
        -- 0x0001f5a8 LW
        S.R11 = S.mem[(S.R10 + (28))] or 0
        -- 0x0001f5ac LW
        S.R10 = S.mem[(S.R10 + (16))] or 0
        -- 0x0001f5b0 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f5b4 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0001f5b8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0001f5bc JAL
        S.R1 = 0x1f5c0
        S.pc = 0x23fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x1f5a4] = 7

EsoDoom.AotBlocks[0x1f5c0] = function(S)
        -- 0x0001f5c0 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001f5c4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001f5c8 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f5cc ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001f5d0 BNE
        if S.R10 ~= S.R14 then S.pc = 0x1f598 else S.pc = 0x1f5d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f5c0] = 5

EsoDoom.AotBlocks[0x1f5d4] = function(S)
        -- 0x0001f5d4 LW
        S.R14 = S.mem[(S.R16 + (12))] or 0
        -- 0x0001f5d8 BEQ
        if S.R14 == S.R15 then S.pc = 0x1f6d8 else S.pc = 0x1f5dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f5d4] = 2

EsoDoom.AotBlocks[0x1f5dc] = function(S)
        -- 0x0001f5dc ADDI
        S.R14 = BitAnd((S.R14 + (-3)), 0xFFFFFFFF)
        -- 0x0001f5e0 BLTU
        if S.R10 < S.R14 then S.pc = 0x1f598 else S.pc = 0x1f5e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f5dc] = 2

EsoDoom.AotBlocks[0x1f5e4] = function(S)
        -- 0x0001f5e4 SW
        S.mem[(S.R16 + (36))] = S.R17
        -- 0x0001f5e8 JAL
        S.pc = 0x1f598
        return
end
EsoDoom.AotBlockInsnCounts[0x1f5e4] = 2

EsoDoom.AotBlocks[0x1f5ec] = function(S)
        -- 0x0001f5ec LW
        S.R13 = S.mem[(S.R10 + (32))] or 0
        -- 0x0001f5f0 LW
        S.R12 = S.mem[(S.R10 + (20))] or 0
        -- 0x0001f5f4 LW
        S.R11 = S.mem[(S.R10 + (28))] or 0
        -- 0x0001f5f8 LW
        S.R10 = S.mem[(S.R10 + (16))] or 0
        -- 0x0001f5fc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f600 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x0001f604 JAL
        S.R1 = 0x1f608
        S.pc = 0x23fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x1f5ec] = 7

EsoDoom.AotBlocks[0x1f608] = function(S)
        -- 0x0001f608 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001f60c LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001f610 BEQ
        if S.R10 == S.R15 then S.pc = 0x1f63c else S.pc = 0x1f614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f608] = 3

EsoDoom.AotBlocks[0x1f614] = function(S)
        -- 0x0001f614 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f618 BNE
        if S.R10 ~= S.R15 then S.pc = 0x1f598 else S.pc = 0x1f61c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f614] = 2

EsoDoom.AotBlocks[0x1f61c] = function(S)
        -- 0x0001f61c LW
        S.R15 = S.mem[(S.R16 + (12))] or 0
        -- 0x0001f620 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001f624 BGEU
        if S.R14 >= S.R15 then S.pc = 0x1f6d0 else S.pc = 0x1f628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f61c] = 3

EsoDoom.AotBlocks[0x1f628] = function(S)
        -- 0x0001f628 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001f62c BNE
        if S.R15 ~= S.R14 then S.pc = 0x1f598 else S.pc = 0x1f630 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f628] = 2

EsoDoom.AotBlocks[0x1f630] = function(S)
        -- 0x0001f630 LUI
        S.R15 = 0x2000
        -- 0x0001f634 SW
        S.mem[(S.R16 + (28))] = S.R15
        -- 0x0001f638 JAL
        S.pc = 0x1f598
        return
end
EsoDoom.AotBlockInsnCounts[0x1f630] = 3

EsoDoom.AotBlocks[0x1f63c] = function(S)
        -- 0x0001f63c LW
        S.R15 = S.mem[(S.R16 + (12))] or 0
        -- 0x0001f640 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001f644 BLTU
        if S.R14 < S.R15 then S.pc = 0x1f598 else S.pc = 0x1f648 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f63c] = 3

EsoDoom.AotBlocks[0x1f648] = function(S)
        -- 0x0001f648 LUI
        S.R14 = 0x6b000
        -- 0x0001f64c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001f650 ADDI
        S.R14 = BitAnd((S.R14 + (-340)), 0xFFFFFFFF)
        -- 0x0001f654 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001f658 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001f65c JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f648] = 6

EsoDoom.AotBlocks[0x1f660] = function(S)
        -- 0x0001f660 LUI
        S.R15 = 0x10000
        -- 0x0001f664 SW
        S.mem[(S.R16 + (28))] = S.R15
        -- 0x0001f668 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f66c SW
        S.mem[(S.R16 + (36))] = S.R15
        -- 0x0001f670 JAL
        S.pc = 0x1f598
        return
end
EsoDoom.AotBlockInsnCounts[0x1f660] = 5

EsoDoom.AotBlocks[0x1f668] = function(S)
        -- 0x0001f668 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f66c SW
        S.mem[(S.R16 + (36))] = S.R15
        -- 0x0001f670 JAL
        S.pc = 0x1f598
        return
end
EsoDoom.AotBlockInsnCounts[0x1f668] = 3

EsoDoom.AotBlocks[0x1f674] = function(S)
        -- 0x0001f674 LUI
        S.R11 = 0x499000
        -- 0x0001f678 ADDI
        S.R11 = BitAnd((S.R11 + (-932)), 0xFFFFFFFF)
        -- 0x0001f67c ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f680 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f684 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0001f688 JAL
        S.pc = 0x1f698
        return
end
EsoDoom.AotBlockInsnCounts[0x1f674] = 6

EsoDoom.AotBlocks[0x1f68c] = function(S)
        -- 0x0001f68c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001f690 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0001f694 BEQ
        if S.R15 == S.R12 then S.pc = 0x1f598 else S.pc = 0x1f698 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f68c] = 3

EsoDoom.AotBlocks[0x1f698] = function(S)
        -- 0x0001f698 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001f69c BNE
        if S.R16 ~= S.R13 then S.pc = 0x1f68c else S.pc = 0x1f6a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f698] = 2

EsoDoom.AotBlocks[0x1f6a0] = function(S)
        -- 0x0001f6a0 LW
        S.R14 = S.mem[(S.R16 + (16))] or 0
        -- 0x0001f6a4 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0001f6a8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0001f6ac ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0001f6b0 SW
        S.mem[(S.R14 + (76))] = S.R0
        -- 0x0001f6b4 JAL
        S.R1 = 0x1f6b8
        S.pc = 0x38f50
        return
end
EsoDoom.AotBlockInsnCounts[0x1f6a0] = 6

EsoDoom.AotBlocks[0x1f6b8] = function(S)
        -- 0x0001f6b8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001f6bc LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f6c0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001f6c4 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001f6c8 SW
        S.mem[(S.R11 + (0))] = S.R0
        -- 0x0001f6cc JAL
        S.pc = 0x1f598
        return
end
EsoDoom.AotBlockInsnCounts[0x1f6b8] = 6

EsoDoom.AotBlocks[0x1f6d0] = function(S)
        -- 0x0001f6d0 BLTU
        if S.R10 < S.R15 then S.pc = 0x1f630 else S.pc = 0x1f6d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f6d0] = 1

EsoDoom.AotBlocks[0x1f6d4] = function(S)
        -- 0x0001f6d4 JAL
        S.pc = 0x1f598
        return
end
EsoDoom.AotBlockInsnCounts[0x1f6d4] = 1

EsoDoom.AotBlocks[0x1f6d8] = function(S)
        -- 0x0001f6d8 LUI
        S.R11 = 0x499000
        -- 0x0001f6dc ADDI
        S.R11 = BitAnd((S.R11 + (-932)), 0xFFFFFFFF)
        -- 0x0001f6e0 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f6e4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f6e8 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0001f6ec JAL
        S.pc = 0x1f6fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f6d8] = 6

EsoDoom.AotBlocks[0x1f6f0] = function(S)
        -- 0x0001f6f0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001f6f4 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0001f6f8 BEQ
        if S.R15 == S.R12 then S.pc = 0x1f598 else S.pc = 0x1f6fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f6f0] = 3

EsoDoom.AotBlocks[0x1f6fc] = function(S)
        -- 0x0001f6fc LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001f700 BNE
        if S.R16 ~= S.R13 then S.pc = 0x1f6f0 else S.pc = 0x1f704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f6fc] = 2

EsoDoom.AotBlocks[0x1f704] = function(S)
        -- 0x0001f704 JAL
        S.pc = 0x1f6a0
        return
end
EsoDoom.AotBlockInsnCounts[0x1f704] = 1

EsoDoom.AotBlocks[0x1f708] = function(S)
        -- 0x0001f708 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001f70c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0001f710 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0001f714 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0001f718 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0001f71c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0001f720 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001f724 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0001f728 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0001f72c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0001f730 ADDI
        S.R14 = BitAnd((S.R11 + (-3)), 0xFFFFFFFF)
        -- 0x0001f734 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001f738 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f73c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f740 BGEU
        if S.R15 >= S.R14 then S.pc = 0x1f8e8 else S.pc = 0x1f744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f708] = 15

EsoDoom.AotBlocks[0x1f744] = function(S)
        -- 0x0001f744 LUI
        S.R15 = 0x6b000
        -- 0x0001f748 ADDI
        S.R15 = BitAnd((S.R15 + (-316)), 0xFFFFFFFF)
        -- 0x0001f74c SLLI
        S.R22 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0001f750 LUI
        S.R21 = 0x1f000
        -- 0x0001f754 ADD
        S.R22 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x0001f758 ADDI
        S.R21 = BitAnd((S.R21 + (1400)), 0xFFFFFFFF)
        -- 0x0001f75c ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f760 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001f764 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f768 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001f76c JAL
        S.R1 = 0x1f770
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f744] = 11

EsoDoom.AotBlocks[0x1f764] = function(S)
        -- 0x0001f764 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f768 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001f76c JAL
        S.R1 = 0x1f770
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f764] = 3

EsoDoom.AotBlocks[0x1f770] = function(S)
        -- 0x0001f770 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f774 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1f854 else S.pc = 0x1f778 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f770] = 2

EsoDoom.AotBlocks[0x1f778] = function(S)
        -- 0x0001f778 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0001f77c MUL
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001f780 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0001f784 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0001f788 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x0001f78c BNE
        if S.R15 ~= S.R0 then S.pc = 0x1f764 else S.pc = 0x1f790 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f778] = 6

EsoDoom.AotBlocks[0x1f790] = function(S)
        -- 0x0001f790 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f794 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001f798 ADDI
        S.R10 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0001f79c JAL
        S.R1 = 0x1f7a0
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x1f790] = 4

EsoDoom.AotBlocks[0x1f7a0] = function(S)
        -- 0x0001f7a0 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f7a4 JAL
        S.R1 = 0x1f7a8
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x1f7a0] = 2

EsoDoom.AotBlocks[0x1f7a8] = function(S)
        -- 0x0001f7a8 SW
        S.mem[(S.R9 + (76))] = S.R23
        -- 0x0001f7ac SW
        S.mem[(S.R23 + (8))] = S.R21
        -- 0x0001f7b0 SW
        S.mem[(S.R23 + (16))] = S.R9
        -- 0x0001f7b4 SW
        S.mem[(S.R23 + (32))] = S.R0
        -- 0x0001f7b8 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001f7bc BLTU
        if S.R15 < S.R19 then S.pc = 0x1f7f8 else S.pc = 0x1f7c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f7a8] = 6

EsoDoom.AotBlocks[0x1f7c0] = function(S)
        -- 0x0001f7c0 LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x0001f7c4 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f7c0] = 2

EsoDoom.AotBlocks[0x1f7c8] = function(S)
        -- 0x0001f7c8 LW
        S.R15 = S.mem[(S.R9 + (4))] or 0
        -- 0x0001f7cc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f7d0 SW
        S.mem[(S.R23 + (32))] = S.R14
        -- 0x0001f7d4 SW
        S.mem[(S.R23 + (24))] = S.R15
        -- 0x0001f7d8 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0001f7dc LUI
        S.R14 = 0x80000
        -- 0x0001f7e0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001f7e4 SW
        S.mem[(S.R23 + (20))] = S.R15
        -- 0x0001f7e8 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001f7ec LUI
        S.R15 = 0x10000
        -- 0x0001f7f0 SW
        S.mem[(S.R23 + (36))] = S.R14
        -- 0x0001f7f4 SW
        S.mem[(S.R23 + (28))] = S.R15
        -- 0x0001f7f8 LH
        do local a = S.R9 + (16); local m = a % 4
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
        -- 0x0001f7fc LUI
        S.R11 = 0x499000
        -- 0x0001f800 ADDI
        S.R11 = BitAnd((S.R11 + (-932)), 0xFFFFFFFF)
        -- 0x0001f804 SW
        S.mem[(S.R23 + (40))] = S.R15
        -- 0x0001f808 SW
        S.mem[(S.R23 + (12))] = S.R19
        -- 0x0001f80c ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f810 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f814 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0001f818 JAL
        S.pc = 0x1f828
        return
end
EsoDoom.AotBlockInsnCounts[0x1f7c8] = 21

EsoDoom.AotBlocks[0x1f7dc] = function(S)
        -- 0x0001f7dc LUI
        S.R14 = 0x80000
        -- 0x0001f7e0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001f7e4 SW
        S.mem[(S.R23 + (20))] = S.R15
        -- 0x0001f7e8 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001f7ec LUI
        S.R15 = 0x10000
        -- 0x0001f7f0 SW
        S.mem[(S.R23 + (36))] = S.R14
        -- 0x0001f7f4 SW
        S.mem[(S.R23 + (28))] = S.R15
        -- 0x0001f7f8 LH
        do local a = S.R9 + (16); local m = a % 4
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
        -- 0x0001f7fc LUI
        S.R11 = 0x499000
        -- 0x0001f800 ADDI
        S.R11 = BitAnd((S.R11 + (-932)), 0xFFFFFFFF)
        -- 0x0001f804 SW
        S.mem[(S.R23 + (40))] = S.R15
        -- 0x0001f808 SW
        S.mem[(S.R23 + (12))] = S.R19
        -- 0x0001f80c ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f810 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f814 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0001f818 JAL
        S.pc = 0x1f828
        return
end
EsoDoom.AotBlockInsnCounts[0x1f7dc] = 16

EsoDoom.AotBlocks[0x1f7e8] = function(S)
        -- 0x0001f7e8 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001f7ec LUI
        S.R15 = 0x10000
        -- 0x0001f7f0 SW
        S.mem[(S.R23 + (36))] = S.R14
        -- 0x0001f7f4 SW
        S.mem[(S.R23 + (28))] = S.R15
        -- 0x0001f7f8 LH
        do local a = S.R9 + (16); local m = a % 4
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
        -- 0x0001f7fc LUI
        S.R11 = 0x499000
        -- 0x0001f800 ADDI
        S.R11 = BitAnd((S.R11 + (-932)), 0xFFFFFFFF)
        -- 0x0001f804 SW
        S.mem[(S.R23 + (40))] = S.R15
        -- 0x0001f808 SW
        S.mem[(S.R23 + (12))] = S.R19
        -- 0x0001f80c ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f810 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f814 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0001f818 JAL
        S.pc = 0x1f828
        return
end
EsoDoom.AotBlockInsnCounts[0x1f7e8] = 13

EsoDoom.AotBlocks[0x1f7f8] = function(S)
        -- 0x0001f7f8 LH
        do local a = S.R9 + (16); local m = a % 4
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
        -- 0x0001f7fc LUI
        S.R11 = 0x499000
        -- 0x0001f800 ADDI
        S.R11 = BitAnd((S.R11 + (-932)), 0xFFFFFFFF)
        -- 0x0001f804 SW
        S.mem[(S.R23 + (40))] = S.R15
        -- 0x0001f808 SW
        S.mem[(S.R23 + (12))] = S.R19
        -- 0x0001f80c ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f810 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f814 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0001f818 JAL
        S.pc = 0x1f828
        return
end
EsoDoom.AotBlockInsnCounts[0x1f7f8] = 9

EsoDoom.AotBlocks[0x1f81c] = function(S)
        -- 0x0001f81c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001f820 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0001f824 BEQ
        if S.R15 == S.R12 then S.pc = 0x1f83c else S.pc = 0x1f828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f81c] = 3

EsoDoom.AotBlocks[0x1f828] = function(S)
        -- 0x0001f828 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001f82c BNE
        if S.R13 ~= S.R0 then S.pc = 0x1f81c else S.pc = 0x1f830 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f828] = 2

EsoDoom.AotBlocks[0x1f830] = function(S)
        -- 0x0001f830 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001f834 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001f838 SW
        S.mem[(S.R11 + (0))] = S.R23
        -- 0x0001f83c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f840 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001f844 JAL
        S.R1 = 0x1f848
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f830] = 6

EsoDoom.AotBlocks[0x1f83c] = function(S)
        -- 0x0001f83c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f840 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001f844 JAL
        S.R1 = 0x1f848
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f83c] = 3

EsoDoom.AotBlocks[0x1f848] = function(S)
        -- 0x0001f848 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f84c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f850 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1f778 else S.pc = 0x1f854 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f848] = 3

EsoDoom.AotBlocks[0x1f854] = function(S)
        -- 0x0001f854 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001f858 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001f85c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001f860 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001f864 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001f868 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001f86c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001f870 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001f874 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0001f878 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f87c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001f880 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f854] = 12

EsoDoom.AotBlocks[0x1f884] = function(S)
        -- 0x0001f884 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0001f888 SW
        S.mem[(S.R23 + (20))] = S.R15
        -- 0x0001f88c BEQ
        if S.R19 == S.R0 then S.pc = 0x1f7e8 else S.pc = 0x1f890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f884] = 3

EsoDoom.AotBlocks[0x1f890] = function(S)
        -- 0x0001f890 JAL
        S.pc = 0x1f7dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f890] = 1

EsoDoom.AotBlocks[0x1f894] = function(S)
        -- 0x0001f894 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001f898 JAL
        S.R1 = 0x1f89c
        S.pc = 0x35ab8
        return
end
EsoDoom.AotBlockInsnCounts[0x1f894] = 2

EsoDoom.AotBlocks[0x1f89c] = function(S)
        -- 0x0001f89c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f8a0 LUI
        S.R15 = 0x10000
        -- 0x0001f8a4 SW
        S.mem[(S.R23 + (24))] = S.R10
        -- 0x0001f8a8 SW
        S.mem[(S.R23 + (36))] = S.R14
        -- 0x0001f8ac SW
        S.mem[(S.R23 + (28))] = S.R15
        -- 0x0001f8b0 JAL
        S.pc = 0x1f7f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1f89c] = 6

EsoDoom.AotBlocks[0x1f8b4] = function(S)
        -- 0x0001f8b4 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0001f8b8 LW
        S.R11 = S.mem[(S.R9 + (4))] or 0
        -- 0x0001f8bc LUI
        S.R14 = 0x80000
        -- 0x0001f8c0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001f8c4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f8c8 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001f8cc LUI
        S.R14 = 0x20000
        -- 0x0001f8d0 SW
        S.mem[(S.R23 + (20))] = S.R15
        -- 0x0001f8d4 SW
        S.mem[(S.R23 + (24))] = S.R11
        -- 0x0001f8d8 SW
        S.mem[(S.R23 + (32))] = S.R12
        -- 0x0001f8dc SW
        S.mem[(S.R23 + (36))] = S.R13
        -- 0x0001f8e0 SW
        S.mem[(S.R23 + (28))] = S.R14
        -- 0x0001f8e4 JAL
        S.pc = 0x1f7f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1f8b4] = 13

EsoDoom.AotBlocks[0x1f8e8] = function(S)
        -- 0x0001f8e8 LUI
        S.R15 = 0x499000
        -- 0x0001f8ec ADDI
        S.R15 = BitAnd((S.R15 + (-932)), 0xFFFFFFFF)
        -- 0x0001f8f0 LUI
        S.R10 = 0x1f000
        -- 0x0001f8f4 ADDI
        S.R11 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x0001f8f8 ADDI
        S.R10 = BitAnd((S.R10 + (1400)), 0xFFFFFFFF)
        -- 0x0001f8fc JAL
        S.pc = 0x1f908
        return
end
EsoDoom.AotBlockInsnCounts[0x1f8e8] = 6

EsoDoom.AotBlocks[0x1f900] = function(S)
        -- 0x0001f900 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0001f904 BEQ
        if S.R11 == S.R15 then S.pc = 0x1f744 else S.pc = 0x1f908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f900] = 2

EsoDoom.AotBlocks[0x1f908] = function(S)
        -- 0x0001f908 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001f90c BEQ
        if S.R14 == S.R0 then S.pc = 0x1f900 else S.pc = 0x1f910 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f908] = 2

EsoDoom.AotBlocks[0x1f910] = function(S)
        -- 0x0001f910 LH
        do local a = S.R18 + (20); local m = a % 4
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
        -- 0x0001f914 LW
        S.R12 = S.mem[(S.R14 + (40))] or 0
        -- 0x0001f918 BNE
        if S.R12 ~= S.R13 then S.pc = 0x1f900 else S.pc = 0x1f91c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f910] = 3

EsoDoom.AotBlocks[0x1f91c] = function(S)
        -- 0x0001f91c LW
        S.R13 = S.mem[(S.R14 + (36))] or 0
        -- 0x0001f920 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1f900 else S.pc = 0x1f924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f91c] = 2

EsoDoom.AotBlocks[0x1f924] = function(S)
        -- 0x0001f924 LW
        S.R13 = S.mem[(S.R14 + (44))] or 0
        -- 0x0001f928 SW
        S.mem[(S.R14 + (8))] = S.R10
        -- 0x0001f92c SW
        S.mem[(S.R14 + (36))] = S.R13
        -- 0x0001f930 JAL
        S.pc = 0x1f900
        return
end
EsoDoom.AotBlockInsnCounts[0x1f924] = 4

EsoDoom.AotBlocks[0x1f934] = function(S)
        -- 0x0001f934 LUI
        S.R11 = 0x499000
        -- 0x0001f938 ADDI
        S.R11 = BitAnd((S.R11 + (-932)), 0xFFFFFFFF)
        -- 0x0001f93c ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f940 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f944 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0001f948 JAL
        S.pc = 0x1f954
        return
end
EsoDoom.AotBlockInsnCounts[0x1f934] = 6

EsoDoom.AotBlocks[0x1f94c] = function(S)
        -- 0x0001f94c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001f950 BEQ
        if S.R15 == S.R12 then S.pc = 0x1f970 else S.pc = 0x1f954 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f94c] = 2

EsoDoom.AotBlocks[0x1f954] = function(S)
        -- 0x0001f954 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001f958 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0001f95c BNE
        if S.R13 ~= S.R0 then S.pc = 0x1f94c else S.pc = 0x1f960 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f954] = 3

EsoDoom.AotBlocks[0x1f960] = function(S)
        -- 0x0001f960 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001f964 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001f968 SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x0001f96c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f960] = 4

EsoDoom.AotBlocks[0x1f970] = function(S)
        -- 0x0001f970 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f970] = 1

EsoDoom.AotBlocks[0x1f974] = function(S)
        -- 0x0001f974 LUI
        S.R15 = 0x499000
        -- 0x0001f978 ADDI
        S.R15 = BitAnd((S.R15 + (-932)), 0xFFFFFFFF)
        -- 0x0001f97c ADDI
        S.R11 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x0001f980 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f984 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001f988 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0001f98c BEQ
        if S.R14 == S.R0 then S.pc = 0x1f99c else S.pc = 0x1f990 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f974] = 7

EsoDoom.AotBlocks[0x1f984] = function(S)
        -- 0x0001f984 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001f988 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0001f98c BEQ
        if S.R14 == S.R0 then S.pc = 0x1f99c else S.pc = 0x1f990 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f984] = 3

EsoDoom.AotBlocks[0x1f990] = function(S)
        -- 0x0001f990 LH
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
          S.R13 = h end
        -- 0x0001f994 LW
        S.R12 = S.mem[(S.R14 + (40))] or 0
        -- 0x0001f998 BEQ
        if S.R12 == S.R13 then S.pc = 0x1f9a8 else S.pc = 0x1f99c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f990] = 3

EsoDoom.AotBlocks[0x1f99c] = function(S)
        -- 0x0001f99c BNE
        if S.R11 ~= S.R15 then S.pc = 0x1f984 else S.pc = 0x1f9a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f99c] = 1

EsoDoom.AotBlocks[0x1f9a0] = function(S)
        -- 0x0001f9a0 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0001f9a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f9a0] = 2

EsoDoom.AotBlocks[0x1f9a8] = function(S)
        -- 0x0001f9a8 LW
        S.R13 = S.mem[(S.R14 + (36))] or 0
        -- 0x0001f9ac BEQ
        if S.R13 == S.R0 then S.pc = 0x1f99c else S.pc = 0x1f9b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f9a8] = 2

EsoDoom.AotBlocks[0x1f9b0] = function(S)
        -- 0x0001f9b0 SW
        S.mem[(S.R14 + (44))] = S.R13
        -- 0x0001f9b4 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x0001f9b8 SW
        S.mem[(S.R14 + (36))] = S.R0
        -- 0x0001f9bc ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f9c0 BNE
        if S.R11 ~= S.R15 then S.pc = 0x1f984 else S.pc = 0x1f9c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f9b0] = 5

EsoDoom.AotBlocks[0x1f9c4] = function(S)
        -- 0x0001f9c4 JAL
        S.pc = 0x1f9a0
        return
end
EsoDoom.AotBlockInsnCounts[0x1f9c4] = 1

EsoDoom.AotBlocks[0x1f9c8] = function(S)
        -- 0x0001f9c8 LW
        S.R15 = S.mem[(S.R10 + (28))] or 0
        -- 0x0001f9cc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001f9d0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001f9d4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f9d8 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f9dc BEQ
        if S.R15 == S.R14 then S.pc = 0x1fa50 else S.pc = 0x1f9e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f9c8] = 6

EsoDoom.AotBlocks[0x1f9e0] = function(S)
        -- 0x0001f9e0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1fa20 else S.pc = 0x1f9e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f9e0] = 1

EsoDoom.AotBlocks[0x1f9e4] = function(S)
        -- 0x0001f9e4 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001f9e8 BEQ
        if S.R15 == S.R13 then S.pc = 0x1fab0 else S.pc = 0x1f9ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f9e4] = 2

EsoDoom.AotBlocks[0x1f9ec] = function(S)
        -- 0x0001f9ec BNE
        if S.R15 ~= S.R0 then S.pc = 0x1fa14 else S.pc = 0x1f9f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f9ec] = 1

EsoDoom.AotBlocks[0x1f9f0] = function(S)
        -- 0x0001f9f0 LW
        S.R15 = S.mem[(S.R10 + (36))] or 0
        -- 0x0001f9f4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001f9f8 SW
        S.mem[(S.R10 + (36))] = S.R15
        -- 0x0001f9fc BNE
        if S.R15 ~= S.R0 then S.pc = 0x1fa14 else S.pc = 0x1fa00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f9f0] = 4

EsoDoom.AotBlocks[0x1fa00] = function(S)
        -- 0x0001fa00 LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x0001fa04 BEQ
        if S.R15 == S.R14 then S.pc = 0x1faec else S.pc = 0x1fa08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa00] = 2

EsoDoom.AotBlocks[0x1fa08] = function(S)
        -- 0x0001fa08 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001fa0c BEQ
        if S.R15 == S.R14 then S.pc = 0x1fb34 else S.pc = 0x1fa10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa08] = 2

EsoDoom.AotBlocks[0x1fa10] = function(S)
        -- 0x0001fa10 BEQ
        if S.R15 == S.R0 then S.pc = 0x1fb34 else S.pc = 0x1fa14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa10] = 1

EsoDoom.AotBlocks[0x1fa14] = function(S)
        -- 0x0001fa14 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001fa18 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001fa1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa14] = 3

EsoDoom.AotBlocks[0x1fa20] = function(S)
        -- 0x0001fa20 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001fa24 BNE
        if S.R15 ~= S.R13 then S.pc = 0x1fa14 else S.pc = 0x1fa28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa20] = 2

EsoDoom.AotBlocks[0x1fa28] = function(S)
        -- 0x0001fa28 LW
        S.R15 = S.mem[(S.R10 + (36))] or 0
        -- 0x0001fa2c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001fa30 SW
        S.mem[(S.R10 + (36))] = S.R15
        -- 0x0001fa34 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1fa14 else S.pc = 0x1fa38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa28] = 4

EsoDoom.AotBlocks[0x1fa38] = function(S)
        -- 0x0001fa38 LW
        S.R13 = S.mem[(S.R10 + (12))] or 0
        -- 0x0001fa3c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001fa40 BNE
        if S.R13 ~= S.R15 then S.pc = 0x1fa14 else S.pc = 0x1fa44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa38] = 3

EsoDoom.AotBlocks[0x1fa44] = function(S)
        -- 0x0001fa44 SW
        S.mem[(S.R10 + (28))] = S.R14
        -- 0x0001fa48 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x0001fa4c JAL
        S.pc = 0x1fa14
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa44] = 3

EsoDoom.AotBlocks[0x1fa50] = function(S)
        -- 0x0001fa50 LW
        S.R12 = S.mem[(S.R10 + (20))] or 0
        -- 0x0001fa54 LW
        S.R11 = S.mem[(S.R10 + (24))] or 0
        -- 0x0001fa58 LW
        S.R10 = S.mem[(S.R10 + (16))] or 0
        -- 0x0001fa5c ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001fa60 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fa64 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0001fa68 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0001fa6c JAL
        S.R1 = 0x1fa70
        S.pc = 0x23fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa50] = 8

EsoDoom.AotBlocks[0x1fa70] = function(S)
        -- 0x0001fa70 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001fa74 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001fa78 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001fa7c BNE
        if S.R10 ~= S.R14 then S.pc = 0x1fa14 else S.pc = 0x1fa80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa70] = 4

EsoDoom.AotBlocks[0x1fa80] = function(S)
        -- 0x0001fa80 LW
        S.R14 = S.mem[(S.R16 + (12))] or 0
        -- 0x0001fa84 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001fa88 BLTU
        if S.R13 < S.R14 then S.pc = 0x1fa14 else S.pc = 0x1fa8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa80] = 3

EsoDoom.AotBlocks[0x1fa8c] = function(S)
        -- 0x0001fa8c SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x0001fa90 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x4a)
        -- 0x0001fa94 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1fb1c else S.pc = 0x1fa98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa8c] = 3

EsoDoom.AotBlocks[0x1fa98] = function(S)
        -- 0x0001fa98 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x21)
        -- 0x0001fa9c BEQ
        if S.R15 == S.R0 then S.pc = 0x1fa14 else S.pc = 0x1faa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa98] = 2

EsoDoom.AotBlocks[0x1faa0] = function(S)
        -- 0x0001faa0 LW
        S.R15 = S.mem[(S.R16 + (32))] or 0
        -- 0x0001faa4 SW
        S.mem[(S.R16 + (28))] = S.R0
        -- 0x0001faa8 SW
        S.mem[(S.R16 + (36))] = S.R15
        -- 0x0001faac JAL
        S.pc = 0x1fa14
        return
end
EsoDoom.AotBlockInsnCounts[0x1faa0] = 4

EsoDoom.AotBlocks[0x1fab0] = function(S)
        -- 0x0001fab0 LW
        S.R10 = S.mem[(S.R10 + (16))] or 0
        -- 0x0001fab4 LW
        S.R11 = S.mem[(S.R16 + (24))] or 0
        -- 0x0001fab8 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fabc LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x0001fac0 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x0001fac4 JAL
        S.R1 = 0x1fac8
        S.pc = 0x23fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x1fab0] = 6

EsoDoom.AotBlocks[0x1fac0] = function(S)
        -- 0x0001fac0 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x0001fac4 JAL
        S.R1 = 0x1fac8
        S.pc = 0x23fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x1fac0] = 2

EsoDoom.AotBlocks[0x1fac8] = function(S)
        -- 0x0001fac8 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001facc LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001fad0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fad4 BEQ
        if S.R10 == S.R15 then S.pc = 0x1faf8 else S.pc = 0x1fad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fac8] = 4

EsoDoom.AotBlocks[0x1fad8] = function(S)
        -- 0x0001fad8 BNE
        if S.R10 ~= S.R14 then S.pc = 0x1fa14 else S.pc = 0x1fadc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fad8] = 1

EsoDoom.AotBlocks[0x1fadc] = function(S)
        -- 0x0001fadc LW
        S.R14 = S.mem[(S.R16 + (12))] or 0
        -- 0x0001fae0 BEQ
        if S.R14 == S.R15 then S.pc = 0x1fa14 else S.pc = 0x1fae4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fadc] = 2

EsoDoom.AotBlocks[0x1fae4] = function(S)
        -- 0x0001fae4 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0001fae8 BEQ
        if S.R14 == S.R15 then S.pc = 0x1fa14 else S.pc = 0x1faec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fae4] = 2

EsoDoom.AotBlocks[0x1faec] = function(S)
        -- 0x0001faec ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001faf0 SW
        S.mem[(S.R16 + (28))] = S.R15
        -- 0x0001faf4 JAL
        S.pc = 0x1fa14
        return
end
EsoDoom.AotBlockInsnCounts[0x1faec] = 3

EsoDoom.AotBlocks[0x1faf8] = function(S)
        -- 0x0001faf8 LW
        S.R15 = S.mem[(S.R16 + (12))] or 0
        -- 0x0001fafc ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0001fb00 BLTU
        if S.R14 < S.R15 then S.pc = 0x1fa14 else S.pc = 0x1fb04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1faf8] = 3

EsoDoom.AotBlocks[0x1fb04] = function(S)
        -- 0x0001fb04 LUI
        S.R14 = 0x6b000
        -- 0x0001fb08 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001fb0c ADDI
        S.R14 = BitAnd((S.R14 + (-292)), 0xFFFFFFFF)
        -- 0x0001fb10 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001fb14 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001fb18 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb04] = 6

EsoDoom.AotBlocks[0x1fb1c] = function(S)
        -- 0x0001fb1c LW
        S.R15 = S.mem[(S.R16 + (16))] or 0
        -- 0x0001fb20 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001fb24 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0001fb28 SW
        S.mem[(S.R15 + (76))] = S.R0
        -- 0x0001fb2c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001fb30 JAL
        S.pc = 0x38f50
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb1c] = 6

EsoDoom.AotBlocks[0x1fb34] = function(S)
        -- 0x0001fb34 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001fb38 SW
        S.mem[(S.R16 + (28))] = S.R15
        -- 0x0001fb3c JAL
        S.pc = 0x1fa14
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb34] = 3

EsoDoom.AotBlocks[0x1fb40] = function(S)
        -- 0x0001fb40 ADDI
        S.R15 = BitAnd((S.R0 + (1050)), 0xFFFFFFFF)
        -- 0x0001fb44 SW
        S.mem[(S.R16 + (28))] = S.R0
        -- 0x0001fb48 SW
        S.mem[(S.R16 + (36))] = S.R15
        -- 0x0001fb4c JAL
        S.pc = 0x1fa14
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb40] = 4

EsoDoom.AotBlocks[0x1fb50] = function(S)
        -- 0x0001fb50 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001fb54 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0001fb58 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0001fb5c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0001fb60 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0001fb64 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0001fb68 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001fb6c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0001fb70 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0001fb74 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0001fb78 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001fb7c ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001fb80 BEQ
        if S.R11 == S.R0 then S.pc = 0x1fd18 else S.pc = 0x1fb84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb50] = 13

EsoDoom.AotBlocks[0x1fb84] = function(S)
        -- 0x0001fb84 ADDI
        S.R15 = BitAnd((S.R11 + (-3)), 0xFFFFFFFF)
        -- 0x0001fb88 BEQ
        if S.R15 == S.R0 then S.pc = 0x1fd18 else S.pc = 0x1fb8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb84] = 2

EsoDoom.AotBlocks[0x1fb8c] = function(S)
        -- 0x0001fb8c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fb90 BEQ
        if S.R11 == S.R15 then S.pc = 0x1fdb4 else S.pc = 0x1fb94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb8c] = 2

EsoDoom.AotBlocks[0x1fb94] = function(S)
        -- 0x0001fb94 LUI
        S.R23 = 0x20000
        -- 0x0001fb98 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0001fb9c SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x0001fba0 ADDI
        S.R23 = BitAnd((S.R23 + (-1592)), 0xFFFFFFFF)
        -- 0x0001fba4 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fba8 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001fbac ADDI
        S.R20 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0001fbb0 ADDI
        S.R25 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001fbb4 ADDI
        S.R24 = BitAnd((S.R0 + (150)), 0xFFFFFFFF)
        -- 0x0001fbb8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001fbbc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001fbc0 JAL
        S.R1 = 0x1fbc4
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb94] = 12

EsoDoom.AotBlocks[0x1fbb8] = function(S)
        -- 0x0001fbb8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001fbbc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001fbc0 JAL
        S.R1 = 0x1fbc4
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fbb8] = 3

EsoDoom.AotBlocks[0x1fbc4] = function(S)
        -- 0x0001fbc4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001fbc8 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1fc5c else S.pc = 0x1fbcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fbc4] = 2

EsoDoom.AotBlocks[0x1fbcc] = function(S)
        -- 0x0001fbcc MUL
        do local a = S.R10; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001fbd0 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0001fbd4 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0001fbd8 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x0001fbdc BNE
        if S.R15 ~= S.R0 then S.pc = 0x1fbb8 else S.pc = 0x1fbe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fbcc] = 5

EsoDoom.AotBlocks[0x1fbe0] = function(S)
        -- 0x0001fbe0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fbe4 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001fbe8 ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0001fbec JAL
        S.R1 = 0x1fbf0
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x1fbe0] = 4

EsoDoom.AotBlocks[0x1fbf0] = function(S)
        -- 0x0001fbf0 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001fbf4 JAL
        S.R1 = 0x1fbf8
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x1fbf0] = 2

EsoDoom.AotBlocks[0x1fbf8] = function(S)
        -- 0x0001fbf8 LUI
        S.R15 = 0x20000
        -- 0x0001fbfc SW
        S.mem[(S.R9 + (76))] = S.R22
        -- 0x0001fc00 SW
        S.mem[(S.R22 + (8))] = S.R23
        -- 0x0001fc04 SW
        S.mem[(S.R22 + (16))] = S.R9
        -- 0x0001fc08 SW
        S.mem[(S.R22 + (12))] = S.R18
        -- 0x0001fc0c SW
        S.mem[(S.R22 + (32))] = S.R24
        -- 0x0001fc10 SW
        S.mem[(S.R22 + (24))] = S.R15
        -- 0x0001fc14 BLTU
        if S.R25 < S.R18 then S.pc = 0x1fc94 else S.pc = 0x1fc18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fbf8] = 8

EsoDoom.AotBlocks[0x1fc18] = function(S)
        -- 0x0001fc18 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001fc1c BLTU
        if S.R15 < S.R18 then S.pc = 0x1fcc8 else S.pc = 0x1fc20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc18] = 2

EsoDoom.AotBlocks[0x1fc20] = function(S)
        -- 0x0001fc20 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001fc24 BNE
        if S.R18 ~= S.R15 then S.pc = 0x1fc44 else S.pc = 0x1fc28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc20] = 2

EsoDoom.AotBlocks[0x1fc28] = function(S)
        -- 0x0001fc28 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001fc2c JAL
        S.R1 = 0x1fc30
        S.pc = 0x35a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc28] = 2

EsoDoom.AotBlocks[0x1fc30] = function(S)
        -- 0x0001fc30 LUI
        S.R15 = 0xfffc0000
        -- 0x0001fc34 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001fc38 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001fc3c SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x0001fc40 SW
        S.mem[(S.R22 + (28))] = S.R15
        -- 0x0001fc44 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fc48 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001fc4c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001fc50 JAL
        S.R1 = 0x1fc54
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc30] = 9

EsoDoom.AotBlocks[0x1fc44] = function(S)
        -- 0x0001fc44 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fc48 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001fc4c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001fc50 JAL
        S.R1 = 0x1fc54
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc44] = 4

EsoDoom.AotBlocks[0x1fc48] = function(S)
        -- 0x0001fc48 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001fc4c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001fc50 JAL
        S.R1 = 0x1fc54
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc48] = 3

EsoDoom.AotBlocks[0x1fc54] = function(S)
        -- 0x0001fc54 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001fc58 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1fbcc else S.pc = 0x1fc5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc54] = 2

EsoDoom.AotBlocks[0x1fc5c] = function(S)
        -- 0x0001fc5c LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001fc60 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001fc64 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001fc68 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001fc6c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001fc70 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001fc74 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001fc78 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001fc7c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001fc80 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001fc84 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0001fc88 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001fc8c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001fc90 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc5c] = 14

EsoDoom.AotBlocks[0x1fc64] = function(S)
        -- 0x0001fc64 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001fc68 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001fc6c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001fc70 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001fc74 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001fc78 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001fc7c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001fc80 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001fc84 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0001fc88 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001fc8c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001fc90 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc64] = 12

EsoDoom.AotBlocks[0x1fc94] = function(S)
        -- 0x0001fc94 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0001fc98 BNE
        if S.R18 ~= S.R15 then S.pc = 0x1fc44 else S.pc = 0x1fc9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc94] = 2

EsoDoom.AotBlocks[0x1fc9c] = function(S)
        -- 0x0001fc9c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001fca0 JAL
        S.R1 = 0x1fca4
        S.pc = 0x35a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc9c] = 2

EsoDoom.AotBlocks[0x1fca4] = function(S)
        -- 0x0001fca4 LUI
        S.R15 = 0xfffc0000
        -- 0x0001fca8 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001fcac ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001fcb0 LUI
        S.R15 = 0x80000
        -- 0x0001fcb4 SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x0001fcb8 SW
        S.mem[(S.R22 + (28))] = S.R14
        -- 0x0001fcbc SW
        S.mem[(S.R22 + (24))] = S.R15
        -- 0x0001fcc0 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fcc4 JAL
        S.pc = 0x1fc48
        return
end
EsoDoom.AotBlockInsnCounts[0x1fca4] = 9

EsoDoom.AotBlocks[0x1fcc8] = function(S)
        -- 0x0001fcc8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fccc SW
        S.mem[(S.R22 + (28))] = S.R14
        -- 0x0001fcd0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001fcd4 JAL
        S.R1 = 0x1fcd8
        S.pc = 0x35a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fcc8] = 4

EsoDoom.AotBlocks[0x1fcd8] = function(S)
        -- 0x0001fcd8 LUI
        S.R15 = 0x80000
        -- 0x0001fcdc LW
        S.R13 = S.mem[(S.R9 + (4))] or 0
        -- 0x0001fce0 SW
        S.mem[(S.R22 + (24))] = S.R15
        -- 0x0001fce4 LUI
        S.R15 = 0xfffc0000
        -- 0x0001fce8 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001fcec SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x0001fcf0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fcf4 BNE
        if S.R10 ~= S.R13 then S.pc = 0x1fc44 else S.pc = 0x1fcf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fcd8] = 8

EsoDoom.AotBlocks[0x1fcf8] = function(S)
        -- 0x0001fcf8 SW
        S.mem[(S.R22 + (28))] = S.R14
        -- 0x0001fcfc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001fd00 JAL
        S.R1 = 0x1fd04
        S.pc = 0x35a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fcf8] = 3

EsoDoom.AotBlocks[0x1fd04] = function(S)
        -- 0x0001fd04 LUI
        S.R15 = 0xfffc0000
        -- 0x0001fd08 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001fd0c SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x0001fd10 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fd14 JAL
        S.pc = 0x1fc48
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd04] = 5

EsoDoom.AotBlocks[0x1fd18] = function(S)
        -- 0x0001fd18 LUI
        S.R23 = 0x20000
        -- 0x0001fd1c SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0001fd20 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x0001fd24 ADDI
        S.R23 = BitAnd((S.R23 + (-1592)), 0xFFFFFFFF)
        -- 0x0001fd28 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fd2c ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001fd30 ADDI
        S.R20 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0001fd34 ADDI
        S.R24 = BitAnd((S.R0 + (150)), 0xFFFFFFFF)
        -- 0x0001fd38 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001fd3c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001fd40 JAL
        S.R1 = 0x1fd44
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd18] = 11

EsoDoom.AotBlocks[0x1fd38] = function(S)
        -- 0x0001fd38 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001fd3c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001fd40 JAL
        S.R1 = 0x1fd44
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd38] = 3

EsoDoom.AotBlocks[0x1fd44] = function(S)
        -- 0x0001fd44 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001fd48 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1fc5c else S.pc = 0x1fd4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd44] = 2

EsoDoom.AotBlocks[0x1fd4c] = function(S)
        -- 0x0001fd4c MUL
        do local a = S.R8; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001fd50 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0001fd54 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0001fd58 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x0001fd5c BNE
        if S.R15 ~= S.R0 then S.pc = 0x1fd38 else S.pc = 0x1fd60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd4c] = 5

EsoDoom.AotBlocks[0x1fd60] = function(S)
        -- 0x0001fd60 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fd64 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001fd68 ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0001fd6c JAL
        S.R1 = 0x1fd70
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd60] = 4

EsoDoom.AotBlocks[0x1fd70] = function(S)
        -- 0x0001fd70 ADDI
        S.R25 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001fd74 JAL
        S.R1 = 0x1fd78
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd70] = 2

EsoDoom.AotBlocks[0x1fd78] = function(S)
        -- 0x0001fd78 LUI
        S.R15 = 0x20000
        -- 0x0001fd7c SW
        S.mem[(S.R9 + (76))] = S.R25
        -- 0x0001fd80 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fd84 SW
        S.mem[(S.R25 + (24))] = S.R15
        -- 0x0001fd88 SW
        S.mem[(S.R25 + (8))] = S.R23
        -- 0x0001fd8c SW
        S.mem[(S.R25 + (16))] = S.R9
        -- 0x0001fd90 SW
        S.mem[(S.R25 + (12))] = S.R18
        -- 0x0001fd94 SW
        S.mem[(S.R25 + (32))] = S.R24
        -- 0x0001fd98 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001fd9c SW
        S.mem[(S.R25 + (28))] = S.R22
        -- 0x0001fda0 JAL
        S.R1 = 0x1fda4
        S.pc = 0x35a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd78] = 11

EsoDoom.AotBlocks[0x1fda4] = function(S)
        -- 0x0001fda4 LUI
        S.R15 = 0xfffc0000
        -- 0x0001fda8 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001fdac SW
        S.mem[(S.R25 + (20))] = S.R10
        -- 0x0001fdb0 JAL
        S.pc = 0x1fd38
        return
end
EsoDoom.AotBlockInsnCounts[0x1fda4] = 4

EsoDoom.AotBlocks[0x1fdb4] = function(S)
        -- 0x0001fdb4 LUI
        S.R23 = 0x20000
        -- 0x0001fdb8 ADDI
        S.R23 = BitAnd((S.R23 + (-1592)), 0xFFFFFFFF)
        -- 0x0001fdbc ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fdc0 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001fdc4 ADDI
        S.R20 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0001fdc8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001fdcc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001fdd0 JAL
        S.R1 = 0x1fdd4
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fdb4] = 8

EsoDoom.AotBlocks[0x1fdc8] = function(S)
        -- 0x0001fdc8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001fdcc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001fdd0 JAL
        S.R1 = 0x1fdd4
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fdc8] = 3

EsoDoom.AotBlocks[0x1fdd4] = function(S)
        -- 0x0001fdd4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001fdd8 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1fc64 else S.pc = 0x1fddc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fdd4] = 2

EsoDoom.AotBlocks[0x1fddc] = function(S)
        -- 0x0001fddc MUL
        do local a = S.R10; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001fde0 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0001fde4 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0001fde8 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x0001fdec BNE
        if S.R15 ~= S.R0 then S.pc = 0x1fdc8 else S.pc = 0x1fdf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fddc] = 5

EsoDoom.AotBlocks[0x1fdf0] = function(S)
        -- 0x0001fdf0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fdf4 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001fdf8 ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0001fdfc JAL
        S.R1 = 0x1fe00
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x1fdf0] = 4

EsoDoom.AotBlocks[0x1fe00] = function(S)
        -- 0x0001fe00 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001fe04 JAL
        S.R1 = 0x1fe08
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe00] = 2

EsoDoom.AotBlocks[0x1fe08] = function(S)
        -- 0x0001fe08 LW
        S.R12 = S.mem[(S.R9 + (4))] or 0
        -- 0x0001fe0c SW
        S.mem[(S.R9 + (76))] = S.R22
        -- 0x0001fe10 ADDI
        S.R13 = BitAnd((S.R0 + (150)), 0xFFFFFFFF)
        -- 0x0001fe14 LUI
        S.R14 = 0x20000
        -- 0x0001fe18 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001fe1c SW
        S.mem[(S.R22 + (8))] = S.R23
        -- 0x0001fe20 SW
        S.mem[(S.R22 + (16))] = S.R9
        -- 0x0001fe24 SW
        S.mem[(S.R22 + (20))] = S.R12
        -- 0x0001fe28 SW
        S.mem[(S.R22 + (12))] = S.R18
        -- 0x0001fe2c SW
        S.mem[(S.R22 + (32))] = S.R13
        -- 0x0001fe30 SW
        S.mem[(S.R22 + (24))] = S.R14
        -- 0x0001fe34 SW
        S.mem[(S.R22 + (28))] = S.R15
        -- 0x0001fe38 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fe3c JAL
        S.pc = 0x1fdc8
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe08] = 14

EsoDoom.AotBlocks[0x1fe40] = function(S)
        -- 0x0001fe40 LW
        S.R14 = S.mem[(S.R12 + (132))] or 0
        -- 0x0001fe44 BEQ
        if S.R14 == S.R0 then S.pc = 0x1fe88 else S.pc = 0x1fe48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe40] = 2

EsoDoom.AotBlocks[0x1fe48] = function(S)
        -- 0x0001fe48 LH
        do local a = S.R10 + (18); local m = a % 4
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
        -- 0x0001fe4c ADDI
        S.R13 = BitAnd((S.R0 + (135)), 0xFFFFFFFF)
        -- 0x0001fe50 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1feb0 else S.pc = 0x1fe54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe48] = 3

EsoDoom.AotBlocks[0x1fe54] = function(S)
        -- 0x0001fe54 ADDI
        S.R13 = BitAnd((S.R0 + (133)), 0xFFFFFFFF)
        -- 0x0001fe58 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1fe6c else S.pc = 0x1fe5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe54] = 2

EsoDoom.AotBlocks[0x1fe5c] = function(S)
        -- 0x0001fe5c ADDI
        S.R12 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x0001fe60 BEQ
        if S.R15 == S.R12 then S.pc = 0x1fe90 else S.pc = 0x1fe64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe5c] = 2

EsoDoom.AotBlocks[0x1fe64] = function(S)
        -- 0x0001fe64 BEQ
        if S.R15 == S.R13 then S.pc = 0x1fe90 else S.pc = 0x1fe68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe64] = 1

EsoDoom.AotBlocks[0x1fe68] = function(S)
        -- 0x0001fe68 JAL
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe68] = 1

EsoDoom.AotBlocks[0x1fe6c] = function(S)
        -- 0x0001fe6c LW
        S.R15 = S.mem[(S.R14 + (84))] or 0
        -- 0x0001fe70 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1fe68 else S.pc = 0x1fe74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe6c] = 2

EsoDoom.AotBlocks[0x1fe74] = function(S)
        -- 0x0001fe74 LW
        S.R15 = S.mem[(S.R14 + (96))] or 0
        -- 0x0001fe78 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1fe68 else S.pc = 0x1fe7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe74] = 2

EsoDoom.AotBlocks[0x1fe7c] = function(S)
        -- 0x0001fe7c LUI
        S.R15 = 0x69000
        -- 0x0001fe80 ADDI
        S.R15 = BitAnd((S.R15 + (208)), 0xFFFFFFFF)
        -- 0x0001fe84 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001fe88 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fe8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe7c] = 5

EsoDoom.AotBlocks[0x1fe88] = function(S)
        -- 0x0001fe88 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fe8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe88] = 2

EsoDoom.AotBlocks[0x1fe90] = function(S)
        -- 0x0001fe90 LW
        S.R15 = S.mem[(S.R14 + (76))] or 0
        -- 0x0001fe94 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1fe68 else S.pc = 0x1fe98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe90] = 2

EsoDoom.AotBlocks[0x1fe98] = function(S)
        -- 0x0001fe98 LW
        S.R15 = S.mem[(S.R14 + (88))] or 0
        -- 0x0001fe9c BNE
        if S.R15 ~= S.R0 then S.pc = 0x1fe68 else S.pc = 0x1fea0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe98] = 2

EsoDoom.AotBlocks[0x1fea0] = function(S)
        -- 0x0001fea0 LUI
        S.R15 = 0x69000
        -- 0x0001fea4 ADDI
        S.R15 = BitAnd((S.R15 + (164)), 0xFFFFFFFF)
        -- 0x0001fea8 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001feac JAL
        S.pc = 0x1fe88
        return
end
EsoDoom.AotBlockInsnCounts[0x1fea0] = 4

EsoDoom.AotBlocks[0x1feb0] = function(S)
        -- 0x0001feb0 ADDI
        S.R15 = BitAnd((S.R15 + (-136)), 0xFFFFFFFF)
        -- 0x0001feb4 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001feb8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001febc ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fec0 BLTU
        if S.R13 < S.R15 then S.pc = 0x1fe68 else S.pc = 0x1fec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1feb0] = 5

EsoDoom.AotBlocks[0x1fec4] = function(S)
        -- 0x0001fec4 LW
        S.R15 = S.mem[(S.R14 + (80))] or 0
        -- 0x0001fec8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1fe68 else S.pc = 0x1fecc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fec4] = 2

EsoDoom.AotBlocks[0x1fecc] = function(S)
        -- 0x0001fecc LW
        S.R15 = S.mem[(S.R14 + (92))] or 0
        -- 0x0001fed0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1fe68 else S.pc = 0x1fed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fecc] = 2

EsoDoom.AotBlocks[0x1fed4] = function(S)
        -- 0x0001fed4 LUI
        S.R15 = 0x69000
        -- 0x0001fed8 ADDI
        S.R15 = BitAnd((S.R15 + (252)), 0xFFFFFFFF)
        -- 0x0001fedc SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001fee0 JAL
        S.pc = 0x1fe88
        return
end
EsoDoom.AotBlockInsnCounts[0x1fed4] = 4

EsoDoom.AotBlocks[0x1fee4] = function(S)
        -- 0x0001fee4 LH
        do local a = S.R10 + (18); local m = a % 4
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
        -- 0x0001fee8 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001feec LW
        S.R12 = S.mem[(S.R11 + (132))] or 0
        -- 0x0001fef0 ADDI
        S.R14 = BitAnd((S.R13 + (-26)), 0xFFFFFFFF)
        -- 0x0001fef4 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0001fef8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0001fefc BLTU
        if S.R15 < S.R14 then S.pc = 0x1ff2c else S.pc = 0x1ff00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fee4] = 7

EsoDoom.AotBlocks[0x1ff00] = function(S)
        -- 0x0001ff00 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ff04 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x0001ff08 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x84)
        -- 0x0001ff0c BNE
        if S.R14 ~= S.R0 then S.pc = 0x200c4 else S.pc = 0x1ff10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff00] = 4

EsoDoom.AotBlocks[0x1ff10] = function(S)
        -- 0x0001ff10 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x102)
        -- 0x0001ff14 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2009c else S.pc = 0x1ff18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff10] = 2

EsoDoom.AotBlocks[0x1ff18] = function(S)
        -- 0x0001ff18 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x41)
        -- 0x0001ff1c BEQ
        if S.R15 == S.R0 then S.pc = 0x1ff2c else S.pc = 0x1ff20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff18] = 2

EsoDoom.AotBlocks[0x1ff20] = function(S)
        -- 0x0001ff20 BEQ
        if S.R12 == S.R0 then S.pc = 0x200c0 else S.pc = 0x1ff24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff20] = 1

EsoDoom.AotBlocks[0x1ff24] = function(S)
        -- 0x0001ff24 LW
        S.R15 = S.mem[(S.R12 + (76))] or 0
        -- 0x0001ff28 BEQ
        if S.R15 == S.R0 then S.pc = 0x200e8 else S.pc = 0x1ff2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff24] = 2

EsoDoom.AotBlocks[0x1ff2c] = function(S)
        -- 0x0001ff2c LH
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
          S.R11 = h end
        -- 0x0001ff30 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0001ff34 SLLI
        S.R15 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0001ff38 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0001ff3c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001ff40 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001ff44 LW
        S.R14 = S.mem[(S.R15 + (16))] or 0
        -- 0x0001ff48 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001ff4c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001ff50 LW
        S.R15 = S.mem[(S.R14 + (76))] or 0
        -- 0x0001ff54 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001ff58 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ff74 else S.pc = 0x1ff5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff2c] = 12

EsoDoom.AotBlocks[0x1ff5c] = function(S)
        -- 0x0001ff5c ADDI
        S.R11 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x0001ff60 BLT
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20030 else S.pc = 0x1ff64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff5c] = 2

EsoDoom.AotBlocks[0x1ff64] = function(S)
        -- 0x0001ff64 ADDI
        S.R11 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0001ff68 BLT
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20038 else S.pc = 0x1ff6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff64] = 2

EsoDoom.AotBlocks[0x1ff6c] = function(S)
        -- 0x0001ff6c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ff70 BEQ
        if S.R13 == S.R11 then S.pc = 0x20038 else S.pc = 0x1ff74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff6c] = 2

EsoDoom.AotBlocks[0x1ff74] = function(S)
        -- 0x0001ff74 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ff78 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001ff7c ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0001ff80 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0001ff84 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0001ff88 JAL
        S.R1 = 0x1ff8c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff74] = 6

EsoDoom.AotBlocks[0x1ff8c] = function(S)
        -- 0x0001ff8c SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0001ff90 JAL
        S.R1 = 0x1ff94
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff8c] = 2

EsoDoom.AotBlocks[0x1ff94] = function(S)
        -- 0x0001ff94 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001ff98 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001ff9c LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ffa0 LUI
        S.R12 = 0x20000
        -- 0x0001ffa4 ADDI
        S.R12 = BitAnd((S.R12 + (-1592)), 0xFFFFFFFF)
        -- 0x0001ffa8 LH
        do local a = S.R16 + (18); local m = a % 4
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
        -- 0x0001ffac SW
        S.mem[(S.R14 + (76))] = S.R15
        -- 0x0001ffb0 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x0001ffb4 LUI
        S.R12 = 0x20000
        -- 0x0001ffb8 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x0001ffbc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ffc0 ADDI
        S.R12 = BitAnd((S.R0 + (150)), 0xFFFFFFFF)
        -- 0x0001ffc4 SW
        S.mem[(S.R15 + (32))] = S.R12
        -- 0x0001ffc8 SW
        S.mem[(S.R15 + (16))] = S.R14
        -- 0x0001ffcc SW
        S.mem[(S.R15 + (28))] = S.R11
        -- 0x0001ffd0 ADDI
        S.R12 = BitAnd((S.R0 + (117)), 0xFFFFFFFF)
        -- 0x0001ffd4 BEQ
        if S.R13 == S.R12 then S.pc = 0x20130 else S.pc = 0x1ffd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff94] = 17

EsoDoom.AotBlocks[0x1ffd8] = function(S)
        -- 0x0001ffd8 BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20110 else S.pc = 0x1ffdc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ffd8] = 1

EsoDoom.AotBlocks[0x1ffdc] = function(S)
        -- 0x0001ffdc ADDI
        S.R12 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0001ffe0 BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20008 else S.pc = 0x1ffe4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ffdc] = 2

EsoDoom.AotBlocks[0x1ffe4] = function(S)
        -- 0x0001ffe4 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0001ffe8 BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20100 else S.pc = 0x1ffec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ffe4] = 2

EsoDoom.AotBlocks[0x1ffec] = function(S)
        -- 0x0001ffec BEQ
        if S.R13 == S.R11 then S.pc = 0x20004 else S.pc = 0x1fff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ffec] = 1

EsoDoom.AotBlocks[0x1fff0] = function(S)
        -- 0x0001fff0 ADDI
        S.R13 = BitAnd((S.R13 + (-26)), 0xFFFFFFFF)
        -- 0x0001fff4 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0001fff8 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0001fffc ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00020000 BLTU
        if S.R12 < S.R13 then S.pc = 0x20008 else S.pc = 0x20004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fff0] = 5

EsoDoom.AotBlocks[0x20000] = function(S)
        -- 0x00020000 BLTU
        if S.R12 < S.R13 then S.pc = 0x20008 else S.pc = 0x20004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20000] = 1

EsoDoom.AotBlocks[0x20004] = function(S)
        -- 0x00020004 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00020008 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0002000c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00020010 JAL
        S.R1 = 0x20014
        S.pc = 0x35a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x20004] = 4

EsoDoom.AotBlocks[0x20008] = function(S)
        -- 0x00020008 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0002000c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00020010 JAL
        S.R1 = 0x20014
        S.pc = 0x35a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x20008] = 3

EsoDoom.AotBlocks[0x2000c] = function(S)
        -- 0x0002000c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00020010 JAL
        S.R1 = 0x20014
        S.pc = 0x35a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x2000c] = 2

EsoDoom.AotBlocks[0x20010] = function(S)
        -- 0x00020010 JAL
        S.R1 = 0x20014
        S.pc = 0x35a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x20010] = 1

EsoDoom.AotBlocks[0x20014] = function(S)
        -- 0x00020014 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00020018 LUI
        S.R14 = 0xfffc0000
        -- 0x0002001c ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00020020 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00020024 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020028 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002002c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20014] = 7

EsoDoom.AotBlocks[0x20018] = function(S)
        -- 0x00020018 LUI
        S.R14 = 0xfffc0000
        -- 0x0002001c ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00020020 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00020024 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020028 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002002c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20018] = 6

EsoDoom.AotBlocks[0x2001c] = function(S)
        -- 0x0002001c ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00020020 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00020024 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020028 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002002c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2001c] = 5

EsoDoom.AotBlocks[0x20020] = function(S)
        -- 0x00020020 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00020024 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020028 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002002c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20020] = 4

EsoDoom.AotBlocks[0x20024] = function(S)
        -- 0x00020024 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020028 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002002c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20024] = 3

EsoDoom.AotBlocks[0x2002c] = function(S)
        -- 0x0002002c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2002c] = 1

EsoDoom.AotBlocks[0x20030] = function(S)
        -- 0x00020030 ADDI
        S.R11 = BitAnd((S.R0 + (117)), 0xFFFFFFFF)
        -- 0x00020034 BNE
        if S.R13 ~= S.R11 then S.pc = 0x1ff74 else S.pc = 0x20038 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20030] = 2

EsoDoom.AotBlocks[0x20038] = function(S)
        -- 0x00020038 LW
        S.R13 = S.mem[(S.R15 + (28))] or 0
        -- 0x0002003c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00020040 BEQ
        if S.R13 == S.R14 then S.pc = 0x20144 else S.pc = 0x20044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20038] = 3

EsoDoom.AotBlocks[0x20044] = function(S)
        -- 0x00020044 BEQ
        if S.R12 == S.R0 then S.pc = 0x20024 else S.pc = 0x20048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20044] = 1

EsoDoom.AotBlocks[0x20048] = function(S)
        -- 0x00020048 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002004c LUI
        S.R13 = 0x20000
        -- 0x00020050 ADDI
        S.R13 = BitAnd((S.R13 + (-1592)), 0xFFFFFFFF)
        -- 0x00020054 BEQ
        if S.R12 == S.R13 then S.pc = 0x2008c else S.pc = 0x20058 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20048] = 4

EsoDoom.AotBlocks[0x20058] = function(S)
        -- 0x00020058 LUI
        S.R13 = 0x2b000
        -- 0x0002005c ADDI
        S.R13 = BitAnd((S.R13 + (1740)), 0xFFFFFFFF)
        -- 0x00020060 BEQ
        if S.R12 == S.R13 then S.pc = 0x2008c else S.pc = 0x20064 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20058] = 3

EsoDoom.AotBlocks[0x20064] = function(S)
        -- 0x00020064 LW
        S.R13 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00020068 LUI
        S.R10 = 0x69000
        -- 0x0002006c ADDI
        S.R10 = BitAnd((S.R10 + (420)), 0xFFFFFFFF)
        -- 0x00020070 LW
        S.R13 = S.mem[(S.R13 + (12))] or 0
        -- 0x00020074 ADDI
        S.R12 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x00020078 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002007c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00020080 JAL
        S.R1 = 0x20084
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x20064] = 8

EsoDoom.AotBlocks[0x20068] = function(S)
        -- 0x00020068 LUI
        S.R10 = 0x69000
        -- 0x0002006c ADDI
        S.R10 = BitAnd((S.R10 + (420)), 0xFFFFFFFF)
        -- 0x00020070 LW
        S.R13 = S.mem[(S.R13 + (12))] or 0
        -- 0x00020074 ADDI
        S.R12 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x00020078 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002007c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00020080 JAL
        S.R1 = 0x20084
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x20068] = 7

EsoDoom.AotBlocks[0x20074] = function(S)
        -- 0x00020074 ADDI
        S.R12 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x00020078 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002007c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00020080 JAL
        S.R1 = 0x20084
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x20074] = 4

EsoDoom.AotBlocks[0x20084] = function(S)
        -- 0x00020084 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00020088 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002008c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020090 SW
        S.mem[(S.R15 + (28))] = S.R14
        -- 0x00020094 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020098 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20084] = 6

EsoDoom.AotBlocks[0x2008c] = function(S)
        -- 0x0002008c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020090 SW
        S.mem[(S.R15 + (28))] = S.R14
        -- 0x00020094 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020098 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2008c] = 4

EsoDoom.AotBlocks[0x2009c] = function(S)
        -- 0x0002009c BEQ
        if S.R12 == S.R0 then S.pc = 0x200c0 else S.pc = 0x200a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2009c] = 1

EsoDoom.AotBlocks[0x200a0] = function(S)
        -- 0x000200a0 LW
        S.R15 = S.mem[(S.R12 + (80))] or 0
        -- 0x000200a4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ff2c else S.pc = 0x200a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x200a0] = 2

EsoDoom.AotBlocks[0x200a8] = function(S)
        -- 0x000200a8 LW
        S.R15 = S.mem[(S.R12 + (92))] or 0
        -- 0x000200ac BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ff2c else S.pc = 0x200b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x200a8] = 2

EsoDoom.AotBlocks[0x200b0] = function(S)
        -- 0x000200b0 LUI
        S.R15 = 0x69000
        -- 0x000200b4 ADDI
        S.R15 = BitAnd((S.R15 + (340)), 0xFFFFFFFF)
        -- 0x000200b8 SW
        S.mem[(S.R12 + (224))] = S.R15
        -- 0x000200bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x200b0] = 4

EsoDoom.AotBlocks[0x200c0] = function(S)
        -- 0x000200c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x200c0] = 1

EsoDoom.AotBlocks[0x200c4] = function(S)
        -- 0x000200c4 BEQ
        if S.R12 == S.R0 then S.pc = 0x200c0 else S.pc = 0x200c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x200c4] = 1

EsoDoom.AotBlocks[0x200c8] = function(S)
        -- 0x000200c8 LW
        S.R15 = S.mem[(S.R12 + (84))] or 0
        -- 0x000200cc BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ff2c else S.pc = 0x200d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x200c8] = 2

EsoDoom.AotBlocks[0x200d0] = function(S)
        -- 0x000200d0 LW
        S.R15 = S.mem[(S.R12 + (96))] or 0
        -- 0x000200d4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ff2c else S.pc = 0x200d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x200d0] = 2

EsoDoom.AotBlocks[0x200d8] = function(S)
        -- 0x000200d8 LUI
        S.R15 = 0x69000
        -- 0x000200dc ADDI
        S.R15 = BitAnd((S.R15 + (380)), 0xFFFFFFFF)
        -- 0x000200e0 SW
        S.mem[(S.R12 + (224))] = S.R15
        -- 0x000200e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x200d8] = 4

EsoDoom.AotBlocks[0x200e0] = function(S)
        -- 0x000200e0 SW
        S.mem[(S.R12 + (224))] = S.R15
        -- 0x000200e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x200e0] = 2

EsoDoom.AotBlocks[0x200e8] = function(S)
        -- 0x000200e8 LW
        S.R15 = S.mem[(S.R12 + (88))] or 0
        -- 0x000200ec BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ff2c else S.pc = 0x200f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x200e8] = 2

EsoDoom.AotBlocks[0x200f0] = function(S)
        -- 0x000200f0 LUI
        S.R15 = 0x69000
        -- 0x000200f4 ADDI
        S.R15 = BitAnd((S.R15 + (300)), 0xFFFFFFFF)
        -- 0x000200f8 SW
        S.mem[(S.R12 + (224))] = S.R15
        -- 0x000200fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x200f0] = 4

EsoDoom.AotBlocks[0x200fc] = function(S)
        -- 0x000200fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x200fc] = 1

EsoDoom.AotBlocks[0x20100] = function(S)
        -- 0x00020100 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00020104 SW
        S.mem[(S.R15 + (12))] = S.R13
        -- 0x00020108 SH
        do local a = S.R16 + (18)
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
        -- 0x0002010c JAL
        S.pc = 0x20008
        return
end
EsoDoom.AotBlockInsnCounts[0x20100] = 4

EsoDoom.AotBlocks[0x20108] = function(S)
        -- 0x00020108 SH
        do local a = S.R16 + (18)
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
        -- 0x0002010c JAL
        S.pc = 0x20008
        return
end
EsoDoom.AotBlockInsnCounts[0x20108] = 2

EsoDoom.AotBlocks[0x20110] = function(S)
        -- 0x00020110 ADDI
        S.R12 = BitAnd((S.R0 + (118)), 0xFFFFFFFF)
        -- 0x00020114 BNE
        if S.R13 ~= S.R12 then S.pc = 0x20008 else S.pc = 0x20118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20110] = 2

EsoDoom.AotBlocks[0x20114] = function(S)
        -- 0x00020114 BNE
        if S.R13 ~= S.R12 then S.pc = 0x20008 else S.pc = 0x20118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20114] = 1

EsoDoom.AotBlocks[0x20118] = function(S)
        -- 0x00020118 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0002011c SW
        S.mem[(S.R15 + (12))] = S.R13
        -- 0x00020120 SH
        do local a = S.R16 + (18)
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
        -- 0x00020124 LUI
        S.R13 = 0x80000
        -- 0x00020128 SW
        S.mem[(S.R15 + (24))] = S.R13
        -- 0x0002012c JAL
        S.pc = 0x20008
        return
end
EsoDoom.AotBlockInsnCounts[0x20118] = 6

EsoDoom.AotBlocks[0x20130] = function(S)
        -- 0x00020130 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00020134 LUI
        S.R13 = 0x80000
        -- 0x00020138 SW
        S.mem[(S.R15 + (12))] = S.R12
        -- 0x0002013c SW
        S.mem[(S.R15 + (24))] = S.R13
        -- 0x00020140 JAL
        S.pc = 0x20008
        return
end
EsoDoom.AotBlockInsnCounts[0x20130] = 5

EsoDoom.AotBlocks[0x20144] = function(S)
        -- 0x00020144 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00020148 SW
        S.mem[(S.R15 + (28))] = S.R14
        -- 0x0002014c JAL
        S.pc = 0x20024
        return
end
EsoDoom.AotBlockInsnCounts[0x20144] = 3

EsoDoom.AotBlocks[0x20150] = function(S)
        -- 0x00020150 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00020154 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00020158 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002015c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00020160 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00020164 ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x00020168 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002016c JAL
        S.R1 = 0x20170
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x20150] = 8

EsoDoom.AotBlocks[0x20170] = function(S)
        -- 0x00020170 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00020174 JAL
        S.R1 = 0x20178
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x20170] = 2

EsoDoom.AotBlocks[0x20178] = function(S)
        -- 0x00020178 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002017c SH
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
        -- 0x00020180 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020184 SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x00020188 SW
        S.mem[(S.R10 + (16))] = S.R8
        -- 0x0002018c LUI
        S.R15 = 0x20000
        -- 0x00020190 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00020194 ADDI
        S.R15 = BitAnd((S.R15 + (-1592)), 0xFFFFFFFF)
        -- 0x00020198 LUI
        S.R13 = 0x20000
        -- 0x0002019c ADDI
        S.R14 = BitAnd((S.R0 + (1050)), 0xFFFFFFFF)
        -- 0x000201a0 SW
        S.mem[(S.R10 + (28))] = S.R0
        -- 0x000201a4 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x000201a8 SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x000201ac SW
        S.mem[(S.R10 + (24))] = S.R13
        -- 0x000201b0 SW
        S.mem[(S.R10 + (36))] = S.R14
        -- 0x000201b4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000201b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20178] = 17

EsoDoom.AotBlocks[0x201bc] = function(S)
        -- 0x000201bc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000201c0 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000201c4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000201c8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000201cc ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000201d0 ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x000201d4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000201d8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000201dc JAL
        S.R1 = 0x201e0
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x201bc] = 9

EsoDoom.AotBlocks[0x201e0] = function(S)
        -- 0x000201e0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000201e4 JAL
        S.R1 = 0x201e8
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x201e0] = 2

EsoDoom.AotBlocks[0x201e8] = function(S)
        -- 0x000201e8 LUI
        S.R15 = 0x20000
        -- 0x000201ec SW
        S.mem[(S.R9 + (76))] = S.R8
        -- 0x000201f0 SH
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
        -- 0x000201f4 ADDI
        S.R15 = BitAnd((S.R15 + (-1592)), 0xFFFFFFFF)
        -- 0x000201f8 LUI
        S.R14 = 0x20000
        -- 0x000201fc ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00020200 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00020204 SW
        S.mem[(S.R8 + (16))] = S.R9
        -- 0x00020208 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x0002020c SW
        S.mem[(S.R8 + (24))] = S.R14
        -- 0x00020210 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020214 SW
        S.mem[(S.R8 + (28))] = S.R12
        -- 0x00020218 SW
        S.mem[(S.R8 + (12))] = S.R13
        -- 0x0002021c JAL
        S.R1 = 0x20220
        S.pc = 0x35a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x201e8] = 14

EsoDoom.AotBlocks[0x201ec] = function(S)
        -- 0x000201ec SW
        S.mem[(S.R9 + (76))] = S.R8
        -- 0x000201f0 SH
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
        -- 0x000201f4 ADDI
        S.R15 = BitAnd((S.R15 + (-1592)), 0xFFFFFFFF)
        -- 0x000201f8 LUI
        S.R14 = 0x20000
        -- 0x000201fc ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00020200 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00020204 SW
        S.mem[(S.R8 + (16))] = S.R9
        -- 0x00020208 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x0002020c SW
        S.mem[(S.R8 + (24))] = S.R14
        -- 0x00020210 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020214 SW
        S.mem[(S.R8 + (28))] = S.R12
        -- 0x00020218 SW
        S.mem[(S.R8 + (12))] = S.R13
        -- 0x0002021c JAL
        S.R1 = 0x20220
        S.pc = 0x35a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x201ec] = 13

EsoDoom.AotBlocks[0x201f8] = function(S)
        -- 0x000201f8 LUI
        S.R14 = 0x20000
        -- 0x000201fc ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00020200 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00020204 SW
        S.mem[(S.R8 + (16))] = S.R9
        -- 0x00020208 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x0002020c SW
        S.mem[(S.R8 + (24))] = S.R14
        -- 0x00020210 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020214 SW
        S.mem[(S.R8 + (28))] = S.R12
        -- 0x00020218 SW
        S.mem[(S.R8 + (12))] = S.R13
        -- 0x0002021c JAL
        S.R1 = 0x20220
        S.pc = 0x35a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x201f8] = 10

EsoDoom.AotBlocks[0x20200] = function(S)
        -- 0x00020200 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00020204 SW
        S.mem[(S.R8 + (16))] = S.R9
        -- 0x00020208 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x0002020c SW
        S.mem[(S.R8 + (24))] = S.R14
        -- 0x00020210 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020214 SW
        S.mem[(S.R8 + (28))] = S.R12
        -- 0x00020218 SW
        S.mem[(S.R8 + (12))] = S.R13
        -- 0x0002021c JAL
        S.R1 = 0x20220
        S.pc = 0x35a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x20200] = 8

EsoDoom.AotBlocks[0x20208] = function(S)
        -- 0x00020208 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x0002020c SW
        S.mem[(S.R8 + (24))] = S.R14
        -- 0x00020210 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020214 SW
        S.mem[(S.R8 + (28))] = S.R12
        -- 0x00020218 SW
        S.mem[(S.R8 + (12))] = S.R13
        -- 0x0002021c JAL
        S.R1 = 0x20220
        S.pc = 0x35a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x20208] = 6

EsoDoom.AotBlocks[0x2021c] = function(S)
        -- 0x0002021c JAL
        S.R1 = 0x20220
        S.pc = 0x35a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x2021c] = 1

EsoDoom.AotBlocks[0x20220] = function(S)
        -- 0x00020220 LUI
        S.R14 = 0xfffc0000
        -- 0x00020224 LUI
        S.R15 = 0x3000
        -- 0x00020228 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0002022c ADDI
        S.R15 = BitAnd((S.R15 + (-1788)), 0xFFFFFFFF)
        -- 0x00020230 ADDI
        S.R14 = BitAnd((S.R0 + (150)), 0xFFFFFFFF)
        -- 0x00020234 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00020238 SW
        S.mem[(S.R8 + (20))] = S.R10
        -- 0x0002023c SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x00020240 SW
        S.mem[(S.R8 + (36))] = S.R15
        -- 0x00020244 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00020248 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002024c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00020250 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20220] = 13

EsoDoom.AotBlocks[0x20254] = function(S)
        -- 0x00020254 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00020258 SLLI
        S.R14 = BitAnd((S.R15 * 2048), 0xFFFFFFFF)
        -- 0x0002025c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x202f4 else S.pc = 0x20260 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20254] = 3

EsoDoom.AotBlocks[0x20260] = function(S)
        -- 0x00020260 LW
        S.R14 = S.mem[(S.R10 + (96))] or 0
        -- 0x00020264 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00020268 BNE
        if S.R14 ~= S.R15 then S.pc = 0x202f4 else S.pc = 0x2026c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20260] = 3

EsoDoom.AotBlocks[0x2026c] = function(S)
        -- 0x0002026c LW
        S.R14 = S.mem[(S.R10 + (92))] or 0
        -- 0x00020270 LW
        S.R15 = S.mem[(S.R14 + (88))] or 0
        -- 0x00020274 BEQ
        if S.R15 == S.R0 then S.pc = 0x202f4 else S.pc = 0x20278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2026c] = 3

EsoDoom.AotBlocks[0x20278] = function(S)
        -- 0x00020278 LW
        S.R15 = S.mem[(S.R3 + (-460))] or 0
        -- 0x0002027c LW
        S.R11 = S.mem[(S.R10 + (12))] or 0
        -- 0x00020280 LUI
        S.R13 = 0x485000
        -- 0x00020284 LW
        S.R14 = S.mem[(S.R14 + (64))] or 0
        -- 0x00020288 LW
        S.R13 = S.mem[(S.R13 + (-1432))] or 0
        -- 0x0002028c SUB
        S.R15 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x00020290 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00020294 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x202fc else S.pc = 0x20298 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20278] = 8

EsoDoom.AotBlocks[0x20298] = function(S)
        -- 0x00020298 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x202f4 else S.pc = 0x2029c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20298] = 1

EsoDoom.AotBlocks[0x2029c] = function(S)
        -- 0x0002029c LW
        S.R15 = S.mem[(S.R3 + (-464))] or 0
        -- 0x000202a0 LW
        S.R12 = S.mem[(S.R10 + (16))] or 0
        -- 0x000202a4 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x000202a8 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20308 else S.pc = 0x202ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2029c] = 4

EsoDoom.AotBlocks[0x202ac] = function(S)
        -- 0x000202ac BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x202f4 else S.pc = 0x202b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x202ac] = 1

EsoDoom.AotBlocks[0x202b0] = function(S)
        -- 0x000202b0 LW
        S.R15 = S.mem[(S.R10 + (68))] or 0
        -- 0x000202b4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000202b8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000202bc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000202c0 SW
        S.mem[(S.R10 + (68))] = S.R15
        -- 0x000202c4 SW
        S.mem[(S.R10 + (76))] = S.R0
        -- 0x000202c8 SW
        S.mem[(S.R10 + (72))] = S.R0
        -- 0x000202cc SW
        S.mem[(S.R3 + (-452))] = S.R10
        -- 0x000202d0 JAL
        S.R1 = 0x202d4
        S.pc = 0x279d0
        return
end
EsoDoom.AotBlockInsnCounts[0x202b0] = 9

EsoDoom.AotBlocks[0x202d4] = function(S)
        -- 0x000202d4 LW
        S.R14 = S.mem[(S.R3 + (-452))] or 0
        -- 0x000202d8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000202dc SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x000202e0 LW
        S.R15 = S.mem[(S.R14 + (68))] or 0
        -- 0x000202e4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000202e8 SW
        S.mem[(S.R14 + (68))] = S.R15
        -- 0x000202ec ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000202f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x202d4] = 8

EsoDoom.AotBlocks[0x202f4] = function(S)
        -- 0x000202f4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000202f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x202f4] = 2

EsoDoom.AotBlocks[0x202fc] = function(S)
        -- 0x000202fc SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00020300 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2029c else S.pc = 0x20304 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x202fc] = 2

EsoDoom.AotBlocks[0x20304] = function(S)
        -- 0x00020304 JAL
        S.pc = 0x202f4
        return
end
EsoDoom.AotBlockInsnCounts[0x20304] = 1

EsoDoom.AotBlocks[0x20308] = function(S)
        -- 0x00020308 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0002030c JAL
        S.pc = 0x202ac
        return
end
EsoDoom.AotBlockInsnCounts[0x20308] = 2

EsoDoom.AotBlocks[0x20310] = function(S)
        -- 0x00020310 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00020314 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00020318 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002031c LW
        S.R10 = S.mem[(S.R10 + (120))] or 0
        -- 0x00020320 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00020324 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00020328 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002032c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00020330 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00020334 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00020338 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0002033c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00020340 JAL
        S.R1 = 0x20344
        S.pc = 0x2b324
        return
end
EsoDoom.AotBlockInsnCounts[0x20310] = 13

EsoDoom.AotBlocks[0x20344] = function(S)
        -- 0x00020344 LW
        S.R12 = S.mem[(S.R10 + (20))] or 0
        -- 0x00020348 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x0002034c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00020350 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00020354 ADDI
        S.R13 = BitAnd((S.R0 + (29)), 0xFFFFFFFF)
        -- 0x00020358 JAL
        S.R1 = 0x2035c
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x20344] = 6

EsoDoom.AotBlocks[0x2035c] = function(S)
        -- 0x0002035c JAL
        S.R1 = 0x20360
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2035c] = 1

EsoDoom.AotBlocks[0x20360] = function(S)
        -- 0x00020360 ADDI
        S.R15 = BitAnd((S.R0 + (49)), 0xFFFFFFFF)
        -- 0x00020364 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20378 else S.pc = 0x20368 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20360] = 2

EsoDoom.AotBlocks[0x20368] = function(S)
        -- 0x00020368 ADDI
        S.R15 = BitAnd((S.R0 + (89)), 0xFFFFFFFF)
        -- 0x0002036c BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20468 else S.pc = 0x20370 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20368] = 2

EsoDoom.AotBlocks[0x20370] = function(S)
        -- 0x00020370 ADDI
        S.R13 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00020374 JAL
        S.pc = 0x2037c
        return
end
EsoDoom.AotBlockInsnCounts[0x20370] = 2

EsoDoom.AotBlocks[0x20378] = function(S)
        -- 0x00020378 ADDI
        S.R13 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x0002037c LW
        S.R12 = S.mem[(S.R8 + (20))] or 0
        -- 0x00020380 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00020384 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00020388 LUI
        S.R20 = 0x498000
        -- 0x0002038c LUI
        S.R19 = 0x498000
        -- 0x00020390 JAL
        S.R1 = 0x20394
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x20378] = 7

EsoDoom.AotBlocks[0x2037c] = function(S)
        -- 0x0002037c LW
        S.R12 = S.mem[(S.R8 + (20))] or 0
        -- 0x00020380 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00020384 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00020388 LUI
        S.R20 = 0x498000
        -- 0x0002038c LUI
        S.R19 = 0x498000
        -- 0x00020390 JAL
        S.R1 = 0x20394
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x2037c] = 6

EsoDoom.AotBlocks[0x20394] = function(S)
        -- 0x00020394 LW
        S.R15 = S.mem[(S.R10 + (136))] or 0
        -- 0x00020398 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002039c ADDI
        S.R20 = BitAnd((S.R20 + (980)), 0xFFFFFFFF)
        -- 0x000203a0 ADDI
        S.R22 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000203a4 ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x000203a8 ADDI
        S.R19 = BitAnd((S.R19 + (-172)), 0xFFFFFFFF)
        -- 0x000203ac ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000203b0 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000203b4 ADDI
        S.R23 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000203b8 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000203bc ADD
        S.R14 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x000203c0 SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x000203c4 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x000203c8 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000203cc SLLI
        S.R8 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x000203d0 ADD
        S.R8 = BitAnd((S.R19 + S.R8), 0xFFFFFFFF)
        -- 0x000203d4 BEQ
        if S.R14 == S.R0 then S.pc = 0x20458 else S.pc = 0x203d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20394] = 17

EsoDoom.AotBlocks[0x203b8] = function(S)
        -- 0x000203b8 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000203bc ADD
        S.R14 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x000203c0 SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x000203c4 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x000203c8 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000203cc SLLI
        S.R8 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x000203d0 ADD
        S.R8 = BitAnd((S.R19 + S.R8), 0xFFFFFFFF)
        -- 0x000203d4 BEQ
        if S.R14 == S.R0 then S.pc = 0x20458 else S.pc = 0x203d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x203b8] = 8

EsoDoom.AotBlocks[0x203d8] = function(S)
        -- 0x000203d8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000203dc BEQ
        if S.R13 == S.R23 then S.pc = 0x20414 else S.pc = 0x203e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x203d8] = 2

EsoDoom.AotBlocks[0x203e0] = function(S)
        -- 0x000203e0 BEQ
        if S.R22 == S.R15 then S.pc = 0x20414 else S.pc = 0x203e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x203e0] = 1

EsoDoom.AotBlocks[0x203e4] = function(S)
        -- 0x000203e4 LW
        S.R14 = S.mem[(S.R8 + (40))] or 0
        -- 0x000203e8 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000203ec BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20454 else S.pc = 0x203f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x203e4] = 3

EsoDoom.AotBlocks[0x203f0] = function(S)
        -- 0x000203f0 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x000203f4 JAL
        S.R1 = 0x203f8
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x203f0] = 2

EsoDoom.AotBlocks[0x203f4] = function(S)
        -- 0x000203f4 JAL
        S.R1 = 0x203f8
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x203f4] = 1

EsoDoom.AotBlocks[0x203f8] = function(S)
        -- 0x000203f8 BEQ
        if S.R10 == S.R0 then S.pc = 0x204b0 else S.pc = 0x203fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x203f8] = 1

EsoDoom.AotBlocks[0x203fc] = function(S)
        -- 0x000203fc LW
        S.R14 = S.mem[(S.R9 + (92))] or 0
        -- 0x00020400 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00020404 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020408 LW
        S.R11 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002040c SW
        S.mem[(S.R9 + (120))] = S.R15
        -- 0x00020410 JAL
        S.R1 = 0x20414
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x203fc] = 6

EsoDoom.AotBlocks[0x20400] = function(S)
        -- 0x00020400 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00020404 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020408 LW
        S.R11 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002040c SW
        S.mem[(S.R9 + (120))] = S.R15
        -- 0x00020410 JAL
        S.R1 = 0x20414
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x20400] = 5

EsoDoom.AotBlocks[0x20414] = function(S)
        -- 0x00020414 LW
        S.R12 = S.mem[(S.R9 + (16))] or 0
        -- 0x00020418 LW
        S.R11 = S.mem[(S.R9 + (12))] or 0
        -- 0x0002041c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020420 JAL
        S.R1 = 0x20424
        S.pc = 0x27818
        return
end
EsoDoom.AotBlockInsnCounts[0x20414] = 4

EsoDoom.AotBlocks[0x20424] = function(S)
        -- 0x00020424 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00020428 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002042c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00020430 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020434 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00020438 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002043c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00020440 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00020444 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00020448 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002044c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00020450 JAL
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x20424] = 12

EsoDoom.AotBlocks[0x20454] = function(S)
        -- 0x00020454 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00020458 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0002045c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00020460 SW
        S.mem[(S.R9 + (136))] = S.R15
        -- 0x00020464 JAL
        S.pc = 0x203b8
        return
end
EsoDoom.AotBlockInsnCounts[0x20454] = 5

EsoDoom.AotBlocks[0x20458] = function(S)
        -- 0x00020458 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0002045c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00020460 SW
        S.mem[(S.R9 + (136))] = S.R15
        -- 0x00020464 JAL
        S.pc = 0x203b8
        return
end
EsoDoom.AotBlockInsnCounts[0x20458] = 4

EsoDoom.AotBlocks[0x20468] = function(S)
        -- 0x00020468 ADDI
        S.R15 = BitAnd((S.R0 + (119)), 0xFFFFFFFF)
        -- 0x0002046c BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x204cc else S.pc = 0x20470 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20468] = 2

EsoDoom.AotBlocks[0x20470] = function(S)
        -- 0x00020470 ADDI
        S.R15 = BitAnd((S.R0 + (129)), 0xFFFFFFFF)
        -- 0x00020474 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x204d4 else S.pc = 0x20478 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20470] = 2

EsoDoom.AotBlocks[0x20478] = function(S)
        -- 0x00020478 ADDI
        S.R15 = BitAnd((S.R0 + (159)), 0xFFFFFFFF)
        -- 0x0002047c BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x204dc else S.pc = 0x20480 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20478] = 2

EsoDoom.AotBlocks[0x20480] = function(S)
        -- 0x00020480 ADDI
        S.R15 = BitAnd((S.R0 + (161)), 0xFFFFFFFF)
        -- 0x00020484 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x204e4 else S.pc = 0x20488 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20480] = 2

EsoDoom.AotBlocks[0x20488] = function(S)
        -- 0x00020488 ADDI
        S.R15 = BitAnd((S.R0 + (171)), 0xFFFFFFFF)
        -- 0x0002048c BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x204ec else S.pc = 0x20490 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20488] = 2

EsoDoom.AotBlocks[0x20490] = function(S)
        -- 0x00020490 ADDI
        S.R15 = BitAnd((S.R0 + (191)), 0xFFFFFFFF)
        -- 0x00020494 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x204f4 else S.pc = 0x20498 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20490] = 2

EsoDoom.AotBlocks[0x20498] = function(S)
        -- 0x00020498 ADDI
        S.R15 = BitAnd((S.R0 + (221)), 0xFFFFFFFF)
        -- 0x0002049c BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x204fc else S.pc = 0x204a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20498] = 2

EsoDoom.AotBlocks[0x204a0] = function(S)
        -- 0x000204a0 ADDI
        S.R15 = BitAnd((S.R0 + (245)), 0xFFFFFFFF)
        -- 0x000204a4 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20504 else S.pc = 0x204a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x204a0] = 2

EsoDoom.AotBlocks[0x204a8] = function(S)
        -- 0x000204a8 ADDI
        S.R13 = BitAnd((S.R0 + (17)), 0xFFFFFFFF)
        -- 0x000204ac JAL
        S.pc = 0x2037c
        return
end
EsoDoom.AotBlockInsnCounts[0x204a8] = 2

EsoDoom.AotBlocks[0x204b0] = function(S)
        -- 0x000204b0 LW
        S.R15 = S.mem[(S.R9 + (136))] or 0
        -- 0x000204b4 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000204b8 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x000204bc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000204c0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x000204c4 SW
        S.mem[(S.R9 + (136))] = S.R15
        -- 0x000204c8 JAL
        S.pc = 0x203b8
        return
end
EsoDoom.AotBlockInsnCounts[0x204b0] = 7

EsoDoom.AotBlocks[0x204cc] = function(S)
        -- 0x000204cc ADDI
        S.R13 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x000204d0 JAL
        S.pc = 0x2037c
        return
end
EsoDoom.AotBlockInsnCounts[0x204cc] = 2

EsoDoom.AotBlocks[0x204d4] = function(S)
        -- 0x000204d4 ADDI
        S.R13 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x000204d8 JAL
        S.pc = 0x2037c
        return
end
EsoDoom.AotBlockInsnCounts[0x204d4] = 2

EsoDoom.AotBlocks[0x204dc] = function(S)
        -- 0x000204dc ADDI
        S.R13 = BitAnd((S.R0 + (14)), 0xFFFFFFFF)
        -- 0x000204e0 JAL
        S.pc = 0x2037c
        return
end
EsoDoom.AotBlockInsnCounts[0x204dc] = 2

EsoDoom.AotBlocks[0x204e4] = function(S)
        -- 0x000204e4 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000204e8 JAL
        S.pc = 0x2037c
        return
end
EsoDoom.AotBlockInsnCounts[0x204e4] = 2

EsoDoom.AotBlocks[0x204ec] = function(S)
        -- 0x000204ec ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000204f0 JAL
        S.pc = 0x2037c
        return
end
EsoDoom.AotBlockInsnCounts[0x204ec] = 2

EsoDoom.AotBlocks[0x204f4] = function(S)
        -- 0x000204f4 ADDI
        S.R13 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x000204f8 JAL
        S.pc = 0x2037c
        return
end
EsoDoom.AotBlockInsnCounts[0x204f4] = 2

EsoDoom.AotBlocks[0x204fc] = function(S)
        -- 0x000204fc ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020500 JAL
        S.pc = 0x2037c
        return
end
EsoDoom.AotBlockInsnCounts[0x204fc] = 2

EsoDoom.AotBlocks[0x20504] = function(S)
        -- 0x00020504 ADDI
        S.R13 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00020508 JAL
        S.pc = 0x2037c
        return
end
EsoDoom.AotBlockInsnCounts[0x20504] = 2

EsoDoom.AotBlocks[0x2050c] = function(S)
        -- 0x0002050c LW
        S.R14 = S.mem[(S.R10 + (68))] or 0
        -- 0x00020510 LW
        S.R15 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00020514 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00020518 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002051c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00020520 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00020524 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00020528 ADDI
        S.R9 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0002052c BEQ
        if S.R14 == S.R15 then S.pc = 0x20668 else S.pc = 0x20530 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2050c] = 9

EsoDoom.AotBlocks[0x20530] = function(S)
        -- 0x00020530 LW
        S.R13 = S.mem[(S.R3 + (-448))] or 0
        -- 0x00020534 LW
        S.R14 = S.mem[(S.R10 + (80))] or 0
        -- 0x00020538 SW
        S.mem[(S.R10 + (68))] = S.R15
        -- 0x0002053c SW
        S.mem[(S.R10 + (20))] = S.R9
        -- 0x00020540 SW
        S.mem[(S.R10 + (24))] = S.R13
        -- 0x00020544 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x205d0 else S.pc = 0x20548 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20530] = 6

EsoDoom.AotBlocks[0x20548] = function(S)
        -- 0x00020548 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0002054c SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00020550 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00020554 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00020558 BEQ
        if S.R8 == S.R0 then S.pc = 0x205f4 else S.pc = 0x2055c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20548] = 5

EsoDoom.AotBlocks[0x2055c] = function(S)
        -- 0x0002055c ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020560 LW
        S.R15 = S.mem[(S.R19 + (84))] or 0
        -- 0x00020564 SLLI
        S.R13 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00020568 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002056c LW
        S.R18 = S.mem[(S.R15 + (0))] or 0
        -- 0x00020570 LHU
        do local a = S.R18 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00020574 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00020578 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x0002057c BEQ
        if S.R15 == S.R0 then S.pc = 0x205bc else S.pc = 0x20580 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2055c] = 9

EsoDoom.AotBlocks[0x20560] = function(S)
        -- 0x00020560 LW
        S.R15 = S.mem[(S.R19 + (84))] or 0
        -- 0x00020564 SLLI
        S.R13 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00020568 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002056c LW
        S.R18 = S.mem[(S.R15 + (0))] or 0
        -- 0x00020570 LHU
        do local a = S.R18 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00020574 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00020578 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x0002057c BEQ
        if S.R15 == S.R0 then S.pc = 0x205bc else S.pc = 0x20580 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20560] = 8

EsoDoom.AotBlocks[0x20580] = function(S)
        -- 0x00020580 JAL
        S.R1 = 0x20584
        S.pc = 0x2894c
        return
end
EsoDoom.AotBlockInsnCounts[0x20580] = 1

EsoDoom.AotBlocks[0x20584] = function(S)
        -- 0x00020584 LW
        S.R15 = S.mem[(S.R3 + (-312))] or 0
        -- 0x00020588 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x205b8 else S.pc = 0x2058c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20584] = 2

EsoDoom.AotBlocks[0x20588] = function(S)
        -- 0x00020588 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x205b8 else S.pc = 0x2058c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20588] = 1

EsoDoom.AotBlocks[0x2058c] = function(S)
        -- 0x0002058c LH
        do local a = S.R18 + (22); local m = a % 4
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
        -- 0x00020590 LW
        S.R13 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00020594 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00020598 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002059c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000205a0 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000205a4 LW
        S.R10 = S.mem[(S.R15 + (16))] or 0
        -- 0x000205a8 BEQ
        if S.R19 == S.R10 then S.pc = 0x20684 else S.pc = 0x205ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2058c] = 8

EsoDoom.AotBlocks[0x205ac] = function(S)
        -- 0x000205ac LHU
        do local a = S.R18 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x000205b0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x000205b4 BEQ
        if S.R15 == S.R0 then S.pc = 0x205e4 else S.pc = 0x205b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x205ac] = 3

EsoDoom.AotBlocks[0x205b8] = function(S)
        -- 0x000205b8 LW
        S.R14 = S.mem[(S.R19 + (80))] or 0
        -- 0x000205bc ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000205c0 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20560 else S.pc = 0x205c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x205b8] = 3

EsoDoom.AotBlocks[0x205bc] = function(S)
        -- 0x000205bc ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000205c0 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20560 else S.pc = 0x205c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x205bc] = 2

EsoDoom.AotBlocks[0x205c4] = function(S)
        -- 0x000205c4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000205c8 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000205cc LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x000205d0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000205d4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000205d8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000205dc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000205e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x205c4] = 8

EsoDoom.AotBlocks[0x205d0] = function(S)
        -- 0x000205d0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000205d4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000205d8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000205dc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000205e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x205d0] = 5

EsoDoom.AotBlocks[0x205e4] = function(S)
        -- 0x000205e4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000205e8 JAL
        S.R1 = 0x205ec
        S.pc = 0x2050c
        return
end
EsoDoom.AotBlockInsnCounts[0x205e4] = 2

EsoDoom.AotBlocks[0x205ec] = function(S)
        -- 0x000205ec LW
        S.R14 = S.mem[(S.R19 + (80))] or 0
        -- 0x000205f0 JAL
        S.pc = 0x205bc
        return
end
EsoDoom.AotBlockInsnCounts[0x205ec] = 2

EsoDoom.AotBlocks[0x205f4] = function(S)
        -- 0x000205f4 LW
        S.R15 = S.mem[(S.R19 + (84))] or 0
        -- 0x000205f8 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x000205fc ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x00020600 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x00020604 LHU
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
        -- 0x00020608 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002060c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00020610 BEQ
        if S.R15 == S.R0 then S.pc = 0x20658 else S.pc = 0x20614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x205f4] = 8

EsoDoom.AotBlocks[0x20600] = function(S)
        -- 0x00020600 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x00020604 LHU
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
        -- 0x00020608 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002060c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00020610 BEQ
        if S.R15 == S.R0 then S.pc = 0x20658 else S.pc = 0x20614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20600] = 5

EsoDoom.AotBlocks[0x20608] = function(S)
        -- 0x00020608 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002060c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00020610 BEQ
        if S.R15 == S.R0 then S.pc = 0x20658 else S.pc = 0x20614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20608] = 3

EsoDoom.AotBlocks[0x20614] = function(S)
        -- 0x00020614 JAL
        S.R1 = 0x20618
        S.pc = 0x2894c
        return
end
EsoDoom.AotBlockInsnCounts[0x20614] = 1

EsoDoom.AotBlocks[0x20618] = function(S)
        -- 0x00020618 LW
        S.R15 = S.mem[(S.R3 + (-312))] or 0
        -- 0x0002061c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00020620 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20654 else S.pc = 0x20624 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20618] = 3

EsoDoom.AotBlocks[0x20624] = function(S)
        -- 0x00020624 LH
        do local a = S.R8 + (22); local m = a % 4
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
        -- 0x00020628 LW
        S.R13 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0002062c SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00020630 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00020634 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00020638 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0002063c LW
        S.R10 = S.mem[(S.R15 + (16))] or 0
        -- 0x00020640 BEQ
        if S.R19 == S.R10 then S.pc = 0x206a8 else S.pc = 0x20644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20624] = 8

EsoDoom.AotBlocks[0x20644] = function(S)
        -- 0x00020644 LHU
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
        -- 0x00020648 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x0002064c BEQ
        if S.R15 == S.R0 then S.pc = 0x206a0 else S.pc = 0x20650 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20644] = 3

EsoDoom.AotBlocks[0x20650] = function(S)
        -- 0x00020650 JAL
        S.R1 = 0x20654
        S.pc = 0x2050c
        return
end
EsoDoom.AotBlockInsnCounts[0x20650] = 1

EsoDoom.AotBlocks[0x20654] = function(S)
        -- 0x00020654 LW
        S.R14 = S.mem[(S.R19 + (80))] or 0
        -- 0x00020658 ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002065c BGE
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x205c4 else S.pc = 0x20660 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20654] = 3

EsoDoom.AotBlocks[0x20658] = function(S)
        -- 0x00020658 ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002065c BGE
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x205c4 else S.pc = 0x20660 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20658] = 2

EsoDoom.AotBlocks[0x20660] = function(S)
        -- 0x00020660 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00020664 JAL
        S.pc = 0x205f4
        return
end
EsoDoom.AotBlockInsnCounts[0x20660] = 2

EsoDoom.AotBlocks[0x20668] = function(S)
        -- 0x00020668 LW
        S.R14 = S.mem[(S.R10 + (20))] or 0
        -- 0x0002066c BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20530 else S.pc = 0x20670 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20668] = 2

EsoDoom.AotBlocks[0x20670] = function(S)
        -- 0x00020670 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020674 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00020678 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002067c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020680 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20670] = 5

EsoDoom.AotBlocks[0x20684] = function(S)
        -- 0x00020684 LH
        do local a = S.R18 + (24); local m = a % 4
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
        -- 0x00020688 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0002068c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00020690 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00020694 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00020698 LW
        S.R10 = S.mem[(S.R13 + (16))] or 0
        -- 0x0002069c JAL
        S.pc = 0x205ac
        return
end
EsoDoom.AotBlockInsnCounts[0x20684] = 7

EsoDoom.AotBlocks[0x2069c] = function(S)
        -- 0x0002069c JAL
        S.pc = 0x205ac
        return
end
EsoDoom.AotBlockInsnCounts[0x2069c] = 1

EsoDoom.AotBlocks[0x206a0] = function(S)
        -- 0x000206a0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000206a4 JAL
        S.pc = 0x20650
        return
end
EsoDoom.AotBlockInsnCounts[0x206a0] = 2

EsoDoom.AotBlocks[0x206a8] = function(S)
        -- 0x000206a8 LH
        do local a = S.R8 + (24); local m = a % 4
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
        -- 0x000206ac SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000206b0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000206b4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000206b8 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000206bc LW
        S.R10 = S.mem[(S.R13 + (16))] or 0
        -- 0x000206c0 JAL
        S.pc = 0x20644
        return
end
EsoDoom.AotBlockInsnCounts[0x206a8] = 7

EsoDoom.AotBlocks[0x206c4] = function(S)
        -- 0x000206c4 LW
        S.R13 = S.mem[(S.R11 + (52))] or 0
        -- 0x000206c8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000206cc SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x000206d0 LW
        S.R18 = S.mem[(S.R13 + (0))] or 0
        -- 0x000206d4 LW
        S.R15 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x000206d8 LW
        S.R13 = S.mem[(S.R18 + (68))] or 0
        -- 0x000206dc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000206e0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000206e4 SW
        S.mem[(S.R3 + (-448))] = S.R10
        -- 0x000206e8 SW
        S.mem[(S.R3 + (-1384))] = S.R15
        -- 0x000206ec BEQ
        if S.R15 == S.R13 then S.pc = 0x207cc else S.pc = 0x206f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x206c4] = 11

EsoDoom.AotBlocks[0x206f0] = function(S)
        -- 0x000206f0 LW
        S.R14 = S.mem[(S.R18 + (80))] or 0
        -- 0x000206f4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000206f8 SW
        S.mem[(S.R18 + (68))] = S.R15
        -- 0x000206fc SW
        S.mem[(S.R18 + (24))] = S.R10
        -- 0x00020700 SW
        S.mem[(S.R18 + (20))] = S.R13
        -- 0x00020704 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20798 else S.pc = 0x20708 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x206f0] = 6

EsoDoom.AotBlocks[0x20708] = function(S)
        -- 0x00020708 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002070c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00020710 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00020714 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00020718 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002071c LW
        S.R15 = S.mem[(S.R18 + (84))] or 0
        -- 0x00020720 SLLI
        S.R13 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00020724 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00020728 LW
        S.R9 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002072c LHU
        do local a = S.R9 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00020730 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020734 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00020738 BEQ
        if S.R15 == S.R0 then S.pc = 0x20780 else S.pc = 0x2073c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20708] = 13

EsoDoom.AotBlocks[0x2071c] = function(S)
        -- 0x0002071c LW
        S.R15 = S.mem[(S.R18 + (84))] or 0
        -- 0x00020720 SLLI
        S.R13 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00020724 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00020728 LW
        S.R9 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002072c LHU
        do local a = S.R9 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00020730 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020734 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00020738 BEQ
        if S.R15 == S.R0 then S.pc = 0x20780 else S.pc = 0x2073c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2071c] = 8

EsoDoom.AotBlocks[0x2072c] = function(S)
        -- 0x0002072c LHU
        do local a = S.R9 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00020730 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020734 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00020738 BEQ
        if S.R15 == S.R0 then S.pc = 0x20780 else S.pc = 0x2073c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2072c] = 4

EsoDoom.AotBlocks[0x2073c] = function(S)
        -- 0x0002073c JAL
        S.R1 = 0x20740
        S.pc = 0x2894c
        return
end
EsoDoom.AotBlockInsnCounts[0x2073c] = 1

EsoDoom.AotBlocks[0x20740] = function(S)
        -- 0x00020740 LW
        S.R15 = S.mem[(S.R3 + (-312))] or 0
        -- 0x00020744 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00020748 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2077c else S.pc = 0x2074c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20740] = 3

EsoDoom.AotBlocks[0x2074c] = function(S)
        -- 0x0002074c LH
        do local a = S.R9 + (22); local m = a % 4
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
        -- 0x00020750 LW
        S.R13 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00020754 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00020758 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002075c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00020760 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00020764 LW
        S.R10 = S.mem[(S.R15 + (16))] or 0
        -- 0x00020768 BEQ
        if S.R18 == S.R10 then S.pc = 0x207b0 else S.pc = 0x2076c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2074c] = 8

EsoDoom.AotBlocks[0x2076c] = function(S)
        -- 0x0002076c LHU
        do local a = S.R9 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00020770 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x00020774 BEQ
        if S.R15 == S.R0 then S.pc = 0x207a8 else S.pc = 0x20778 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2076c] = 3

EsoDoom.AotBlocks[0x20778] = function(S)
        -- 0x00020778 JAL
        S.R1 = 0x2077c
        S.pc = 0x2050c
        return
end
EsoDoom.AotBlockInsnCounts[0x20778] = 1

EsoDoom.AotBlocks[0x2077c] = function(S)
        -- 0x0002077c LW
        S.R14 = S.mem[(S.R18 + (80))] or 0
        -- 0x00020780 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00020784 BLT
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2071c else S.pc = 0x20788 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2077c] = 3

EsoDoom.AotBlocks[0x20780] = function(S)
        -- 0x00020780 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00020784 BLT
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2071c else S.pc = 0x20788 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20780] = 2

EsoDoom.AotBlocks[0x20788] = function(S)
        -- 0x00020788 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002078c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00020790 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00020794 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00020798 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002079c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000207a0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000207a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20788] = 8

EsoDoom.AotBlocks[0x20798] = function(S)
        -- 0x00020798 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002079c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000207a0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000207a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20798] = 4

EsoDoom.AotBlocks[0x207a8] = function(S)
        -- 0x000207a8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000207ac JAL
        S.pc = 0x20778
        return
end
EsoDoom.AotBlockInsnCounts[0x207a8] = 2

EsoDoom.AotBlocks[0x207b0] = function(S)
        -- 0x000207b0 LH
        do local a = S.R9 + (24); local m = a % 4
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
        -- 0x000207b4 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000207b8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000207bc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000207c0 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000207c4 LW
        S.R10 = S.mem[(S.R13 + (16))] or 0
        -- 0x000207c8 JAL
        S.pc = 0x2076c
        return
end
EsoDoom.AotBlockInsnCounts[0x207b0] = 7

EsoDoom.AotBlocks[0x207cc] = function(S)
        -- 0x000207cc LW
        S.R13 = S.mem[(S.R18 + (20))] or 0
        -- 0x000207d0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000207d4 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x206f0 else S.pc = 0x207d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x207cc] = 3

EsoDoom.AotBlocks[0x207d8] = function(S)
        -- 0x000207d8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000207dc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000207e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000207e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x207d8] = 4

EsoDoom.AotBlocks[0x207e8] = function(S)
        -- 0x000207e8 LW
        S.R11 = S.mem[(S.R10 + (120))] or 0
        -- 0x000207ec ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000207f0 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000207f4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000207f8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000207fc JAL
        S.R1 = 0x20800
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x207e8] = 6

EsoDoom.AotBlocks[0x207f4] = function(S)
        -- 0x000207f4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000207f8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000207fc JAL
        S.R1 = 0x20800
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x207f4] = 3

EsoDoom.AotBlocks[0x20800] = function(S)
        -- 0x00020800 BEQ
        if S.R10 == S.R0 then S.pc = 0x2089c else S.pc = 0x20804 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20800] = 1

EsoDoom.AotBlocks[0x20804] = function(S)
        -- 0x00020804 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00020808 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x0002080c BNE
        if S.R14 ~= S.R0 then S.pc = 0x208b0 else S.pc = 0x20810 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20804] = 3

EsoDoom.AotBlocks[0x20810] = function(S)
        -- 0x00020810 LW
        S.R15 = S.mem[(S.R8 + (124))] or 0
        -- 0x00020814 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2089c else S.pc = 0x20818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20810] = 2

EsoDoom.AotBlocks[0x20818] = function(S)
        -- 0x00020818 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002081c LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00020820 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00020824 LW
        S.R14 = S.mem[(S.R15 + (16))] or 0
        -- 0x00020828 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002082c SUB
        S.R11 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00020830 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00020834 JAL
        S.R1 = 0x20838
        S.pc = 0x28540
        return
end
EsoDoom.AotBlockInsnCounts[0x20818] = 8

EsoDoom.AotBlocks[0x20838] = function(S)
        -- 0x00020838 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x0002083c LW
        S.R15 = S.mem[(S.R15 + (40))] or 0
        -- 0x00020840 BEQ
        if S.R15 == S.R0 then S.pc = 0x208cc else S.pc = 0x20844 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20838] = 3

EsoDoom.AotBlocks[0x20844] = function(S)
        -- 0x00020844 LUI
        S.R15 = 0xffc00000
        -- 0x00020848 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0002084c LW
        S.R15 = S.mem[(S.R8 + (88))] or 0
        -- 0x00020850 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00020854 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00020858 BEQ
        if S.R15 == S.R14 then S.pc = 0x20894 else S.pc = 0x2085c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20844] = 6

EsoDoom.AotBlocks[0x2084c] = function(S)
        -- 0x0002084c LW
        S.R15 = S.mem[(S.R8 + (88))] or 0
        -- 0x00020850 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00020854 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00020858 BEQ
        if S.R15 == S.R14 then S.pc = 0x20894 else S.pc = 0x2085c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2084c] = 4

EsoDoom.AotBlocks[0x2085c] = function(S)
        -- 0x0002085c ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00020860 BEQ
        if S.R15 == S.R14 then S.pc = 0x208f4 else S.pc = 0x20864 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2085c] = 2

EsoDoom.AotBlocks[0x20864] = function(S)
        -- 0x00020864 ADDI
        S.R14 = BitAnd((S.R0 + (21)), 0xFFFFFFFF)
        -- 0x00020868 BNE
        if S.R15 ~= S.R14 then S.pc = 0x208d8 else S.pc = 0x2086c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20864] = 2

EsoDoom.AotBlocks[0x2086c] = function(S)
        -- 0x0002086c SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 17), 0xFFFFFFFF)
        -- 0x00020870 ADDI
        S.R15 = BitAnd((S.R0 + (160)), 0xFFFFFFFF)
        -- 0x00020874 BLT
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x208ec else S.pc = 0x20878 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2086c] = 3

EsoDoom.AotBlocks[0x20878] = function(S)
        -- 0x00020878 JAL
        S.R1 = 0x2087c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x20878] = 1

EsoDoom.AotBlocks[0x2087c] = function(S)
        -- 0x0002087c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00020880 SLT
        do local a = S.R10; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x00020884 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00020888 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x0002088c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00020890 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2087c] = 6

EsoDoom.AotBlocks[0x20894] = function(S)
        -- 0x00020894 ADDI
        S.R15 = BitAnd((S.R0 + (896)), 0xFFFFFFFF)
        -- 0x00020898 BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x208e4 else S.pc = 0x2089c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20894] = 2

EsoDoom.AotBlocks[0x2089c] = function(S)
        -- 0x0002089c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000208a0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000208a4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000208a8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000208ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2089c] = 5

EsoDoom.AotBlocks[0x208b0] = function(S)
        -- 0x000208b0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffbf)
        -- 0x000208b4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000208b8 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x000208bc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000208c0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000208c4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000208c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x208b0] = 7

EsoDoom.AotBlocks[0x208cc] = function(S)
        -- 0x000208cc LUI
        S.R15 = 0xff400000
        -- 0x000208d0 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x000208d4 JAL
        S.pc = 0x2084c
        return
end
EsoDoom.AotBlockInsnCounts[0x208cc] = 3

EsoDoom.AotBlocks[0x208d8] = function(S)
        -- 0x000208d8 ADDI
        S.R14 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x000208dc BNE
        if S.R15 ~= S.R14 then S.pc = 0x20900 else S.pc = 0x208e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x208d8] = 2

EsoDoom.AotBlocks[0x208e0] = function(S)
        -- 0x000208e0 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 17), 0xFFFFFFFF)
        -- 0x000208e4 ADDI
        S.R15 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000208e8 BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20878 else S.pc = 0x208ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x208e0] = 3

EsoDoom.AotBlocks[0x208e4] = function(S)
        -- 0x000208e4 ADDI
        S.R15 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000208e8 BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20878 else S.pc = 0x208ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x208e4] = 2

EsoDoom.AotBlocks[0x208ec] = function(S)
        -- 0x000208ec ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000208f0 JAL
        S.pc = 0x20878
        return
end
EsoDoom.AotBlockInsnCounts[0x208ec] = 2

EsoDoom.AotBlocks[0x208f4] = function(S)
        -- 0x000208f4 ADDI
        S.R15 = BitAnd((S.R0 + (195)), 0xFFFFFFFF)
        -- 0x000208f8 BLT
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x208e0 else S.pc = 0x208fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x208f4] = 2

EsoDoom.AotBlocks[0x208fc] = function(S)
        -- 0x000208fc JAL
        S.pc = 0x2089c
        return
end
EsoDoom.AotBlockInsnCounts[0x208fc] = 1

EsoDoom.AotBlocks[0x20900] = function(S)
        -- 0x00020900 ADDI
        S.R14 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x00020904 BEQ
        if S.R15 == S.R14 then S.pc = 0x208e0 else S.pc = 0x20908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20900] = 2

EsoDoom.AotBlocks[0x20908] = function(S)
        -- 0x00020908 JAL
        S.pc = 0x208e4
        return
end
EsoDoom.AotBlockInsnCounts[0x20908] = 1

EsoDoom.AotBlocks[0x2090c] = function(S)
        -- 0x0002090c LW
        S.R15 = S.mem[(S.R10 + (112))] or 0
        -- 0x00020910 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00020914 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00020918 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002091c ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020920 BEQ
        if S.R15 == S.R14 then S.pc = 0x20a80 else S.pc = 0x20924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2090c] = 6

EsoDoom.AotBlocks[0x20924] = function(S)
        -- 0x00020924 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00020928 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0002092c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00020930 BLTU
        if S.R14 < S.R15 then S.pc = 0x20a98 else S.pc = 0x20934 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20924] = 4

EsoDoom.AotBlocks[0x20934] = function(S)
        -- 0x00020934 LW
        S.R12 = S.mem[(S.R8 + (92))] or 0
        -- 0x00020938 LUI
        S.R13 = 0x490000
        -- 0x0002093c LUI
        S.R14 = 0x490000
        -- 0x00020940 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00020944 ADDI
        S.R14 = BitAnd((S.R14 + (-672)), 0xFFFFFFFF)
        -- 0x00020948 ADDI
        S.R13 = BitAnd((S.R13 + (-704)), 0xFFFFFFFF)
        -- 0x0002094c ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00020950 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00020954 LW
        S.R14 = S.mem[(S.R13 + (0))] or 0
        -- 0x00020958 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002095c LW
        S.R15 = S.mem[(S.R12 + (60))] or 0
        -- 0x00020960 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x00020964 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x00020968 MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002096c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020970 MUL
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00020974 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00020978 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0002097c JAL
        S.R1 = 0x20980
        S.pc = 0x27d68
        return
end
EsoDoom.AotBlockInsnCounts[0x20934] = 19

EsoDoom.AotBlocks[0x20980] = function(S)
        -- 0x00020980 LW
        S.R14 = S.mem[(S.R8 + (104))] or 0
        -- 0x00020984 LUI
        S.R15 = 0x4000
        -- 0x00020988 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002098c AND
        S.R15 = EsoDoom.BitAnd(S.R14, S.R15)
        -- 0x00020990 BNE
        if S.R10 ~= S.R0 then S.pc = 0x209e0 else S.pc = 0x20994 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20980] = 5

EsoDoom.AotBlocks[0x20994] = function(S)
        -- 0x00020994 BEQ
        if S.R15 == S.R0 then S.pc = 0x20a00 else S.pc = 0x20998 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20994] = 1

EsoDoom.AotBlocks[0x20998] = function(S)
        -- 0x00020998 LW
        S.R15 = S.mem[(S.R3 + (-344))] or 0
        -- 0x0002099c BEQ
        if S.R15 == S.R0 then S.pc = 0x20a00 else S.pc = 0x209a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20998] = 2

EsoDoom.AotBlocks[0x209a0] = function(S)
        -- 0x000209a0 LW
        S.R13 = S.mem[(S.R3 + (-348))] or 0
        -- 0x000209a4 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x000209a8 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20aac else S.pc = 0x209ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x209a0] = 3

EsoDoom.AotBlocks[0x209ac] = function(S)
        -- 0x000209ac LUI
        S.R13 = 0xfffc0000
        -- 0x000209b0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000209b4 LUI
        S.R13 = 0x200000
        -- 0x000209b8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000209bc SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x000209c0 SW
        S.mem[(S.R8 + (104))] = S.R14
        -- 0x000209c4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000209c8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000209cc ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000209d0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000209d4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000209d8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000209dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x209ac] = 13

EsoDoom.AotBlocks[0x209b4] = function(S)
        -- 0x000209b4 LUI
        S.R13 = 0x200000
        -- 0x000209b8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000209bc SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x000209c0 SW
        S.mem[(S.R8 + (104))] = S.R14
        -- 0x000209c4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000209c8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000209cc ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000209d0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000209d4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000209d8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000209dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x209b4] = 11

EsoDoom.AotBlocks[0x209c4] = function(S)
        -- 0x000209c4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000209c8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000209cc ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000209d0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000209d4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000209d8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000209dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x209c4] = 7

EsoDoom.AotBlocks[0x209e0] = function(S)
        -- 0x000209e0 LUI
        S.R13 = 0xffe00000
        -- 0x000209e4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000209e8 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x000209ec SW
        S.mem[(S.R8 + (104))] = S.R14
        -- 0x000209f0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x209c4 else S.pc = 0x209f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x209e0] = 5

EsoDoom.AotBlocks[0x209f4] = function(S)
        -- 0x000209f4 LW
        S.R15 = S.mem[(S.R8 + (56))] or 0
        -- 0x000209f8 SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x000209fc JAL
        S.pc = 0x209c4
        return
end
EsoDoom.AotBlockInsnCounts[0x209f4] = 3

EsoDoom.AotBlocks[0x20a00] = function(S)
        -- 0x00020a00 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00020a04 LW
        S.R15 = S.mem[(S.R3 + (-364))] or 0
        -- 0x00020a08 BEQ
        if S.R15 == S.R0 then S.pc = 0x20a78 else S.pc = 0x20a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20a00] = 3

EsoDoom.AotBlocks[0x20a0c] = function(S)
        -- 0x00020a0c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00020a10 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00020a14 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020a18 LUI
        S.R14 = 0x499000
        -- 0x00020a1c SW
        S.mem[(S.R3 + (-364))] = S.R15
        -- 0x00020a20 SW
        S.mem[(S.R8 + (112))] = S.R13
        -- 0x00020a24 ADDI
        S.R19 = BitAnd((S.R14 + (-684)), 0xFFFFFFFF)
        -- 0x00020a28 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00020a2c ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00020a30 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00020a34 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020a38 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020a3c JAL
        S.R1 = 0x20a40
        S.pc = 0x373c8
        return
end
EsoDoom.AotBlockInsnCounts[0x20a0c] = 13

EsoDoom.AotBlocks[0x20a28] = function(S)
        -- 0x00020a28 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00020a2c ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00020a30 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00020a34 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020a38 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020a3c JAL
        S.R1 = 0x20a40
        S.pc = 0x373c8
        return
end
EsoDoom.AotBlockInsnCounts[0x20a28] = 6

EsoDoom.AotBlocks[0x20a40] = function(S)
        -- 0x00020a40 LW
        S.R14 = S.mem[(S.R3 + (-364))] or 0
        -- 0x00020a44 SLTU
        S.R10 = (S.R0 < S.R10) and 1 or 0
        -- 0x00020a48 OR
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x00020a4c ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00020a50 SW
        S.mem[(S.R3 + (-364))] = S.R15
        -- 0x00020a54 BNE
        if S.R14 ~= S.R0 then S.pc = 0x20a28 else S.pc = 0x20a58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20a40] = 6

EsoDoom.AotBlocks[0x20a58] = function(S)
        -- 0x00020a58 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00020a5c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020a60 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00020a64 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00020a68 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020a6c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00020a70 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020a74 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20a58] = 8

EsoDoom.AotBlocks[0x20a78] = function(S)
        -- 0x00020a78 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00020a7c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00020a80 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020a84 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020a88 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020a8c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00020a90 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020a94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20a78] = 8

EsoDoom.AotBlocks[0x20a80] = function(S)
        -- 0x00020a80 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020a84 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020a88 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020a8c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00020a90 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020a94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20a80] = 6

EsoDoom.AotBlocks[0x20a98] = function(S)
        -- 0x00020a98 LUI
        S.R10 = 0x69000
        -- 0x00020a9c ADDI
        S.R10 = BitAnd((S.R10 + (484)), 0xFFFFFFFF)
        -- 0x00020aa0 JAL
        S.R1 = 0x20aa4
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x20a98] = 3

EsoDoom.AotBlocks[0x20aa4] = function(S)
        -- 0x00020aa4 LW
        S.R15 = S.mem[(S.R8 + (112))] or 0
        -- 0x00020aa8 JAL
        S.pc = 0x20934
        return
end
EsoDoom.AotBlockInsnCounts[0x20aa4] = 2

EsoDoom.AotBlocks[0x20aac] = function(S)
        -- 0x00020aac LUI
        S.R13 = 0x40000
        -- 0x00020ab0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00020ab4 JAL
        S.pc = 0x209b4
        return
end
EsoDoom.AotBlockInsnCounts[0x20aac] = 3

EsoDoom.AotBlocks[0x20ab8] = function(S)
        -- 0x00020ab8 LW
        S.R14 = S.mem[(S.R10 + (120))] or 0
        -- 0x00020abc ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00020ac0 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00020ac4 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00020ac8 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00020acc SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00020ad0 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00020ad4 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00020ad8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00020adc BEQ
        if S.R14 == S.R0 then S.pc = 0x20ecc else S.pc = 0x20ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ab8] = 10

EsoDoom.AotBlocks[0x20ae0] = function(S)
        -- 0x00020ae0 LW
        S.R9 = S.mem[(S.R8 + (112))] or 0
        -- 0x00020ae4 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x00020ae8 LW
        S.R12 = S.mem[(S.R8 + (12))] or 0
        -- 0x00020aec LW
        S.R14 = S.mem[(S.R14 + (16))] or 0
        -- 0x00020af0 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00020af4 LUI
        S.R13 = 0x490000
        -- 0x00020af8 SLLI
        S.R10 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00020afc ADDI
        S.R13 = BitAnd((S.R13 + (-624)), 0xFFFFFFFF)
        -- 0x00020b00 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00020b04 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00020b08 LUI
        S.R12 = 0xa0000
        -- 0x00020b0c LW
        S.R18 = S.mem[(S.R13 + (0))] or 0
        -- 0x00020b10 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00020b14 LUI
        S.R13 = 0xfff60000
        -- 0x00020b18 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20c24 else S.pc = 0x20b1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ae0] = 15

EsoDoom.AotBlocks[0x20afc] = function(S)
        -- 0x00020afc ADDI
        S.R13 = BitAnd((S.R13 + (-624)), 0xFFFFFFFF)
        -- 0x00020b00 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00020b04 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00020b08 LUI
        S.R12 = 0xa0000
        -- 0x00020b0c LW
        S.R18 = S.mem[(S.R13 + (0))] or 0
        -- 0x00020b10 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00020b14 LUI
        S.R13 = 0xfff60000
        -- 0x00020b18 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20c24 else S.pc = 0x20b1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20afc] = 8

EsoDoom.AotBlocks[0x20b1c] = function(S)
        -- 0x00020b1c ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020b20 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20c30 else S.pc = 0x20b24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20b1c] = 2

EsoDoom.AotBlocks[0x20b24] = function(S)
        -- 0x00020b24 ADDI
        S.R20 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00020b28 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 30), 0xFFFFFFFF)
        -- 0x00020b2c SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = (a < b) and 1 or 0 end
        -- 0x00020b30 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x2)
        -- 0x00020b34 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00020b38 LUI
        S.R12 = 0x490000
        -- 0x00020b3c SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00020b40 ADDI
        S.R12 = BitAnd((S.R12 + (-640)), 0xFFFFFFFF)
        -- 0x00020b44 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00020b48 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00020b4c SW
        S.mem[(S.R8 + (112))] = S.R13
        -- 0x00020b50 BEQ
        if S.R13 == S.R18 then S.pc = 0x20b70 else S.pc = 0x20b54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20b24] = 12

EsoDoom.AotBlocks[0x20b28] = function(S)
        -- 0x00020b28 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 30), 0xFFFFFFFF)
        -- 0x00020b2c SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = (a < b) and 1 or 0 end
        -- 0x00020b30 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x2)
        -- 0x00020b34 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00020b38 LUI
        S.R12 = 0x490000
        -- 0x00020b3c SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00020b40 ADDI
        S.R12 = BitAnd((S.R12 + (-640)), 0xFFFFFFFF)
        -- 0x00020b44 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00020b48 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00020b4c SW
        S.mem[(S.R8 + (112))] = S.R13
        -- 0x00020b50 BEQ
        if S.R13 == S.R18 then S.pc = 0x20b70 else S.pc = 0x20b54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20b28] = 11

EsoDoom.AotBlocks[0x20b54] = function(S)
        -- 0x00020b54 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020b58 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00020b5c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00020b60 JAL
        S.R1 = 0x20b64
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20b54] = 4

EsoDoom.AotBlocks[0x20b64] = function(S)
        -- 0x00020b64 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00020b68 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00020b6c BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20b70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20b64] = 3

EsoDoom.AotBlocks[0x20b70] = function(S)
        -- 0x00020b70 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00020b74 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00020b78 JAL
        S.R1 = 0x20b7c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x20b70] = 3

EsoDoom.AotBlocks[0x20b7c] = function(S)
        -- 0x00020b7c ADDI
        S.R13 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00020b80 BGE
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20c80 else S.pc = 0x20b84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20b7c] = 2

EsoDoom.AotBlocks[0x20b84] = function(S)
        -- 0x00020b84 BEQ
        if S.R18 == S.R20 then S.pc = 0x20ba4 else S.pc = 0x20b88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20b84] = 1

EsoDoom.AotBlocks[0x20b88] = function(S)
        -- 0x00020b88 BEQ
        if S.R18 == S.R19 then S.pc = 0x20c6c else S.pc = 0x20b8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20b88] = 1

EsoDoom.AotBlocks[0x20b8c] = function(S)
        -- 0x00020b8c SW
        S.mem[(S.R8 + (112))] = S.R20
        -- 0x00020b90 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020b94 JAL
        S.R1 = 0x20b98
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20b8c] = 3

EsoDoom.AotBlocks[0x20b98] = function(S)
        -- 0x00020b98 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20b9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20b98] = 1

EsoDoom.AotBlocks[0x20b9c] = function(S)
        -- 0x00020b9c ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020ba0 BEQ
        if S.R19 == S.R15 then S.pc = 0x20bb4 else S.pc = 0x20ba4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20b9c] = 2

EsoDoom.AotBlocks[0x20ba4] = function(S)
        -- 0x00020ba4 SW
        S.mem[(S.R8 + (112))] = S.R19
        -- 0x00020ba8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020bac JAL
        S.R1 = 0x20bb0
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20ba4] = 3

EsoDoom.AotBlocks[0x20bb0] = function(S)
        -- 0x00020bb0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20bb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20bb0] = 1

EsoDoom.AotBlocks[0x20bb4] = function(S)
        -- 0x00020bb4 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020bb8 BEQ
        if S.R9 == S.R15 then S.pc = 0x20bcc else S.pc = 0x20bbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x20bb4] = 2

EsoDoom.AotBlocks[0x20bbc] = function(S)
        -- 0x00020bbc SW
        S.mem[(S.R8 + (112))] = S.R9
        -- 0x00020bc0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020bc4 JAL
        S.R1 = 0x20bc8
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20bbc] = 3

EsoDoom.AotBlocks[0x20bc8] = function(S)
        -- 0x00020bc8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20bcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x20bc8] = 1

EsoDoom.AotBlocks[0x20bcc] = function(S)
        -- 0x00020bcc JAL
        S.R1 = 0x20bd0
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x20bcc] = 1

EsoDoom.AotBlocks[0x20bd0] = function(S)
        -- 0x00020bd0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x00020bd4 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00020bd8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20ccc else S.pc = 0x20bdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x20bd0] = 3

EsoDoom.AotBlocks[0x20bdc] = function(S)
        -- 0x00020bdc ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00020be0 BNE
        if S.R18 ~= S.R15 then S.pc = 0x20e34 else S.pc = 0x20be4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20bdc] = 2

EsoDoom.AotBlocks[0x20be4] = function(S)
        -- 0x00020be4 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00020be8 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020bec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020bf0 JAL
        S.R1 = 0x20bf4
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20be4] = 4

EsoDoom.AotBlocks[0x20bf4] = function(S)
        -- 0x00020bf4 BEQ
        if S.R10 == S.R0 then S.pc = 0x20f38 else S.pc = 0x20bf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20bf4] = 1

EsoDoom.AotBlocks[0x20bf8] = function(S)
        -- 0x00020bf8 JAL
        S.R1 = 0x20bfc
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x20bf8] = 1

EsoDoom.AotBlocks[0x20bfc] = function(S)
        -- 0x00020bfc ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xf)
        -- 0x00020c00 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00020c04 SW
        S.mem[(S.R8 + (116))] = S.R10
        -- 0x00020c08 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00020c0c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00020c10 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00020c14 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020c18 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00020c1c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00020c20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20bfc] = 10

EsoDoom.AotBlocks[0x20c00] = function(S)
        -- 0x00020c00 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00020c04 SW
        S.mem[(S.R8 + (116))] = S.R10
        -- 0x00020c08 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00020c0c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00020c10 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00020c14 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020c18 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00020c1c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00020c20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c00] = 9

EsoDoom.AotBlocks[0x20c20] = function(S)
        -- 0x00020c20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c20] = 1

EsoDoom.AotBlocks[0x20c24] = function(S)
        -- 0x00020c24 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20c54 else S.pc = 0x20c28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c24] = 1

EsoDoom.AotBlocks[0x20c28] = function(S)
        -- 0x00020c28 ADDI
        S.R19 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00020c2c BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20b24 else S.pc = 0x20c30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c28] = 2

EsoDoom.AotBlocks[0x20c30] = function(S)
        -- 0x00020c30 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20d54 else S.pc = 0x20c34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c30] = 1

EsoDoom.AotBlocks[0x20c34] = function(S)
        -- 0x00020c34 JAL
        S.R1 = 0x20c38
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x20c34] = 1

EsoDoom.AotBlocks[0x20c38] = function(S)
        -- 0x00020c38 ADDI
        S.R15 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00020c3c BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20ee0 else S.pc = 0x20c40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c38] = 2

EsoDoom.AotBlocks[0x20c40] = function(S)
        -- 0x00020c40 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020c44 BEQ
        if S.R18 == S.R19 then S.pc = 0x20eec else S.pc = 0x20c48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c40] = 2

EsoDoom.AotBlocks[0x20c48] = function(S)
        -- 0x00020c48 BNE
        if S.R18 ~= S.R15 then S.pc = 0x20ba4 else S.pc = 0x20c4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c48] = 1

EsoDoom.AotBlocks[0x20c4c] = function(S)
        -- 0x00020c4c ADDI
        S.R20 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00020c50 JAL
        S.pc = 0x20c6c
        return
end
EsoDoom.AotBlockInsnCounts[0x20c4c] = 2

EsoDoom.AotBlocks[0x20c54] = function(S)
        -- 0x00020c54 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20d5c else S.pc = 0x20c58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c54] = 1

EsoDoom.AotBlocks[0x20c58] = function(S)
        -- 0x00020c58 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20ef4 else S.pc = 0x20c5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c58] = 1

EsoDoom.AotBlocks[0x20c5c] = function(S)
        -- 0x00020c5c ADDI
        S.R20 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00020c60 JAL
        S.R1 = 0x20c64
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x20c5c] = 2

EsoDoom.AotBlocks[0x20c60] = function(S)
        -- 0x00020c60 JAL
        S.R1 = 0x20c64
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x20c60] = 1

EsoDoom.AotBlocks[0x20c64] = function(S)
        -- 0x00020c64 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020c68 BEQ
        if S.R20 == S.R18 then S.pc = 0x20d6c else S.pc = 0x20c6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c64] = 2

EsoDoom.AotBlocks[0x20c6c] = function(S)
        -- 0x00020c6c SW
        S.mem[(S.R8 + (112))] = S.R20
        -- 0x00020c70 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020c74 JAL
        S.R1 = 0x20c78
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20c6c] = 3

EsoDoom.AotBlocks[0x20c78] = function(S)
        -- 0x00020c78 BEQ
        if S.R10 == S.R0 then S.pc = 0x20bb4 else S.pc = 0x20c7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c78] = 1

EsoDoom.AotBlocks[0x20c7c] = function(S)
        -- 0x00020c7c JAL
        S.pc = 0x20bf8
        return
end
EsoDoom.AotBlockInsnCounts[0x20c7c] = 1

EsoDoom.AotBlocks[0x20c80] = function(S)
        -- 0x00020c80 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00020c84 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00020c88 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20e08 else S.pc = 0x20c8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c80] = 3

EsoDoom.AotBlocks[0x20c8c] = function(S)
        -- 0x00020c8c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20e10 else S.pc = 0x20c90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c8c] = 1

EsoDoom.AotBlocks[0x20c90] = function(S)
        -- 0x00020c90 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20d64 else S.pc = 0x20c94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c90] = 1

EsoDoom.AotBlocks[0x20c94] = function(S)
        -- 0x00020c94 BEQ
        if S.R18 == S.R19 then S.pc = 0x20fd0 else S.pc = 0x20c98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c94] = 1

EsoDoom.AotBlocks[0x20c98] = function(S)
        -- 0x00020c98 ADDI
        S.R15 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00020c9c ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00020ca0 ADDI
        S.R20 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00020ca4 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020ca8 BEQ
        if S.R18 == S.R19 then S.pc = 0x20cb4 else S.pc = 0x20cac end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c98] = 5

EsoDoom.AotBlocks[0x20ca4] = function(S)
        -- 0x00020ca4 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020ca8 BEQ
        if S.R18 == S.R19 then S.pc = 0x20cb4 else S.pc = 0x20cac end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ca4] = 2

EsoDoom.AotBlocks[0x20cac] = function(S)
        -- 0x00020cac BNE
        if S.R20 ~= S.R15 then S.pc = 0x20b8c else S.pc = 0x20cb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20cac] = 1

EsoDoom.AotBlocks[0x20cb0] = function(S)
        -- 0x00020cb0 JAL
        S.pc = 0x20b9c
        return
end
EsoDoom.AotBlockInsnCounts[0x20cb0] = 1

EsoDoom.AotBlocks[0x20cb4] = function(S)
        -- 0x00020cb4 BNE
        if S.R20 ~= S.R15 then S.pc = 0x20c6c else S.pc = 0x20cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20cb4] = 1

EsoDoom.AotBlocks[0x20cb8] = function(S)
        -- 0x00020cb8 BNE
        if S.R9 ~= S.R20 then S.pc = 0x20bbc else S.pc = 0x20cbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x20cb8] = 1

EsoDoom.AotBlocks[0x20cbc] = function(S)
        -- 0x00020cbc JAL
        S.R1 = 0x20cc0
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x20cbc] = 1

EsoDoom.AotBlocks[0x20cc0] = function(S)
        -- 0x00020cc0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x00020cc4 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00020cc8 BEQ
        if S.R15 == S.R0 then S.pc = 0x20e34 else S.pc = 0x20ccc end
        return
end
EsoDoom.AotBlockInsnCounts[0x20cc0] = 3

EsoDoom.AotBlocks[0x20ccc] = function(S)
        -- 0x00020ccc BNE
        if S.R9 ~= S.R0 then S.pc = 0x20d80 else S.pc = 0x20cd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ccc] = 1

EsoDoom.AotBlocks[0x20cd0] = function(S)
        -- 0x00020cd0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00020cd4 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020cd8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020cdc JAL
        S.R1 = 0x20ce0
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20cd0] = 4

EsoDoom.AotBlocks[0x20ce0] = function(S)
        -- 0x00020ce0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20ce4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ce0] = 1

EsoDoom.AotBlocks[0x20ce4] = function(S)
        -- 0x00020ce4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00020ce8 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020cec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020cf0 JAL
        S.R1 = 0x20cf4
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20ce4] = 4

EsoDoom.AotBlocks[0x20cf4] = function(S)
        -- 0x00020cf4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20cf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20cf4] = 1

EsoDoom.AotBlocks[0x20cf8] = function(S)
        -- 0x00020cf8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00020cfc SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020d00 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020d04 JAL
        S.R1 = 0x20d08
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20cf8] = 4

EsoDoom.AotBlocks[0x20d08] = function(S)
        -- 0x00020d08 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20d0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d08] = 1

EsoDoom.AotBlocks[0x20d0c] = function(S)
        -- 0x00020d0c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00020d10 BNE
        if S.R9 ~= S.R15 then S.pc = 0x20dc0 else S.pc = 0x20d14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d0c] = 2

EsoDoom.AotBlocks[0x20d14] = function(S)
        -- 0x00020d14 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00020d18 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020d1c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020d20 JAL
        S.R1 = 0x20d24
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20d14] = 4

EsoDoom.AotBlocks[0x20d24] = function(S)
        -- 0x00020d24 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20d28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d24] = 1

EsoDoom.AotBlocks[0x20d28] = function(S)
        -- 0x00020d28 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00020d2c SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020d30 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020d34 JAL
        S.R1 = 0x20d38
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20d28] = 4

EsoDoom.AotBlocks[0x20d38] = function(S)
        -- 0x00020d38 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20d3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d38] = 1

EsoDoom.AotBlocks[0x20d3c] = function(S)
        -- 0x00020d3c ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00020d40 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020d44 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020d48 JAL
        S.R1 = 0x20d4c
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20d3c] = 4

EsoDoom.AotBlocks[0x20d4c] = function(S)
        -- 0x00020d4c BEQ
        if S.R10 == S.R0 then S.pc = 0x20fa0 else S.pc = 0x20d50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d4c] = 1

EsoDoom.AotBlocks[0x20d50] = function(S)
        -- 0x00020d50 JAL
        S.pc = 0x20bf8
        return
end
EsoDoom.AotBlockInsnCounts[0x20d50] = 1

EsoDoom.AotBlocks[0x20d54] = function(S)
        -- 0x00020d54 ADDI
        S.R20 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00020d58 JAL
        S.pc = 0x20b28
        return
end
EsoDoom.AotBlockInsnCounts[0x20d54] = 2

EsoDoom.AotBlocks[0x20d5c] = function(S)
        -- 0x00020d5c ADDI
        S.R20 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00020d60 JAL
        S.pc = 0x20c60
        return
end
EsoDoom.AotBlockInsnCounts[0x20d5c] = 2

EsoDoom.AotBlocks[0x20d64] = function(S)
        -- 0x00020d64 BNE
        if S.R18 ~= S.R20 then S.pc = 0x20ca4 else S.pc = 0x20d68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d64] = 1

EsoDoom.AotBlocks[0x20d68] = function(S)
        -- 0x00020d68 JAL
        S.pc = 0x20b9c
        return
end
EsoDoom.AotBlockInsnCounts[0x20d68] = 1

EsoDoom.AotBlocks[0x20d6c] = function(S)
        -- 0x00020d6c BNE
        if S.R9 ~= S.R15 then S.pc = 0x20bbc else S.pc = 0x20d70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d6c] = 1

EsoDoom.AotBlocks[0x20d70] = function(S)
        -- 0x00020d70 JAL
        S.R1 = 0x20d74
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x20d70] = 1

EsoDoom.AotBlocks[0x20d74] = function(S)
        -- 0x00020d74 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x00020d78 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00020d7c BEQ
        if S.R15 == S.R0 then S.pc = 0x20e34 else S.pc = 0x20d80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d74] = 3

EsoDoom.AotBlocks[0x20d80] = function(S)
        -- 0x00020d80 SW
        S.mem[(S.R8 + (112))] = S.R0
        -- 0x00020d84 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020d88 JAL
        S.R1 = 0x20d8c
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20d80] = 3

EsoDoom.AotBlocks[0x20d8c] = function(S)
        -- 0x00020d8c BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20d90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d8c] = 1

EsoDoom.AotBlocks[0x20d90] = function(S)
        -- 0x00020d90 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00020d94 BNE
        if S.R9 ~= S.R15 then S.pc = 0x21050 else S.pc = 0x20d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d90] = 2

EsoDoom.AotBlocks[0x20d98] = function(S)
        -- 0x00020d98 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00020d9c SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020da0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020da4 JAL
        S.R1 = 0x20da8
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20d98] = 4

EsoDoom.AotBlocks[0x20da8] = function(S)
        -- 0x00020da8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20dac end
        return
end
EsoDoom.AotBlockInsnCounts[0x20da8] = 1

EsoDoom.AotBlocks[0x20dac] = function(S)
        -- 0x00020dac ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00020db0 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020db4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020db8 JAL
        S.R1 = 0x20dbc
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20dac] = 4

EsoDoom.AotBlocks[0x20dbc] = function(S)
        -- 0x00020dbc BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20dc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20dbc] = 1

EsoDoom.AotBlocks[0x20dc0] = function(S)
        -- 0x00020dc0 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00020dc4 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020dc8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020dcc JAL
        S.R1 = 0x20dd0
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20dc0] = 4

EsoDoom.AotBlocks[0x20dd0] = function(S)
        -- 0x00020dd0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20dd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20dd0] = 1

EsoDoom.AotBlocks[0x20dd4] = function(S)
        -- 0x00020dd4 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00020dd8 BNE
        if S.R9 ~= S.R15 then S.pc = 0x21090 else S.pc = 0x20ddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x20dd4] = 2

EsoDoom.AotBlocks[0x20ddc] = function(S)
        -- 0x00020ddc ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00020de0 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020de4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020de8 JAL
        S.R1 = 0x20dec
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20ddc] = 4

EsoDoom.AotBlocks[0x20dec] = function(S)
        -- 0x00020dec BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20df0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20dec] = 1

EsoDoom.AotBlocks[0x20df0] = function(S)
        -- 0x00020df0 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00020df4 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020df8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020dfc JAL
        S.R1 = 0x20e00
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20df0] = 4

EsoDoom.AotBlocks[0x20e00] = function(S)
        -- 0x00020e00 BEQ
        if S.R10 == S.R0 then S.pc = 0x20eb8 else S.pc = 0x20e04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e00] = 1

EsoDoom.AotBlocks[0x20e04] = function(S)
        -- 0x00020e04 JAL
        S.pc = 0x20bf8
        return
end
EsoDoom.AotBlockInsnCounts[0x20e04] = 1

EsoDoom.AotBlocks[0x20e08] = function(S)
        -- 0x00020e08 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00020e0c BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20c90 else S.pc = 0x20e10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e08] = 2

EsoDoom.AotBlocks[0x20e0c] = function(S)
        -- 0x00020e0c BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20c90 else S.pc = 0x20e10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e0c] = 1

EsoDoom.AotBlocks[0x20e10] = function(S)
        -- 0x00020e10 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00020e14 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20c94 else S.pc = 0x20e18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e10] = 2

EsoDoom.AotBlocks[0x20e18] = function(S)
        -- 0x00020e18 JAL
        S.pc = 0x20d64
        return
end
EsoDoom.AotBlockInsnCounts[0x20e18] = 1

EsoDoom.AotBlocks[0x20e1c] = function(S)
        -- 0x00020e1c ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020e20 BNE
        if S.R9 ~= S.R15 then S.pc = 0x20bbc else S.pc = 0x20e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e1c] = 2

EsoDoom.AotBlocks[0x20e24] = function(S)
        -- 0x00020e24 JAL
        S.R1 = 0x20e28
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x20e24] = 1

EsoDoom.AotBlocks[0x20e28] = function(S)
        -- 0x00020e28 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x00020e2c BNE
        if S.R15 ~= S.R0 then S.pc = 0x20ccc else S.pc = 0x20e30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e28] = 2

EsoDoom.AotBlocks[0x20e30] = function(S)
        -- 0x00020e30 ADDI
        S.R9 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020e34 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00020e38 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020e3c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020e40 JAL
        S.R1 = 0x20e44
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20e30] = 5

EsoDoom.AotBlocks[0x20e34] = function(S)
        -- 0x00020e34 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00020e38 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020e3c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020e40 JAL
        S.R1 = 0x20e44
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20e34] = 4

EsoDoom.AotBlocks[0x20e44] = function(S)
        -- 0x00020e44 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20e48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e44] = 1

EsoDoom.AotBlocks[0x20e48] = function(S)
        -- 0x00020e48 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00020e4c BNE
        if S.R9 ~= S.R15 then S.pc = 0x20fd8 else S.pc = 0x20e50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e48] = 2

EsoDoom.AotBlocks[0x20e50] = function(S)
        -- 0x00020e50 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00020e54 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020e58 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020e5c JAL
        S.R1 = 0x20e60
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20e50] = 4

EsoDoom.AotBlocks[0x20e60] = function(S)
        -- 0x00020e60 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20e64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e60] = 1

EsoDoom.AotBlocks[0x20e64] = function(S)
        -- 0x00020e64 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00020e68 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020e6c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020e70 JAL
        S.R1 = 0x20e74
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20e64] = 4

EsoDoom.AotBlocks[0x20e74] = function(S)
        -- 0x00020e74 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20e78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e74] = 1

EsoDoom.AotBlocks[0x20e78] = function(S)
        -- 0x00020e78 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00020e7c SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020e80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020e84 JAL
        S.R1 = 0x20e88
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20e78] = 4

EsoDoom.AotBlocks[0x20e88] = function(S)
        -- 0x00020e88 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20e8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e88] = 1

EsoDoom.AotBlocks[0x20e8c] = function(S)
        -- 0x00020e8c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00020e90 BNE
        if S.R9 ~= S.R15 then S.pc = 0x21018 else S.pc = 0x20e94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e8c] = 2

EsoDoom.AotBlocks[0x20e94] = function(S)
        -- 0x00020e94 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00020e98 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020e9c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020ea0 JAL
        S.R1 = 0x20ea4
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20e94] = 4

EsoDoom.AotBlocks[0x20ea4] = function(S)
        -- 0x00020ea4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20ea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ea4] = 1

EsoDoom.AotBlocks[0x20ea8] = function(S)
        -- 0x00020ea8 SW
        S.mem[(S.R8 + (112))] = S.R0
        -- 0x00020eac ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020eb0 JAL
        S.R1 = 0x20eb4
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20ea8] = 3

EsoDoom.AotBlocks[0x20eb4] = function(S)
        -- 0x00020eb4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20eb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20eb4] = 1

EsoDoom.AotBlocks[0x20eb8] = function(S)
        -- 0x00020eb8 SW
        S.mem[(S.R8 + (112))] = S.R9
        -- 0x00020ebc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020ec0 JAL
        S.R1 = 0x20ec4
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20eb8] = 3

EsoDoom.AotBlocks[0x20ec4] = function(S)
        -- 0x00020ec4 BEQ
        if S.R10 == S.R0 then S.pc = 0x20fa8 else S.pc = 0x20ec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ec4] = 1

EsoDoom.AotBlocks[0x20ec8] = function(S)
        -- 0x00020ec8 JAL
        S.pc = 0x20bf8
        return
end
EsoDoom.AotBlockInsnCounts[0x20ec8] = 1

EsoDoom.AotBlocks[0x20ecc] = function(S)
        -- 0x00020ecc LUI
        S.R10 = 0x69000
        -- 0x00020ed0 ADDI
        S.R10 = BitAnd((S.R10 + (508)), 0xFFFFFFFF)
        -- 0x00020ed4 JAL
        S.R1 = 0x20ed8
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x20ecc] = 3

EsoDoom.AotBlocks[0x20ed8] = function(S)
        -- 0x00020ed8 LW
        S.R14 = S.mem[(S.R8 + (120))] or 0
        -- 0x00020edc JAL
        S.pc = 0x20ae0
        return
end
EsoDoom.AotBlockInsnCounts[0x20ed8] = 2

EsoDoom.AotBlocks[0x20ee0] = function(S)
        -- 0x00020ee0 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020ee4 BEQ
        if S.R18 == S.R15 then S.pc = 0x20ba4 else S.pc = 0x20ee8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ee0] = 2

EsoDoom.AotBlocks[0x20ee8] = function(S)
        -- 0x00020ee8 BNE
        if S.R18 ~= S.R19 then S.pc = 0x20ba4 else S.pc = 0x20eec end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ee8] = 1

EsoDoom.AotBlocks[0x20eec] = function(S)
        -- 0x00020eec BNE
        if S.R9 ~= S.R15 then S.pc = 0x20bbc else S.pc = 0x20ef0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20eec] = 1

EsoDoom.AotBlocks[0x20ef0] = function(S)
        -- 0x00020ef0 JAL
        S.pc = 0x20cbc
        return
end
EsoDoom.AotBlockInsnCounts[0x20ef0] = 1

EsoDoom.AotBlocks[0x20ef4] = function(S)
        -- 0x00020ef4 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00020ef8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00020efc JAL
        S.R1 = 0x20f00
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x20ef4] = 3

EsoDoom.AotBlocks[0x20f00] = function(S)
        -- 0x00020f00 ADDI
        S.R13 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00020f04 BGE
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20f28 else S.pc = 0x20f08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f00] = 2

EsoDoom.AotBlocks[0x20f08] = function(S)
        -- 0x00020f08 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020f0c BNE
        if S.R18 ~= S.R15 then S.pc = 0x20bb4 else S.pc = 0x20f10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f08] = 2

EsoDoom.AotBlocks[0x20f10] = function(S)
        -- 0x00020f10 BNE
        if S.R9 ~= S.R18 then S.pc = 0x20bbc else S.pc = 0x20f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f10] = 1

EsoDoom.AotBlocks[0x20f14] = function(S)
        -- 0x00020f14 JAL
        S.R1 = 0x20f18
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x20f14] = 1

EsoDoom.AotBlocks[0x20f18] = function(S)
        -- 0x00020f18 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x00020f1c BEQ
        if S.R15 == S.R0 then S.pc = 0x20e30 else S.pc = 0x20f20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f18] = 2

EsoDoom.AotBlocks[0x20f20] = function(S)
        -- 0x00020f20 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00020f24 JAL
        S.pc = 0x20d80
        return
end
EsoDoom.AotBlockInsnCounts[0x20f20] = 2

EsoDoom.AotBlocks[0x20f28] = function(S)
        -- 0x00020f28 ADDI
        S.R20 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020f2c BEQ
        if S.R18 == S.R20 then S.pc = 0x20e1c else S.pc = 0x20f30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f28] = 2

EsoDoom.AotBlocks[0x20f30] = function(S)
        -- 0x00020f30 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00020f34 JAL
        S.pc = 0x20ca4
        return
end
EsoDoom.AotBlockInsnCounts[0x20f30] = 2

EsoDoom.AotBlocks[0x20f38] = function(S)
        -- 0x00020f38 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00020f3c SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020f40 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020f44 JAL
        S.R1 = 0x20f48
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20f38] = 4

EsoDoom.AotBlocks[0x20f48] = function(S)
        -- 0x00020f48 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20f4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f48] = 1

EsoDoom.AotBlocks[0x20f4c] = function(S)
        -- 0x00020f4c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00020f50 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020f54 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020f58 JAL
        S.R1 = 0x20f5c
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20f4c] = 4

EsoDoom.AotBlocks[0x20f5c] = function(S)
        -- 0x00020f5c BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20f60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f5c] = 1

EsoDoom.AotBlocks[0x20f60] = function(S)
        -- 0x00020f60 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00020f64 BNE
        if S.R9 ~= S.R15 then S.pc = 0x20e78 else S.pc = 0x20f68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f60] = 2

EsoDoom.AotBlocks[0x20f68] = function(S)
        -- 0x00020f68 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00020f6c SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020f70 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020f74 JAL
        S.R1 = 0x20f78
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20f68] = 4

EsoDoom.AotBlocks[0x20f78] = function(S)
        -- 0x00020f78 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20f7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f78] = 1

EsoDoom.AotBlocks[0x20f7c] = function(S)
        -- 0x00020f7c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00020f80 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020f84 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020f88 JAL
        S.R1 = 0x20f8c
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20f7c] = 4

EsoDoom.AotBlocks[0x20f80] = function(S)
        -- 0x00020f80 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020f84 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020f88 JAL
        S.R1 = 0x20f8c
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20f80] = 3

EsoDoom.AotBlocks[0x20f8c] = function(S)
        -- 0x00020f8c BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20f90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f8c] = 1

EsoDoom.AotBlocks[0x20f90] = function(S)
        -- 0x00020f90 SW
        S.mem[(S.R8 + (112))] = S.R0
        -- 0x00020f94 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020f98 JAL
        S.R1 = 0x20f9c
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20f90] = 3

EsoDoom.AotBlocks[0x20f9c] = function(S)
        -- 0x00020f9c BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20fa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f9c] = 1

EsoDoom.AotBlocks[0x20fa0] = function(S)
        -- 0x00020fa0 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020fa4 BNE
        if S.R18 ~= S.R15 then S.pc = 0x20eb8 else S.pc = 0x20fa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20fa0] = 2

EsoDoom.AotBlocks[0x20fa8] = function(S)
        -- 0x00020fa8 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020fac LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00020fb0 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020fb4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00020fb8 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00020fbc LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00020fc0 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020fc4 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00020fc8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00020fcc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20fa8] = 10

EsoDoom.AotBlocks[0x20fd0] = function(S)
        -- 0x00020fd0 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00020fd4 JAL
        S.pc = 0x20b9c
        return
end
EsoDoom.AotBlockInsnCounts[0x20fd0] = 2

EsoDoom.AotBlocks[0x20fd8] = function(S)
        -- 0x00020fd8 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020fdc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020fe0 JAL
        S.R1 = 0x20fe4
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20fd8] = 3

EsoDoom.AotBlocks[0x20fe4] = function(S)
        -- 0x00020fe4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x20fe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20fe4] = 1

EsoDoom.AotBlocks[0x20fe8] = function(S)
        -- 0x00020fe8 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00020fec BNE
        if S.R9 ~= S.R15 then S.pc = 0x210cc else S.pc = 0x20ff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20fe8] = 2

EsoDoom.AotBlocks[0x20ff0] = function(S)
        -- 0x00020ff0 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00020ff4 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020ff8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020ffc JAL
        S.R1 = 0x21000
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x20ff0] = 4

EsoDoom.AotBlocks[0x21000] = function(S)
        -- 0x00021000 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x21004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21000] = 1

EsoDoom.AotBlocks[0x21004] = function(S)
        -- 0x00021004 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00021008 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x0002100c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021010 JAL
        S.R1 = 0x21014
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x21004] = 4

EsoDoom.AotBlocks[0x21014] = function(S)
        -- 0x00021014 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x21018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21014] = 1

EsoDoom.AotBlocks[0x21018] = function(S)
        -- 0x00021018 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002101c SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021020 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021024 JAL
        S.R1 = 0x21028
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x21018] = 4

EsoDoom.AotBlocks[0x21028] = function(S)
        -- 0x00021028 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x2102c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21028] = 1

EsoDoom.AotBlocks[0x2102c] = function(S)
        -- 0x0002102c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00021030 BEQ
        if S.R9 == S.R15 then S.pc = 0x20ea8 else S.pc = 0x21034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2102c] = 2

EsoDoom.AotBlocks[0x21034] = function(S)
        -- 0x00021034 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00021038 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x0002103c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021040 JAL
        S.R1 = 0x21044
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x21034] = 4

EsoDoom.AotBlocks[0x21044] = function(S)
        -- 0x00021044 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x21048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21044] = 1

EsoDoom.AotBlocks[0x21048] = function(S)
        -- 0x00021048 BEQ
        if S.R9 == S.R0 then S.pc = 0x20eb8 else S.pc = 0x2104c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21048] = 1

EsoDoom.AotBlocks[0x2104c] = function(S)
        -- 0x0002104c JAL
        S.pc = 0x20f90
        return
end
EsoDoom.AotBlockInsnCounts[0x2104c] = 1

EsoDoom.AotBlocks[0x21050] = function(S)
        -- 0x00021050 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021054 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021058 JAL
        S.R1 = 0x2105c
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x21050] = 3

EsoDoom.AotBlocks[0x2105c] = function(S)
        -- 0x0002105c BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x21060 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2105c] = 1

EsoDoom.AotBlocks[0x21060] = function(S)
        -- 0x00021060 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00021064 BNE
        if S.R9 ~= S.R15 then S.pc = 0x21110 else S.pc = 0x21068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21060] = 2

EsoDoom.AotBlocks[0x21068] = function(S)
        -- 0x00021068 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002106c SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021070 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021074 JAL
        S.R1 = 0x21078
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x21068] = 4

EsoDoom.AotBlocks[0x21078] = function(S)
        -- 0x00021078 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x2107c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21078] = 1

EsoDoom.AotBlocks[0x2107c] = function(S)
        -- 0x0002107c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00021080 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021084 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021088 JAL
        S.R1 = 0x2108c
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x2107c] = 4

EsoDoom.AotBlocks[0x2108c] = function(S)
        -- 0x0002108c BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x21090 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2108c] = 1

EsoDoom.AotBlocks[0x21090] = function(S)
        -- 0x00021090 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00021094 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021098 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002109c JAL
        S.R1 = 0x210a0
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x21090] = 4

EsoDoom.AotBlocks[0x210a0] = function(S)
        -- 0x000210a0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x210a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x210a0] = 1

EsoDoom.AotBlocks[0x210a4] = function(S)
        -- 0x000210a4 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000210a8 BEQ
        if S.R9 == S.R15 then S.pc = 0x20df0 else S.pc = 0x210ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x210a4] = 2

EsoDoom.AotBlocks[0x210ac] = function(S)
        -- 0x000210ac ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000210b0 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x000210b4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000210b8 JAL
        S.R1 = 0x210bc
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x210ac] = 4

EsoDoom.AotBlocks[0x210bc] = function(S)
        -- 0x000210bc BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x210c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x210bc] = 1

EsoDoom.AotBlocks[0x210c0] = function(S)
        -- 0x000210c0 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000210c4 BEQ
        if S.R9 == S.R15 then S.pc = 0x20eb8 else S.pc = 0x210c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x210c0] = 2

EsoDoom.AotBlocks[0x210c8] = function(S)
        -- 0x000210c8 JAL
        S.pc = 0x20d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x210c8] = 1

EsoDoom.AotBlocks[0x210cc] = function(S)
        -- 0x000210cc SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x000210d0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000210d4 JAL
        S.R1 = 0x210d8
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x210cc] = 3

EsoDoom.AotBlocks[0x210d8] = function(S)
        -- 0x000210d8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x210dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x210d8] = 1

EsoDoom.AotBlocks[0x210dc] = function(S)
        -- 0x000210dc ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000210e0 BNE
        if S.R9 ~= S.R15 then S.pc = 0x20f4c else S.pc = 0x210e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x210dc] = 2

EsoDoom.AotBlocks[0x210e4] = function(S)
        -- 0x000210e4 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000210e8 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x000210ec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000210f0 JAL
        S.R1 = 0x210f4
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x210e4] = 4

EsoDoom.AotBlocks[0x210f4] = function(S)
        -- 0x000210f4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x210f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x210f4] = 1

EsoDoom.AotBlocks[0x210f8] = function(S)
        -- 0x000210f8 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000210fc SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021100 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021104 JAL
        S.R1 = 0x21108
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x210f8] = 4

EsoDoom.AotBlocks[0x21108] = function(S)
        -- 0x00021108 BEQ
        if S.R10 == S.R0 then S.pc = 0x21034 else S.pc = 0x2110c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21108] = 1

EsoDoom.AotBlocks[0x2110c] = function(S)
        -- 0x0002110c JAL
        S.pc = 0x20bf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2110c] = 1

EsoDoom.AotBlocks[0x21110] = function(S)
        -- 0x00021110 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021114 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021118 JAL
        S.R1 = 0x2111c
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x21110] = 3

EsoDoom.AotBlocks[0x2111c] = function(S)
        -- 0x0002111c BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x21120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2111c] = 1

EsoDoom.AotBlocks[0x21120] = function(S)
        -- 0x00021120 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00021124 BNE
        if S.R9 ~= S.R15 then S.pc = 0x20cf8 else S.pc = 0x21128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21120] = 2

EsoDoom.AotBlocks[0x21128] = function(S)
        -- 0x00021128 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002112c SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021130 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021134 JAL
        S.R1 = 0x21138
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x21128] = 4

EsoDoom.AotBlocks[0x21138] = function(S)
        -- 0x00021138 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20bf8 else S.pc = 0x2113c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21138] = 1

EsoDoom.AotBlocks[0x2113c] = function(S)
        -- 0x0002113c ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00021140 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021144 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021148 JAL
        S.R1 = 0x2114c
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x2113c] = 4

EsoDoom.AotBlocks[0x2114c] = function(S)
        -- 0x0002114c BEQ
        if S.R10 == S.R0 then S.pc = 0x210ac else S.pc = 0x21150 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2114c] = 1

EsoDoom.AotBlocks[0x21150] = function(S)
        -- 0x00021150 JAL
        S.pc = 0x20bf8
        return
end
EsoDoom.AotBlockInsnCounts[0x21150] = 1

EsoDoom.AotBlocks[0x21154] = function(S)
        -- 0x00021154 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00021158 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0002115c LW
        S.R8 = S.mem[(S.R10 + (136))] or 0
        -- 0x00021160 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00021164 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x00021168 ADDI
        S.R22 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0002116c SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00021170 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00021174 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00021178 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0002117c SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00021180 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00021184 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x00021188 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002118c ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x00021190 BNE
        if S.R11 ~= S.R0 then S.pc = 0x212fc else S.pc = 0x21194 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21154] = 16

EsoDoom.AotBlocks[0x21194] = function(S)
        -- 0x00021194 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x00021198 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x0002119c LUI
        S.R20 = 0x498000
        -- 0x000211a0 LUI
        S.R19 = 0x498000
        -- 0x000211a4 LUI
        S.R25 = 0xc0000000
        -- 0x000211a8 LUI
        S.R24 = 0x80000000
        -- 0x000211ac SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x000211b0 ADDI
        S.R20 = BitAnd((S.R20 + (980)), 0xFFFFFFFF)
        -- 0x000211b4 ADDI
        S.R19 = BitAnd((S.R19 + (-172)), 0xFFFFFFFF)
        -- 0x000211b8 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x000211bc ADDI
        S.R24 = BitAnd((S.R24 + (-2)), 0xFFFFFFFF)
        -- 0x000211c0 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000211c4 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000211c8 ADDI
        S.R23 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000211cc SLLI
        S.R15 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x000211d0 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x000211d4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000211d8 BEQ
        if S.R15 == S.R0 then S.pc = 0x212bc else S.pc = 0x211dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x21194] = 18

EsoDoom.AotBlocks[0x211cc] = function(S)
        -- 0x000211cc SLLI
        S.R15 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x000211d0 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x000211d4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000211d8 BEQ
        if S.R15 == S.R0 then S.pc = 0x212bc else S.pc = 0x211dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x211cc] = 4

EsoDoom.AotBlocks[0x211dc] = function(S)
        -- 0x000211dc BEQ
        if S.R13 == S.R23 then S.pc = 0x212e8 else S.pc = 0x211e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x211dc] = 1

EsoDoom.AotBlocks[0x211e0] = function(S)
        -- 0x000211e0 BEQ
        if S.R22 == S.R8 then S.pc = 0x212e8 else S.pc = 0x211e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x211e0] = 1

EsoDoom.AotBlocks[0x211e4] = function(S)
        -- 0x000211e4 SLLI
        S.R18 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x000211e8 ADD
        S.R9 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x000211ec SLLI
        S.R9 = BitAnd((S.R9 * 32), 0xFFFFFFFF)
        -- 0x000211f0 ADD
        S.R9 = BitAnd((S.R19 + S.R9), 0xFFFFFFFF)
        -- 0x000211f4 LW
        S.R15 = S.mem[(S.R9 + (40))] or 0
        -- 0x000211f8 ADDI
        S.R27 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000211fc BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x212b4 else S.pc = 0x21200 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x211e4] = 7

EsoDoom.AotBlocks[0x21200] = function(S)
        -- 0x00021200 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x00021204 ADDI
        S.R10 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00021208 JAL
        S.R1 = 0x2120c
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x21200] = 3

EsoDoom.AotBlocks[0x2120c] = function(S)
        -- 0x0002120c BEQ
        if S.R10 == S.R0 then S.pc = 0x212cc else S.pc = 0x21210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2120c] = 1

EsoDoom.AotBlocks[0x21210] = function(S)
        -- 0x00021210 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00021214 LW
        S.R11 = S.mem[(S.R26 + (16))] or 0
        -- 0x00021218 LW
        S.R10 = S.mem[(S.R26 + (12))] or 0
        -- 0x0002121c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00021220 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021224 JAL
        S.R1 = 0x21228
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x21210] = 6

EsoDoom.AotBlocks[0x21228] = function(S)
        -- 0x00021228 LW
        S.R15 = S.mem[(S.R26 + (32))] or 0
        -- 0x0002122c SUB
        S.R15 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00021230 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00021234 BLTU
        if S.R24 < S.R15 then S.pc = 0x21260 else S.pc = 0x21238 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21228] = 4

EsoDoom.AotBlocks[0x21238] = function(S)
        -- 0x00021238 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002123c LW
        S.R12 = S.mem[(S.R26 + (16))] or 0
        -- 0x00021240 LW
        S.R13 = S.mem[(S.R26 + (12))] or 0
        -- 0x00021244 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00021248 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002124c SUB
        S.R11 = BitAnd((S.R11 - S.R12), 0xFFFFFFFF)
        -- 0x00021250 SUB
        S.R10 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x00021254 JAL
        S.R1 = 0x21258
        S.pc = 0x28540
        return
end
EsoDoom.AotBlockInsnCounts[0x21238] = 8

EsoDoom.AotBlocks[0x21258] = function(S)
        -- 0x00021258 LUI
        S.R15 = 0x400000
        -- 0x0002125c BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x212cc else S.pc = 0x21260 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21258] = 2

EsoDoom.AotBlocks[0x21260] = function(S)
        -- 0x00021260 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021264 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00021268 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002126c ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x00021270 SLLI
        S.R18 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00021274 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00021278 LW
        S.R15 = S.mem[(S.R27 + (0))] or 0
        -- 0x0002127c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00021280 SW
        S.mem[(S.R26 + (120))] = S.R15
        -- 0x00021284 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00021288 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0002128c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00021290 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00021294 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00021298 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002129c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000212a0 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000212a4 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x000212a8 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x000212ac ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000212b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21260] = 21

EsoDoom.AotBlocks[0x2126c] = function(S)
        -- 0x0002126c ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x00021270 SLLI
        S.R18 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00021274 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00021278 LW
        S.R15 = S.mem[(S.R27 + (0))] or 0
        -- 0x0002127c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00021280 SW
        S.mem[(S.R26 + (120))] = S.R15
        -- 0x00021284 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00021288 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0002128c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00021290 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00021294 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00021298 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002129c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000212a0 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000212a4 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x000212a8 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x000212ac ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000212b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2126c] = 18

EsoDoom.AotBlocks[0x21284] = function(S)
        -- 0x00021284 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00021288 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0002128c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00021290 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00021294 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00021298 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002129c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000212a0 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000212a4 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x000212a8 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x000212ac ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000212b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21284] = 12

EsoDoom.AotBlocks[0x212b4] = function(S)
        -- 0x000212b4 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000212b8 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x000212bc ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000212c0 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x3)
        -- 0x000212c4 SW
        S.mem[(S.R26 + (136))] = S.R8
        -- 0x000212c8 JAL
        S.pc = 0x211cc
        return
end
EsoDoom.AotBlockInsnCounts[0x212b4] = 6

EsoDoom.AotBlocks[0x212bc] = function(S)
        -- 0x000212bc ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000212c0 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x3)
        -- 0x000212c4 SW
        S.mem[(S.R26 + (136))] = S.R8
        -- 0x000212c8 JAL
        S.pc = 0x211cc
        return
end
EsoDoom.AotBlockInsnCounts[0x212bc] = 4

EsoDoom.AotBlocks[0x212cc] = function(S)
        -- 0x000212cc LW
        S.R8 = S.mem[(S.R26 + (136))] or 0
        -- 0x000212d0 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000212d4 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x000212d8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000212dc ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x3)
        -- 0x000212e0 SW
        S.mem[(S.R26 + (136))] = S.R8
        -- 0x000212e4 JAL
        S.pc = 0x211cc
        return
end
EsoDoom.AotBlockInsnCounts[0x212cc] = 7

EsoDoom.AotBlocks[0x212e8] = function(S)
        -- 0x000212e8 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000212ec LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000212f0 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x000212f4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000212f8 JAL
        S.pc = 0x21284
        return
end
EsoDoom.AotBlockInsnCounts[0x212e8] = 5

EsoDoom.AotBlocks[0x212f4] = function(S)
        -- 0x000212f4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000212f8 JAL
        S.pc = 0x21284
        return
end
EsoDoom.AotBlockInsnCounts[0x212f4] = 2

EsoDoom.AotBlocks[0x212fc] = function(S)
        -- 0x000212fc LUI
        S.R20 = 0x498000
        -- 0x00021300 LUI
        S.R9 = 0x498000
        -- 0x00021304 ADDI
        S.R20 = BitAnd((S.R20 + (980)), 0xFFFFFFFF)
        -- 0x00021308 ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x0002130c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00021310 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00021314 ADDI
        S.R21 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00021318 SLLI
        S.R13 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002131c ADD
        S.R13 = BitAnd((S.R20 + S.R13), 0xFFFFFFFF)
        -- 0x00021320 SLLI
        S.R18 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x00021324 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00021328 ADD
        S.R15 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0002132c SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00021330 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00021334 ADDI
        S.R27 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00021338 BEQ
        if S.R13 == S.R0 then S.pc = 0x2136c else S.pc = 0x2133c end
        return
end
EsoDoom.AotBlockInsnCounts[0x212fc] = 16

EsoDoom.AotBlocks[0x21318] = function(S)
        -- 0x00021318 SLLI
        S.R13 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002131c ADD
        S.R13 = BitAnd((S.R20 + S.R13), 0xFFFFFFFF)
        -- 0x00021320 SLLI
        S.R18 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x00021324 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00021328 ADD
        S.R15 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0002132c SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00021330 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00021334 ADDI
        S.R27 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00021338 BEQ
        if S.R13 == S.R0 then S.pc = 0x2136c else S.pc = 0x2133c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21318] = 9

EsoDoom.AotBlocks[0x2133c] = function(S)
        -- 0x0002133c ADDI
        S.R10 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00021340 BEQ
        if S.R12 == S.R21 then S.pc = 0x212f4 else S.pc = 0x21344 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2133c] = 2

EsoDoom.AotBlocks[0x21344] = function(S)
        -- 0x00021344 BEQ
        if S.R8 == S.R22 then S.pc = 0x212f4 else S.pc = 0x21348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21344] = 1

EsoDoom.AotBlocks[0x21348] = function(S)
        -- 0x00021348 LW
        S.R13 = S.mem[(S.R15 + (40))] or 0
        -- 0x0002134c ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00021350 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2137c else S.pc = 0x21354 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21348] = 3

EsoDoom.AotBlocks[0x21354] = function(S)
        -- 0x00021354 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00021358 JAL
        S.R1 = 0x2135c
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x21354] = 2

EsoDoom.AotBlocks[0x2135c] = function(S)
        -- 0x0002135c BNE
        if S.R10 ~= S.R0 then S.pc = 0x2126c else S.pc = 0x21360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2135c] = 1

EsoDoom.AotBlocks[0x21360] = function(S)
        -- 0x00021360 LW
        S.R8 = S.mem[(S.R26 + (136))] or 0
        -- 0x00021364 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00021368 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x0002136c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00021370 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x3)
        -- 0x00021374 SW
        S.mem[(S.R26 + (136))] = S.R8
        -- 0x00021378 JAL
        S.pc = 0x21318
        return
end
EsoDoom.AotBlockInsnCounts[0x21360] = 7

EsoDoom.AotBlocks[0x2136c] = function(S)
        -- 0x0002136c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00021370 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x3)
        -- 0x00021374 SW
        S.mem[(S.R26 + (136))] = S.R8
        -- 0x00021378 JAL
        S.pc = 0x21318
        return
end
EsoDoom.AotBlockInsnCounts[0x2136c] = 4

EsoDoom.AotBlocks[0x2137c] = function(S)
        -- 0x0002137c ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00021380 JAL
        S.pc = 0x2136c
        return
end
EsoDoom.AotBlockInsnCounts[0x2137c] = 2

EsoDoom.AotBlocks[0x21384] = function(S)
        -- 0x00021384 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00021388 LUI
        S.R13 = 0x49a000
        -- 0x0002138c ADDI
        S.R13 = BitAnd((S.R13 + (1528)), 0xFFFFFFFF)
        -- 0x00021390 LW
        S.R15 = S.mem[(S.R13 + (4))] or 0
        -- 0x00021394 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffd)
        -- 0x00021398 SW
        S.mem[(S.R10 + (104))] = S.R14
        -- 0x0002139c BEQ
        if S.R15 == S.R13 then S.pc = 0x213d8 else S.pc = 0x213a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21384] = 7

EsoDoom.AotBlocks[0x213a0] = function(S)
        -- 0x000213a0 LUI
        S.R12 = 0x2a000
        -- 0x000213a4 ADDI
        S.R12 = BitAnd((S.R12 + (1948)), 0xFFFFFFFF)
        -- 0x000213a8 JAL
        S.pc = 0x213b4
        return
end
EsoDoom.AotBlockInsnCounts[0x213a0] = 3

EsoDoom.AotBlocks[0x213ac] = function(S)
        -- 0x000213ac LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x000213b0 BEQ
        if S.R15 == S.R13 then S.pc = 0x213d8 else S.pc = 0x213b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x213ac] = 2

EsoDoom.AotBlocks[0x213b4] = function(S)
        -- 0x000213b4 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x000213b8 BNE
        if S.R14 ~= S.R12 then S.pc = 0x213ac else S.pc = 0x213bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x213b4] = 2

EsoDoom.AotBlocks[0x213bc] = function(S)
        -- 0x000213bc BEQ
        if S.R10 == S.R15 then S.pc = 0x213ac else S.pc = 0x213c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x213bc] = 1

EsoDoom.AotBlocks[0x213c0] = function(S)
        -- 0x000213c0 LW
        S.R11 = S.mem[(S.R15 + (88))] or 0
        -- 0x000213c4 LW
        S.R14 = S.mem[(S.R10 + (88))] or 0
        -- 0x000213c8 BNE
        if S.R11 ~= S.R14 then S.pc = 0x213ac else S.pc = 0x213cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x213c0] = 3

EsoDoom.AotBlocks[0x213cc] = function(S)
        -- 0x000213cc LW
        S.R14 = S.mem[(S.R15 + (108))] or 0
        -- 0x000213d0 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x213ac else S.pc = 0x213d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x213cc] = 2

EsoDoom.AotBlocks[0x213d4] = function(S)
        -- 0x000213d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x213d4] = 1

EsoDoom.AotBlocks[0x213d8] = function(S)
        -- 0x000213d8 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x000213dc ADDI
        S.R15 = BitAnd((S.R0 + (666)), 0xFFFFFFFF)
        -- 0x000213e0 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x000213e4 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000213e8 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x000213ec SH
        do local a = S.R2 + (20)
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
        -- 0x000213f0 JAL
        S.R1 = 0x213f4
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x213d8] = 7

EsoDoom.AotBlocks[0x213f4] = function(S)
        -- 0x000213f4 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x000213f8 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000213fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x213f4] = 3

EsoDoom.AotBlocks[0x21400] = function(S)
        -- 0x00021400 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x00021404 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00021408 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002140c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00021410 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00021414 SW
        S.mem[(S.R10 + (128))] = S.R0
        -- 0x00021418 LW
        S.R11 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002141c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021420 BEQ
        if S.R11 == S.R0 then S.pc = 0x21448 else S.pc = 0x21424 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21400] = 9

EsoDoom.AotBlocks[0x21424] = function(S)
        -- 0x00021424 LW
        S.R15 = S.mem[(S.R11 + (104))] or 0
        -- 0x00021428 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x0002142c BEQ
        if S.R15 == S.R0 then S.pc = 0x21448 else S.pc = 0x21430 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21424] = 3

EsoDoom.AotBlocks[0x21430] = function(S)
        -- 0x00021430 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00021434 SW
        S.mem[(S.R10 + (120))] = S.R11
        -- 0x00021438 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x20)
        -- 0x0002143c BEQ
        if S.R15 == S.R0 then S.pc = 0x21458 else S.pc = 0x21440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21430] = 4

EsoDoom.AotBlocks[0x21440] = function(S)
        -- 0x00021440 JAL
        S.R1 = 0x21444
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x21440] = 1

EsoDoom.AotBlocks[0x21444] = function(S)
        -- 0x00021444 BNE
        if S.R10 ~= S.R0 then S.pc = 0x21458 else S.pc = 0x21448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21444] = 1

EsoDoom.AotBlocks[0x21448] = function(S)
        -- 0x00021448 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002144c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021450 JAL
        S.R1 = 0x21454
        S.pc = 0x21154
        return
end
EsoDoom.AotBlockInsnCounts[0x21448] = 3

EsoDoom.AotBlocks[0x21454] = function(S)
        -- 0x00021454 BEQ
        if S.R10 == S.R0 then S.pc = 0x2148c else S.pc = 0x21458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21454] = 1

EsoDoom.AotBlocks[0x21458] = function(S)
        -- 0x00021458 LW
        S.R14 = S.mem[(S.R8 + (92))] or 0
        -- 0x0002145c ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00021460 LW
        S.R15 = S.mem[(S.R14 + (16))] or 0
        -- 0x00021464 ADDI
        S.R15 = BitAnd((S.R15 + (-36)), 0xFFFFFFFF)
        -- 0x00021468 BLTU
        if S.R13 < S.R15 then S.pc = 0x21474 else S.pc = 0x2146c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21458] = 5

EsoDoom.AotBlocks[0x2146c] = function(S)
        -- 0x0002146c JAL
        S.R1 = 0x21470
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2146c] = 1

EsoDoom.AotBlocks[0x21470] = function(S)
        -- 0x00021470 LW
        S.R14 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021474 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021478 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002147c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021480 LW
        S.R11 = S.mem[(S.R14 + (12))] or 0
        -- 0x00021484 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021488 JAL
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x21470] = 7

EsoDoom.AotBlocks[0x21474] = function(S)
        -- 0x00021474 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021478 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002147c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021480 LW
        S.R11 = S.mem[(S.R14 + (12))] or 0
        -- 0x00021484 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021488 JAL
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x21474] = 6

EsoDoom.AotBlocks[0x2148c] = function(S)
        -- 0x0002148c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021490 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021494 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021498 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2148c] = 4

EsoDoom.AotBlocks[0x2149c] = function(S)
        -- 0x0002149c LW
        S.R15 = S.mem[(S.R10 + (124))] or 0
        -- 0x000214a0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000214a4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000214a8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000214ac ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000214b0 BEQ
        if S.R15 == S.R0 then S.pc = 0x214bc else S.pc = 0x214b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2149c] = 6

EsoDoom.AotBlocks[0x214b4] = function(S)
        -- 0x000214b4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000214b8 SW
        S.mem[(S.R10 + (124))] = S.R15
        -- 0x000214bc LW
        S.R13 = S.mem[(S.R8 + (128))] or 0
        -- 0x000214c0 LW
        S.R14 = S.mem[(S.R8 + (120))] or 0
        -- 0x000214c4 LW
        S.R15 = S.mem[(S.R8 + (112))] or 0
        -- 0x000214c8 BEQ
        if S.R13 == S.R0 then S.pc = 0x215c8 else S.pc = 0x214cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x214b4] = 6

EsoDoom.AotBlocks[0x214bc] = function(S)
        -- 0x000214bc LW
        S.R13 = S.mem[(S.R8 + (128))] or 0
        -- 0x000214c0 LW
        S.R14 = S.mem[(S.R8 + (120))] or 0
        -- 0x000214c4 LW
        S.R15 = S.mem[(S.R8 + (112))] or 0
        -- 0x000214c8 BEQ
        if S.R13 == S.R0 then S.pc = 0x215c8 else S.pc = 0x214cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x214bc] = 4

EsoDoom.AotBlocks[0x214cc] = function(S)
        -- 0x000214cc BEQ
        if S.R14 == S.R0 then S.pc = 0x216c8 else S.pc = 0x214d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x214cc] = 1

EsoDoom.AotBlocks[0x214d0] = function(S)
        -- 0x000214d0 LW
        S.R12 = S.mem[(S.R14 + (108))] or 0
        -- 0x000214d4 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x21738 else S.pc = 0x214d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x214d0] = 2

EsoDoom.AotBlocks[0x214d8] = function(S)
        -- 0x000214d8 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000214dc SW
        S.mem[(S.R8 + (128))] = S.R13
        -- 0x000214e0 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000214e4 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2150c else S.pc = 0x214e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x214d8] = 4

EsoDoom.AotBlocks[0x214e8] = function(S)
        -- 0x000214e8 LW
        S.R13 = S.mem[(S.R8 + (32))] or 0
        -- 0x000214ec LUI
        S.R12 = 0xe0000000
        -- 0x000214f0 SLLI
        S.R15 = BitAnd((S.R15 * 536870912), 0xFFFFFFFF)
        -- 0x000214f4 AND
        S.R13 = EsoDoom.BitAnd(S.R13, S.R12)
        -- 0x000214f8 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x000214fc BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x21698 else S.pc = 0x21500 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x214e8] = 6

EsoDoom.AotBlocks[0x21500] = function(S)
        -- 0x00021500 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00021504 SW
        S.mem[(S.R8 + (32))] = S.R13
        -- 0x00021508 BEQ
        if S.R14 == S.R0 then S.pc = 0x21518 else S.pc = 0x2150c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21500] = 3

EsoDoom.AotBlocks[0x21508] = function(S)
        -- 0x00021508 BEQ
        if S.R14 == S.R0 then S.pc = 0x21518 else S.pc = 0x2150c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21508] = 1

EsoDoom.AotBlocks[0x2150c] = function(S)
        -- 0x0002150c LW
        S.R15 = S.mem[(S.R14 + (104))] or 0
        -- 0x00021510 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00021514 BNE
        if S.R15 ~= S.R0 then S.pc = 0x21600 else S.pc = 0x21518 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2150c] = 3

EsoDoom.AotBlocks[0x21518] = function(S)
        -- 0x00021518 LW
        S.R14 = S.mem[(S.R8 + (136))] or 0
        -- 0x0002151c LUI
        S.R12 = 0x498000
        -- 0x00021520 LUI
        S.R16 = 0x498000
        -- 0x00021524 ADDI
        S.R6 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00021528 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x3)
        -- 0x0002152c ADDI
        S.R12 = BitAnd((S.R12 + (980)), 0xFFFFFFFF)
        -- 0x00021530 ADDI
        S.R16 = BitAnd((S.R16 + (-172)), 0xFFFFFFFF)
        -- 0x00021534 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00021538 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002153c ADDI
        S.R28 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00021540 SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00021544 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00021548 SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002154c LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00021550 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00021554 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00021558 ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0002155c BEQ
        if S.R13 == S.R0 then S.pc = 0x215f0 else S.pc = 0x21560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21518] = 18

EsoDoom.AotBlocks[0x21540] = function(S)
        -- 0x00021540 SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00021544 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00021548 SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002154c LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00021550 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00021554 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00021558 ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0002155c BEQ
        if S.R13 == S.R0 then S.pc = 0x215f0 else S.pc = 0x21560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21540] = 8

EsoDoom.AotBlocks[0x21560] = function(S)
        -- 0x00021560 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021564 BEQ
        if S.R11 == S.R28 then S.pc = 0x2171c else S.pc = 0x21568 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21560] = 2

EsoDoom.AotBlocks[0x21568] = function(S)
        -- 0x00021568 BEQ
        if S.R6 == S.R14 then S.pc = 0x2171c else S.pc = 0x2156c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21568] = 1

EsoDoom.AotBlocks[0x2156c] = function(S)
        -- 0x0002156c LW
        S.R13 = S.mem[(S.R15 + (40))] or 0
        -- 0x00021570 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00021574 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x215ec else S.pc = 0x21578 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2156c] = 3

EsoDoom.AotBlocks[0x21578] = function(S)
        -- 0x00021578 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002157c SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00021580 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00021584 SW
        S.mem[(S.R2 + (4))] = S.R6
        -- 0x00021588 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0002158c JAL
        S.R1 = 0x21590
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x21578] = 6

EsoDoom.AotBlocks[0x21590] = function(S)
        -- 0x00021590 LUI
        S.R14 = 0x498000
        -- 0x00021594 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00021598 LW
        S.R6 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002159c LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x000215a0 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x000215a4 ADDI
        S.R28 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000215a8 ADDI
        S.R16 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x000215ac BEQ
        if S.R10 == S.R0 then S.pc = 0x216ac else S.pc = 0x215b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21590] = 8

EsoDoom.AotBlocks[0x215b0] = function(S)
        -- 0x000215b0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000215b4 SW
        S.mem[(S.R8 + (120))] = S.R15
        -- 0x000215b8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000215bc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000215c0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000215c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x215b0] = 6

EsoDoom.AotBlocks[0x215b8] = function(S)
        -- 0x000215b8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000215bc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000215c0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000215c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x215b8] = 4

EsoDoom.AotBlocks[0x215c8] = function(S)
        -- 0x000215c8 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000215cc BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21508 else S.pc = 0x215d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x215c8] = 2

EsoDoom.AotBlocks[0x215d0] = function(S)
        -- 0x000215d0 LW
        S.R13 = S.mem[(S.R8 + (32))] or 0
        -- 0x000215d4 LUI
        S.R12 = 0xe0000000
        -- 0x000215d8 SLLI
        S.R15 = BitAnd((S.R15 * 536870912), 0xFFFFFFFF)
        -- 0x000215dc AND
        S.R13 = EsoDoom.BitAnd(S.R13, S.R12)
        -- 0x000215e0 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x000215e4 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21500 else S.pc = 0x215e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x215d0] = 6

EsoDoom.AotBlocks[0x215e8] = function(S)
        -- 0x000215e8 JAL
        S.pc = 0x21698
        return
end
EsoDoom.AotBlockInsnCounts[0x215e8] = 1

EsoDoom.AotBlocks[0x215ec] = function(S)
        -- 0x000215ec ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x000215f0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000215f4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x000215f8 SW
        S.mem[(S.R8 + (136))] = S.R14
        -- 0x000215fc JAL
        S.pc = 0x21540
        return
end
EsoDoom.AotBlockInsnCounts[0x215ec] = 5

EsoDoom.AotBlocks[0x215f0] = function(S)
        -- 0x000215f0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000215f4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x000215f8 SW
        S.mem[(S.R8 + (136))] = S.R14
        -- 0x000215fc JAL
        S.pc = 0x21540
        return
end
EsoDoom.AotBlockInsnCounts[0x215f0] = 4

EsoDoom.AotBlocks[0x21600] = function(S)
        -- 0x00021600 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00021604 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x00021608 BNE
        if S.R13 ~= S.R0 then S.pc = 0x21748 else S.pc = 0x2160c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21600] = 3

EsoDoom.AotBlocks[0x2160c] = function(S)
        -- 0x0002160c LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021610 LW
        S.R13 = S.mem[(S.R15 + (40))] or 0
        -- 0x00021614 BNE
        if S.R13 ~= S.R0 then S.pc = 0x216d8 else S.pc = 0x21618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2160c] = 3

EsoDoom.AotBlocks[0x21618] = function(S)
        -- 0x00021618 LW
        S.R15 = S.mem[(S.R15 + (44))] or 0
        -- 0x0002161c BEQ
        if S.R15 == S.R0 then S.pc = 0x21648 else S.pc = 0x21620 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21618] = 2

EsoDoom.AotBlocks[0x21620] = function(S)
        -- 0x00021620 LW
        S.R14 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00021624 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00021628 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2163c else S.pc = 0x2162c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21620] = 3

EsoDoom.AotBlocks[0x2162c] = function(S)
        -- 0x0002162c LW
        S.R15 = S.mem[(S.R3 + (-1024))] or 0
        -- 0x00021630 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2163c else S.pc = 0x21634 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2162c] = 2

EsoDoom.AotBlocks[0x21634] = function(S)
        -- 0x00021634 LW
        S.R15 = S.mem[(S.R8 + (116))] or 0
        -- 0x00021638 BNE
        if S.R15 ~= S.R0 then S.pc = 0x21648 else S.pc = 0x2163c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21634] = 2

EsoDoom.AotBlocks[0x2163c] = function(S)
        -- 0x0002163c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021640 JAL
        S.R1 = 0x21644
        S.pc = 0x207e8
        return
end
EsoDoom.AotBlockInsnCounts[0x2163c] = 2

EsoDoom.AotBlocks[0x21644] = function(S)
        -- 0x00021644 BNE
        if S.R10 ~= S.R0 then S.pc = 0x21778 else S.pc = 0x21648 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21644] = 1

EsoDoom.AotBlocks[0x21648] = function(S)
        -- 0x00021648 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0002164c BEQ
        if S.R15 == S.R0 then S.pc = 0x21658 else S.pc = 0x21650 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21648] = 2

EsoDoom.AotBlocks[0x21650] = function(S)
        -- 0x00021650 LW
        S.R13 = S.mem[(S.R8 + (128))] or 0
        -- 0x00021654 BEQ
        if S.R13 == S.R0 then S.pc = 0x21798 else S.pc = 0x21658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21650] = 2

EsoDoom.AotBlocks[0x21658] = function(S)
        -- 0x00021658 LW
        S.R15 = S.mem[(S.R8 + (116))] or 0
        -- 0x0002165c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00021660 SW
        S.mem[(S.R8 + (116))] = S.R15
        -- 0x00021664 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21674 else S.pc = 0x21668 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21658] = 4

EsoDoom.AotBlocks[0x21668] = function(S)
        -- 0x00021668 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002166c JAL
        S.R1 = 0x21670
        S.pc = 0x2090c
        return
end
EsoDoom.AotBlockInsnCounts[0x21668] = 2

EsoDoom.AotBlocks[0x21670] = function(S)
        -- 0x00021670 BNE
        if S.R10 ~= S.R0 then S.pc = 0x2167c else S.pc = 0x21674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21670] = 1

EsoDoom.AotBlocks[0x21674] = function(S)
        -- 0x00021674 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021678 JAL
        S.R1 = 0x2167c
        S.pc = 0x20ab8
        return
end
EsoDoom.AotBlockInsnCounts[0x21674] = 2

EsoDoom.AotBlocks[0x2167c] = function(S)
        -- 0x0002167c LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021680 LW
        S.R15 = S.mem[(S.R15 + (80))] or 0
        -- 0x00021684 BEQ
        if S.R15 == S.R0 then S.pc = 0x215b8 else S.pc = 0x21688 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2167c] = 3

EsoDoom.AotBlocks[0x21688] = function(S)
        -- 0x00021688 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002168c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021690 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021694 JAL
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21688] = 4

EsoDoom.AotBlocks[0x21698] = function(S)
        -- 0x00021698 BEQ
        if S.R15 == S.R0 then S.pc = 0x216a4 else S.pc = 0x2169c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21698] = 1

EsoDoom.AotBlocks[0x2169c] = function(S)
        -- 0x0002169c LUI
        S.R15 = 0x20000000
        -- 0x000216a0 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000216a4 SW
        S.mem[(S.R8 + (32))] = S.R13
        -- 0x000216a8 JAL
        S.pc = 0x21508
        return
end
EsoDoom.AotBlockInsnCounts[0x2169c] = 4

EsoDoom.AotBlocks[0x216a4] = function(S)
        -- 0x000216a4 SW
        S.mem[(S.R8 + (32))] = S.R13
        -- 0x000216a8 JAL
        S.pc = 0x21508
        return
end
EsoDoom.AotBlockInsnCounts[0x216a4] = 2

EsoDoom.AotBlocks[0x216ac] = function(S)
        -- 0x000216ac LW
        S.R14 = S.mem[(S.R8 + (136))] or 0
        -- 0x000216b0 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000216b4 ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x000216b8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000216bc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x000216c0 SW
        S.mem[(S.R8 + (136))] = S.R14
        -- 0x000216c4 JAL
        S.pc = 0x21540
        return
end
EsoDoom.AotBlockInsnCounts[0x216ac] = 7

EsoDoom.AotBlocks[0x216c8] = function(S)
        -- 0x000216c8 SW
        S.mem[(S.R8 + (128))] = S.R0
        -- 0x000216cc ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000216d0 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x214e8 else S.pc = 0x216d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x216c8] = 3

EsoDoom.AotBlocks[0x216d4] = function(S)
        -- 0x000216d4 JAL
        S.pc = 0x21518
        return
end
EsoDoom.AotBlockInsnCounts[0x216d4] = 1

EsoDoom.AotBlocks[0x216d8] = function(S)
        -- 0x000216d8 LW
        S.R11 = S.mem[(S.R14 + (16))] or 0
        -- 0x000216dc LW
        S.R10 = S.mem[(S.R14 + (12))] or 0
        -- 0x000216e0 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x000216e4 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x000216e8 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x000216ec SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x000216f0 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x000216f4 JAL
        S.R1 = 0x216f8
        S.pc = 0x28540
        return
end
EsoDoom.AotBlockInsnCounts[0x216d8] = 8

EsoDoom.AotBlocks[0x216f8] = function(S)
        -- 0x000216f8 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x000216fc LW
        S.R15 = S.mem[(S.R14 + (92))] or 0
        -- 0x00021700 LUI
        S.R14 = 0x2c0000
        -- 0x00021704 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00021708 LW
        S.R15 = S.mem[(S.R15 + (64))] or 0
        -- 0x0002170c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00021710 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x21880 else S.pc = 0x21714 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x216f8] = 7

EsoDoom.AotBlocks[0x21714] = function(S)
        -- 0x00021714 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021718 JAL
        S.pc = 0x21618
        return
end
EsoDoom.AotBlockInsnCounts[0x21714] = 2

EsoDoom.AotBlocks[0x2171c] = function(S)
        -- 0x0002171c LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021720 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021724 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x00021728 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002172c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021730 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021734 JAL
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x2171c] = 7

EsoDoom.AotBlocks[0x21728] = function(S)
        -- 0x00021728 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002172c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021730 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021734 JAL
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x21728] = 4

EsoDoom.AotBlocks[0x21738] = function(S)
        -- 0x00021738 SW
        S.mem[(S.R8 + (128))] = S.R0
        -- 0x0002173c ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00021740 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x214e8 else S.pc = 0x21744 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21738] = 3

EsoDoom.AotBlocks[0x21744] = function(S)
        -- 0x00021744 JAL
        S.pc = 0x2150c
        return
end
EsoDoom.AotBlockInsnCounts[0x21744] = 1

EsoDoom.AotBlocks[0x21748] = function(S)
        -- 0x00021748 LW
        S.R14 = S.mem[(S.R3 + (-716))] or 0
        -- 0x0002174c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffff7f)
        -- 0x00021750 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00021754 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00021758 BEQ
        if S.R14 == S.R15 then S.pc = 0x215b8 else S.pc = 0x2175c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21748] = 5

EsoDoom.AotBlocks[0x2175c] = function(S)
        -- 0x0002175c LW
        S.R15 = S.mem[(S.R3 + (-1024))] or 0
        -- 0x00021760 BNE
        if S.R15 ~= S.R0 then S.pc = 0x215b8 else S.pc = 0x21764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2175c] = 2

EsoDoom.AotBlocks[0x21764] = function(S)
        -- 0x00021764 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021768 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002176c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021770 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021774 JAL
        S.pc = 0x20ab8
        return
end
EsoDoom.AotBlockInsnCounts[0x21764] = 5

EsoDoom.AotBlocks[0x21778] = function(S)
        -- 0x00021778 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x0002177c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021780 LW
        S.R11 = S.mem[(S.R15 + (44))] or 0
        -- 0x00021784 JAL
        S.R1 = 0x21788
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x21778] = 4

EsoDoom.AotBlocks[0x21788] = function(S)
        -- 0x00021788 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x0002178c ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x80), 0xFFFFFFFF)
        -- 0x00021790 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00021794 JAL
        S.pc = 0x215b8
        return
end
EsoDoom.AotBlockInsnCounts[0x21788] = 4

EsoDoom.AotBlocks[0x21798] = function(S)
        -- 0x00021798 LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002179c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000217a0 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x000217a4 JAL
        S.R1 = 0x217a8
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x21798] = 4

EsoDoom.AotBlocks[0x217a8] = function(S)
        -- 0x000217a8 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x000217ac BNE
        if S.R10 ~= S.R0 then S.pc = 0x21658 else S.pc = 0x217b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x217a8] = 2

EsoDoom.AotBlocks[0x217b0] = function(S)
        -- 0x000217b0 LW
        S.R14 = S.mem[(S.R8 + (136))] or 0
        -- 0x000217b4 LUI
        S.R12 = 0x498000
        -- 0x000217b8 ADDI
        S.R12 = BitAnd((S.R12 + (980)), 0xFFFFFFFF)
        -- 0x000217bc SLLI
        S.R11 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000217c0 ADD
        S.R11 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x000217c4 SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x000217c8 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x000217cc LUI
        S.R16 = 0x498000
        -- 0x000217d0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000217d4 ADDI
        S.R6 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000217d8 ADDI
        S.R16 = BitAnd((S.R16 + (-172)), 0xFFFFFFFF)
        -- 0x000217dc SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000217e0 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x3)
        -- 0x000217e4 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000217e8 ADDI
        S.R28 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000217ec ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x000217f0 BEQ
        if S.R11 == S.R0 then S.pc = 0x21850 else S.pc = 0x217f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x217b0] = 17

EsoDoom.AotBlocks[0x217f4] = function(S)
        -- 0x000217f4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000217f8 BEQ
        if S.R13 == S.R28 then S.pc = 0x21658 else S.pc = 0x217fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x217f4] = 2

EsoDoom.AotBlocks[0x217fc] = function(S)
        -- 0x000217fc BEQ
        if S.R14 == S.R6 then S.pc = 0x21658 else S.pc = 0x21800 end
        return
end
EsoDoom.AotBlockInsnCounts[0x217fc] = 1

EsoDoom.AotBlocks[0x21800] = function(S)
        -- 0x00021800 LW
        S.R11 = S.mem[(S.R15 + (40))] or 0
        -- 0x00021804 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00021808 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x218a0 else S.pc = 0x2180c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21800] = 3

EsoDoom.AotBlocks[0x2180c] = function(S)
        -- 0x0002180c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00021810 SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00021814 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00021818 SW
        S.mem[(S.R2 + (4))] = S.R6
        -- 0x0002181c SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x00021820 JAL
        S.R1 = 0x21824
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x2180c] = 6

EsoDoom.AotBlocks[0x21824] = function(S)
        -- 0x00021824 LUI
        S.R14 = 0x498000
        -- 0x00021828 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002182c LW
        S.R6 = S.mem[(S.R2 + (4))] or 0
        -- 0x00021830 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021834 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021838 ADDI
        S.R28 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002183c ADDI
        S.R16 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x00021840 BNE
        if S.R10 ~= S.R0 then S.pc = 0x215b0 else S.pc = 0x21844 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21824] = 8

EsoDoom.AotBlocks[0x21844] = function(S)
        -- 0x00021844 LW
        S.R14 = S.mem[(S.R8 + (136))] or 0
        -- 0x00021848 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0002184c ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x00021850 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00021854 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00021858 SLLI
        S.R11 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0002185c ADD
        S.R11 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00021860 SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00021864 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00021868 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002186c SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00021870 SW
        S.mem[(S.R8 + (136))] = S.R14
        -- 0x00021874 ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00021878 BNE
        if S.R11 ~= S.R0 then S.pc = 0x217f4 else S.pc = 0x2187c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21844] = 14

EsoDoom.AotBlocks[0x21850] = function(S)
        -- 0x00021850 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00021854 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00021858 SLLI
        S.R11 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0002185c ADD
        S.R11 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00021860 SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00021864 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00021868 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002186c SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00021870 SW
        S.mem[(S.R8 + (136))] = S.R14
        -- 0x00021874 ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00021878 BNE
        if S.R11 ~= S.R0 then S.pc = 0x217f4 else S.pc = 0x2187c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21850] = 11

EsoDoom.AotBlocks[0x2187c] = function(S)
        -- 0x0002187c JAL
        S.pc = 0x21850
        return
end
EsoDoom.AotBlockInsnCounts[0x2187c] = 1

EsoDoom.AotBlocks[0x21880] = function(S)
        -- 0x00021880 LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021884 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021888 JAL
        S.R1 = 0x2188c
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x21880] = 3

EsoDoom.AotBlocks[0x2188c] = function(S)
        -- 0x0002188c LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021890 BEQ
        if S.R10 == S.R0 then S.pc = 0x21618 else S.pc = 0x21894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2188c] = 2

EsoDoom.AotBlocks[0x21894] = function(S)
        -- 0x00021894 LW
        S.R11 = S.mem[(S.R15 + (40))] or 0
        -- 0x00021898 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002189c JAL
        S.pc = 0x21728
        return
end
EsoDoom.AotBlockInsnCounts[0x21894] = 3

EsoDoom.AotBlocks[0x218a0] = function(S)
        -- 0x000218a0 ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x000218a4 JAL
        S.pc = 0x21850
        return
end
EsoDoom.AotBlockInsnCounts[0x218a0] = 2

EsoDoom.AotBlocks[0x218a8] = function(S)
        -- 0x000218a8 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x000218ac BEQ
        if S.R15 == S.R0 then S.pc = 0x2193c else S.pc = 0x218b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x218a8] = 2

