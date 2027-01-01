-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x63134] = function(S)
        -- 0x00063134 JAL
        S.pc = 0x630fc
        return
end
EsoDoom.AotBlockInsnCounts[0x63134] = 1

EsoDoom.AotBlocks[0x63138] = function(S)
        -- 0x00063138 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0006313c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62f5c else S.pc = 0x63140 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63138] = 2

EsoDoom.AotBlocks[0x63140] = function(S)
        -- 0x00063140 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063144 JAL
        S.pc = 0x63048
        return
end
EsoDoom.AotBlockInsnCounts[0x63140] = 2

EsoDoom.AotBlocks[0x63148] = function(S)
        -- 0x00063148 BNE
        if S.R16 ~= S.R0 then S.pc = 0x631f4 else S.pc = 0x6314c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63148] = 1

EsoDoom.AotBlocks[0x6314c] = function(S)
        -- 0x0006314c SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00063150 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6316c else S.pc = 0x63154 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6314c] = 2

EsoDoom.AotBlocks[0x63154] = function(S)
        -- 0x00063154 BEQ
        if S.R13 == S.R0 then S.pc = 0x6324c else S.pc = 0x63158 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63154] = 1

EsoDoom.AotBlocks[0x63158] = function(S)
        -- 0x00063158 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0006315c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x630bc else S.pc = 0x63160 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63158] = 2

EsoDoom.AotBlocks[0x63160] = function(S)
        -- 0x00063160 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063164 ADDI
        S.R11 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00063168 JAL
        S.pc = 0x62d78
        return
end
EsoDoom.AotBlockInsnCounts[0x63160] = 3

EsoDoom.AotBlocks[0x6316c] = function(S)
        -- 0x0006316c BNE
        if S.R13 ~= S.R0 then S.pc = 0x62d68 else S.pc = 0x63170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6316c] = 1

EsoDoom.AotBlocks[0x63170] = function(S)
        -- 0x00063170 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063174 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x62c0c else S.pc = 0x63178 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63170] = 2

EsoDoom.AotBlocks[0x63178] = function(S)
        -- 0x00063178 LUI
        S.R13 = 0xff800000
        -- 0x0006317c ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00063180 AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00063184 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063188 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0006318c JAL
        S.pc = 0x62b38
        return
end
EsoDoom.AotBlockInsnCounts[0x63178] = 6

EsoDoom.AotBlocks[0x63190] = function(S)
        -- 0x00063190 ANDI
        S.R17 = EsoDoom.BitAnd(S.R11, 0xf)
        -- 0x00063194 ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00063198 BEQ
        if S.R17 == S.R10 then S.pc = 0x632b4 else S.pc = 0x6319c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63190] = 3

EsoDoom.AotBlocks[0x6319c] = function(S)
        -- 0x0006319c SLTIU
        S.R11 = (S.R11 < 0xfffffffc) and 1 or 0
        -- 0x000631a0 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x000631a4 ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x000631a8 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x000631ac BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63294 else S.pc = 0x631b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6319c] = 5

EsoDoom.AotBlocks[0x631b0] = function(S)
        -- 0x000631b0 BEQ
        if S.R13 == S.R0 then S.pc = 0x63170 else S.pc = 0x631b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x631b0] = 1

EsoDoom.AotBlocks[0x631b4] = function(S)
        -- 0x000631b4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x000631b8 BEQ
        if S.R14 == S.R10 then S.pc = 0x62d68 else S.pc = 0x631bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x631b4] = 2

EsoDoom.AotBlocks[0x631bc] = function(S)
        -- 0x000631bc ADDI
        S.R14 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000631c0 SLTU
        S.R15 = (S.R14 < S.R15) and 1 or 0
        -- 0x000631c4 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000631c8 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000631cc JAL
        S.pc = 0x62d68
        return
end
EsoDoom.AotBlockInsnCounts[0x631bc] = 5

EsoDoom.AotBlocks[0x631d0] = function(S)
        -- 0x000631d0 BEQ
        if S.R16 == S.R0 then S.pc = 0x6308c else S.pc = 0x631d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x631d0] = 1

EsoDoom.AotBlocks[0x631d4] = function(S)
        -- 0x000631d4 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x000631d8 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6316c else S.pc = 0x631dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x631d4] = 2

EsoDoom.AotBlocks[0x631dc] = function(S)
        -- 0x000631dc SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x000631e0 BEQ
        if S.R13 == S.R0 then S.pc = 0x63210 else S.pc = 0x631e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x631dc] = 2

EsoDoom.AotBlocks[0x631e4] = function(S)
        -- 0x000631e4 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000631e8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62d78 else S.pc = 0x631ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x631e4] = 2

EsoDoom.AotBlocks[0x631ec] = function(S)
        -- 0x000631ec ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000631f0 JAL
        S.pc = 0x63048
        return
end
EsoDoom.AotBlockInsnCounts[0x631ec] = 2

EsoDoom.AotBlocks[0x631f4] = function(S)
        -- 0x000631f4 SLTIU
        S.R11 = (S.R11 < 0xfffffff8) and 1 or 0
        -- 0x000631f8 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x000631fc ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00063200 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00063204 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6328c else S.pc = 0x63208 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x631f4] = 5

EsoDoom.AotBlocks[0x63208] = function(S)
        -- 0x00063208 BNE
        if S.R13 ~= S.R0 then S.pc = 0x630a4 else S.pc = 0x6320c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63208] = 1

EsoDoom.AotBlocks[0x6320c] = function(S)
        -- 0x0006320c SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063210 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6322c else S.pc = 0x63214 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6320c] = 2

EsoDoom.AotBlocks[0x63210] = function(S)
        -- 0x00063210 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6322c else S.pc = 0x63214 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63210] = 1

EsoDoom.AotBlocks[0x63214] = function(S)
        -- 0x00063214 LUI
        S.R13 = 0xff800000
        -- 0x00063218 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0006321c AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00063220 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00063224 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063228 JAL
        S.pc = 0x62b38
        return
end
EsoDoom.AotBlockInsnCounts[0x63214] = 6

EsoDoom.AotBlocks[0x6322c] = function(S)
        -- 0x0006322c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00063230 SLLI
        S.R14 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x00063234 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00063238 SLLI
        S.R15 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x0006323c SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x00063240 ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063244 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063248 JAL
        S.pc = 0x62c28
        return
end
EsoDoom.AotBlockInsnCounts[0x6322c] = 8

EsoDoom.AotBlocks[0x6324c] = function(S)
        -- 0x0006324c SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063250 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6326c else S.pc = 0x63254 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6324c] = 2

EsoDoom.AotBlocks[0x63254] = function(S)
        -- 0x00063254 LUI
        S.R13 = 0xff800000
        -- 0x00063258 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0006325c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063260 AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00063264 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00063268 JAL
        S.pc = 0x62b38
        return
end
EsoDoom.AotBlockInsnCounts[0x63254] = 6

EsoDoom.AotBlocks[0x6326c] = function(S)
        -- 0x0006326c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00063270 SLLI
        S.R14 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x00063274 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00063278 SLLI
        S.R15 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x0006327c SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x00063280 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063284 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063288 JAL
        S.pc = 0x62c28
        return
end
EsoDoom.AotBlockInsnCounts[0x6326c] = 8

EsoDoom.AotBlocks[0x6328c] = function(S)
        -- 0x0006328c BNE
        if S.R13 ~= S.R0 then S.pc = 0x630fc else S.pc = 0x63290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6328c] = 1

EsoDoom.AotBlocks[0x63290] = function(S)
        -- 0x00063290 JAL
        S.pc = 0x63170
        return
end
EsoDoom.AotBlockInsnCounts[0x63290] = 1

EsoDoom.AotBlocks[0x63294] = function(S)
        -- 0x00063294 BEQ
        if S.R13 == S.R0 then S.pc = 0x6324c else S.pc = 0x63298 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63294] = 1

EsoDoom.AotBlocks[0x63298] = function(S)
        -- 0x00063298 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x0006329c BEQ
        if S.R14 == S.R10 then S.pc = 0x630b4 else S.pc = 0x632a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63298] = 2

EsoDoom.AotBlocks[0x632a0] = function(S)
        -- 0x000632a0 ADDI
        S.R14 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000632a4 SLTU
        S.R15 = (S.R14 < S.R15) and 1 or 0
        -- 0x000632a8 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000632ac ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000632b0 JAL
        S.pc = 0x630b4
        return
end
EsoDoom.AotBlockInsnCounts[0x632a0] = 5

EsoDoom.AotBlocks[0x632b4] = function(S)
        -- 0x000632b4 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x000632b8 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x632cc else S.pc = 0x632bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x632b4] = 2

EsoDoom.AotBlocks[0x632bc] = function(S)
        -- 0x000632bc BEQ
        if S.R13 == S.R0 then S.pc = 0x63170 else S.pc = 0x632c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x632bc] = 1

EsoDoom.AotBlocks[0x632c0] = function(S)
        -- 0x000632c0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x000632c4 BNE
        if S.R14 ~= S.R17 then S.pc = 0x631bc else S.pc = 0x632c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x632c0] = 2

EsoDoom.AotBlocks[0x632c8] = function(S)
        -- 0x000632c8 JAL
        S.pc = 0x62d68
        return
end
EsoDoom.AotBlockInsnCounts[0x632c8] = 1

EsoDoom.AotBlocks[0x632cc] = function(S)
        -- 0x000632cc BEQ
        if S.R13 == S.R0 then S.pc = 0x6324c else S.pc = 0x632d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x632cc] = 1

EsoDoom.AotBlocks[0x632d0] = function(S)
        -- 0x000632d0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x000632d4 BNE
        if S.R14 ~= S.R17 then S.pc = 0x632a0 else S.pc = 0x632d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x632d0] = 2

EsoDoom.AotBlocks[0x632d8] = function(S)
        -- 0x000632d8 JAL
        S.pc = 0x630b4
        return
end
EsoDoom.AotBlockInsnCounts[0x632d8] = 1

EsoDoom.AotBlocks[0x632dc] = function(S)
        -- 0x000632dc ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000632e0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000632e4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R11, 0x1)
        -- 0x000632e8 BEQ
        if S.R13 == S.R0 then S.pc = 0x632f0 else S.pc = 0x632ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x632dc] = 4

EsoDoom.AotBlocks[0x632e4] = function(S)
        -- 0x000632e4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R11, 0x1)
        -- 0x000632e8 BEQ
        if S.R13 == S.R0 then S.pc = 0x632f0 else S.pc = 0x632ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x632e4] = 2

EsoDoom.AotBlocks[0x632ec] = function(S)
        -- 0x000632ec ADD
        S.R10 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000632f0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x000632f4 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000632f8 BNE
        if S.R11 ~= S.R0 then S.pc = 0x632e4 else S.pc = 0x632fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x632ec] = 4

EsoDoom.AotBlocks[0x632f0] = function(S)
        -- 0x000632f0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x000632f4 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000632f8 BNE
        if S.R11 ~= S.R0 then S.pc = 0x632e4 else S.pc = 0x632fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x632f0] = 3

EsoDoom.AotBlocks[0x632fc] = function(S)
        -- 0x000632fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x632fc] = 1

EsoDoom.AotBlocks[0x63300] = function(S)
        -- 0x00063300 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00063304 ADDI
        S.R5 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00063308 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0006330c ADDI
        S.R7 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00063310 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00063314 ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00063318 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006331c ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063320 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063324 ADD
        S.R17 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x00063328 ANDI
        S.R29 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0006332c ADD
        S.R30 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00063330 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00063334 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x00063338 SLTU
        S.R31 = (S.R17 < S.R16) and 1 or 0
        -- 0x0006333c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00063340 BEQ
        if S.R29 == S.R0 then S.pc = 0x6334c else S.pc = 0x63344 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63300] = 17

EsoDoom.AotBlocks[0x63324] = function(S)
        -- 0x00063324 ADD
        S.R17 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x00063328 ANDI
        S.R29 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0006332c ADD
        S.R30 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00063330 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00063334 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x00063338 SLTU
        S.R31 = (S.R17 < S.R16) and 1 or 0
        -- 0x0006333c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00063340 BEQ
        if S.R29 == S.R0 then S.pc = 0x6334c else S.pc = 0x63344 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63324] = 8

EsoDoom.AotBlocks[0x63344] = function(S)
        -- 0x00063344 ADDI
        S.R16 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00063348 ADD
        S.R6 = BitAnd((S.R31 + S.R30), 0xFFFFFFFF)
        -- 0x0006334c SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00063350 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R28), 0xFFFFFFFF)
        -- 0x00063354 BNE
        if S.R14 ~= S.R0 then S.pc = 0x63324 else S.pc = 0x63358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63344] = 5

EsoDoom.AotBlocks[0x6334c] = function(S)
        -- 0x0006334c SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00063350 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R28), 0xFFFFFFFF)
        -- 0x00063354 BNE
        if S.R14 ~= S.R0 then S.pc = 0x63324 else S.pc = 0x63358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6334c] = 3

EsoDoom.AotBlocks[0x63358] = function(S)
        -- 0x00063358 BEQ
        if S.R11 == S.R0 then S.pc = 0x63368 else S.pc = 0x6335c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63358] = 1

EsoDoom.AotBlocks[0x6335c] = function(S)
        -- 0x0006335c ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00063360 JAL
        S.R1 = 0x63364
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x6335c] = 2

EsoDoom.AotBlocks[0x63364] = function(S)
        -- 0x00063364 ADD
        S.R6 = BitAnd((S.R10 + S.R6), 0xFFFFFFFF)
        -- 0x00063368 BEQ
        if S.R5 == S.R0 then S.pc = 0x6337c else S.pc = 0x6336c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63364] = 2

EsoDoom.AotBlocks[0x63368] = function(S)
        -- 0x00063368 BEQ
        if S.R5 == S.R0 then S.pc = 0x6337c else S.pc = 0x6336c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63368] = 1

EsoDoom.AotBlocks[0x6336c] = function(S)
        -- 0x0006336c ADDI
        S.R10 = BitAnd((S.R7 + (0)), 0xFFFFFFFF)
        -- 0x00063370 ADDI
        S.R11 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x00063374 JAL
        S.R1 = 0x63378
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x6336c] = 3

EsoDoom.AotBlocks[0x63378] = function(S)
        -- 0x00063378 ADD
        S.R6 = BitAnd((S.R10 + S.R6), 0xFFFFFFFF)
        -- 0x0006337c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063380 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00063384 ADDI
        S.R11 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00063388 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0006338c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63378] = 6

EsoDoom.AotBlocks[0x6337c] = function(S)
        -- 0x0006337c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063380 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00063384 ADDI
        S.R11 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00063388 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0006338c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6337c] = 5

EsoDoom.AotBlocks[0x63390] = function(S)
        -- 0x00063390 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x633f0 else S.pc = 0x63394 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63390] = 1

EsoDoom.AotBlocks[0x63394] = function(S)
        -- 0x00063394 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63400 else S.pc = 0x63398 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63394] = 1

EsoDoom.AotBlocks[0x63398] = function(S)
        -- 0x00063398 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0006339c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000633a0 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000633a4 BEQ
        if S.R12 == S.R0 then S.pc = 0x633dc else S.pc = 0x633a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63398] = 4

EsoDoom.AotBlocks[0x633a8] = function(S)
        -- 0x000633a8 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000633ac BGEU
        if S.R12 >= S.R11 then S.pc = 0x633c0 else S.pc = 0x633b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x633a8] = 2

EsoDoom.AotBlocks[0x633b0] = function(S)
        -- 0x000633b0 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x633c0 else S.pc = 0x633b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x633b0] = 1

EsoDoom.AotBlocks[0x633b4] = function(S)
        -- 0x000633b4 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000633b8 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x000633bc BLTU
        if S.R12 < S.R11 then S.pc = 0x633b0 else S.pc = 0x633c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x633b4] = 3

EsoDoom.AotBlocks[0x633c0] = function(S)
        -- 0x000633c0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000633c4 BLTU
        if S.R11 < S.R12 then S.pc = 0x633d0 else S.pc = 0x633c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x633c0] = 2

EsoDoom.AotBlocks[0x633c4] = function(S)
        -- 0x000633c4 BLTU
        if S.R11 < S.R12 then S.pc = 0x633d0 else S.pc = 0x633c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x633c4] = 1

EsoDoom.AotBlocks[0x633c8] = function(S)
        -- 0x000633c8 SUB
        S.R11 = BitAnd((S.R11 - S.R12), 0xFFFFFFFF)
        -- 0x000633cc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x000633d0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x000633d4 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x000633d8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x633c4 else S.pc = 0x633dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x633c8] = 5

EsoDoom.AotBlocks[0x633d0] = function(S)
        -- 0x000633d0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x000633d4 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x000633d8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x633c4 else S.pc = 0x633dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x633d0] = 3

EsoDoom.AotBlocks[0x633dc] = function(S)
        -- 0x000633dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x633dc] = 1

EsoDoom.AotBlocks[0x633e0] = function(S)
        -- 0x000633e0 ADDI
        S.R5 = BitAnd((S.R1 + (0)), 0xFFFFFFFF)
        -- 0x000633e4 JAL
        S.R1 = 0x633e8
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x633e0] = 2

EsoDoom.AotBlocks[0x633e8] = function(S)
        -- 0x000633e8 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000633ec JALR
        do local t = S.R5 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x633e8] = 2

EsoDoom.AotBlocks[0x633f0] = function(S)
        -- 0x000633f0 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000633f4 BLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63404 else S.pc = 0x633f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x633f0] = 2

EsoDoom.AotBlocks[0x633f8] = function(S)
        -- 0x000633f8 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x000633fc JAL
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x633f8] = 2

EsoDoom.AotBlocks[0x63400] = function(S)
        -- 0x00063400 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x00063404 ADDI
        S.R5 = BitAnd((S.R1 + (0)), 0xFFFFFFFF)
        -- 0x00063408 JAL
        S.R1 = 0x6340c
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x63400] = 3

EsoDoom.AotBlocks[0x63404] = function(S)
        -- 0x00063404 ADDI
        S.R5 = BitAnd((S.R1 + (0)), 0xFFFFFFFF)
        -- 0x00063408 JAL
        S.R1 = 0x6340c
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x63404] = 2

EsoDoom.AotBlocks[0x6340c] = function(S)
        -- 0x0006340c SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00063410 JALR
        do local t = S.R5 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6340c] = 2

EsoDoom.AotBlocks[0x63414] = function(S)
        -- 0x00063414 ADDI
        S.R5 = BitAnd((S.R1 + (0)), 0xFFFFFFFF)
        -- 0x00063418 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6342c else S.pc = 0x6341c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63414] = 2

EsoDoom.AotBlocks[0x6341c] = function(S)
        -- 0x0006341c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63434 else S.pc = 0x63420 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6341c] = 1

EsoDoom.AotBlocks[0x63420] = function(S)
        -- 0x00063420 JAL
        S.R1 = 0x63424
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x63420] = 1

EsoDoom.AotBlocks[0x63424] = function(S)
        -- 0x00063424 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00063428 JALR
        do local t = S.R5 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63424] = 2

EsoDoom.AotBlocks[0x6342c] = function(S)
        -- 0x0006342c SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x00063430 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63420 else S.pc = 0x63434 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6342c] = 2

EsoDoom.AotBlocks[0x63434] = function(S)
        -- 0x00063434 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00063438 JAL
        S.R1 = 0x6343c
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x63434] = 2

EsoDoom.AotBlocks[0x6343c] = function(S)
        -- 0x0006343c SUB
        S.R10 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x00063440 JALR
        do local t = S.R5 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6343c] = 2

EsoDoom.AotBlocks[0x63444] = function(S)
        -- 0x00063444 LUI
        S.R15 = 0x10000
        -- 0x00063448 BGEU
        if S.R10 >= S.R15 then S.pc = 0x6347c else S.pc = 0x6344c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63444] = 2

EsoDoom.AotBlocks[0x6344c] = function(S)
        -- 0x0006344c SLTIU
        S.R15 = (S.R10 < 0x100) and 1 or 0
        -- 0x00063450 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x00063454 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00063458 ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0006345c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00063460 SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00063464 AUIPC
        S.R15 = 0x483464
        -- 0x00063468 ADDI
        S.R15 = BitAnd((S.R15 + (1920)), 0xFFFFFFFF)
        -- 0x0006346c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00063470 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00063474 SUB
        S.R10 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00063478 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6344c] = 12

EsoDoom.AotBlocks[0x6347c] = function(S)
        -- 0x0006347c LUI
        S.R15 = 0x1000000
        -- 0x00063480 BGEU
        if S.R10 >= S.R15 then S.pc = 0x634a8 else S.pc = 0x63484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6347c] = 2

EsoDoom.AotBlocks[0x63484] = function(S)
        -- 0x00063484 ADDI
        S.R14 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00063488 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0006348c SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00063490 AUIPC
        S.R15 = 0x483490
        -- 0x00063494 ADDI
        S.R15 = BitAnd((S.R15 + (1876)), 0xFFFFFFFF)
        -- 0x00063498 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0006349c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000634a0 SUB
        S.R10 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x000634a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63484] = 9

EsoDoom.AotBlocks[0x634a8] = function(S)
        -- 0x000634a8 ADDI
        S.R15 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x000634ac SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x000634b0 AUIPC
        S.R15 = 0x4834b0
        -- 0x000634b4 ADDI
        S.R15 = BitAnd((S.R15 + (1844)), 0xFFFFFFFF)
        -- 0x000634b8 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000634bc LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000634c0 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000634c4 SUB
        S.R10 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x000634c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x634a8] = 9

EsoDoom.AotBlocks[0x634cc] = function(S)
        -- 0x000634cc ADDI
        S.R17 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x000634d0 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x634d4
        return
end
EsoDoom.AotBlockInsnCounts[0x634cc] = 2

EsoDoom.AotBlocks[0x634d4] = function(S)
        -- 0x000634d4 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x634dc else S.pc = 0x634d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x634d4] = 1

EsoDoom.AotBlocks[0x634d8] = function(S)
        -- 0x000634d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x634d8] = 1

EsoDoom.AotBlocks[0x634dc] = function(S)
        -- 0x000634dc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000634e0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000634e4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000634e8 JAL
        S.R1 = 0x634ec
        S.pc = 0x545b0
        return
end
EsoDoom.AotBlockInsnCounts[0x634dc] = 4

EsoDoom.AotBlocks[0x634ec] = function(S)
        -- 0x000634ec LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000634f0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000634f4 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000634f8 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000634fc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063500 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00063504 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00063508 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x634ec] = 8

EsoDoom.AotBlocks[0x6350c] = function(S)
        -- 0x0006350c ADDI
        S.R17 = BitAnd((S.R0 + (93)), 0xFFFFFFFF)
        -- 0x00063510 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63514
        return
end
EsoDoom.AotBlockInsnCounts[0x6350c] = 2

EsoDoom.AotBlocks[0x63514] = function(S)
        -- 0x00063514 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6351c else S.pc = 0x63518 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63514] = 1

EsoDoom.AotBlocks[0x63518] = function(S)
        -- 0x00063518 JAL
        S.pc = 0x63518
        return
end
EsoDoom.AotBlockInsnCounts[0x63518] = 1

EsoDoom.AotBlocks[0x6351c] = function(S)
        -- 0x0006351c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00063520 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00063524 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00063528 JAL
        S.R1 = 0x6352c
        S.pc = 0x545b0
        return
end
EsoDoom.AotBlockInsnCounts[0x6351c] = 4

EsoDoom.AotBlocks[0x6352c] = function(S)
        -- 0x0006352c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063530 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00063534 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00063538 JAL
        S.pc = 0x63538
        return
end
EsoDoom.AotBlockInsnCounts[0x6352c] = 4

EsoDoom.AotBlocks[0x63538] = function(S)
        -- 0x00063538 JAL
        S.pc = 0x63538
        return
end
EsoDoom.AotBlockInsnCounts[0x63538] = 1

EsoDoom.AotBlocks[0x6353c] = function(S)
        -- 0x0006353c ADDI
        S.R2 = BitAnd((S.R2 + (-160)), 0xFFFFFFFF)
        -- 0x00063540 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00063544 SW
        S.mem[(S.R2 + (156))] = S.R1
        -- 0x00063548 SW
        S.mem[(S.R2 + (152))] = S.R8
        -- 0x0006354c ADDI
        S.R17 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00063550 ADDI
        S.R11 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00063554 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63558
        return
end
EsoDoom.AotBlockInsnCounts[0x6353c] = 7

EsoDoom.AotBlocks[0x63558] = function(S)
        -- 0x00063558 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006355c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63580 else S.pc = 0x63560 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63558] = 2

EsoDoom.AotBlocks[0x63560] = function(S)
        -- 0x00063560 ADDI
        S.R11 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00063564 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00063568 JAL
        S.R1 = 0x6356c
        S.pc = 0x6387c
        return
end
EsoDoom.AotBlockInsnCounts[0x63560] = 3

EsoDoom.AotBlocks[0x6356c] = function(S)
        -- 0x0006356c LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x00063570 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00063574 LW
        S.R8 = S.mem[(S.R2 + (152))] or 0
        -- 0x00063578 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0006357c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6356c] = 5

EsoDoom.AotBlocks[0x63580] = function(S)
        -- 0x00063580 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00063584 SUB
        S.R8 = BitAnd((S.R0 - S.R8), 0xFFFFFFFF)
        -- 0x00063588 JAL
        S.R1 = 0x6358c
        S.pc = 0x545b0
        return
end
EsoDoom.AotBlockInsnCounts[0x63580] = 3

EsoDoom.AotBlocks[0x6358c] = function(S)
        -- 0x0006358c SW
        S.mem[(S.R10 + (0))] = S.R8
        -- 0x00063590 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063594 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063598 JAL
        S.pc = 0x63560
        return
end
EsoDoom.AotBlockInsnCounts[0x6358c] = 4

EsoDoom.AotBlocks[0x6359c] = function(S)
        -- 0x0006359c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000635a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6359c] = 2

EsoDoom.AotBlocks[0x635a4] = function(S)
        -- 0x000635a4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000635a8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000635ac SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000635b0 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000635b4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000635b8 ADDI
        S.R17 = BitAnd((S.R0 + (403)), 0xFFFFFFFF)
        -- 0x000635bc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000635c0 ADDI
        S.R11 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x000635c4 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x635c8
        return
end
EsoDoom.AotBlockInsnCounts[0x635a4] = 9

EsoDoom.AotBlocks[0x635c8] = function(S)
        -- 0x000635c8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000635cc BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63608 else S.pc = 0x635d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x635c8] = 2

EsoDoom.AotBlocks[0x635d0] = function(S)
        -- 0x000635d0 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x000635d4 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x000635d8 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x000635dc SW
        S.mem[(S.R9 + (0))] = S.R14
        -- 0x000635e0 SW
        S.mem[(S.R9 + (4))] = S.R15
        -- 0x000635e4 ADDI
        S.R11 = BitAnd((S.R0 + (1000)), 0xFFFFFFFF)
        -- 0x000635e8 JAL
        S.R1 = 0x635ec
        S.pc = 0x63390
        return
end
EsoDoom.AotBlockInsnCounts[0x635d0] = 7

EsoDoom.AotBlocks[0x635ec] = function(S)
        -- 0x000635ec SW
        S.mem[(S.R9 + (8))] = S.R10
        -- 0x000635f0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000635f4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000635f8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000635fc LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00063600 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00063604 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x635ec] = 7

EsoDoom.AotBlocks[0x63608] = function(S)
        -- 0x00063608 SUB
        S.R8 = BitAnd((S.R0 - S.R8), 0xFFFFFFFF)
        -- 0x0006360c JAL
        S.R1 = 0x63610
        S.pc = 0x545b0
        return
end
EsoDoom.AotBlockInsnCounts[0x63608] = 2

EsoDoom.AotBlocks[0x63610] = function(S)
        -- 0x00063610 SW
        S.mem[(S.R10 + (0))] = S.R8
        -- 0x00063614 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063618 JAL
        S.pc = 0x635d0
        return
end
EsoDoom.AotBlockInsnCounts[0x63610] = 3

EsoDoom.AotBlocks[0x6361c] = function(S)
        -- 0x0006361c ADDI
        S.R2 = BitAnd((S.R2 + (-112)), 0xFFFFFFFF)
        -- 0x00063620 ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x00063624 SW
        S.mem[(S.R2 + (108))] = S.R1
        -- 0x00063628 JAL
        S.R1 = 0x6362c
        S.pc = 0x6353c
        return
end
EsoDoom.AotBlockInsnCounts[0x6361c] = 4

EsoDoom.AotBlocks[0x6362c] = function(S)
        -- 0x0006362c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063630 BEQ
        if S.R10 == S.R15 then S.pc = 0x6364c else S.pc = 0x63634 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6362c] = 2

EsoDoom.AotBlocks[0x63634] = function(S)
        -- 0x00063634 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063638 LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x0006363c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 13), 0xFFFFFFFF)
        -- 0x00063640 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x00063644 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x00063648 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63634] = 6

EsoDoom.AotBlocks[0x6364c] = function(S)
        -- 0x0006364c LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x00063650 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063654 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x00063658 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6364c] = 4

EsoDoom.AotBlocks[0x6365c] = function(S)
        -- 0x0006365c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00063660 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00063664 JAL
        S.R1 = 0x63668
        S.pc = 0x545b0
        return
end
EsoDoom.AotBlockInsnCounts[0x6365c] = 3

EsoDoom.AotBlocks[0x63668] = function(S)
        -- 0x00063668 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0006366c ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00063670 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00063674 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063678 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0006367c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63668] = 6

EsoDoom.AotBlocks[0x63680] = function(S)
        -- 0x00063680 ADDI
        S.R17 = BitAnd((S.R0 + (1025)), 0xFFFFFFFF)
        -- 0x00063684 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63688
        return
end
EsoDoom.AotBlockInsnCounts[0x63680] = 2

EsoDoom.AotBlocks[0x63688] = function(S)
        -- 0x00063688 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63690 else S.pc = 0x6368c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63688] = 1

EsoDoom.AotBlocks[0x6368c] = function(S)
        -- 0x0006368c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6368c] = 1

EsoDoom.AotBlocks[0x63690] = function(S)
        -- 0x00063690 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00063694 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00063698 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0006369c JAL
        S.R1 = 0x636a0
        S.pc = 0x545b0
        return
end
EsoDoom.AotBlockInsnCounts[0x63690] = 4

EsoDoom.AotBlocks[0x636a0] = function(S)
        -- 0x000636a0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000636a4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000636a8 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000636ac SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000636b0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000636b4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000636b8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000636bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x636a0] = 8

EsoDoom.AotBlocks[0x636c0] = function(S)
        -- 0x000636c0 ADDI
        S.R17 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x000636c4 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x636c8
        return
end
EsoDoom.AotBlockInsnCounts[0x636c0] = 2

EsoDoom.AotBlocks[0x636c8] = function(S)
        -- 0x000636c8 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x636d0 else S.pc = 0x636cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x636c8] = 1

EsoDoom.AotBlocks[0x636cc] = function(S)
        -- 0x000636cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x636cc] = 1

EsoDoom.AotBlocks[0x636d0] = function(S)
        -- 0x000636d0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000636d4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000636d8 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000636dc JAL
        S.R1 = 0x636e0
        S.pc = 0x545b0
        return
end
EsoDoom.AotBlockInsnCounts[0x636d0] = 4

EsoDoom.AotBlocks[0x636e0] = function(S)
        -- 0x000636e0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000636e4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000636e8 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000636ec SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000636f0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000636f4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000636f8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000636fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x636e0] = 8

EsoDoom.AotBlocks[0x63700] = function(S)
        -- 0x00063700 ADDI
        S.R17 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x00063704 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63708
        return
end
EsoDoom.AotBlockInsnCounts[0x63700] = 2

EsoDoom.AotBlocks[0x63708] = function(S)
        -- 0x00063708 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63710 else S.pc = 0x6370c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63708] = 1

EsoDoom.AotBlocks[0x6370c] = function(S)
        -- 0x0006370c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6370c] = 1

EsoDoom.AotBlocks[0x63710] = function(S)
        -- 0x00063710 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00063714 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00063718 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0006371c JAL
        S.R1 = 0x63720
        S.pc = 0x545b0
        return
end
EsoDoom.AotBlockInsnCounts[0x63710] = 4

EsoDoom.AotBlocks[0x63720] = function(S)
        -- 0x00063720 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063724 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00063728 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0006372c SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00063730 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063734 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00063738 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0006373c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63720] = 8

EsoDoom.AotBlocks[0x63740] = function(S)
        -- 0x00063740 ADDI
        S.R17 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00063744 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63748
        return
end
EsoDoom.AotBlockInsnCounts[0x63740] = 2

EsoDoom.AotBlocks[0x63748] = function(S)
        -- 0x00063748 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63750 else S.pc = 0x6374c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63748] = 1

EsoDoom.AotBlocks[0x6374c] = function(S)
        -- 0x0006374c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6374c] = 1

EsoDoom.AotBlocks[0x63750] = function(S)
        -- 0x00063750 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00063754 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00063758 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0006375c JAL
        S.R1 = 0x63760
        S.pc = 0x545b0
        return
end
EsoDoom.AotBlockInsnCounts[0x63750] = 4

EsoDoom.AotBlocks[0x63760] = function(S)
        -- 0x00063760 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063764 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00063768 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0006376c SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00063770 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063774 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00063778 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0006377c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63760] = 8

EsoDoom.AotBlocks[0x63780] = function(S)
        -- 0x00063780 ADDI
        S.R13 = BitAnd((S.R3 + (812)), 0xFFFFFFFF)
        -- 0x00063784 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x00063788 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0006378c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00063790 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00063794 BNE
        if S.R15 ~= S.R0 then S.pc = 0x637b4 else S.pc = 0x63798 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63780] = 6

EsoDoom.AotBlocks[0x63798] = function(S)
        -- 0x00063798 ADDI
        S.R17 = BitAnd((S.R0 + (214)), 0xFFFFFFFF)
        -- 0x0006379c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000637a0 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x637a4
        return
end
EsoDoom.AotBlockInsnCounts[0x63798] = 3

EsoDoom.AotBlocks[0x637a4] = function(S)
        -- 0x000637a4 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000637a8 BEQ
        if S.R10 == S.R15 then S.pc = 0x637e0 else S.pc = 0x637ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x637a4] = 2

EsoDoom.AotBlocks[0x637ac] = function(S)
        -- 0x000637ac ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000637b0 SW
        S.mem[(S.R13 + (0))] = S.R10
        -- 0x000637b4 ADD
        S.R10 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000637b8 ADDI
        S.R17 = BitAnd((S.R0 + (214)), 0xFFFFFFFF)
        -- 0x000637bc ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x637c0
        return
end
EsoDoom.AotBlockInsnCounts[0x637ac] = 5

EsoDoom.AotBlocks[0x637b4] = function(S)
        -- 0x000637b4 ADD
        S.R10 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000637b8 ADDI
        S.R17 = BitAnd((S.R0 + (214)), 0xFFFFFFFF)
        -- 0x000637bc ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x637c0
        return
end
EsoDoom.AotBlockInsnCounts[0x637b4] = 3

EsoDoom.AotBlocks[0x637c0] = function(S)
        -- 0x000637c0 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x000637c4 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000637c8 BNE
        if S.R10 ~= S.R14 then S.pc = 0x637e0 else S.pc = 0x637cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x637c0] = 3

EsoDoom.AotBlocks[0x637cc] = function(S)
        -- 0x000637cc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000637d0 SW
        S.mem[(S.R13 + (0))] = S.R10
        -- 0x000637d4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000637d8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000637dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x637cc] = 5

EsoDoom.AotBlocks[0x637e0] = function(S)
        -- 0x000637e0 JAL
        S.R1 = 0x637e4
        S.pc = 0x545b0
        return
end
EsoDoom.AotBlockInsnCounts[0x637e0] = 1

EsoDoom.AotBlocks[0x637e4] = function(S)
        -- 0x000637e4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000637e8 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x000637ec SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000637f0 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000637f4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000637f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x637e4] = 6

EsoDoom.AotBlocks[0x637fc] = function(S)
        -- 0x000637fc ADDI
        S.R17 = BitAnd((S.R0 + (1026)), 0xFFFFFFFF)
        -- 0x00063800 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63804
        return
end
EsoDoom.AotBlockInsnCounts[0x637fc] = 2

EsoDoom.AotBlocks[0x63804] = function(S)
        -- 0x00063804 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6380c else S.pc = 0x63808 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63804] = 1

EsoDoom.AotBlocks[0x63808] = function(S)
        -- 0x00063808 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63808] = 1

EsoDoom.AotBlocks[0x6380c] = function(S)
        -- 0x0006380c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00063810 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00063814 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00063818 JAL
        S.R1 = 0x6381c
        S.pc = 0x545b0
        return
end
EsoDoom.AotBlockInsnCounts[0x6380c] = 4

EsoDoom.AotBlocks[0x6381c] = function(S)
        -- 0x0006381c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063820 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00063824 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00063828 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0006382c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063830 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00063834 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00063838 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6381c] = 8

EsoDoom.AotBlocks[0x6383c] = function(S)
        -- 0x0006383c ADDI
        S.R17 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x00063840 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63844
        return
end
EsoDoom.AotBlockInsnCounts[0x6383c] = 2

EsoDoom.AotBlocks[0x63844] = function(S)
        -- 0x00063844 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6384c else S.pc = 0x63848 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63844] = 1

EsoDoom.AotBlocks[0x63848] = function(S)
        -- 0x00063848 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63848] = 1

EsoDoom.AotBlocks[0x6384c] = function(S)
        -- 0x0006384c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00063850 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00063854 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00063858 JAL
        S.R1 = 0x6385c
        S.pc = 0x545b0
        return
end
EsoDoom.AotBlockInsnCounts[0x6384c] = 4

EsoDoom.AotBlocks[0x6385c] = function(S)
        -- 0x0006385c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063860 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00063864 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00063868 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0006386c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063870 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00063874 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00063878 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6385c] = 8

EsoDoom.AotBlocks[0x6387c] = function(S)
        -- 0x0006387c LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00063880 LW
        S.R14 = S.mem[(S.R11 + (8))] or 0
        -- 0x00063884 LW
        S.R15 = S.mem[(S.R11 + (16))] or 0
        -- 0x00063888 LW
        S.R7 = S.mem[(S.R11 + (20))] or 0
        -- 0x0006388c LW
        S.R5 = S.mem[(S.R11 + (24))] or 0
        -- 0x00063890 LW
        S.R31 = S.mem[(S.R11 + (28))] or 0
        -- 0x00063894 LW
        S.R30 = S.mem[(S.R11 + (32))] or 0
        -- 0x00063898 LW
        S.R29 = S.mem[(S.R11 + (48))] or 0
        -- 0x0006389c LW
        S.R28 = S.mem[(S.R11 + (64))] or 0
        -- 0x000638a0 LW
        S.R6 = S.mem[(S.R11 + (56))] or 0
        -- 0x000638a4 LW
        S.R16 = S.mem[(S.R11 + (72))] or 0
        -- 0x000638a8 LW
        S.R17 = S.mem[(S.R11 + (76))] or 0
        -- 0x000638ac LW
        S.R12 = S.mem[(S.R11 + (88))] or 0
        -- 0x000638b0 SH
        do local a = S.R10 + (0)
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
        -- 0x000638b4 SH
        do local a = S.R10 + (2)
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
        -- 0x000638b8 LW
        S.R13 = S.mem[(S.R11 + (92))] or 0
        -- 0x000638bc LW
        S.R14 = S.mem[(S.R11 + (104))] or 0
        -- 0x000638c0 SW
        S.mem[(S.R10 + (4))] = S.R15
        -- 0x000638c4 LW
        S.R15 = S.mem[(S.R11 + (108))] or 0
        -- 0x000638c8 SH
        do local a = S.R10 + (8)
          local v = S.R7; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x000638cc SH
        do local a = S.R10 + (10)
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
        -- 0x000638d0 SH
        do local a = S.R10 + (12)
          local v = S.R31; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x000638d4 SH
        do local a = S.R10 + (14)
          local v = S.R30; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x000638d8 SW
        S.mem[(S.R10 + (16))] = S.R29
        -- 0x000638dc SW
        S.mem[(S.R10 + (76))] = S.R28
        -- 0x000638e0 SW
        S.mem[(S.R10 + (72))] = S.R6
        -- 0x000638e4 SW
        S.mem[(S.R10 + (24))] = S.R16
        -- 0x000638e8 SW
        S.mem[(S.R10 + (28))] = S.R17
        -- 0x000638ec SW
        S.mem[(S.R10 + (40))] = S.R12
        -- 0x000638f0 SW
        S.mem[(S.R10 + (44))] = S.R13
        -- 0x000638f4 SW
        S.mem[(S.R10 + (56))] = S.R14
        -- 0x000638f8 SW
        S.mem[(S.R10 + (60))] = S.R15
        -- 0x000638fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6387c] = 33

