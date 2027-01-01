-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x60138] = function(S)
        -- 0x00060138 ADDI
        S.R31 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0006013c AUIPC
        S.R24 = 0x48013c
        -- 0x00060140 ADDI
        S.R24 = BitAnd((S.R24 + (1372)), 0xFFFFFFFF)
        -- 0x00060144 BGE
        do local a = S.R31; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x601fc else S.pc = 0x60148 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60138] = 4

EsoDoom.AotBlocks[0x60148] = function(S)
        -- 0x00060148 ADDI
        S.R15 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0006014c ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060150 ADDI
        S.R27 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00060154 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060158 ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0006015c SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x00060160 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060164 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x00060168 SW
        S.mem[(S.R2 + (48))] = S.R13
        -- 0x0006016c AUIPC
        S.R22 = 0x48016c
        -- 0x00060170 ADDI
        S.R22 = BitAnd((S.R22 + (1324)), 0xFFFFFFFF)
        -- 0x00060174 ADDI
        S.R24 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00060178 JAL
        S.pc = 0x60184
        return
end
EsoDoom.AotBlockInsnCounts[0x60148] = 13

EsoDoom.AotBlocks[0x6014c] = function(S)
        -- 0x0006014c ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060150 ADDI
        S.R27 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00060154 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060158 ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0006015c SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x00060160 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060164 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x00060168 SW
        S.mem[(S.R2 + (48))] = S.R13
        -- 0x0006016c AUIPC
        S.R22 = 0x48016c
        -- 0x00060170 ADDI
        S.R22 = BitAnd((S.R22 + (1324)), 0xFFFFFFFF)
        -- 0x00060174 ADDI
        S.R24 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00060178 JAL
        S.pc = 0x60184
        return
end
EsoDoom.AotBlockInsnCounts[0x6014c] = 12

EsoDoom.AotBlocks[0x60170] = function(S)
        -- 0x00060170 ADDI
        S.R22 = BitAnd((S.R22 + (1324)), 0xFFFFFFFF)
        -- 0x00060174 ADDI
        S.R24 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00060178 JAL
        S.pc = 0x60184
        return
end
EsoDoom.AotBlockInsnCounts[0x60170] = 3

EsoDoom.AotBlocks[0x6017c] = function(S)
        -- 0x0006017c ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x00060180 BGE
        do local a = S.R31; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x601d4 else S.pc = 0x60184 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6017c] = 2

EsoDoom.AotBlocks[0x60184] = function(S)
        -- 0x00060184 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00060188 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0006018c SW
        S.mem[(S.R15 + (0))] = S.R22
        -- 0x00060190 SW
        S.mem[(S.R15 + (4))] = S.R31
        -- 0x00060194 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060198 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0006019c ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000601a0 BGE
        do local a = S.R5; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6017c else S.pc = 0x601a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60184] = 8

EsoDoom.AotBlocks[0x6019c] = function(S)
        -- 0x0006019c ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000601a0 BGE
        do local a = S.R5; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6017c else S.pc = 0x601a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6019c] = 2

EsoDoom.AotBlocks[0x601a4] = function(S)
        -- 0x000601a4 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000601a8 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x000601ac ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000601b0 JAL
        S.R1 = 0x601b4
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x601a4] = 4

EsoDoom.AotBlocks[0x601b4] = function(S)
        -- 0x000601b4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x603cc else S.pc = 0x601b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x601b4] = 1

EsoDoom.AotBlocks[0x601b8] = function(S)
        -- 0x000601b8 ADDI
        S.R31 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000601bc ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x000601c0 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x000601c4 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x000601c8 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000601cc ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000601d0 BLT
        do local a = S.R31; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60184 else S.pc = 0x601d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x601b8] = 7

EsoDoom.AotBlocks[0x601d4] = function(S)
        -- 0x000601d4 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x000601d8 LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x000601dc LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x000601e0 LW
        S.R13 = S.mem[(S.R2 + (48))] or 0
        -- 0x000601e4 ADDI
        S.R29 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x000601e8 ADDI
        S.R24 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000601ec ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000601f0 ADDI
        S.R20 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000601f4 ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000601f8 ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000601fc ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060200 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060204 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x00060208 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x0006020c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060210 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060214 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060218 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0006021c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f8c8 else S.pc = 0x60220 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x601d4] = 19

EsoDoom.AotBlocks[0x601e8] = function(S)
        -- 0x000601e8 ADDI
        S.R24 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000601ec ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000601f0 ADDI
        S.R20 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000601f4 ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000601f8 ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000601fc ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060200 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060204 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x00060208 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x0006020c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060210 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060214 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060218 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0006021c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f8c8 else S.pc = 0x60220 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x601e8] = 14

EsoDoom.AotBlocks[0x601fc] = function(S)
        -- 0x000601fc ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060200 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060204 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x00060208 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x0006020c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060210 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060214 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060218 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0006021c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f8c8 else S.pc = 0x60220 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x601fc] = 9

EsoDoom.AotBlocks[0x60200] = function(S)
        -- 0x00060200 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060204 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x00060208 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x0006020c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060210 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060214 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060218 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0006021c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f8c8 else S.pc = 0x60220 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60200] = 8

EsoDoom.AotBlocks[0x60208] = function(S)
        -- 0x00060208 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x0006020c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060210 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060214 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060218 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0006021c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f8c8 else S.pc = 0x60220 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60208] = 6

EsoDoom.AotBlocks[0x60220] = function(S)
        -- 0x00060220 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060224 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00060228 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0006022c SW
        S.mem[(S.R2 + (52))] = S.R29
        -- 0x00060230 SW
        S.mem[(S.R2 + (48))] = S.R13
        -- 0x00060234 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x00060238 SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x0006023c SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060240 JAL
        S.R1 = 0x60244
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x60220] = 9

EsoDoom.AotBlocks[0x60244] = function(S)
        -- 0x00060244 BNE
        if S.R10 ~= S.R0 then S.pc = 0x603cc else S.pc = 0x60248 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60244] = 1

EsoDoom.AotBlocks[0x60248] = function(S)
        -- 0x00060248 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0006024c LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060250 LW
        S.R29 = S.mem[(S.R2 + (52))] or 0
        -- 0x00060254 LW
        S.R13 = S.mem[(S.R2 + (48))] or 0
        -- 0x00060258 LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x0006025c LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060260 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060264 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00060268 JAL
        S.pc = 0x5f8c8
        return
end
EsoDoom.AotBlockInsnCounts[0x60248] = 9

EsoDoom.AotBlocks[0x60254] = function(S)
        -- 0x00060254 LW
        S.R13 = S.mem[(S.R2 + (48))] or 0
        -- 0x00060258 LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x0006025c LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060260 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060264 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00060268 JAL
        S.pc = 0x5f8c8
        return
end
EsoDoom.AotBlockInsnCounts[0x60254] = 6

EsoDoom.AotBlocks[0x60258] = function(S)
        -- 0x00060258 LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x0006025c LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060260 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060264 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00060268 JAL
        S.pc = 0x5f8c8
        return
end
EsoDoom.AotBlockInsnCounts[0x60258] = 5

EsoDoom.AotBlocks[0x6026c] = function(S)
        -- 0x0006026c AUIPC
        S.R24 = 0x48026c
        -- 0x00060270 ADDI
        S.R24 = BitAnd((S.R24 + (1068)), 0xFFFFFFFF)
        -- 0x00060274 BGE
        do local a = S.R18; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60320 else S.pc = 0x60278 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6026c] = 3

EsoDoom.AotBlocks[0x60278] = function(S)
        -- 0x00060278 ADDI
        S.R15 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0006027c ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060280 ADDI
        S.R27 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00060284 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060288 ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0006028c SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x00060290 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060294 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x00060298 AUIPC
        S.R22 = 0x480298
        -- 0x0006029c ADDI
        S.R22 = BitAnd((S.R22 + (1024)), 0xFFFFFFFF)
        -- 0x000602a0 ADDI
        S.R24 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x000602a4 JAL
        S.pc = 0x602b0
        return
end
EsoDoom.AotBlockInsnCounts[0x60278] = 12

EsoDoom.AotBlocks[0x602a8] = function(S)
        -- 0x000602a8 ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x000602ac BGE
        do local a = S.R18; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x602fc else S.pc = 0x602b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x602a8] = 2

EsoDoom.AotBlocks[0x602b0] = function(S)
        -- 0x000602b0 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x000602b4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000602b8 SW
        S.mem[(S.R15 + (0))] = S.R22
        -- 0x000602bc SW
        S.mem[(S.R15 + (4))] = S.R18
        -- 0x000602c0 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x000602c4 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x000602c8 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000602cc BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x602a8 else S.pc = 0x602d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x602b0] = 8

EsoDoom.AotBlocks[0x602d0] = function(S)
        -- 0x000602d0 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000602d4 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x000602d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000602dc JAL
        S.R1 = 0x602e0
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x602d0] = 4

EsoDoom.AotBlocks[0x602e0] = function(S)
        -- 0x000602e0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x603cc else S.pc = 0x602e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x602e0] = 1

EsoDoom.AotBlocks[0x602e4] = function(S)
        -- 0x000602e4 ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x000602e8 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x000602ec LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x000602f0 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000602f4 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000602f8 BLT
        do local a = S.R18; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x602b0 else S.pc = 0x602fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x602e4] = 6

EsoDoom.AotBlocks[0x602fc] = function(S)
        -- 0x000602fc LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060300 LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060304 LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x00060308 ADDI
        S.R29 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0006030c ADDI
        S.R24 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060310 ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060314 ADDI
        S.R20 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00060318 ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0006031c ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00060320 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060324 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060328 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x0006032c SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x00060330 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060334 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060338 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0006033c ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x00060340 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f8d0 else S.pc = 0x60344 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x602fc] = 18

EsoDoom.AotBlocks[0x60320] = function(S)
        -- 0x00060320 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060324 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060328 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x0006032c SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x00060330 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060334 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060338 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0006033c ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x00060340 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f8d0 else S.pc = 0x60344 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60320] = 9

EsoDoom.AotBlocks[0x60344] = function(S)
        -- 0x00060344 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060348 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0006034c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060350 SW
        S.mem[(S.R2 + (48))] = S.R29
        -- 0x00060354 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x00060358 SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x0006035c SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060360 JAL
        S.R1 = 0x60364
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x60344] = 8

EsoDoom.AotBlocks[0x60364] = function(S)
        -- 0x00060364 BNE
        if S.R10 ~= S.R0 then S.pc = 0x603cc else S.pc = 0x60368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60364] = 1

EsoDoom.AotBlocks[0x60368] = function(S)
        -- 0x00060368 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0006036c LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060370 LW
        S.R29 = S.mem[(S.R2 + (48))] or 0
        -- 0x00060374 LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x00060378 LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x0006037c LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060380 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00060384 JAL
        S.pc = 0x5f8d0
        return
end
EsoDoom.AotBlockInsnCounts[0x60368] = 8

EsoDoom.AotBlocks[0x60388] = function(S)
        -- 0x00060388 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0006038c ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00060390 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060394 SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x00060398 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x0006039c JAL
        S.R1 = 0x603a0
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x60388] = 6

EsoDoom.AotBlocks[0x603a0] = function(S)
        -- 0x000603a0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x603cc else S.pc = 0x603a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x603a0] = 1

EsoDoom.AotBlocks[0x603a4] = function(S)
        -- 0x000603a4 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x000603a8 LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x000603ac LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x000603b0 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000603b4 JAL
        S.pc = 0x5f8f4
        return
end
EsoDoom.AotBlockInsnCounts[0x603a4] = 5

EsoDoom.AotBlocks[0x603b8] = function(S)
        -- 0x000603b8 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000603bc ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x000603c0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000603c4 JAL
        S.R1 = 0x603c8
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x603b8] = 4

EsoDoom.AotBlocks[0x603c8] = function(S)
        -- 0x000603c8 BEQ
        if S.R10 == S.R0 then S.pc = 0x5f91c else S.pc = 0x603cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x603c8] = 1

EsoDoom.AotBlocks[0x603cc] = function(S)
        -- 0x000603cc LW
        S.R24 = S.mem[(S.R2 + (20))] or 0
        -- 0x000603d0 LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x000603d4 BEQ
        if S.R24 == S.R0 then S.pc = 0x603e4 else S.pc = 0x603d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x603cc] = 3

EsoDoom.AotBlocks[0x603d8] = function(S)
        -- 0x000603d8 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x000603dc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000603e0 JAL
        S.R1 = 0x603e4
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x603d8] = 3

EsoDoom.AotBlocks[0x603e4] = function(S)
        -- 0x000603e4 LH
        do local a = S.R20 + (12); local m = a % 4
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
        -- 0x000603e8 LW
        S.R14 = S.mem[(S.R20 + (100))] or 0
        -- 0x000603ec ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000603f0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x603fc else S.pc = 0x603f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x603e4] = 4

EsoDoom.AotBlocks[0x603e8] = function(S)
        -- 0x000603e8 LW
        S.R14 = S.mem[(S.R20 + (100))] or 0
        -- 0x000603ec ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000603f0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x603fc else S.pc = 0x603f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x603e8] = 3

EsoDoom.AotBlocks[0x603f4] = function(S)
        -- 0x000603f4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x000603f8 BEQ
        if S.R14 == S.R0 then S.pc = 0x60b70 else S.pc = 0x603fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x603f4] = 2

EsoDoom.AotBlocks[0x603fc] = function(S)
        -- 0x000603fc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x00060400 BNE
        if S.R15 ~= S.R0 then S.pc = 0x60dd8 else S.pc = 0x60404 end
        return
end
EsoDoom.AotBlockInsnCounts[0x603fc] = 2

EsoDoom.AotBlocks[0x60404] = function(S)
        -- 0x00060404 LW
        S.R9 = S.mem[(S.R2 + (324))] or 0
        -- 0x00060408 LW
        S.R18 = S.mem[(S.R2 + (320))] or 0
        -- 0x0006040c LW
        S.R19 = S.mem[(S.R2 + (316))] or 0
        -- 0x00060410 LW
        S.R21 = S.mem[(S.R2 + (308))] or 0
        -- 0x00060414 LW
        S.R23 = S.mem[(S.R2 + (300))] or 0
        -- 0x00060418 LW
        S.R24 = S.mem[(S.R2 + (296))] or 0
        -- 0x0006041c LW
        S.R25 = S.mem[(S.R2 + (292))] or 0
        -- 0x00060420 LW
        S.R27 = S.mem[(S.R2 + (284))] or 0
        -- 0x00060424 LW
        S.R1 = S.mem[(S.R2 + (332))] or 0
        -- 0x00060428 LW
        S.R8 = S.mem[(S.R2 + (328))] or 0
        -- 0x0006042c LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x00060430 LW
        S.R20 = S.mem[(S.R2 + (312))] or 0
        -- 0x00060434 LW
        S.R22 = S.mem[(S.R2 + (304))] or 0
        -- 0x00060438 LW
        S.R26 = S.mem[(S.R2 + (288))] or 0
        -- 0x0006043c ADDI
        S.R2 = BitAnd((S.R2 + (336)), 0xFFFFFFFF)
        -- 0x00060440 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60404] = 16

EsoDoom.AotBlocks[0x60424] = function(S)
        -- 0x00060424 LW
        S.R1 = S.mem[(S.R2 + (332))] or 0
        -- 0x00060428 LW
        S.R8 = S.mem[(S.R2 + (328))] or 0
        -- 0x0006042c LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x00060430 LW
        S.R20 = S.mem[(S.R2 + (312))] or 0
        -- 0x00060434 LW
        S.R22 = S.mem[(S.R2 + (304))] or 0
        -- 0x00060438 LW
        S.R26 = S.mem[(S.R2 + (288))] or 0
        -- 0x0006043c ADDI
        S.R2 = BitAnd((S.R2 + (336)), 0xFFFFFFFF)
        -- 0x00060440 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60424] = 8

EsoDoom.AotBlocks[0x60444] = function(S)
        -- 0x00060444 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060448 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0006044c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060450 SW
        S.mem[(S.R2 + (56))] = S.R29
        -- 0x00060454 SW
        S.mem[(S.R2 + (52))] = S.R13
        -- 0x00060458 SW
        S.mem[(S.R2 + (48))] = S.R6
        -- 0x0006045c SW
        S.mem[(S.R2 + (32))] = S.R28
        -- 0x00060460 SW
        S.mem[(S.R2 + (28))] = S.R31
        -- 0x00060464 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060468 JAL
        S.R1 = 0x6046c
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x60444] = 10

EsoDoom.AotBlocks[0x6046c] = function(S)
        -- 0x0006046c BNE
        if S.R10 ~= S.R0 then S.pc = 0x603cc else S.pc = 0x60470 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6046c] = 1

EsoDoom.AotBlocks[0x60470] = function(S)
        -- 0x00060470 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x00060474 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060478 LW
        S.R29 = S.mem[(S.R2 + (56))] or 0
        -- 0x0006047c LW
        S.R13 = S.mem[(S.R2 + (52))] or 0
        -- 0x00060480 LW
        S.R6 = S.mem[(S.R2 + (48))] or 0
        -- 0x00060484 LW
        S.R28 = S.mem[(S.R2 + (32))] or 0
        -- 0x00060488 LW
        S.R31 = S.mem[(S.R2 + (28))] or 0
        -- 0x0006048c LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060490 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00060494 JAL
        S.pc = 0x5f8c0
        return
end
EsoDoom.AotBlockInsnCounts[0x60470] = 10

EsoDoom.AotBlocks[0x60490] = function(S)
        -- 0x00060490 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00060494 JAL
        S.pc = 0x5f8c0
        return
end
EsoDoom.AotBlockInsnCounts[0x60490] = 2

EsoDoom.AotBlocks[0x60498] = function(S)
        -- 0x00060498 ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x0006049c SLLI
        S.R15 = BitAnd((S.R11 * 536870912), 0xFFFFFFFF)
        -- 0x000604a0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x7)
        -- 0x000604a4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x000604a8 ADDI
        S.R29 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000604ac ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000604b0 ADDI
        S.R12 = BitAnd((S.R12 + (48)), 0xFFFFFFFF)
        -- 0x000604b4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 3), 0xFFFFFFFF)
        -- 0x000604b8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x000604bc SB
        do local a = S.R28 + (-1)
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
        -- 0x000604c0 ADDI
        S.R28 = BitAnd((S.R28 + (-1)), 0xFFFFFFFF)
        -- 0x000604c4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x6049c else S.pc = 0x604c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60498] = 12

EsoDoom.AotBlocks[0x6049c] = function(S)
        -- 0x0006049c SLLI
        S.R15 = BitAnd((S.R11 * 536870912), 0xFFFFFFFF)
        -- 0x000604a0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x7)
        -- 0x000604a4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x000604a8 ADDI
        S.R29 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000604ac ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000604b0 ADDI
        S.R12 = BitAnd((S.R12 + (48)), 0xFFFFFFFF)
        -- 0x000604b4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 3), 0xFFFFFFFF)
        -- 0x000604b8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x000604bc SB
        do local a = S.R28 + (-1)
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
        -- 0x000604c0 ADDI
        S.R28 = BitAnd((S.R28 + (-1)), 0xFFFFFFFF)
        -- 0x000604c4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x6049c else S.pc = 0x604c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6049c] = 11

EsoDoom.AotBlocks[0x604c8] = function(S)
        -- 0x000604c8 ADDI
        S.R12 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x000604cc BEQ
        if S.R12 == S.R0 then S.pc = 0x604d8 else S.pc = 0x604d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x604c8] = 2

EsoDoom.AotBlocks[0x604d0] = function(S)
        -- 0x000604d0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x000604d4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x606a8 else S.pc = 0x604d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x604d0] = 2

EsoDoom.AotBlocks[0x604d8] = function(S)
        -- 0x000604d8 ADDI
        S.R15 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x000604dc SUB
        S.R29 = BitAnd((S.R15 - S.R28), 0xFFFFFFFF)
        -- 0x000604e0 ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000604e4 BLT
        do local a = S.R13; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60674 else S.pc = 0x604e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x604d8] = 4

EsoDoom.AotBlocks[0x604e8] = function(S)
        -- 0x000604e8 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x000604ec JAL
        S.pc = 0x5f834
        return
end
EsoDoom.AotBlockInsnCounts[0x604e8] = 2

EsoDoom.AotBlocks[0x604f0] = function(S)
        -- 0x000604f0 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000604f4 ADDI
        S.R5 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000604f8 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000604fc ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060500 AUIPC
        S.R31 = 0x480500
        -- 0x00060504 ADDI
        S.R31 = BitAnd((S.R31 + (424)), 0xFFFFFFFF)
        -- 0x00060508 BGE
        do local a = S.R5; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x605c4 else S.pc = 0x6050c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x604f0] = 7

EsoDoom.AotBlocks[0x604f4] = function(S)
        -- 0x000604f4 ADDI
        S.R5 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000604f8 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000604fc ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060500 AUIPC
        S.R31 = 0x480500
        -- 0x00060504 ADDI
        S.R31 = BitAnd((S.R31 + (424)), 0xFFFFFFFF)
        -- 0x00060508 BGE
        do local a = S.R5; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x605c4 else S.pc = 0x6050c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x604f4] = 6

EsoDoom.AotBlocks[0x60500] = function(S)
        -- 0x00060500 AUIPC
        S.R31 = 0x480500
        -- 0x00060504 ADDI
        S.R31 = BitAnd((S.R31 + (424)), 0xFFFFFFFF)
        -- 0x00060508 BGE
        do local a = S.R5; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x605c4 else S.pc = 0x6050c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60500] = 3

EsoDoom.AotBlocks[0x60508] = function(S)
        -- 0x00060508 BGE
        do local a = S.R5; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x605c4 else S.pc = 0x6050c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60508] = 1

EsoDoom.AotBlocks[0x6050c] = function(S)
        -- 0x0006050c ADDI
        S.R15 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00060510 ADDI
        S.R24 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060514 ADDI
        S.R27 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00060518 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x0006051c ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060520 SW
        S.mem[(S.R2 + (28))] = S.R30
        -- 0x00060524 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060528 SW
        S.mem[(S.R2 + (32))] = S.R28
        -- 0x0006052c SW
        S.mem[(S.R2 + (48))] = S.R6
        -- 0x00060530 SW
        S.mem[(S.R2 + (52))] = S.R13
        -- 0x00060534 SW
        S.mem[(S.R2 + (56))] = S.R29
        -- 0x00060538 AUIPC
        S.R22 = 0x480538
        -- 0x0006053c ADDI
        S.R22 = BitAnd((S.R22 + (368)), 0xFFFFFFFF)
        -- 0x00060540 JAL
        S.pc = 0x6054c
        return
end
EsoDoom.AotBlockInsnCounts[0x6050c] = 14

EsoDoom.AotBlocks[0x60544] = function(S)
        -- 0x00060544 ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x00060548 BGE
        do local a = S.R5; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60598 else S.pc = 0x6054c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60544] = 2

EsoDoom.AotBlocks[0x6054c] = function(S)
        -- 0x0006054c ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00060550 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060554 SW
        S.mem[(S.R15 + (0))] = S.R22
        -- 0x00060558 SW
        S.mem[(S.R15 + (4))] = S.R5
        -- 0x0006055c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060560 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060564 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00060568 BGE
        do local a = S.R24; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60544 else S.pc = 0x6056c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6054c] = 8

EsoDoom.AotBlocks[0x60568] = function(S)
        -- 0x00060568 BGE
        do local a = S.R24; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60544 else S.pc = 0x6056c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60568] = 1

EsoDoom.AotBlocks[0x6056c] = function(S)
        -- 0x0006056c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060570 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00060574 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060578 JAL
        S.R1 = 0x6057c
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x6056c] = 4

EsoDoom.AotBlocks[0x6057c] = function(S)
        -- 0x0006057c BNE
        if S.R10 ~= S.R0 then S.pc = 0x603cc else S.pc = 0x60580 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6057c] = 1

EsoDoom.AotBlocks[0x60580] = function(S)
        -- 0x00060580 ADDI
        S.R5 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00060584 ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x00060588 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0006058c LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060590 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00060594 BLT
        do local a = S.R5; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6054c else S.pc = 0x60598 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60580] = 6

EsoDoom.AotBlocks[0x60598] = function(S)
        -- 0x00060598 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x0006059c LW
        S.R30 = S.mem[(S.R2 + (28))] or 0
        -- 0x000605a0 LW
        S.R28 = S.mem[(S.R2 + (32))] or 0
        -- 0x000605a4 LW
        S.R6 = S.mem[(S.R2 + (48))] or 0
        -- 0x000605a8 LW
        S.R13 = S.mem[(S.R2 + (52))] or 0
        -- 0x000605ac LW
        S.R29 = S.mem[(S.R2 + (56))] or 0
        -- 0x000605b0 ADDI
        S.R31 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000605b4 ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000605b8 ADDI
        S.R20 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000605bc ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000605c0 ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000605c4 ADD
        S.R12 = BitAnd((S.R22 + S.R12), 0xFFFFFFFF)
        -- 0x000605c8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000605cc SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x000605d0 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x000605d4 SW
        S.mem[(S.R27 + (0))] = S.R31
        -- 0x000605d8 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x000605dc ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000605e0 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60abc else S.pc = 0x605e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60598] = 19

EsoDoom.AotBlocks[0x605c4] = function(S)
        -- 0x000605c4 ADD
        S.R12 = BitAnd((S.R22 + S.R12), 0xFFFFFFFF)
        -- 0x000605c8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000605cc SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x000605d0 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x000605d4 SW
        S.mem[(S.R27 + (0))] = S.R31
        -- 0x000605d8 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x000605dc ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000605e0 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60abc else S.pc = 0x605e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x605c4] = 8

EsoDoom.AotBlocks[0x605e4] = function(S)
        -- 0x000605e4 LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000605e8 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x000605ec BNE
        if S.R11 ~= S.R0 then S.pc = 0x6063c else S.pc = 0x605f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x605e4] = 3

EsoDoom.AotBlocks[0x605f0] = function(S)
        -- 0x000605f0 BEQ
        if S.R30 == S.R0 then S.pc = 0x5f8c8 else S.pc = 0x605f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x605f0] = 1

EsoDoom.AotBlocks[0x605f4] = function(S)
        -- 0x000605f4 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000605f8 JAL
        S.pc = 0x5f894
        return
end
EsoDoom.AotBlockInsnCounts[0x605f4] = 2

EsoDoom.AotBlocks[0x60600] = function(S)
        -- 0x00060600 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00060604 JAL
        S.pc = 0x5f7b8
        return
end
EsoDoom.AotBlockInsnCounts[0x60600] = 2

EsoDoom.AotBlocks[0x60608] = function(S)
        -- 0x00060608 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006060c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060610 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x00060614 ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x00060618 JAL
        S.pc = 0x5f834
        return
end
EsoDoom.AotBlockInsnCounts[0x60608] = 5

EsoDoom.AotBlocks[0x60610] = function(S)
        -- 0x00060610 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x00060614 ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x00060618 JAL
        S.pc = 0x5f834
        return
end
EsoDoom.AotBlockInsnCounts[0x60610] = 3

EsoDoom.AotBlocks[0x60618] = function(S)
        -- 0x00060618 JAL
        S.pc = 0x5f834
        return
end
EsoDoom.AotBlockInsnCounts[0x60618] = 1

EsoDoom.AotBlocks[0x6061c] = function(S)
        -- 0x0006061c ADDI
        S.R25 = BitAnd((S.R25 + (1)), 0xFFFFFFFF)
        -- 0x00060620 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x00060624 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00060628 ADDI
        S.R28 = BitAnd((S.R2 + (271)), 0xFFFFFFFF)
        -- 0x0006062c JAL
        S.pc = 0x5fc48
        return
end
EsoDoom.AotBlockInsnCounts[0x6061c] = 5

EsoDoom.AotBlocks[0x6062c] = function(S)
        -- 0x0006062c JAL
        S.pc = 0x5fc48
        return
end
EsoDoom.AotBlockInsnCounts[0x6062c] = 1

EsoDoom.AotBlocks[0x60630] = function(S)
        -- 0x00060630 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x00060634 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f6d4 else S.pc = 0x60638 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60630] = 2

EsoDoom.AotBlocks[0x60638] = function(S)
        -- 0x00060638 JAL
        S.pc = 0x60df8
        return
end
EsoDoom.AotBlockInsnCounts[0x60638] = 1

EsoDoom.AotBlocks[0x6063c] = function(S)
        -- 0x0006063c ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060640 JAL
        S.pc = 0x5f864
        return
end
EsoDoom.AotBlockInsnCounts[0x6063c] = 2

EsoDoom.AotBlocks[0x60648] = function(S)
        -- 0x00060648 ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006064c SRAI
        S.R22 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00060650 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060654 JAL
        S.pc = 0x5fc14
        return
end
EsoDoom.AotBlockInsnCounts[0x60648] = 4

EsoDoom.AotBlocks[0x6066c] = function(S)
        -- 0x0006066c SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x00060670 JAL
        S.pc = 0x5f754
        return
end
EsoDoom.AotBlockInsnCounts[0x6066c] = 2

EsoDoom.AotBlocks[0x60674] = function(S)
        -- 0x00060674 ADDI
        S.R25 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00060678 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0006067c JAL
        S.pc = 0x5f834
        return
end
EsoDoom.AotBlockInsnCounts[0x60674] = 3

EsoDoom.AotBlocks[0x60680] = function(S)
        -- 0x00060680 LW
        S.R14 = S.mem[(S.R26 + (0))] or 0
        -- 0x00060684 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060688 ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006068c JAL
        S.pc = 0x5fe70
        return
end
EsoDoom.AotBlockInsnCounts[0x60680] = 4

EsoDoom.AotBlocks[0x6068c] = function(S)
        -- 0x0006068c JAL
        S.pc = 0x5fe70
        return
end
EsoDoom.AotBlockInsnCounts[0x6068c] = 1

EsoDoom.AotBlocks[0x606a8] = function(S)
        -- 0x000606a8 ADDI
        S.R14 = BitAnd((S.R29 + (-2)), 0xFFFFFFFF)
        -- 0x000606ac ADDI
        S.R12 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x000606b0 ADDI
        S.R15 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x000606b4 SUB
        S.R29 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000606b8 SB
        do local a = S.R28 + (-1)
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
        -- 0x000606bc ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000606c0 BGE
        do local a = S.R13; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x606c8 else S.pc = 0x606c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x606a8] = 7

EsoDoom.AotBlocks[0x606c4] = function(S)
        -- 0x000606c4 ADDI
        S.R25 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x000606c8 ADDI
        S.R28 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000606cc SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x000606d0 JAL
        S.pc = 0x5f834
        return
end
EsoDoom.AotBlockInsnCounts[0x606c4] = 4

EsoDoom.AotBlocks[0x606c8] = function(S)
        -- 0x000606c8 ADDI
        S.R28 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000606cc SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x000606d0 JAL
        S.pc = 0x5f834
        return
end
EsoDoom.AotBlockInsnCounts[0x606c8] = 3

EsoDoom.AotBlocks[0x606d4] = function(S)
        -- 0x000606d4 LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000606d8 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000606dc BEQ
        if S.R14 == S.R0 then S.pc = 0x5fe0c else S.pc = 0x606e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x606d4] = 3

EsoDoom.AotBlocks[0x606e0] = function(S)
        -- 0x000606e0 JAL
        S.pc = 0x6061c
        return
end
EsoDoom.AotBlockInsnCounts[0x606e0] = 1

EsoDoom.AotBlocks[0x606e4] = function(S)
        -- 0x000606e4 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R25, 0x2), 0xFFFFFFFF)
        -- 0x000606e8 ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000606ec ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000606f0 AUIPC
        S.R10 = 0x6a6f0
        -- 0x000606f4 ADDI
        S.R10 = BitAnd((S.R10 + (276)), 0xFFFFFFFF)
        -- 0x000606f8 ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x000606fc ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00060700 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00060704 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060708 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0006070c ADDI
        S.R28 = BitAnd((S.R28 + (-1)), 0xFFFFFFFF)
        -- 0x00060710 SB
        do local a = S.R28 + (0)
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
        -- 0x00060714 SLLI
        S.R15 = BitAnd((S.R11 * 268435456), 0xFFFFFFFF)
        -- 0x00060718 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0006071c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 4), 0xFFFFFFFF)
        -- 0x00060720 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00060724 BNE
        if S.R15 ~= S.R0 then S.pc = 0x606fc else S.pc = 0x60728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x606e4] = 17

EsoDoom.AotBlocks[0x606f8] = function(S)
        -- 0x000606f8 ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x000606fc ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00060700 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00060704 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060708 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0006070c ADDI
        S.R28 = BitAnd((S.R28 + (-1)), 0xFFFFFFFF)
        -- 0x00060710 SB
        do local a = S.R28 + (0)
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
        -- 0x00060714 SLLI
        S.R15 = BitAnd((S.R11 * 268435456), 0xFFFFFFFF)
        -- 0x00060718 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0006071c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 4), 0xFFFFFFFF)
        -- 0x00060720 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00060724 BNE
        if S.R15 ~= S.R0 then S.pc = 0x606fc else S.pc = 0x60728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x606f8] = 12

EsoDoom.AotBlocks[0x606fc] = function(S)
        -- 0x000606fc ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00060700 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00060704 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060708 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0006070c ADDI
        S.R28 = BitAnd((S.R28 + (-1)), 0xFFFFFFFF)
        -- 0x00060710 SB
        do local a = S.R28 + (0)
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
        -- 0x00060714 SLLI
        S.R15 = BitAnd((S.R11 * 268435456), 0xFFFFFFFF)
        -- 0x00060718 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0006071c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 4), 0xFFFFFFFF)
        -- 0x00060720 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00060724 BNE
        if S.R15 ~= S.R0 then S.pc = 0x606fc else S.pc = 0x60728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x606fc] = 11

EsoDoom.AotBlocks[0x60708] = function(S)
        -- 0x00060708 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0006070c ADDI
        S.R28 = BitAnd((S.R28 + (-1)), 0xFFFFFFFF)
        -- 0x00060710 SB
        do local a = S.R28 + (0)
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
        -- 0x00060714 SLLI
        S.R15 = BitAnd((S.R11 * 268435456), 0xFFFFFFFF)
        -- 0x00060718 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0006071c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 4), 0xFFFFFFFF)
        -- 0x00060720 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00060724 BNE
        if S.R15 ~= S.R0 then S.pc = 0x606fc else S.pc = 0x60728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60708] = 8

EsoDoom.AotBlocks[0x60728] = function(S)
        -- 0x00060728 ADDI
        S.R15 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x0006072c SUB
        S.R29 = BitAnd((S.R15 - S.R28), 0xFFFFFFFF)
        -- 0x00060730 ADDI
        S.R25 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00060734 BGE
        do local a = S.R29; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6073c else S.pc = 0x60738 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60728] = 4

EsoDoom.AotBlocks[0x60738] = function(S)
        -- 0x00060738 ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0006073c BEQ
        if S.R30 == S.R0 then S.pc = 0x6080c else S.pc = 0x60740 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60738] = 2

EsoDoom.AotBlocks[0x6073c] = function(S)
        -- 0x0006073c BEQ
        if S.R30 == S.R0 then S.pc = 0x6080c else S.pc = 0x60740 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6073c] = 1

EsoDoom.AotBlocks[0x60740] = function(S)
        -- 0x00060740 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x00060744 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060748 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0006074c ADDI
        S.R25 = BitAnd((S.R25 + (2)), 0xFFFFFFFF)
        -- 0x00060750 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00060754 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00060758 BNE
        if S.R31 ~= S.R0 then S.pc = 0x600a4 else S.pc = 0x6075c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60740] = 7

EsoDoom.AotBlocks[0x6075c] = function(S)
        -- 0x0006075c SUB
        S.R22 = BitAnd((S.R17 - S.R25), 0xFFFFFFFF)
        -- 0x00060760 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x00060764 BGE
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f894 else S.pc = 0x60768 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6075c] = 3

EsoDoom.AotBlocks[0x60768] = function(S)
        -- 0x00060768 ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0006076c JAL
        S.pc = 0x604f4
        return
end
EsoDoom.AotBlockInsnCounts[0x60768] = 2

EsoDoom.AotBlocks[0x60788] = function(S)
        -- 0x00060788 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0006078c ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060790 JAL
        S.pc = 0x5f7bc
        return
end
EsoDoom.AotBlockInsnCounts[0x60788] = 3

EsoDoom.AotBlocks[0x60794] = function(S)
        -- 0x00060794 LBU
        do local a = S.R20 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060798 ORI
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, 0x20), 0xFFFFFFFF)
        -- 0x0006079c ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x000607a0 JAL
        S.pc = 0x5f7b8
        return
end
EsoDoom.AotBlockInsnCounts[0x60794] = 4

EsoDoom.AotBlocks[0x607d8] = function(S)
        -- 0x000607d8 ADDI
        S.R26 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x000607dc LW
        S.R11 = S.mem[(S.R11 + (4))] or 0
        -- 0x000607e0 ANDI
        S.R28 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x000607e4 OR
        S.R29 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x000607e8 BEQ
        if S.R28 == S.R0 then S.pc = 0x607f0 else S.pc = 0x607ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x607d8] = 5

EsoDoom.AotBlocks[0x607dc] = function(S)
        -- 0x000607dc LW
        S.R11 = S.mem[(S.R11 + (4))] or 0
        -- 0x000607e0 ANDI
        S.R28 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x000607e4 OR
        S.R29 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x000607e8 BEQ
        if S.R28 == S.R0 then S.pc = 0x607f0 else S.pc = 0x607ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x607dc] = 4

EsoDoom.AotBlocks[0x607ec] = function(S)
        -- 0x000607ec BNE
        if S.R29 ~= S.R0 then S.pc = 0x60b28 else S.pc = 0x607f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x607ec] = 1

EsoDoom.AotBlocks[0x607f0] = function(S)
        -- 0x000607f0 SB
        do local a = S.R2 + (67)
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
        -- 0x000607f4 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60ab0 else S.pc = 0x607f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x607f0] = 2

EsoDoom.AotBlocks[0x607f8] = function(S)
        -- 0x000607f8 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffb7f)
        -- 0x000607fc BNE
        if S.R13 ~= S.R0 then S.pc = 0x60e38 else S.pc = 0x60800 end
        return
end
EsoDoom.AotBlockInsnCounts[0x607f8] = 2

EsoDoom.AotBlocks[0x60800] = function(S)
        -- 0x00060800 BNE
        if S.R29 ~= S.R0 then S.pc = 0x60e38 else S.pc = 0x60804 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60800] = 1

EsoDoom.AotBlocks[0x60804] = function(S)
        -- 0x00060804 ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x00060808 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006080c LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x00060810 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060814 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x00060818 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006081c ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00060820 BEQ
        if S.R31 == S.R0 then S.pc = 0x60e88 else S.pc = 0x60824 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60804] = 8

EsoDoom.AotBlocks[0x60808] = function(S)
        -- 0x00060808 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006080c LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x00060810 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060814 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x00060818 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006081c ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00060820 BEQ
        if S.R31 == S.R0 then S.pc = 0x60e88 else S.pc = 0x60824 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60808] = 7

EsoDoom.AotBlocks[0x6080c] = function(S)
        -- 0x0006080c LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x00060810 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060814 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x00060818 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006081c ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00060820 BEQ
        if S.R31 == S.R0 then S.pc = 0x60e88 else S.pc = 0x60824 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6080c] = 6

EsoDoom.AotBlocks[0x60824] = function(S)
        -- 0x00060824 LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060828 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0006082c ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060830 BEQ
        if S.R11 == S.R0 then S.pc = 0x60838 else S.pc = 0x60834 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60824] = 4

EsoDoom.AotBlocks[0x60834] = function(S)
        -- 0x00060834 JAL
        S.pc = 0x5f864
        return
end
EsoDoom.AotBlockInsnCounts[0x60834] = 1

EsoDoom.AotBlocks[0x60838] = function(S)
        -- 0x00060838 JAL
        S.pc = 0x5f8c0
        return
end
EsoDoom.AotBlockInsnCounts[0x60838] = 1

EsoDoom.AotBlocks[0x6098c] = function(S)
        -- 0x0006098c ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x400)
        -- 0x00060990 SW
        S.mem[(S.R2 + (52))] = S.R20
        -- 0x00060994 ADDI
        S.R24 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060998 SW
        S.mem[(S.R2 + (20))] = S.R15
        -- 0x0006099c ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000609a0 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000609a4 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x000609a8 SW
        S.mem[(S.R2 + (48))] = S.R13
        -- 0x000609ac ADDI
        S.R20 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x000609b0 SW
        S.mem[(S.R2 + (56))] = S.R26
        -- 0x000609b4 ADDI
        S.R22 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000609b8 SW
        S.mem[(S.R2 + (60))] = S.R8
        -- 0x000609bc JAL
        S.pc = 0x609ec
        return
end
EsoDoom.AotBlockInsnCounts[0x6098c] = 13

EsoDoom.AotBlocks[0x609c0] = function(S)
        -- 0x000609c0 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000609c4 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x000609c8 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000609cc ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000609d0 SW
        S.mem[(S.R2 + (24))] = S.R22
        -- 0x000609d4 ADDI
        S.R26 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x000609d8 JAL
        S.R1 = 0x609dc
        S.pc = 0x61ae0
        return
end
EsoDoom.AotBlockInsnCounts[0x609c0] = 7

EsoDoom.AotBlocks[0x609dc] = function(S)
        -- 0x000609dc ADDI
        S.R20 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000609e0 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000609e4 ADDI
        S.R24 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000609e8 BEQ
        if S.R26 == S.R0 then S.pc = 0x60d88 else S.pc = 0x609ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x609dc] = 4

EsoDoom.AotBlocks[0x609ec] = function(S)
        -- 0x000609ec ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000609f0 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000609f4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000609f8 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x000609fc JAL
        S.R1 = 0x60a00
        S.pc = 0x6218c
        return
end
EsoDoom.AotBlockInsnCounts[0x609ec] = 5

EsoDoom.AotBlocks[0x60a00] = function(S)
        -- 0x00060a00 LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x00060a04 ADDI
        S.R13 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x00060a08 SB
        do local a = S.R20 + (-1)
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
        -- 0x00060a0c ADDI
        S.R8 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x00060a10 ADDI
        S.R25 = BitAnd((S.R25 + (1)), 0xFFFFFFFF)
        -- 0x00060a14 BEQ
        if S.R15 == S.R0 then S.pc = 0x609c0 else S.pc = 0x60a18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a00] = 6

EsoDoom.AotBlocks[0x60a18] = function(S)
        -- 0x00060a18 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00060a1c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060a20 BNE
        if S.R15 ~= S.R25 then S.pc = 0x609c0 else S.pc = 0x60a24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a18] = 3

EsoDoom.AotBlocks[0x60a24] = function(S)
        -- 0x00060a24 ADDI
        S.R15 = BitAnd((S.R15 + (-255)), 0xFFFFFFFF)
        -- 0x00060a28 BEQ
        if S.R15 == S.R0 then S.pc = 0x609c0 else S.pc = 0x60a2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a24] = 2

EsoDoom.AotBlocks[0x60a2c] = function(S)
        -- 0x00060a2c BNE
        if S.R24 ~= S.R0 then S.pc = 0x60d24 else S.pc = 0x60a30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a2c] = 1

EsoDoom.AotBlocks[0x60a30] = function(S)
        -- 0x00060a30 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00060a34 BLTU
        if S.R15 < S.R22 then S.pc = 0x60d24 else S.pc = 0x60a38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a30] = 2

EsoDoom.AotBlocks[0x60a38] = function(S)
        -- 0x00060a38 LW
        S.R13 = S.mem[(S.R2 + (48))] or 0
        -- 0x00060a3c ADDI
        S.R28 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060a40 ADDI
        S.R15 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x00060a44 SUB
        S.R29 = BitAnd((S.R15 - S.R28), 0xFFFFFFFF)
        -- 0x00060a48 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060a4c LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x00060a50 LW
        S.R20 = S.mem[(S.R2 + (52))] or 0
        -- 0x00060a54 LW
        S.R26 = S.mem[(S.R2 + (56))] or 0
        -- 0x00060a58 LW
        S.R8 = S.mem[(S.R2 + (60))] or 0
        -- 0x00060a5c LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060a60 ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060a64 BGE
        do local a = S.R13; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60a6c else S.pc = 0x60a68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a38] = 12

EsoDoom.AotBlocks[0x60a68] = function(S)
        -- 0x00060a68 ADDI
        S.R25 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00060a6c SLTU
        S.R14 = (S.R0 < S.R14) and 1 or 0
        -- 0x00060a70 ADD
        S.R25 = BitAnd((S.R25 + S.R14), 0xFFFFFFFF)
        -- 0x00060a74 JAL
        S.pc = 0x6080c
        return
end
EsoDoom.AotBlockInsnCounts[0x60a68] = 4

EsoDoom.AotBlocks[0x60a6c] = function(S)
        -- 0x00060a6c SLTU
        S.R14 = (S.R0 < S.R14) and 1 or 0
        -- 0x00060a70 ADD
        S.R25 = BitAnd((S.R25 + S.R14), 0xFFFFFFFF)
        -- 0x00060a74 JAL
        S.pc = 0x6080c
        return
end
EsoDoom.AotBlockInsnCounts[0x60a6c] = 3

EsoDoom.AotBlocks[0x60ab0] = function(S)
        -- 0x00060ab0 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffbff)
        -- 0x00060ab4 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060ab8 JAL
        S.pc = 0x606f8
        return
end
EsoDoom.AotBlockInsnCounts[0x60ab0] = 3

EsoDoom.AotBlocks[0x60abc] = function(S)
        -- 0x00060abc LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060ac0 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00060ac4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060ac8 SW
        S.mem[(S.R2 + (56))] = S.R29
        -- 0x00060acc SW
        S.mem[(S.R2 + (52))] = S.R13
        -- 0x00060ad0 SW
        S.mem[(S.R2 + (48))] = S.R6
        -- 0x00060ad4 SW
        S.mem[(S.R2 + (32))] = S.R28
        -- 0x00060ad8 SW
        S.mem[(S.R2 + (28))] = S.R30
        -- 0x00060adc SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060ae0 JAL
        S.R1 = 0x60ae4
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x60abc] = 10

EsoDoom.AotBlocks[0x60ae4] = function(S)
        -- 0x00060ae4 ADDI
        S.R31 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00060ae8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x603cc else S.pc = 0x60aec end
        return
end
EsoDoom.AotBlockInsnCounts[0x60ae4] = 2

EsoDoom.AotBlocks[0x60aec] = function(S)
        -- 0x00060aec LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060af0 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x00060af4 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060af8 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060afc LW
        S.R30 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060b00 LW
        S.R28 = S.mem[(S.R2 + (32))] or 0
        -- 0x00060b04 LW
        S.R6 = S.mem[(S.R2 + (48))] or 0
        -- 0x00060b08 LW
        S.R13 = S.mem[(S.R2 + (52))] or 0
        -- 0x00060b0c LW
        S.R29 = S.mem[(S.R2 + (56))] or 0
        -- 0x00060b10 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00060b14 BEQ
        if S.R15 == S.R0 then S.pc = 0x60b1c else S.pc = 0x60b18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60aec] = 11

EsoDoom.AotBlocks[0x60b18] = function(S)
        -- 0x00060b18 JAL
        S.pc = 0x5f864
        return
end
EsoDoom.AotBlockInsnCounts[0x60b18] = 1

EsoDoom.AotBlocks[0x60b1c] = function(S)
        -- 0x00060b1c BEQ
        if S.R30 == S.R0 then S.pc = 0x60b24 else S.pc = 0x60b20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60b1c] = 1

EsoDoom.AotBlocks[0x60b20] = function(S)
        -- 0x00060b20 JAL
        S.pc = 0x5f894
        return
end
EsoDoom.AotBlockInsnCounts[0x60b20] = 1

EsoDoom.AotBlocks[0x60b24] = function(S)
        -- 0x00060b24 JAL
        S.pc = 0x5f8c8
        return
end
EsoDoom.AotBlockInsnCounts[0x60b24] = 1

EsoDoom.AotBlocks[0x60b28] = function(S)
        -- 0x00060b28 SB
        do local a = S.R2 + (69)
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
        -- 0x00060b2c ADDI
        S.R12 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00060b30 SB
        do local a = S.R2 + (67)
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
        -- 0x00060b34 SB
        do local a = S.R2 + (68)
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
        -- 0x00060b38 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60c34 else S.pc = 0x60b3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60b28] = 5

EsoDoom.AotBlocks[0x60b3c] = function(S)
        -- 0x00060b3c ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffb7f)
        -- 0x00060b40 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x2), 0xFFFFFFFF)
        -- 0x00060b44 ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00060b48 JAL
        S.pc = 0x606f8
        return
end
EsoDoom.AotBlockInsnCounts[0x60b3c] = 4

EsoDoom.AotBlocks[0x60b70] = function(S)
        -- 0x00060b70 LW
        S.R10 = S.mem[(S.R20 + (88))] or 0
        -- 0x00060b74 JAL
        S.R1 = 0x60b78
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x60b70] = 2

EsoDoom.AotBlocks[0x60b78] = function(S)
        -- 0x00060b78 LH
        do local a = S.R20 + (12); local m = a % 4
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
        -- 0x00060b7c JAL
        S.pc = 0x603fc
        return
end
EsoDoom.AotBlockInsnCounts[0x60b78] = 2

EsoDoom.AotBlocks[0x60b80] = function(S)
        -- 0x00060b80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060b84 JAL
        S.R1 = 0x60b88
        S.pc = 0x52280
        return
end
EsoDoom.AotBlockInsnCounts[0x60b80] = 2

EsoDoom.AotBlocks[0x60b88] = function(S)
        -- 0x00060b88 JAL
        S.pc = 0x5f690
        return
end
EsoDoom.AotBlockInsnCounts[0x60b88] = 1

EsoDoom.AotBlocks[0x60b8c] = function(S)
        -- 0x00060b8c LW
        S.R14 = S.mem[(S.R26 + (0))] or 0
        -- 0x00060b90 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00060b94 ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060b98 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00060b9c JAL
        S.pc = 0x5f754
        return
end
EsoDoom.AotBlockInsnCounts[0x60b8c] = 5

EsoDoom.AotBlocks[0x60bbc] = function(S)
        -- 0x00060bbc JAL
        S.pc = 0x5f834
        return
end
EsoDoom.AotBlockInsnCounts[0x60bbc] = 1

EsoDoom.AotBlocks[0x60c34] = function(S)
        -- 0x00060c34 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffbff)
        -- 0x00060c38 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x2), 0xFFFFFFFF)
        -- 0x00060c3c ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00060c40 JAL
        S.pc = 0x606f8
        return
end
EsoDoom.AotBlockInsnCounts[0x60c34] = 4

EsoDoom.AotBlocks[0x60c60] = function(S)
        -- 0x00060c60 LW
        S.R14 = S.mem[(S.R26 + (0))] or 0
        -- 0x00060c64 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00060c68 ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060c6c SH
        do local a = S.R14 + (0)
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
        -- 0x00060c70 JAL
        S.pc = 0x5f754
        return
end
EsoDoom.AotBlockInsnCounts[0x60c60] = 5

EsoDoom.AotBlocks[0x60d18] = function(S)
        -- 0x00060d18 LW
        S.R10 = S.mem[(S.R20 + (88))] or 0
        -- 0x00060d1c JAL
        S.R1 = 0x60d20
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x60d18] = 2

EsoDoom.AotBlocks[0x60d20] = function(S)
        -- 0x00060d20 JAL
        S.pc = 0x5f980
        return
end
EsoDoom.AotBlockInsnCounts[0x60d20] = 1

EsoDoom.AotBlocks[0x60d24] = function(S)
        -- 0x00060d24 LW
        S.R12 = S.mem[(S.R2 + (40))] or 0
        -- 0x00060d28 LW
        S.R11 = S.mem[(S.R2 + (44))] or 0
        -- 0x00060d2c ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00060d30 SUB
        S.R20 = BitAnd((S.R8 - S.R12), 0xFFFFFFFF)
        -- 0x00060d34 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060d38 JAL
        S.R1 = 0x60d3c
        S.pc = 0x542a0
        return
end
EsoDoom.AotBlockInsnCounts[0x60d24] = 6

EsoDoom.AotBlocks[0x60d3c] = function(S)
        -- 0x00060d3c LW
        S.R14 = S.mem[(S.R2 + (36))] or 0
        -- 0x00060d40 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060d44 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00060d48 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060d4c ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00060d50 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060d54 SLTU
        S.R15 = (S.R0 < S.R15) and 1 or 0
        -- 0x00060d58 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00060d5c SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x00060d60 JAL
        S.R1 = 0x60d64
        S.pc = 0x61ae0
        return
end
EsoDoom.AotBlockInsnCounts[0x60d3c] = 10

EsoDoom.AotBlocks[0x60d64] = function(S)
        -- 0x00060d64 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00060d68 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060d6c ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00060d70 ADDI
        S.R24 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060d74 JAL
        S.R1 = 0x60d78
        S.pc = 0x6218c
        return
end
EsoDoom.AotBlockInsnCounts[0x60d64] = 5

EsoDoom.AotBlocks[0x60d78] = function(S)
        -- 0x00060d78 ADDI
        S.R15 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x00060d7c ADDI
        S.R8 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x00060d80 SB
        do local a = S.R20 + (-1)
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
        -- 0x00060d84 JAL
        S.pc = 0x60a18
        return
end
EsoDoom.AotBlockInsnCounts[0x60d78] = 4

EsoDoom.AotBlocks[0x60d88] = function(S)
        -- 0x00060d88 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060d8c ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00060d90 BLTU
        if S.R13 < S.R15 then S.pc = 0x609ec else S.pc = 0x60d94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60d88] = 3

EsoDoom.AotBlocks[0x60d94] = function(S)
        -- 0x00060d94 JAL
        S.pc = 0x60a38
        return
end
EsoDoom.AotBlockInsnCounts[0x60d94] = 1

EsoDoom.AotBlocks[0x60dbc] = function(S)
        -- 0x00060dbc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060dc0 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00060dc4 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060dc8 JAL
        S.R1 = 0x60dcc
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x60dbc] = 4

EsoDoom.AotBlocks[0x60dcc] = function(S)
        -- 0x00060dcc BNE
        if S.R10 ~= S.R0 then S.pc = 0x60dd4 else S.pc = 0x60dd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60dcc] = 1

EsoDoom.AotBlocks[0x60dd0] = function(S)
        -- 0x00060dd0 JAL
        S.pc = 0x5fa40
        return
end
EsoDoom.AotBlockInsnCounts[0x60dd0] = 1

EsoDoom.AotBlocks[0x60dd4] = function(S)
        -- 0x00060dd4 JAL
        S.pc = 0x603e4
        return
end
EsoDoom.AotBlockInsnCounts[0x60dd4] = 1

EsoDoom.AotBlocks[0x60dd8] = function(S)
        -- 0x00060dd8 LW
        S.R9 = S.mem[(S.R2 + (324))] or 0
        -- 0x00060ddc LW
        S.R18 = S.mem[(S.R2 + (320))] or 0
        -- 0x00060de0 LW
        S.R19 = S.mem[(S.R2 + (316))] or 0
        -- 0x00060de4 LW
        S.R21 = S.mem[(S.R2 + (308))] or 0
        -- 0x00060de8 LW
        S.R23 = S.mem[(S.R2 + (300))] or 0
        -- 0x00060dec LW
        S.R24 = S.mem[(S.R2 + (296))] or 0
        -- 0x00060df0 LW
        S.R25 = S.mem[(S.R2 + (292))] or 0
        -- 0x00060df4 LW
        S.R27 = S.mem[(S.R2 + (284))] or 0
        -- 0x00060df8 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00060dfc SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00060e00 JAL
        S.pc = 0x60424
        return
end
EsoDoom.AotBlockInsnCounts[0x60dd8] = 11

EsoDoom.AotBlocks[0x60df8] = function(S)
        -- 0x00060df8 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00060dfc SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00060e00 JAL
        S.pc = 0x60424
        return
end
EsoDoom.AotBlockInsnCounts[0x60df8] = 3

EsoDoom.AotBlocks[0x60e38] = function(S)
        -- 0x00060e38 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060e3c JAL
        S.pc = 0x606f8
        return
end
EsoDoom.AotBlockInsnCounts[0x60e38] = 2

EsoDoom.AotBlocks[0x60e40] = function(S)
        -- 0x00060e40 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00060e44 BNE
        if S.R14 ~= S.R0 then S.pc = 0x60df8 else S.pc = 0x60e48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60e40] = 2

EsoDoom.AotBlocks[0x60e48] = function(S)
        -- 0x00060e48 JAL
        S.pc = 0x5fa84
        return
end
EsoDoom.AotBlockInsnCounts[0x60e48] = 1

EsoDoom.AotBlocks[0x60e4c] = function(S)
        -- 0x00060e4c ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00060e50 AUIPC
        S.R10 = 0x6ae50
        -- 0x00060e54 ADDI
        S.R10 = BitAnd((S.R10 + (-1612)), 0xFFFFFFFF)
        -- 0x00060e58 JAL
        S.pc = 0x606f8
        return
end
EsoDoom.AotBlockInsnCounts[0x60e4c] = 4

EsoDoom.AotBlocks[0x60e5c] = function(S)
        -- 0x00060e5c LW
        S.R15 = S.mem[(S.R20 + (100))] or 0
        -- 0x00060e60 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00060e64 BNE
        if S.R15 ~= S.R0 then S.pc = 0x60df8 else S.pc = 0x60e68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60e5c] = 3

EsoDoom.AotBlocks[0x60e68] = function(S)
        -- 0x00060e68 JAL
        S.pc = 0x5fa84
        return
end
EsoDoom.AotBlockInsnCounts[0x60e68] = 1

EsoDoom.AotBlocks[0x60e88] = function(S)
        -- 0x00060e88 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x00060e8c JAL
        S.pc = 0x5f84c
        return
end
EsoDoom.AotBlockInsnCounts[0x60e88] = 2

EsoDoom.AotBlocks[0x60ea8] = function(S)
        -- 0x00060ea8 LHU
        do local a = S.R11 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00060eac LW
        S.R28 = S.mem[(S.R11 + (100))] or 0
        -- 0x00060eb0 LHU
        do local a = S.R11 + (14); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R6 = h end
        -- 0x00060eb4 LW
        S.R17 = S.mem[(S.R11 + (28))] or 0
        -- 0x00060eb8 LW
        S.R16 = S.mem[(S.R11 + (36))] or 0
        -- 0x00060ebc ADDI
        S.R2 = BitAnd((S.R2 + (-1168)), 0xFFFFFFFF)
        -- 0x00060ec0 ADDI
        S.R14 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x00060ec4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x00060ec8 SW
        S.mem[(S.R2 + (1160))] = S.R8
        -- 0x00060ecc SW
        S.mem[(S.R2 + (1152))] = S.R18
        -- 0x00060ed0 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060ed4 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00060ed8 ADDI
        S.R11 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x00060edc ADDI
        S.R10 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x00060ee0 SW
        S.mem[(S.R2 + (1164))] = S.R1
        -- 0x00060ee4 SW
        S.mem[(S.R2 + (1156))] = S.R9
        -- 0x00060ee8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00060eec ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00060ef0 SH
        do local a = S.R2 + (36)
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
        -- 0x00060ef4 SW
        S.mem[(S.R2 + (124))] = S.R28
        -- 0x00060ef8 SH
        do local a = S.R2 + (38)
          local v = S.R6; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x00060efc SW
        S.mem[(S.R2 + (52))] = S.R17
        -- 0x00060f00 SW
        S.mem[(S.R2 + (60))] = S.R16
        -- 0x00060f04 SW
        S.mem[(S.R2 + (24))] = S.R11
        -- 0x00060f08 SW
        S.mem[(S.R2 + (40))] = S.R11
        -- 0x00060f0c SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x00060f10 SW
        S.mem[(S.R2 + (44))] = S.R14
        -- 0x00060f14 SW
        S.mem[(S.R2 + (48))] = S.R0
        -- 0x00060f18 JAL
        S.R1 = 0x60f1c
        S.pc = 0x5475c
        return
end
EsoDoom.AotBlockInsnCounts[0x60ea8] = 29

EsoDoom.AotBlocks[0x60f1c] = function(S)
        -- 0x00060f1c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060f20 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00060f24 ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x00060f28 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00060f2c JAL
        S.R1 = 0x60f30
        S.pc = 0x5f648
        return
end
EsoDoom.AotBlockInsnCounts[0x60f1c] = 5

EsoDoom.AotBlocks[0x60f30] = function(S)
        -- 0x00060f30 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00060f34 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60f74 else S.pc = 0x60f38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60f30] = 2

EsoDoom.AotBlocks[0x60f38] = function(S)
        -- 0x00060f38 LHU
        do local a = S.R2 + (36); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00060f3c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x00060f40 BEQ
        if S.R15 == S.R0 then S.pc = 0x60f50 else S.pc = 0x60f44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60f38] = 3

EsoDoom.AotBlocks[0x60f44] = function(S)
        -- 0x00060f44 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00060f48 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00060f4c SH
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
        -- 0x00060f50 LW
        S.R10 = S.mem[(S.R2 + (112))] or 0
        -- 0x00060f54 JAL
        S.R1 = 0x60f58
        S.pc = 0x54760
        return
end
EsoDoom.AotBlockInsnCounts[0x60f44] = 5

EsoDoom.AotBlocks[0x60f50] = function(S)
        -- 0x00060f50 LW
        S.R10 = S.mem[(S.R2 + (112))] or 0
        -- 0x00060f54 JAL
        S.R1 = 0x60f58
        S.pc = 0x54760
        return
end
EsoDoom.AotBlockInsnCounts[0x60f50] = 2

EsoDoom.AotBlocks[0x60f58] = function(S)
        -- 0x00060f58 LW
        S.R1 = S.mem[(S.R2 + (1164))] or 0
        -- 0x00060f5c LW
        S.R8 = S.mem[(S.R2 + (1160))] or 0
        -- 0x00060f60 LW
        S.R18 = S.mem[(S.R2 + (1152))] or 0
        -- 0x00060f64 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00060f68 LW
        S.R9 = S.mem[(S.R2 + (1156))] or 0
        -- 0x00060f6c ADDI
        S.R2 = BitAnd((S.R2 + (1168)), 0xFFFFFFFF)
        -- 0x00060f70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60f58] = 7

EsoDoom.AotBlocks[0x60f74] = function(S)
        -- 0x00060f74 ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x00060f78 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00060f7c JAL
        S.R1 = 0x60f80
        S.pc = 0x51d70
        return
end
EsoDoom.AotBlockInsnCounts[0x60f74] = 3

EsoDoom.AotBlocks[0x60f80] = function(S)
        -- 0x00060f80 BEQ
        if S.R10 == S.R0 then S.pc = 0x60f38 else S.pc = 0x60f84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60f80] = 1

EsoDoom.AotBlocks[0x60f84] = function(S)
        -- 0x00060f84 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00060f88 JAL
        S.pc = 0x60f38
        return
end
EsoDoom.AotBlockInsnCounts[0x60f84] = 2

EsoDoom.AotBlocks[0x60f8c] = function(S)
        -- 0x00060f8c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00060f90 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00060f94 LW
        S.R18 = S.mem[(S.R11 + (8))] or 0
        -- 0x00060f98 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00060f9c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00060fa0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00060fa4 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00060fa8 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060fac LW
        S.R10 = S.mem[(S.R11 + (0))] or 0
        -- 0x00060fb0 ADDI
        S.R9 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060fb4 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00060fb8 BLTU
        if S.R13 < S.R18 then S.pc = 0x610a4 else S.pc = 0x60fbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x60f8c] = 12

EsoDoom.AotBlocks[0x60fbc] = function(S)
        -- 0x00060fbc LH
        do local a = S.R11 + (12); local m = a % 4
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
        -- 0x00060fc0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x480)
        -- 0x00060fc4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x6100c else S.pc = 0x60fc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60fbc] = 3

EsoDoom.AotBlocks[0x60fc8] = function(S)
        -- 0x00060fc8 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00060fcc ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00060fd0 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00060fd4 JAL
        S.R1 = 0x60fd8
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x60fc8] = 4

EsoDoom.AotBlocks[0x60fcc] = function(S)
        -- 0x00060fcc ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00060fd0 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00060fd4 JAL
        S.R1 = 0x60fd8
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x60fcc] = 3

EsoDoom.AotBlocks[0x60fd8] = function(S)
        -- 0x00060fd8 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00060fdc LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00060fe0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060fe4 SUB
        S.R14 = BitAnd((S.R14 - S.R18), 0xFFFFFFFF)
        -- 0x00060fe8 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00060fec SW
        S.mem[(S.R8 + (8))] = S.R14
        -- 0x00060ff0 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00060ff4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060ff8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060ffc LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00061000 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00061004 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00061008 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60fd8] = 13

EsoDoom.AotBlocks[0x60ff4] = function(S)
        -- 0x00060ff4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060ff8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060ffc LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00061000 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00061004 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00061008 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60ff4] = 6

EsoDoom.AotBlocks[0x6100c] = function(S)
        -- 0x0006100c LW
        S.R16 = S.mem[(S.R11 + (20))] or 0
        -- 0x00061010 LW
        S.R11 = S.mem[(S.R11 + (16))] or 0
        -- 0x00061014 ADDI
        S.R13 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00061018 SLLI
        S.R12 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x0006101c ADD
        S.R12 = BitAnd((S.R12 + S.R16), 0xFFFFFFFF)
        -- 0x00061020 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00061024 ADD
        S.R18 = BitAnd((S.R18 + S.R12), 0xFFFFFFFF)
        -- 0x00061028 SUB
        S.R16 = BitAnd((S.R10 - S.R11), 0xFFFFFFFF)
        -- 0x0006102c SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 1), 0xFFFFFFFF)
        -- 0x00061030 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x00061034 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061038 BGEU
        if S.R18 >= S.R13 then S.pc = 0x61044 else S.pc = 0x6103c end
        return
end
EsoDoom.AotBlockInsnCounts[0x6100c] = 12

EsoDoom.AotBlocks[0x6103c] = function(S)
        -- 0x0006103c ADDI
        S.R18 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061040 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061044 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x400)
        -- 0x00061048 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0006104c SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00061050 BEQ
        if S.R14 == S.R0 then S.pc = 0x610ac else S.pc = 0x61054 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6103c] = 6

EsoDoom.AotBlocks[0x61044] = function(S)
        -- 0x00061044 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x400)
        -- 0x00061048 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0006104c SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00061050 BEQ
        if S.R14 == S.R0 then S.pc = 0x610ac else S.pc = 0x61054 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61044] = 4

EsoDoom.AotBlocks[0x61054] = function(S)
        -- 0x00061054 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00061058 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006105c SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x00061060 JAL
        S.R1 = 0x61064
        S.pc = 0x4bce0
        return
end
EsoDoom.AotBlockInsnCounts[0x61054] = 4

EsoDoom.AotBlocks[0x61064] = function(S)
        -- 0x00061064 LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061068 BEQ
        if S.R10 == S.R0 then S.pc = 0x610f8 else S.pc = 0x6106c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61064] = 2

EsoDoom.AotBlocks[0x6106c] = function(S)
        -- 0x0006106c LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061070 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00061074 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00061078 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0006107c SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00061080 JAL
        S.R1 = 0x61084
        S.pc = 0x54984
        return
end
EsoDoom.AotBlockInsnCounts[0x6106c] = 6

EsoDoom.AotBlocks[0x61084] = function(S)
        -- 0x00061084 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x00061088 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0006108c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061090 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffb7f)
        -- 0x00061094 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x80), 0xFFFFFFFF)
        -- 0x00061098 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0006109c SH
        do local a = S.R8 + (12)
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
        -- 0x000610a0 JAL
        S.pc = 0x610c8
        return
end
EsoDoom.AotBlockInsnCounts[0x61084] = 8

EsoDoom.AotBlocks[0x610a4] = function(S)
        -- 0x000610a4 ADDI
        S.R18 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000610a8 JAL
        S.pc = 0x60fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x610a4] = 2

EsoDoom.AotBlocks[0x610ac] = function(S)
        -- 0x000610ac ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000610b0 SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x000610b4 JAL
        S.R1 = 0x610b8
        S.pc = 0x4c58c
        return
end
EsoDoom.AotBlockInsnCounts[0x610ac] = 3

EsoDoom.AotBlocks[0x610b8] = function(S)
        -- 0x000610b8 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x000610bc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000610c0 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000610c4 BEQ
        if S.R10 == S.R0 then S.pc = 0x610e8 else S.pc = 0x610c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x610b8] = 4

EsoDoom.AotBlocks[0x610c8] = function(S)
        -- 0x000610c8 ADD
        S.R10 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x000610cc SUB
        S.R16 = BitAnd((S.R18 - S.R16), 0xFFFFFFFF)
        -- 0x000610d0 SW
        S.mem[(S.R8 + (20))] = S.R18
        -- 0x000610d4 SW
        S.mem[(S.R8 + (16))] = S.R14
        -- 0x000610d8 SW
        S.mem[(S.R8 + (0))] = S.R10
        -- 0x000610dc SW
        S.mem[(S.R8 + (8))] = S.R16
        -- 0x000610e0 ADDI
        S.R18 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000610e4 JAL
        S.pc = 0x60fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x610c8] = 8

EsoDoom.AotBlocks[0x610e8] = function(S)
        -- 0x000610e8 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x000610ec LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x000610f0 JAL
        S.R1 = 0x610f4
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x610e8] = 3

EsoDoom.AotBlocks[0x610f4] = function(S)
        -- 0x000610f4 LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x000610f8 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x000610fc ADDI
        S.R14 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00061100 SW
        S.mem[(S.R17 + (0))] = S.R14
        -- 0x00061104 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00061108 SH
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
        -- 0x0006110c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00061110 JAL
        S.pc = 0x60ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x610f4] = 8

EsoDoom.AotBlocks[0x610f8] = function(S)
        -- 0x000610f8 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x000610fc ADDI
        S.R14 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00061100 SW
        S.mem[(S.R17 + (0))] = S.R14
        -- 0x00061104 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00061108 SH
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
        -- 0x0006110c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00061110 JAL
        S.pc = 0x60ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x610f8] = 7

EsoDoom.AotBlocks[0x61114] = function(S)
        -- 0x00061114 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00061118 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0006111c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00061120 LW
        S.R11 = S.mem[(S.R11 + (48))] or 0
        -- 0x00061124 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00061128 ADDI
        S.R15 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x0006112c BEQ
        if S.R11 == S.R15 then S.pc = 0x61198 else S.pc = 0x61130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61114] = 7

EsoDoom.AotBlocks[0x61130] = function(S)
        -- 0x00061130 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x00061134 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00061138 SLLI
        S.R9 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0006113c ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00061140 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00061144 JAL
        S.R1 = 0x61148
        S.pc = 0x4c58c
        return
end
EsoDoom.AotBlockInsnCounts[0x61130] = 6

EsoDoom.AotBlocks[0x61148] = function(S)
        -- 0x00061148 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006114c BEQ
        if S.R10 == S.R0 then S.pc = 0x611d4 else S.pc = 0x61150 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61148] = 2

EsoDoom.AotBlocks[0x61150] = function(S)
        -- 0x00061150 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061154 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00061158 ADD
        S.R14 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0006115c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061160 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00061164 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00061168 JAL
        S.R1 = 0x6116c
        S.pc = 0x54984
        return
end
EsoDoom.AotBlockInsnCounts[0x61150] = 7

EsoDoom.AotBlocks[0x6116c] = function(S)
        -- 0x0006116c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00061170 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061174 SW
        S.mem[(S.R8 + (52))] = S.R9
        -- 0x00061178 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0006117c SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x00061180 SW
        S.mem[(S.R8 + (48))] = S.R11
        -- 0x00061184 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061188 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0006118c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061190 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00061194 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6116c] = 11

EsoDoom.AotBlocks[0x61184] = function(S)
        -- 0x00061184 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061188 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0006118c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061190 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00061194 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61184] = 5

EsoDoom.AotBlocks[0x61188] = function(S)
        -- 0x00061188 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0006118c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061190 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00061194 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61188] = 4

EsoDoom.AotBlocks[0x61198] = function(S)
        -- 0x00061198 ADDI
        S.R11 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x0006119c JAL
        S.R1 = 0x611a0
        S.pc = 0x4bce0
        return
end
EsoDoom.AotBlockInsnCounts[0x61198] = 2

EsoDoom.AotBlocks[0x611a0] = function(S)
        -- 0x000611a0 BEQ
        if S.R10 == S.R0 then S.pc = 0x611d8 else S.pc = 0x611a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x611a0] = 1

EsoDoom.AotBlocks[0x611a4] = function(S)
        -- 0x000611a4 LBU
        do local a = S.R8 + (66); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000611a8 ADDI
        S.R14 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x000611ac SW
        S.mem[(S.R8 + (52))] = S.R14
        -- 0x000611b0 SW
        S.mem[(S.R8 + (48))] = S.R10
        -- 0x000611b4 SB
        do local a = S.R10 + (1023)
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
        -- 0x000611b8 LBU
        do local a = S.R8 + (65); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000611bc ADDI
        S.R15 = BitAnd((S.R10 + (1021)), 0xFFFFFFFF)
        -- 0x000611c0 SB
        do local a = S.R10 + (1022)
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
        -- 0x000611c4 LBU
        do local a = S.R8 + (64); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000611c8 SB
        do local a = S.R10 + (1021)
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
        -- 0x000611cc SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000611d0 JAL
        S.pc = 0x61184
        return
end
EsoDoom.AotBlockInsnCounts[0x611a4] = 12

EsoDoom.AotBlocks[0x611d4] = function(S)
        -- 0x000611d4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000611d8 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000611dc JAL
        S.pc = 0x61188
        return
end
EsoDoom.AotBlockInsnCounts[0x611d4] = 3

EsoDoom.AotBlocks[0x611d8] = function(S)
        -- 0x000611d8 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000611dc JAL
        S.pc = 0x61188
        return
end
EsoDoom.AotBlockInsnCounts[0x611d8] = 2

EsoDoom.AotBlocks[0x611e0] = function(S)
        -- 0x000611e0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000611e4 ADDI
        S.R10 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000611e8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000611ec JAL
        S.R1 = 0x611f0
        S.pc = 0x61280
        return
end
EsoDoom.AotBlockInsnCounts[0x611e0] = 4

EsoDoom.AotBlocks[0x611f0] = function(S)
        -- 0x000611f0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000611f4 JAL
        S.R1 = 0x611f8
        S.pc = 0x635bc
        return
end
EsoDoom.AotBlockInsnCounts[0x611f0] = 2

EsoDoom.AotBlocks[0x611f4] = function(S)
        -- 0x000611f4 JAL
        S.R1 = 0x611f8
        S.pc = 0x635bc
        return
end
EsoDoom.AotBlockInsnCounts[0x611f4] = 1

EsoDoom.AotBlocks[0x611f8] = function(S)
        -- 0x000611f8 LUI
        S.R15 = 0xe0000
        -- 0x000611fc ADDI
        S.R15 = BitAnd((S.R15 + (495)), 0xFFFFFFFF)
        -- 0x00061200 BLTU
        if S.R15 < S.R10 then S.pc = 0x61260 else S.pc = 0x61204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x611f8] = 3

EsoDoom.AotBlocks[0x61204] = function(S)
        -- 0x00061204 LUI
        S.R16 = 0x1000
        -- 0x00061208 ADDI
        S.R16 = BitAnd((S.R16 + (-1799)), 0xFFFFFFFF)
        -- 0x0006120c ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061210 AUIPC
        S.R6 = 0x480210
        -- 0x00061214 ADDI
        S.R6 = BitAnd((S.R6 + (1192)), 0xFFFFFFFF)
        -- 0x00061218 ADD
        S.R14 = BitAnd((S.R17 + S.R16), 0xFFFFFFFF)
        -- 0x0006121c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00061220 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00061224 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00061228 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffe)
        -- 0x0006122c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061230 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00061234 ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00061238 LHU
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
        -- 0x0006123c LHU
        do local a = S.R15 + (2); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00061240 LHU
        do local a = S.R15 + (4); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x00061244 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 8), 0xFFFFFFFF)
        -- 0x00061248 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0006124c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00061250 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00061254 BGEU
        if S.R13 >= S.R10 then S.pc = 0x61268 else S.pc = 0x61258 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61204] = 21

EsoDoom.AotBlocks[0x61218] = function(S)
        -- 0x00061218 ADD
        S.R14 = BitAnd((S.R17 + S.R16), 0xFFFFFFFF)
        -- 0x0006121c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00061220 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00061224 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00061228 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffe)
        -- 0x0006122c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061230 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00061234 ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00061238 LHU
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
        -- 0x0006123c LHU
        do local a = S.R15 + (2); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00061240 LHU
        do local a = S.R15 + (4); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x00061244 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 8), 0xFFFFFFFF)
        -- 0x00061248 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0006124c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00061250 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00061254 BGEU
        if S.R13 >= S.R10 then S.pc = 0x61268 else S.pc = 0x61258 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61218] = 16

EsoDoom.AotBlocks[0x61258] = function(S)
        -- 0x00061258 ADDI
        S.R17 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0006125c BGE
        do local a = S.R16; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x61218 else S.pc = 0x61260 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x61258] = 2

EsoDoom.AotBlocks[0x61260] = function(S)
        -- 0x00061260 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00061264 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61260] = 2

EsoDoom.AotBlocks[0x61268] = function(S)
        -- 0x00061268 BGEU
        if S.R10 >= S.R14 then S.pc = 0x61278 else S.pc = 0x6126c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61268] = 1

EsoDoom.AotBlocks[0x6126c] = function(S)
        -- 0x0006126c ADDI
        S.R16 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00061270 BGE
        do local a = S.R16; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x61218 else S.pc = 0x61274 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6126c] = 2

EsoDoom.AotBlocks[0x61274] = function(S)
        -- 0x00061274 JAL
        S.pc = 0x61260
        return
end
EsoDoom.AotBlockInsnCounts[0x61274] = 1

EsoDoom.AotBlocks[0x61278] = function(S)
        -- 0x00061278 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0006127c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61278] = 2

EsoDoom.AotBlocks[0x61280] = function(S)
        -- 0x00061280 ADDI
        S.R15 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x00061284 LW
        S.R16 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00061288 BLTU
        if S.R15 < S.R10 then S.pc = 0x61318 else S.pc = 0x6128c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61280] = 3

EsoDoom.AotBlocks[0x6128c] = function(S)
        -- 0x0006128c LW
        S.R15 = S.mem[(S.R16 + (312))] or 0
        -- 0x00061290 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00061294 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00061298 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006129c BEQ
        if S.R15 == S.R0 then S.pc = 0x612d8 else S.pc = 0x612a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6128c] = 5

EsoDoom.AotBlocks[0x612a0] = function(S)
        -- 0x000612a0 SLLI
        S.R14 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000612a4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000612a8 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000612ac BEQ
        if S.R14 == S.R0 then S.pc = 0x612d8 else S.pc = 0x612b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x612a0] = 4

EsoDoom.AotBlocks[0x612b0] = function(S)
        -- 0x000612b0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000612b4 BEQ
        if S.R14 == S.R13 then S.pc = 0x612c8 else S.pc = 0x612b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x612b0] = 2

EsoDoom.AotBlocks[0x612b8] = function(S)
        -- 0x000612b8 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000612bc BEQ
        if S.R14 == S.R12 then S.pc = 0x61300 else S.pc = 0x612c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x612b8] = 2

EsoDoom.AotBlocks[0x612c0] = function(S)
        -- 0x000612c0 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x000612c4 JALR
        do local t = S.R14 + (0); S.R1 = 0x612c8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x612c0] = 2

EsoDoom.AotBlocks[0x612c8] = function(S)
        -- 0x000612c8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000612cc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000612d0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000612d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x612c8] = 4

EsoDoom.AotBlocks[0x612d8] = function(S)
        -- 0x000612d8 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000612dc SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x000612e0 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x000612e4 JAL
        S.R1 = 0x612e8
        S.pc = 0x61380
        return
end
EsoDoom.AotBlockInsnCounts[0x612d8] = 4

EsoDoom.AotBlocks[0x612e8] = function(S)
        -- 0x000612e8 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x000612ec LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000612f0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000612f4 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x000612f8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000612fc JAL
        S.pc = 0x61328
        return
end
EsoDoom.AotBlockInsnCounts[0x612e8] = 6

EsoDoom.AotBlocks[0x61300] = function(S)
        -- 0x00061300 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061304 ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00061308 SW
        S.mem[(S.R16 + (0))] = S.R15
        -- 0x0006130c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061310 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00061314 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61300] = 6

EsoDoom.AotBlocks[0x61318] = function(S)
        -- 0x00061318 ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0006131c SW
        S.mem[(S.R16 + (0))] = S.R15
        -- 0x00061320 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00061324 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61318] = 4

EsoDoom.AotBlocks[0x61328] = function(S)
        -- 0x00061328 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0006132c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00061330 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00061334 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061338 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006133c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00061340 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00061344 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x00061348 JAL
        S.R1 = 0x6134c
        S.pc = 0x6370c
        return
end
EsoDoom.AotBlockInsnCounts[0x61328] = 9

EsoDoom.AotBlocks[0x6134c] = function(S)
        -- 0x0006134c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00061350 BEQ
        if S.R10 == S.R15 then S.pc = 0x61364 else S.pc = 0x61354 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6134c] = 2

EsoDoom.AotBlocks[0x61354] = function(S)
        -- 0x00061354 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00061358 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0006135c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00061360 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61354] = 4

EsoDoom.AotBlocks[0x61364] = function(S)
        -- 0x00061364 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x00061368 BEQ
        if S.R15 == S.R0 then S.pc = 0x61354 else S.pc = 0x6136c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61364] = 2

EsoDoom.AotBlocks[0x6136c] = function(S)
        -- 0x0006136c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00061370 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00061374 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061378 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0006137c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6136c] = 5

EsoDoom.AotBlocks[0x61380] = function(S)
        -- 0x00061380 JAL
        S.pc = 0x6364c
        return
end
EsoDoom.AotBlockInsnCounts[0x61380] = 1

EsoDoom.AotBlocks[0x61384] = function(S)
        -- 0x00061384 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x00061388 OP_FP
        S.fpu.op_fp(15, 1, 10, 15, 81)
        -- 0x0006138c BNE
        if S.R15 ~= S.R0 then S.pc = 0x61394 else S.pc = 0x61390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61384] = 3

EsoDoom.AotBlocks[0x61390] = function(S)
        -- 0x00061390 JAL
        S.pc = 0x613c0
        return
end
EsoDoom.AotBlockInsnCounts[0x61390] = 1

EsoDoom.AotBlocks[0x61394] = function(S)
        -- 0x00061394 OP_FP
        S.fpu.op_fp(10, 1, 10, 10, 17)
        -- 0x00061398 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0006139c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000613a0 JAL
        S.R1 = 0x613a4
        S.pc = 0x613c0
        return
end
EsoDoom.AotBlockInsnCounts[0x61394] = 4

EsoDoom.AotBlocks[0x613a4] = function(S)
        -- 0x000613a4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000613a8 SLTU
        S.R15 = (S.R0 < S.R10) and 1 or 0
        -- 0x000613ac SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x000613b0 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x000613b4 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000613b8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000613bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x613a4] = 7

EsoDoom.AotBlocks[0x613c0] = function(S)
        -- 0x000613c0 AUIPC
        S.R15 = 0x4913c0
        -- 0x000613c4 FLD
        S.fpu.fld(15, S.R15 + (408))
        -- 0x000613c8 AUIPC
        S.R15 = 0x4913c8
        -- 0x000613cc FLD
        S.fpu.fld(14, S.R15 + (408))
        -- 0x000613d0 OP_FP
        S.fpu.op_fp(15, 7, 10, 15, 9)
        -- 0x000613d4 OP_FP
        S.fpu.op_fp(11, 1, 15, 1, 97)
        -- 0x000613d8 OP_FP
        S.fpu.op_fp(15, 0, 11, 1, 105)
        -- 0x000613dc FNMSUB
        S.fpu.fnmsub(15, 7, 15, 14, 1, 10)
        -- 0x000613e0 OP_FP
        S.fpu.op_fp(10, 1, 15, 1, 97)
        -- 0x000613e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x613c0] = 10

EsoDoom.AotBlocks[0x613e8] = function(S)
        -- 0x000613e8 OP_FP
        S.fpu.op_fp(10, 0, 11, 0, 105)
        -- 0x000613ec OP_FP
        S.fpu.op_fp(15, 0, 10, 1, 105)
        -- 0x000613f0 AUIPC
        S.R15 = 0x4913f0
        -- 0x000613f4 FLD
        S.fpu.fld(14, S.R15 + (368))
        -- 0x000613f8 FMADD
        S.fpu.fmadd(10, 7, 10, 14, 1, 15)
        -- 0x000613fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x613e8] = 6

EsoDoom.AotBlocks[0x61400] = function(S)
        -- 0x00061400 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00061404 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00061408 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0006140c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00061410 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00061414 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00061418 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006141c ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061420 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x615cc else S.pc = 0x61424 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x61400] = 9

EsoDoom.AotBlocks[0x61424] = function(S)
        -- 0x00061424 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6143c else S.pc = 0x61428 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x61424] = 1

EsoDoom.AotBlocks[0x61428] = function(S)
        -- 0x00061428 SLTU
        S.R14 = (S.R0 < S.R12) and 1 or 0
        -- 0x0006142c SUB
        S.R13 = BitAnd((S.R0 - S.R13), 0xFFFFFFFF)
        -- 0x00061430 XORI
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, 0xffffffff), 0xFFFFFFFF)
        -- 0x00061434 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00061438 SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x0006143c ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061440 ADDI
        S.R9 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061444 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00061448 BNE
        if S.R13 ~= S.R0 then S.pc = 0x61590 else S.pc = 0x6144c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61428] = 9

EsoDoom.AotBlocks[0x6143c] = function(S)
        -- 0x0006143c ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061440 ADDI
        S.R9 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061444 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00061448 BNE
        if S.R13 ~= S.R0 then S.pc = 0x61590 else S.pc = 0x6144c end
        return
end
EsoDoom.AotBlockInsnCounts[0x6143c] = 4

EsoDoom.AotBlocks[0x6144c] = function(S)
        -- 0x0006144c SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00061450 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00061454 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00061458 BGEU
        if S.R15 >= S.R12 then S.pc = 0x617f0 else S.pc = 0x6145c end
        return
end
EsoDoom.AotBlockInsnCounts[0x6144c] = 4

EsoDoom.AotBlocks[0x6145c] = function(S)
        -- 0x0006145c LUI
        S.R13 = 0x10000
        -- 0x00061460 BLTU
        if S.R12 < S.R13 then S.pc = 0x61a04 else S.pc = 0x61464 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6145c] = 2

EsoDoom.AotBlocks[0x61464] = function(S)
        -- 0x00061464 LUI
        S.R13 = 0x1000000
        -- 0x00061468 ADDI
        S.R10 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0006146c BGEU
        if S.R12 >= S.R13 then S.pc = 0x61474 else S.pc = 0x61470 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61464] = 3

EsoDoom.AotBlocks[0x61470] = function(S)
        -- 0x00061470 ADDI
        S.R10 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00061474 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, S.R10 % 0x20), 0xFFFFFFFF)
        -- 0x00061478 AUIPC
        S.R13 = 0x484478
        -- 0x0006147c ADDI
        S.R13 = BitAnd((S.R13 + (-2020)), 0xFFFFFFFF)
        -- 0x00061480 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00061484 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061488 ADDI
        S.R11 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0006148c ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00061490 BEQ
        if S.R13 == S.R11 then S.pc = 0x614ac else S.pc = 0x61494 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61470] = 9

EsoDoom.AotBlocks[0x61474] = function(S)
        -- 0x00061474 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, S.R10 % 0x20), 0xFFFFFFFF)
        -- 0x00061478 AUIPC
        S.R13 = 0x484478
        -- 0x0006147c ADDI
        S.R13 = BitAnd((S.R13 + (-2020)), 0xFFFFFFFF)
        -- 0x00061480 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00061484 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061488 ADDI
        S.R11 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0006148c ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00061490 BEQ
        if S.R13 == S.R11 then S.pc = 0x614ac else S.pc = 0x61494 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61474] = 8

EsoDoom.AotBlocks[0x61494] = function(S)
        -- 0x00061494 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x00061498 SLL
        S.R14 = BitAnd((S.R15 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x0006149c SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R16, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x000614a0 SLL
        S.R18 = BitAnd((S.R12 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x000614a4 SLL
        S.R9 = BitAnd((S.R16 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x000614a8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x000614ac SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x000614b0 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000614b4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000614b8 SLLI
        S.R20 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x000614bc SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x000614c0 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x000614c4 JAL
        S.R1 = 0x614c8
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61494] = 13

EsoDoom.AotBlocks[0x614ac] = function(S)
        -- 0x000614ac SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x000614b0 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000614b4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000614b8 SLLI
        S.R20 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x000614bc SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x000614c0 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x000614c4 JAL
        S.R1 = 0x614c8
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x614ac] = 7

EsoDoom.AotBlocks[0x614c8] = function(S)
        -- 0x000614c8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000614cc ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000614d0 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000614d4 JAL
        S.R1 = 0x614d8
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x614c8] = 4

EsoDoom.AotBlocks[0x614d8] = function(S)
        -- 0x000614d8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000614dc LW
        S.R10 = S.mem[(S.R2 + (0))] or 0
        -- 0x000614e0 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000614e4 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x000614e8 JAL
        S.R1 = 0x614ec
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x614d8] = 5

EsoDoom.AotBlocks[0x614ec] = function(S)
        -- 0x000614ec LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x000614f0 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000614f4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x000614f8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x000614fc BGEU
        if S.R15 >= S.R14 then S.pc = 0x61514 else S.pc = 0x61500 end
        return
end
EsoDoom.AotBlockInsnCounts[0x614ec] = 5

EsoDoom.AotBlocks[0x61500] = function(S)
        -- 0x00061500 ADD
        S.R13 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00061504 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061508 BGEU
        if S.R13 >= S.R14 then S.pc = 0x61510 else S.pc = 0x6150c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61500] = 3

EsoDoom.AotBlocks[0x6150c] = function(S)
        -- 0x0006150c BGEU
        if S.R13 >= S.R18 then S.pc = 0x61a9c else S.pc = 0x61510 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6150c] = 1

EsoDoom.AotBlocks[0x61510] = function(S)
        -- 0x00061510 ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x00061514 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00061518 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006151c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061520 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00061524 JAL
        S.R1 = 0x61528
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61510] = 6

EsoDoom.AotBlocks[0x61514] = function(S)
        -- 0x00061514 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00061518 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006151c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061520 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00061524 JAL
        S.R1 = 0x61528
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61514] = 5

EsoDoom.AotBlocks[0x61528] = function(S)
        -- 0x00061528 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006152c SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00061530 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00061534 JAL
        S.R1 = 0x61538
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61528] = 4

EsoDoom.AotBlocks[0x61538] = function(S)
        -- 0x00061538 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x0006153c LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061540 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061544 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00061548 JAL
        S.R1 = 0x6154c
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x61538] = 5

EsoDoom.AotBlocks[0x6154c] = function(S)
        -- 0x0006154c LW
        S.R12 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061550 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00061554 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061558 OR
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x0006155c LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061560 BGEU
        if S.R9 >= S.R12 then S.pc = 0x61574 else S.pc = 0x61564 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6154c] = 6

EsoDoom.AotBlocks[0x61564] = function(S)
        -- 0x00061564 ADD
        S.R9 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x00061568 BGEU
        if S.R9 >= S.R12 then S.pc = 0x61570 else S.pc = 0x6156c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61564] = 2

EsoDoom.AotBlocks[0x6156c] = function(S)
        -- 0x0006156c BGEU
        if S.R9 >= S.R18 then S.pc = 0x61a94 else S.pc = 0x61570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6156c] = 1

EsoDoom.AotBlocks[0x61570] = function(S)
        -- 0x00061570 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00061574 SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061578 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0006157c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061580 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061584 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00061588 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006158c JAL
        S.pc = 0x6159c
        return
end
EsoDoom.AotBlockInsnCounts[0x61570] = 8

EsoDoom.AotBlocks[0x61574] = function(S)
        -- 0x00061574 SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061578 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0006157c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061580 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061584 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00061588 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006158c JAL
        S.pc = 0x6159c
        return
end
EsoDoom.AotBlockInsnCounts[0x61574] = 7

EsoDoom.AotBlocks[0x61590] = function(S)
        -- 0x00061590 BGEU
        if S.R15 >= S.R13 then S.pc = 0x615e4 else S.pc = 0x61594 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61590] = 1

EsoDoom.AotBlocks[0x61594] = function(S)
        -- 0x00061594 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061598 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006159c ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000615a0 BEQ
        if S.R8 == S.R0 then S.pc = 0x615b4 else S.pc = 0x615a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61594] = 4

EsoDoom.AotBlocks[0x6159c] = function(S)
        -- 0x0006159c ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000615a0 BEQ
        if S.R8 == S.R0 then S.pc = 0x615b4 else S.pc = 0x615a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6159c] = 2

EsoDoom.AotBlocks[0x615a4] = function(S)
        -- 0x000615a4 SUB
        S.R11 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000615a8 SLTU
        S.R15 = (S.R0 < S.R10) and 1 or 0
        -- 0x000615ac SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x000615b0 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000615b4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000615b8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000615bc LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000615c0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000615c4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000615c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x615a4] = 10

EsoDoom.AotBlocks[0x615b4] = function(S)
        -- 0x000615b4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000615b8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000615bc LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000615c0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000615c4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000615c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x615b4] = 6

EsoDoom.AotBlocks[0x615cc] = function(S)
        -- 0x000615cc SUB
        S.R15 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x000615d0 SLTU
        S.R14 = (S.R0 < S.R10) and 1 or 0
        -- 0x000615d4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000615d8 SUB
        S.R16 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000615dc ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000615e0 JAL
        S.pc = 0x61424
        return
end
EsoDoom.AotBlockInsnCounts[0x615cc] = 6

EsoDoom.AotBlocks[0x615e4] = function(S)
        -- 0x000615e4 LUI
        S.R14 = 0x10000
        -- 0x000615e8 BLTU
        if S.R13 < S.R14 then S.pc = 0x61a20 else S.pc = 0x615ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x615e4] = 2

EsoDoom.AotBlocks[0x615ec] = function(S)
        -- 0x000615ec LUI
        S.R14 = 0x1000000
        -- 0x000615f0 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x000615f4 BGEU
        if S.R13 >= S.R14 then S.pc = 0x615fc else S.pc = 0x615f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x615ec] = 3

EsoDoom.AotBlocks[0x615f8] = function(S)
        -- 0x000615f8 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000615fc AUIPC
        S.R14 = 0x4835fc
        -- 0x00061600 ADDI
        S.R14 = BitAnd((S.R14 + (1688)), 0xFFFFFFFF)
        -- 0x00061604 SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061608 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0006160c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061610 ADDI
        S.R17 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061614 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00061618 BEQ
        if S.R14 == S.R17 then S.pc = 0x61a30 else S.pc = 0x6161c end
        return
end
EsoDoom.AotBlockInsnCounts[0x615f8] = 9

EsoDoom.AotBlocks[0x615fc] = function(S)
        -- 0x000615fc AUIPC
        S.R14 = 0x4835fc
        -- 0x00061600 ADDI
        S.R14 = BitAnd((S.R14 + (1688)), 0xFFFFFFFF)
        -- 0x00061604 SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061608 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0006160c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061610 ADDI
        S.R17 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061614 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00061618 BEQ
        if S.R14 == S.R17 then S.pc = 0x61a30 else S.pc = 0x6161c end
        return
end
EsoDoom.AotBlockInsnCounts[0x615fc] = 8

EsoDoom.AotBlocks[0x6161c] = function(S)
        -- 0x0006161c SUB
        S.R9 = BitAnd((S.R17 - S.R14), 0xFFFFFFFF)
        -- 0x00061620 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00061624 SLL
        S.R13 = BitAnd((S.R13 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061628 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x0006162c SRL
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R15, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00061630 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00061634 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00061638 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x0006163c SRL
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R16, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00061640 SLLI
        S.R18 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00061644 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00061648 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0006164c SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00061650 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00061654 SW
        S.mem[(S.R2 + (4))] = S.R6
        -- 0x00061658 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x0006165c SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00061660 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00061664 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00061668 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0006166c SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00061670 SLL
        S.R22 = BitAnd((S.R12 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061674 JAL
        S.R1 = 0x61678
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x6161c] = 23

EsoDoom.AotBlocks[0x61678] = function(S)
        -- 0x00061678 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006167c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061680 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061684 JAL
        S.R1 = 0x61688
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61678] = 4

EsoDoom.AotBlocks[0x61688] = function(S)
        -- 0x00061688 ADDI
        S.R23 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0006168c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061690 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061694 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061698 JAL
        S.R1 = 0x6169c
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x61688] = 5

EsoDoom.AotBlocks[0x6169c] = function(S)
        -- 0x0006169c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000616a0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x000616a4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x000616a8 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x000616ac LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x000616b0 BGEU
        if S.R15 >= S.R18 then S.pc = 0x616c8 else S.pc = 0x616b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6169c] = 6

EsoDoom.AotBlocks[0x616b4] = function(S)
        -- 0x000616b4 ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000616b8 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000616bc BGEU
        if S.R14 >= S.R18 then S.pc = 0x616c4 else S.pc = 0x616c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x616b4] = 3

EsoDoom.AotBlocks[0x616c0] = function(S)
        -- 0x000616c0 BGEU
        if S.R14 >= S.R13 then S.pc = 0x61ad4 else S.pc = 0x616c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x616c0] = 1

EsoDoom.AotBlocks[0x616c4] = function(S)
        -- 0x000616c4 ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x000616c8 SUB
        S.R18 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x000616cc ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000616d0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000616d4 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x000616d8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000616dc JAL
        S.R1 = 0x616e0
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x616c4] = 7

EsoDoom.AotBlocks[0x616c8] = function(S)
        -- 0x000616c8 SUB
        S.R18 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x000616cc ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000616d0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000616d4 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x000616d8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000616dc JAL
        S.R1 = 0x616e0
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x616c8] = 6

EsoDoom.AotBlocks[0x616e0] = function(S)
        -- 0x000616e0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000616e4 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000616e8 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000616ec JAL
        S.R1 = 0x616f0
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x616e0] = 4

EsoDoom.AotBlocks[0x616f0] = function(S)
        -- 0x000616f0 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x000616f4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000616f8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000616fc JAL
        S.R1 = 0x61700
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x616f0] = 4

EsoDoom.AotBlocks[0x61700] = function(S)
        -- 0x00061700 SLLI
        S.R14 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061704 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061708 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0006170c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061710 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00061714 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061718 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0006171c BGEU
        if S.R14 >= S.R15 then S.pc = 0x61738 else S.pc = 0x61720 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61700] = 8

EsoDoom.AotBlocks[0x61720] = function(S)
        -- 0x00061720 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00061724 ADD
        S.R11 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00061728 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0006172c BGEU
        if S.R11 >= S.R15 then S.pc = 0x61734 else S.pc = 0x61730 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61720] = 4

EsoDoom.AotBlocks[0x61730] = function(S)
        -- 0x00061730 BGEU
        if S.R11 >= S.R13 then S.pc = 0x61abc else S.pc = 0x61734 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61730] = 1

EsoDoom.AotBlocks[0x61734] = function(S)
        -- 0x00061734 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00061738 SLLI
        S.R28 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0006173c SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061740 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00061744 SLLI
        S.R11 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00061748 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0006174c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00061750 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00061754 ADDI
        S.R10 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00061758 JAL
        S.R1 = 0x6175c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61734] = 10

EsoDoom.AotBlocks[0x61738] = function(S)
        -- 0x00061738 SLLI
        S.R28 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0006173c SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061740 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00061744 SLLI
        S.R11 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00061748 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0006174c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00061750 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00061754 ADDI
        S.R10 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00061758 JAL
        S.R1 = 0x6175c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61738] = 9

EsoDoom.AotBlocks[0x6175c] = function(S)
        -- 0x0006175c ADDI
        S.R29 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061760 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x00061764 ADDI
        S.R10 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00061768 JAL
        S.R1 = 0x6176c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x6175c] = 4

EsoDoom.AotBlocks[0x6176c] = function(S)
        -- 0x0006176c SLLI
        S.R11 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00061770 ADDI
        S.R28 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061774 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00061778 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0006177c JAL
        S.R1 = 0x61780
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x6176c] = 5

EsoDoom.AotBlocks[0x61780] = function(S)
        -- 0x00061780 ADDI
        S.R30 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061784 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x00061788 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0006178c JAL
        S.R1 = 0x61790
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61780] = 4

EsoDoom.AotBlocks[0x61790] = function(S)
        -- 0x00061790 ADD
        S.R28 = BitAnd((S.R28 + S.R30), 0xFFFFFFFF)
        -- 0x00061794 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R29, 16), 0xFFFFFFFF)
        -- 0x00061798 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x0006179c BGEU
        if S.R13 >= S.R30 then S.pc = 0x617a8 else S.pc = 0x617a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61790] = 4

EsoDoom.AotBlocks[0x617a0] = function(S)
        -- 0x000617a0 LUI
        S.R12 = 0x10000
        -- 0x000617a4 ADD
        S.R10 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000617a8 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000617ac ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x000617b0 BLTU
        if S.R14 < S.R12 then S.pc = 0x617d0 else S.pc = 0x617b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x617a0] = 5

EsoDoom.AotBlocks[0x617a8] = function(S)
        -- 0x000617a8 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000617ac ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x000617b0 BLTU
        if S.R14 < S.R12 then S.pc = 0x617d0 else S.pc = 0x617b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x617a8] = 3

EsoDoom.AotBlocks[0x617b4] = function(S)
        -- 0x000617b4 SLLI
        S.R29 = BitAnd((S.R29 * 65536), 0xFFFFFFFF)
        -- 0x000617b8 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R29, 16), 0xFFFFFFFF)
        -- 0x000617bc SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x000617c0 SLL
        S.R10 = BitAnd((S.R16 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x000617c4 ADD
        S.R13 = BitAnd((S.R13 + S.R29), 0xFFFFFFFF)
        -- 0x000617c8 BGEU
        if S.R10 >= S.R13 then S.pc = 0x61aa8 else S.pc = 0x617cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x617b4] = 6

EsoDoom.AotBlocks[0x617cc] = function(S)
        -- 0x000617cc BNE
        if S.R14 ~= S.R12 then S.pc = 0x61aa8 else S.pc = 0x617d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x617cc] = 1

EsoDoom.AotBlocks[0x617d0] = function(S)
        -- 0x000617d0 ADDI
        S.R10 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000617d4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000617d8 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000617dc LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000617e0 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000617e4 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000617e8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000617ec JAL
        S.pc = 0x6159c
        return
end
EsoDoom.AotBlockInsnCounts[0x617d0] = 8

EsoDoom.AotBlocks[0x617d4] = function(S)
        -- 0x000617d4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000617d8 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000617dc LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000617e0 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000617e4 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000617e8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000617ec JAL
        S.pc = 0x6159c
        return
end
EsoDoom.AotBlockInsnCounts[0x617d4] = 7

EsoDoom.AotBlocks[0x617f0] = function(S)
        -- 0x000617f0 BEQ
        if S.R12 == S.R0 then S.pc = 0x61a14 else S.pc = 0x617f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x617f0] = 1

EsoDoom.AotBlocks[0x617f4] = function(S)
        -- 0x000617f4 LUI
        S.R14 = 0x10000
        -- 0x000617f8 BGEU
        if S.R12 >= S.R14 then S.pc = 0x61a60 else S.pc = 0x617fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x617f4] = 2

EsoDoom.AotBlocks[0x617fc] = function(S)
        -- 0x000617fc SLTIU
        S.R11 = (S.R12 < 0x100) and 1 or 0
        -- 0x00061800 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00061804 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00061808 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x0006180c AUIPC
        S.R14 = 0x48380c
        -- 0x00061810 ADDI
        S.R14 = BitAnd((S.R14 + (1160)), 0xFFFFFFFF)
        -- 0x00061814 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00061818 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0006181c ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061820 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00061824 BEQ
        if S.R13 == S.R14 then S.pc = 0x61a48 else S.pc = 0x61828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x617fc] = 11

EsoDoom.AotBlocks[0x6180c] = function(S)
        -- 0x0006180c AUIPC
        S.R14 = 0x48380c
        -- 0x00061810 ADDI
        S.R14 = BitAnd((S.R14 + (1160)), 0xFFFFFFFF)
        -- 0x00061814 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00061818 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0006181c ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061820 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00061824 BEQ
        if S.R13 == S.R14 then S.pc = 0x61a48 else S.pc = 0x61828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6180c] = 7

EsoDoom.AotBlocks[0x61828] = function(S)
        -- 0x00061828 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0006182c SLL
        S.R18 = BitAnd((S.R12 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00061830 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x00061834 SRL
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00061838 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006183c SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00061840 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R16, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00061844 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061848 SLLI
        S.R20 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x0006184c OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R13, S.R15), 0xFFFFFFFF)
        -- 0x00061850 SLL
        S.R9 = BitAnd((S.R16 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00061854 SW
        S.mem[(S.R2 + (0))] = S.R12
        -- 0x00061858 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0006185c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00061860 JAL
        S.R1 = 0x61864
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61828] = 15

EsoDoom.AotBlocks[0x61864] = function(S)
        -- 0x00061864 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061868 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006186c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00061870 JAL
        S.R1 = 0x61874
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61864] = 4

EsoDoom.AotBlocks[0x61874] = function(S)
        -- 0x00061874 LW
        S.R12 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061878 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0006187c SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061880 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061884 JAL
        S.R1 = 0x61888
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x61874] = 5

EsoDoom.AotBlocks[0x61888] = function(S)
        -- 0x00061888 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0006188c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061890 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x00061894 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00061898 BGEU
        if S.R14 >= S.R15 then S.pc = 0x618b0 else S.pc = 0x6189c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61888] = 5

EsoDoom.AotBlocks[0x6189c] = function(S)
        -- 0x0006189c ADD
        S.R13 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x000618a0 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000618a4 BGEU
        if S.R13 >= S.R15 then S.pc = 0x618ac else S.pc = 0x618a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6189c] = 3

EsoDoom.AotBlocks[0x618a8] = function(S)
        -- 0x000618a8 BGEU
        if S.R13 >= S.R18 then S.pc = 0x61ab0 else S.pc = 0x618ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x618a8] = 1

EsoDoom.AotBlocks[0x618ac] = function(S)
        -- 0x000618ac ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x000618b0 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000618b4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000618b8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000618bc SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x000618c0 JAL
        S.R1 = 0x618c4
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x618ac] = 6

EsoDoom.AotBlocks[0x618b0] = function(S)
        -- 0x000618b0 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000618b4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000618b8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000618bc SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x000618c0 JAL
        S.R1 = 0x618c4
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x618b0] = 5

EsoDoom.AotBlocks[0x618c4] = function(S)
        -- 0x000618c4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000618c8 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000618cc ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000618d0 JAL
        S.R1 = 0x618d4
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x618c4] = 4

EsoDoom.AotBlocks[0x618d4] = function(S)
        -- 0x000618d4 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x000618d8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000618dc SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x000618e0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000618e4 JAL
        S.R1 = 0x618e8
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x618d4] = 5

EsoDoom.AotBlocks[0x618e8] = function(S)
        -- 0x000618e8 SLLI
        S.R13 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x000618ec LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x000618f0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000618f4 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000618f8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x000618fc LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061900 BGEU
        if S.R13 >= S.R14 then S.pc = 0x61918 else S.pc = 0x61904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x618e8] = 7

EsoDoom.AotBlocks[0x61904] = function(S)
        -- 0x00061904 ADD
        S.R15 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x00061908 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006190c BGEU
        if S.R15 >= S.R14 then S.pc = 0x61914 else S.pc = 0x61910 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61904] = 3

EsoDoom.AotBlocks[0x61910] = function(S)
        -- 0x00061910 BGEU
        if S.R15 >= S.R18 then S.pc = 0x61ac8 else S.pc = 0x61914 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61910] = 1

EsoDoom.AotBlocks[0x61914] = function(S)
        -- 0x00061914 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00061918 SLLI
        S.R11 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x0006191c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061920 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R12), 0xFFFFFFFF)
        -- 0x00061924 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00061928 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0006192c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061930 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00061934 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00061938 JAL
        S.R1 = 0x6193c
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61914] = 10

EsoDoom.AotBlocks[0x61918] = function(S)
        -- 0x00061918 SLLI
        S.R11 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x0006191c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061920 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R12), 0xFFFFFFFF)
        -- 0x00061924 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00061928 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0006192c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061930 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00061934 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00061938 JAL
        S.R1 = 0x6193c
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61918] = 9

EsoDoom.AotBlocks[0x61928] = function(S)
        -- 0x00061928 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0006192c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061930 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00061934 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00061938 JAL
        S.R1 = 0x6193c
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61928] = 5

EsoDoom.AotBlocks[0x6193c] = function(S)
        -- 0x0006193c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00061940 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061944 JAL
        S.R1 = 0x61948
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x6193c] = 3

EsoDoom.AotBlocks[0x61948] = function(S)
        -- 0x00061948 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0006194c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061950 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061954 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061958 JAL
        S.R1 = 0x6195c
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x61948] = 5

EsoDoom.AotBlocks[0x6195c] = function(S)
        -- 0x0006195c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061960 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061964 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00061968 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x0006196c LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061970 BGEU
        if S.R13 >= S.R14 then S.pc = 0x61988 else S.pc = 0x61974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6195c] = 6

EsoDoom.AotBlocks[0x61974] = function(S)
        -- 0x00061974 ADD
        S.R12 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x00061978 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006197c BGEU
        if S.R12 >= S.R14 then S.pc = 0x61984 else S.pc = 0x61980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61974] = 3

EsoDoom.AotBlocks[0x61980] = function(S)
        -- 0x00061980 BGEU
        if S.R12 >= S.R18 then S.pc = 0x61a88 else S.pc = 0x61984 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61980] = 1

EsoDoom.AotBlocks[0x61984] = function(S)
        -- 0x00061984 ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x00061988 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x0006198c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061990 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061994 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00061998 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0006199c JAL
        S.R1 = 0x619a0
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61984] = 7

EsoDoom.AotBlocks[0x61988] = function(S)
        -- 0x00061988 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x0006198c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061990 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061994 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00061998 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0006199c JAL
        S.R1 = 0x619a0
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61988] = 6

EsoDoom.AotBlocks[0x619a0] = function(S)
        -- 0x000619a0 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000619a4 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000619a8 JAL
        S.R1 = 0x619ac
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x619a0] = 3

EsoDoom.AotBlocks[0x619ac] = function(S)
        -- 0x000619ac SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x000619b0 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x000619b4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000619b8 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x000619bc JAL
        S.R1 = 0x619c0
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x619ac] = 5

EsoDoom.AotBlocks[0x619c0] = function(S)
        -- 0x000619c0 LW
        S.R16 = S.mem[(S.R2 + (0))] or 0
        -- 0x000619c4 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x000619c8 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000619cc OR
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x000619d0 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x000619d4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000619d8 BGEU
        if S.R9 >= S.R16 then S.pc = 0x619ec else S.pc = 0x619dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x619c0] = 7

EsoDoom.AotBlocks[0x619dc] = function(S)
        -- 0x000619dc ADD
        S.R9 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x000619e0 BGEU
        if S.R9 >= S.R16 then S.pc = 0x619e8 else S.pc = 0x619e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x619dc] = 2

EsoDoom.AotBlocks[0x619e4] = function(S)
        -- 0x000619e4 BGEU
        if S.R9 >= S.R18 then S.pc = 0x61a80 else S.pc = 0x619e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x619e4] = 1

EsoDoom.AotBlocks[0x619e8] = function(S)
        -- 0x000619e8 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000619ec SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x000619f0 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000619f4 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000619f8 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000619fc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00061a00 JAL
        S.pc = 0x6159c
        return
end
EsoDoom.AotBlockInsnCounts[0x619e8] = 7

EsoDoom.AotBlocks[0x619ec] = function(S)
        -- 0x000619ec SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x000619f0 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000619f4 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000619f8 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000619fc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00061a00 JAL
        S.pc = 0x6159c
        return
end
EsoDoom.AotBlockInsnCounts[0x619ec] = 6

EsoDoom.AotBlocks[0x61a04] = function(S)
        -- 0x00061a04 SLTIU
        S.R10 = (S.R12 < 0x100) and 1 or 0
        -- 0x00061a08 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x00061a0c SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00061a10 JAL
        S.pc = 0x61474
        return
end
EsoDoom.AotBlockInsnCounts[0x61a04] = 4

EsoDoom.AotBlocks[0x61a14] = function(S)
        -- 0x00061a14 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061a18 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061a1c JAL
        S.pc = 0x6180c
        return
end
EsoDoom.AotBlockInsnCounts[0x61a14] = 3

EsoDoom.AotBlocks[0x61a20] = function(S)
        -- 0x00061a20 SLTIU
        S.R11 = (S.R13 < 0x100) and 1 or 0
        -- 0x00061a24 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00061a28 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00061a2c JAL
        S.pc = 0x615fc
        return
end
EsoDoom.AotBlockInsnCounts[0x61a20] = 4

EsoDoom.AotBlocks[0x61a30] = function(S)
        -- 0x00061a30 SLTU
        S.R12 = (S.R16 < S.R12) and 1 or 0
        -- 0x00061a34 SLTU
        S.R11 = (S.R13 < S.R15) and 1 or 0
        -- 0x00061a38 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x00061a3c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R11, S.R12), 0xFFFFFFFF)
        -- 0x00061a40 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061a44 JAL
        S.pc = 0x6159c
        return
end
EsoDoom.AotBlockInsnCounts[0x61a30] = 6

EsoDoom.AotBlocks[0x61a48] = function(S)
        -- 0x00061a48 SLLI
        S.R20 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x00061a4c SUB
        S.R13 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00061a50 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00061a54 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00061a58 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00061a5c JAL
        S.pc = 0x61928
        return
end
EsoDoom.AotBlockInsnCounts[0x61a48] = 6

EsoDoom.AotBlocks[0x61a60] = function(S)
        -- 0x00061a60 LUI
        S.R14 = 0x1000000
        -- 0x00061a64 BGEU
        if S.R12 >= S.R14 then S.pc = 0x61a74 else S.pc = 0x61a68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61a60] = 2

EsoDoom.AotBlocks[0x61a68] = function(S)
        -- 0x00061a68 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00061a6c ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00061a70 JAL
        S.pc = 0x6180c
        return
end
EsoDoom.AotBlockInsnCounts[0x61a68] = 3

EsoDoom.AotBlocks[0x61a74] = function(S)
        -- 0x00061a74 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 24), 0xFFFFFFFF)
        -- 0x00061a78 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00061a7c JAL
        S.pc = 0x6180c
        return
end
EsoDoom.AotBlockInsnCounts[0x61a74] = 3

EsoDoom.AotBlocks[0x61a80] = function(S)
        -- 0x00061a80 ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x00061a84 JAL
        S.pc = 0x619ec
        return
end
EsoDoom.AotBlockInsnCounts[0x61a80] = 2

EsoDoom.AotBlocks[0x61a88] = function(S)
        -- 0x00061a88 ADDI
        S.R21 = BitAnd((S.R21 + (-2)), 0xFFFFFFFF)
        -- 0x00061a8c ADD
        S.R13 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x00061a90 JAL
        S.pc = 0x61988
        return
end
EsoDoom.AotBlockInsnCounts[0x61a88] = 3

EsoDoom.AotBlocks[0x61a94] = function(S)
        -- 0x00061a94 ADDI
        S.R13 = BitAnd((S.R13 + (-2)), 0xFFFFFFFF)
        -- 0x00061a98 JAL
        S.pc = 0x61574
        return
end
EsoDoom.AotBlockInsnCounts[0x61a94] = 2

EsoDoom.AotBlocks[0x61a9c] = function(S)
        -- 0x00061a9c ADDI
        S.R21 = BitAnd((S.R21 + (-2)), 0xFFFFFFFF)
        -- 0x00061aa0 ADD
        S.R15 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x00061aa4 JAL
        S.pc = 0x61514
        return
end
EsoDoom.AotBlockInsnCounts[0x61a9c] = 3

EsoDoom.AotBlocks[0x61aa8] = function(S)
        -- 0x00061aa8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00061aac JAL
        S.pc = 0x617d4
        return
end
EsoDoom.AotBlockInsnCounts[0x61aa8] = 2

EsoDoom.AotBlocks[0x61ab0] = function(S)
        -- 0x00061ab0 ADDI
        S.R22 = BitAnd((S.R22 + (-2)), 0xFFFFFFFF)
        -- 0x00061ab4 ADD
        S.R14 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x00061ab8 JAL
        S.pc = 0x618b0
        return
end
EsoDoom.AotBlockInsnCounts[0x61ab0] = 3

EsoDoom.AotBlocks[0x61abc] = function(S)
        -- 0x00061abc ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x00061ac0 ADD
        S.R14 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00061ac4 JAL
        S.pc = 0x61738
        return
end
EsoDoom.AotBlockInsnCounts[0x61abc] = 3

EsoDoom.AotBlocks[0x61ac8] = function(S)
        -- 0x00061ac8 ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x00061acc ADD
        S.R13 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00061ad0 JAL
        S.pc = 0x61918
        return
end
EsoDoom.AotBlockInsnCounts[0x61ac8] = 3

EsoDoom.AotBlocks[0x61ad4] = function(S)
        -- 0x00061ad4 ADDI
        S.R21 = BitAnd((S.R21 + (-2)), 0xFFFFFFFF)
        -- 0x00061ad8 ADD
        S.R15 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00061adc JAL
        S.pc = 0x616c8
        return
end
EsoDoom.AotBlockInsnCounts[0x61ad4] = 3

EsoDoom.AotBlocks[0x61ae0] = function(S)
        -- 0x00061ae0 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00061ae4 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00061ae8 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061aec ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00061af0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x61c60 else S.pc = 0x61af4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61ae0] = 5

EsoDoom.AotBlocks[0x61af4] = function(S)
        -- 0x00061af4 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00061af8 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00061afc SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00061b00 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00061b04 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00061b08 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061b0c ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061b10 BGEU
        if S.R11 >= S.R12 then S.pc = 0x61ea4 else S.pc = 0x61b14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61af4] = 8

EsoDoom.AotBlocks[0x61b14] = function(S)
        -- 0x00061b14 LUI
        S.R15 = 0x10000
        -- 0x00061b18 ADDI
        S.R16 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00061b1c BLTU
        if S.R12 < S.R15 then S.pc = 0x620ac else S.pc = 0x61b20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b14] = 3

EsoDoom.AotBlocks[0x61b20] = function(S)
        -- 0x00061b20 LUI
        S.R15 = 0x1000000
        -- 0x00061b24 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00061b28 BGEU
        if S.R12 >= S.R15 then S.pc = 0x61b30 else S.pc = 0x61b2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b20] = 3

EsoDoom.AotBlocks[0x61b2c] = function(S)
        -- 0x00061b2c ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00061b30 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061b34 AUIPC
        S.R15 = 0x483b34
        -- 0x00061b38 ADDI
        S.R15 = BitAnd((S.R15 + (352)), 0xFFFFFFFF)
        -- 0x00061b3c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00061b40 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061b44 ADDI
        S.R13 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061b48 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061b4c BEQ
        if S.R15 == S.R13 then S.pc = 0x61b68 else S.pc = 0x61b50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b2c] = 9

EsoDoom.AotBlocks[0x61b30] = function(S)
        -- 0x00061b30 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061b34 AUIPC
        S.R15 = 0x483b34
        -- 0x00061b38 ADDI
        S.R15 = BitAnd((S.R15 + (352)), 0xFFFFFFFF)
        -- 0x00061b3c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00061b40 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061b44 ADDI
        S.R13 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061b48 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061b4c BEQ
        if S.R15 == S.R13 then S.pc = 0x61b68 else S.pc = 0x61b50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b30] = 8

EsoDoom.AotBlocks[0x61b50] = function(S)
        -- 0x00061b50 SUB
        S.R13 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00061b54 SLL
        S.R16 = BitAnd((S.R10 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x00061b58 SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00061b5c SLL
        S.R9 = BitAnd((S.R12 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x00061b60 SLL
        S.R8 = BitAnd((S.R14 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x00061b64 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x00061b68 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00061b6c ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061b70 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061b74 SLLI
        S.R19 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00061b78 SW
        S.mem[(S.R2 + (0))] = S.R16
        -- 0x00061b7c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00061b80 JAL
        S.R1 = 0x61b84
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61b50] = 13

EsoDoom.AotBlocks[0x61b68] = function(S)
        -- 0x00061b68 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00061b6c ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061b70 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061b74 SLLI
        S.R19 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00061b78 SW
        S.mem[(S.R2 + (0))] = S.R16
        -- 0x00061b7c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00061b80 JAL
        S.R1 = 0x61b84
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61b68] = 7

EsoDoom.AotBlocks[0x61b84] = function(S)
        -- 0x00061b84 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061b88 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061b8c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061b90 JAL
        S.R1 = 0x61b94
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61b84] = 4

EsoDoom.AotBlocks[0x61b94] = function(S)
        -- 0x00061b94 LW
        S.R16 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061b98 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061b9c SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061ba0 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061ba4 JAL
        S.R1 = 0x61ba8
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x61b94] = 5

EsoDoom.AotBlocks[0x61ba8] = function(S)
        -- 0x00061ba8 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061bac SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061bb0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00061bb4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00061bb8 BGEU
        if S.R14 >= S.R15 then S.pc = 0x61bd0 else S.pc = 0x61bbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x61ba8] = 5

EsoDoom.AotBlocks[0x61bbc] = function(S)
        -- 0x00061bbc ADD
        S.R13 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x00061bc0 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061bc4 BGEU
        if S.R13 >= S.R15 then S.pc = 0x61bcc else S.pc = 0x61bc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61bbc] = 3

EsoDoom.AotBlocks[0x61bc8] = function(S)
        -- 0x00061bc8 BGEU
        if S.R13 >= S.R9 then S.pc = 0x62148 else S.pc = 0x61bcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x61bc8] = 1

EsoDoom.AotBlocks[0x61bcc] = function(S)
        -- 0x00061bcc ADDI
        S.R20 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x00061bd0 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00061bd4 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061bd8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061bdc SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061be0 JAL
        S.R1 = 0x61be4
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61bcc] = 6

EsoDoom.AotBlocks[0x61bd0] = function(S)
        -- 0x00061bd0 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00061bd4 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061bd8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061bdc SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061be0 JAL
        S.R1 = 0x61be4
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61bd0] = 5

EsoDoom.AotBlocks[0x61be4] = function(S)
        -- 0x00061be4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061be8 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00061bec ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061bf0 JAL
        S.R1 = 0x61bf4
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61be4] = 4

EsoDoom.AotBlocks[0x61bf4] = function(S)
        -- 0x00061bf4 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061bf8 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061bfc ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061c00 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00061c04 JAL
        S.R1 = 0x61c08
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x61bf4] = 5

EsoDoom.AotBlocks[0x61c08] = function(S)
        -- 0x00061c08 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061c0c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00061c10 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061c14 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R10), 0xFFFFFFFF)
        -- 0x00061c18 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061c1c BGEU
        if S.R8 >= S.R13 then S.pc = 0x61c30 else S.pc = 0x61c20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c08] = 6

EsoDoom.AotBlocks[0x61c20] = function(S)
        -- 0x00061c20 ADD
        S.R8 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x00061c24 BGEU
        if S.R8 >= S.R13 then S.pc = 0x61c2c else S.pc = 0x61c28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c20] = 2

EsoDoom.AotBlocks[0x61c28] = function(S)
        -- 0x00061c28 BGEU
        if S.R8 >= S.R9 then S.pc = 0x62140 else S.pc = 0x61c2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c28] = 1

EsoDoom.AotBlocks[0x61c2c] = function(S)
        -- 0x00061c2c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00061c30 SLLI
        S.R13 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061c34 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00061c38 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061c3c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061c40 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061c44 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061c48 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061c4c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061c50 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061c54 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061c58 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061c5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c2c] = 13

EsoDoom.AotBlocks[0x61c30] = function(S)
        -- 0x00061c30 SLLI
        S.R13 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061c34 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00061c38 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061c3c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061c40 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061c44 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061c48 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061c4c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061c50 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061c54 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061c58 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061c5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c30] = 12

EsoDoom.AotBlocks[0x61c3c] = function(S)
        -- 0x00061c3c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061c40 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061c44 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061c48 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061c4c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061c50 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061c54 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061c58 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061c5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c3c] = 9

EsoDoom.AotBlocks[0x61c40] = function(S)
        -- 0x00061c40 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061c44 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061c48 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061c4c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061c50 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061c54 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061c58 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061c5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c40] = 8

EsoDoom.AotBlocks[0x61c60] = function(S)
        -- 0x00061c60 BGEU
        if S.R11 >= S.R13 then S.pc = 0x61c7c else S.pc = 0x61c64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c60] = 1

EsoDoom.AotBlocks[0x61c64] = function(S)
        -- 0x00061c64 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061c68 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061c6c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061c70 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061c74 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061c78 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c64] = 6

EsoDoom.AotBlocks[0x61c6c] = function(S)
        -- 0x00061c6c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061c70 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061c74 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061c78 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c6c] = 4

EsoDoom.AotBlocks[0x61c7c] = function(S)
        -- 0x00061c7c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00061c80 LUI
        S.R15 = 0x10000
        -- 0x00061c84 BLTU
        if S.R13 < S.R15 then S.pc = 0x620c8 else S.pc = 0x61c88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c7c] = 3

EsoDoom.AotBlocks[0x61c88] = function(S)
        -- 0x00061c88 LUI
        S.R15 = 0x1000000
        -- 0x00061c8c ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00061c90 BGEU
        if S.R13 >= S.R15 then S.pc = 0x61c98 else S.pc = 0x61c94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c88] = 3

EsoDoom.AotBlocks[0x61c94] = function(S)
        -- 0x00061c94 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00061c98 AUIPC
        S.R15 = 0x483c98
        -- 0x00061c9c ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00061ca0 SRL
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061ca4 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00061ca8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061cac ADDI
        S.R9 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061cb0 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061cb4 BEQ
        if S.R15 == S.R9 then S.pc = 0x620d8 else S.pc = 0x61cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c94] = 9

EsoDoom.AotBlocks[0x61c98] = function(S)
        -- 0x00061c98 AUIPC
        S.R15 = 0x483c98
        -- 0x00061c9c ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00061ca0 SRL
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061ca4 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00061ca8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061cac ADDI
        S.R9 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061cb0 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061cb4 BEQ
        if S.R15 == S.R9 then S.pc = 0x620d8 else S.pc = 0x61cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c98] = 8

EsoDoom.AotBlocks[0x61cb8] = function(S)
        -- 0x00061cb8 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x00061cbc SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00061cc0 SLL
        S.R13 = BitAnd((S.R13 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061cc4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x00061cc8 SRL
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R10, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00061ccc SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00061cd0 SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00061cd4 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00061cd8 SLL
        S.R10 = BitAnd((S.R10 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061cdc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00061ce0 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00061ce4 SLLI
        S.R8 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00061ce8 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00061cec ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061cf0 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061cf4 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061cf8 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00061cfc SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00061d00 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00061d04 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00061d08 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00061d0c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00061d10 SLL
        S.R21 = BitAnd((S.R12 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061d14 JAL
        S.R1 = 0x61d18
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61cb8] = 24

EsoDoom.AotBlocks[0x61d14] = function(S)
        -- 0x00061d14 JAL
        S.R1 = 0x61d18
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61d14] = 1

EsoDoom.AotBlocks[0x61d18] = function(S)
        -- 0x00061d18 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061d1c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061d20 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00061d24 JAL
        S.R1 = 0x61d28
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61d18] = 4

EsoDoom.AotBlocks[0x61d28] = function(S)
        -- 0x00061d28 ADDI
        S.R22 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00061d2c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061d30 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061d34 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061d38 JAL
        S.R1 = 0x61d3c
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x61d28] = 5

EsoDoom.AotBlocks[0x61d3c] = function(S)
        -- 0x00061d3c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061d40 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00061d44 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00061d48 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061d4c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061d50 BGEU
        if S.R15 >= S.R8 then S.pc = 0x61d68 else S.pc = 0x61d54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61d3c] = 6

EsoDoom.AotBlocks[0x61d54] = function(S)
        -- 0x00061d54 ADD
        S.R12 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00061d58 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061d5c BGEU
        if S.R12 >= S.R8 then S.pc = 0x61d64 else S.pc = 0x61d60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61d54] = 3

EsoDoom.AotBlocks[0x61d60] = function(S)
        -- 0x00061d60 BGEU
        if S.R12 >= S.R13 then S.pc = 0x62180 else S.pc = 0x61d64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61d60] = 1

EsoDoom.AotBlocks[0x61d64] = function(S)
        -- 0x00061d64 ADDI
        S.R20 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x00061d68 SUB
        S.R8 = BitAnd((S.R15 - S.R8), 0xFFFFFFFF)
        -- 0x00061d6c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061d70 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00061d74 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061d78 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00061d7c JAL
        S.R1 = 0x61d80
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61d64] = 7

EsoDoom.AotBlocks[0x61d68] = function(S)
        -- 0x00061d68 SUB
        S.R8 = BitAnd((S.R15 - S.R8), 0xFFFFFFFF)
        -- 0x00061d6c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061d70 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00061d74 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061d78 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00061d7c JAL
        S.R1 = 0x61d80
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61d68] = 6

EsoDoom.AotBlocks[0x61d80] = function(S)
        -- 0x00061d80 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061d84 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00061d88 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00061d8c JAL
        S.R1 = 0x61d90
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61d80] = 4

EsoDoom.AotBlocks[0x61d90] = function(S)
        -- 0x00061d90 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061d94 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061d98 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00061d9c JAL
        S.R1 = 0x61da0
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x61d90] = 4

EsoDoom.AotBlocks[0x61da0] = function(S)
        -- 0x00061da0 SLLI
        S.R15 = BitAnd((S.R19 * 65536), 0xFFFFFFFF)
        -- 0x00061da4 LW
        S.R17 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061da8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00061dac SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061db0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00061db4 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061db8 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061dbc BGEU
        if S.R15 >= S.R17 then S.pc = 0x61dd8 else S.pc = 0x61dc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61da0] = 8

EsoDoom.AotBlocks[0x61dc0] = function(S)
        -- 0x00061dc0 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00061dc4 ADD
        S.R11 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00061dc8 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00061dcc BGEU
        if S.R11 >= S.R17 then S.pc = 0x61dd4 else S.pc = 0x61dd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61dc0] = 4

EsoDoom.AotBlocks[0x61dd0] = function(S)
        -- 0x00061dd0 BGEU
        if S.R11 >= S.R13 then S.pc = 0x62168 else S.pc = 0x61dd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61dd0] = 1

EsoDoom.AotBlocks[0x61dd4] = function(S)
        -- 0x00061dd4 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00061dd8 SLLI
        S.R6 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x00061ddc SLLI
        S.R10 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061de0 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x00061de4 SLLI
        S.R11 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061de8 SUB
        S.R17 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x00061dec SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00061df0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00061df4 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00061df8 JAL
        S.R1 = 0x61dfc
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61dd4] = 10

EsoDoom.AotBlocks[0x61dd8] = function(S)
        -- 0x00061dd8 SLLI
        S.R6 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x00061ddc SLLI
        S.R10 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061de0 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x00061de4 SLLI
        S.R11 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061de8 SUB
        S.R17 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x00061dec SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00061df0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00061df4 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00061df8 JAL
        S.R1 = 0x61dfc
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61dd8] = 9

EsoDoom.AotBlocks[0x61dfc] = function(S)
        -- 0x00061dfc ADDI
        S.R28 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061e00 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x00061e04 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00061e08 JAL
        S.R1 = 0x61e0c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61dfc] = 4

EsoDoom.AotBlocks[0x61e0c] = function(S)
        -- 0x00061e0c SLLI
        S.R11 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061e10 ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061e14 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00061e18 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00061e1c JAL
        S.R1 = 0x61e20
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61e0c] = 5

EsoDoom.AotBlocks[0x61e20] = function(S)
        -- 0x00061e20 ADDI
        S.R29 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061e24 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x00061e28 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00061e2c JAL
        S.R1 = 0x61e30
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61e20] = 4

EsoDoom.AotBlocks[0x61e30] = function(S)
        -- 0x00061e30 ADD
        S.R6 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x00061e34 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00061e38 ADD
        S.R13 = BitAnd((S.R13 + S.R6), 0xFFFFFFFF)
        -- 0x00061e3c BGEU
        if S.R13 >= S.R29 then S.pc = 0x61e48 else S.pc = 0x61e40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61e30] = 4

EsoDoom.AotBlocks[0x61e40] = function(S)
        -- 0x00061e40 LUI
        S.R12 = 0x10000
        -- 0x00061e44 ADD
        S.R10 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00061e48 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00061e4c ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x00061e50 BLTU
        if S.R17 < S.R12 then S.pc = 0x61e70 else S.pc = 0x61e54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61e40] = 5

EsoDoom.AotBlocks[0x61e48] = function(S)
        -- 0x00061e48 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00061e4c ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x00061e50 BLTU
        if S.R17 < S.R12 then S.pc = 0x61e70 else S.pc = 0x61e54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61e48] = 3

EsoDoom.AotBlocks[0x61e54] = function(S)
        -- 0x00061e54 SLLI
        S.R28 = BitAnd((S.R28 * 65536), 0xFFFFFFFF)
        -- 0x00061e58 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00061e5c SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00061e60 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061e64 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x00061e68 BGEU
        if S.R14 >= S.R13 then S.pc = 0x62154 else S.pc = 0x61e6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61e54] = 6

EsoDoom.AotBlocks[0x61e6c] = function(S)
        -- 0x00061e6c BNE
        if S.R17 ~= S.R12 then S.pc = 0x62154 else S.pc = 0x61e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61e6c] = 1

EsoDoom.AotBlocks[0x61e70] = function(S)
        -- 0x00061e70 ADDI
        S.R10 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00061e74 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061e78 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061e7c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061e80 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061e84 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061e88 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061e8c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061e90 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00061e94 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00061e98 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061e9c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061ea0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61e70] = 13

EsoDoom.AotBlocks[0x61e74] = function(S)
        -- 0x00061e74 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061e78 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061e7c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061e80 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061e84 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061e88 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061e8c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061e90 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00061e94 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00061e98 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061e9c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061ea0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61e74] = 12

EsoDoom.AotBlocks[0x61ea4] = function(S)
        -- 0x00061ea4 BEQ
        if S.R12 == S.R0 then S.pc = 0x620bc else S.pc = 0x61ea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61ea4] = 1

EsoDoom.AotBlocks[0x61ea8] = function(S)
        -- 0x00061ea8 LUI
        S.R15 = 0x10000
        -- 0x00061eac BGEU
        if S.R12 >= S.R15 then S.pc = 0x6210c else S.pc = 0x61eb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61ea8] = 2

EsoDoom.AotBlocks[0x61eb0] = function(S)
        -- 0x00061eb0 SLTIU
        S.R11 = (S.R12 < 0x100) and 1 or 0
        -- 0x00061eb4 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00061eb8 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00061ebc SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061ec0 AUIPC
        S.R15 = 0x483ec0
        -- 0x00061ec4 ADDI
        S.R15 = BitAnd((S.R15 + (-556)), 0xFFFFFFFF)
        -- 0x00061ec8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00061ecc LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061ed0 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061ed4 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00061ed8 BEQ
        if S.R13 == S.R15 then S.pc = 0x620f4 else S.pc = 0x61edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x61eb0] = 11

EsoDoom.AotBlocks[0x61ec0] = function(S)
        -- 0x00061ec0 AUIPC
        S.R15 = 0x483ec0
        -- 0x00061ec4 ADDI
        S.R15 = BitAnd((S.R15 + (-556)), 0xFFFFFFFF)
        -- 0x00061ec8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00061ecc LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061ed0 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061ed4 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00061ed8 BEQ
        if S.R13 == S.R15 then S.pc = 0x620f4 else S.pc = 0x61edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x61ec0] = 7

EsoDoom.AotBlocks[0x61edc] = function(S)
        -- 0x00061edc SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00061ee0 SLL
        S.R9 = BitAnd((S.R12 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x00061ee4 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00061ee8 SRL
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R10, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00061eec SLL
        S.R16 = BitAnd((S.R10 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x00061ef0 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R14, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00061ef4 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061ef8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061efc SLLI
        S.R19 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00061f00 SLL
        S.R8 = BitAnd((S.R14 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x00061f04 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R13, S.R16), 0xFFFFFFFF)
        -- 0x00061f08 SW
        S.mem[(S.R2 + (0))] = S.R12
        -- 0x00061f0c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00061f10 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00061f14 JAL
        S.R1 = 0x61f18
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61edc] = 15

EsoDoom.AotBlocks[0x61f18] = function(S)
        -- 0x00061f18 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061f1c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061f20 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061f24 JAL
        S.R1 = 0x61f28
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61f18] = 4

EsoDoom.AotBlocks[0x61f28] = function(S)
        -- 0x00061f28 LW
        S.R12 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061f2c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061f30 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061f34 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061f38 JAL
        S.R1 = 0x61f3c
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x61f28] = 5

EsoDoom.AotBlocks[0x61f3c] = function(S)
        -- 0x00061f3c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061f40 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061f44 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00061f48 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00061f4c BGEU
        if S.R15 >= S.R14 then S.pc = 0x61f64 else S.pc = 0x61f50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61f3c] = 5

EsoDoom.AotBlocks[0x61f50] = function(S)
        -- 0x00061f50 ADD
        S.R13 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00061f54 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061f58 BGEU
        if S.R13 >= S.R14 then S.pc = 0x61f60 else S.pc = 0x61f5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61f50] = 3

EsoDoom.AotBlocks[0x61f5c] = function(S)
        -- 0x00061f5c BGEU
        if S.R13 >= S.R9 then S.pc = 0x6215c else S.pc = 0x61f60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61f5c] = 1

EsoDoom.AotBlocks[0x61f60] = function(S)
        -- 0x00061f60 ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x00061f64 SUB
        S.R14 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00061f68 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061f6c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061f70 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00061f74 JAL
        S.R1 = 0x61f78
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61f60] = 6

EsoDoom.AotBlocks[0x61f64] = function(S)
        -- 0x00061f64 SUB
        S.R14 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00061f68 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061f6c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061f70 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00061f74 JAL
        S.R1 = 0x61f78
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61f64] = 5

EsoDoom.AotBlocks[0x61f78] = function(S)
        -- 0x00061f78 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061f7c SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00061f80 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061f84 JAL
        S.R1 = 0x61f88
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61f78] = 4

EsoDoom.AotBlocks[0x61f88] = function(S)
        -- 0x00061f88 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061f8c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061f90 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061f94 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061f98 JAL
        S.R1 = 0x61f9c
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x61f88] = 5

EsoDoom.AotBlocks[0x61f9c] = function(S)
        -- 0x00061f9c SLLI
        S.R14 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061fa0 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061fa4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00061fa8 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061fac OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00061fb0 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061fb4 BGEU
        if S.R14 >= S.R15 then S.pc = 0x61fcc else S.pc = 0x61fb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61f9c] = 7

EsoDoom.AotBlocks[0x61fb8] = function(S)
        -- 0x00061fb8 ADD
        S.R12 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x00061fbc ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061fc0 BGEU
        if S.R12 >= S.R15 then S.pc = 0x61fc8 else S.pc = 0x61fc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61fb8] = 3

EsoDoom.AotBlocks[0x61fc4] = function(S)
        -- 0x00061fc4 BGEU
        if S.R12 >= S.R9 then S.pc = 0x62174 else S.pc = 0x61fc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61fc4] = 1

EsoDoom.AotBlocks[0x61fc8] = function(S)
        -- 0x00061fc8 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00061fcc SLLI
        S.R16 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061fd0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00061fd4 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00061fd8 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00061fdc ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061fe0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061fe4 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00061fe8 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00061fec JAL
        S.R1 = 0x61ff0
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61fc8] = 10

EsoDoom.AotBlocks[0x61fcc] = function(S)
        -- 0x00061fcc SLLI
        S.R16 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061fd0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00061fd4 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00061fd8 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00061fdc ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061fe0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061fe4 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00061fe8 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00061fec JAL
        S.R1 = 0x61ff0
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61fcc] = 9

EsoDoom.AotBlocks[0x61fdc] = function(S)
        -- 0x00061fdc ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061fe0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061fe4 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00061fe8 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00061fec JAL
        S.R1 = 0x61ff0
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x61fdc] = 5

EsoDoom.AotBlocks[0x61ff0] = function(S)
        -- 0x00061ff0 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061ff4 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061ff8 JAL
        S.R1 = 0x61ffc
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x61ff0] = 3

EsoDoom.AotBlocks[0x61ffc] = function(S)
        -- 0x00061ffc LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00062000 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00062004 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00062008 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0006200c JAL
        S.R1 = 0x62010
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x61ffc] = 5

EsoDoom.AotBlocks[0x62010] = function(S)
        -- 0x00062010 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00062014 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062018 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0006201c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00062020 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x00062024 BGEU
        if S.R14 >= S.R15 then S.pc = 0x6203c else S.pc = 0x62028 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62010] = 6

EsoDoom.AotBlocks[0x62028] = function(S)
        -- 0x00062028 ADD
        S.R13 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0006202c ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00062030 BGEU
        if S.R13 >= S.R15 then S.pc = 0x62038 else S.pc = 0x62034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62028] = 3

EsoDoom.AotBlocks[0x62034] = function(S)
        -- 0x00062034 BGEU
        if S.R13 >= S.R9 then S.pc = 0x62134 else S.pc = 0x62038 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62034] = 1

EsoDoom.AotBlocks[0x62038] = function(S)
        -- 0x00062038 ADDI
        S.R20 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x0006203c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00062040 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00062044 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00062048 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0006204c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00062050 JAL
        S.R1 = 0x62054
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x62038] = 7

EsoDoom.AotBlocks[0x6203c] = function(S)
        -- 0x0006203c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00062040 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00062044 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00062048 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0006204c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00062050 JAL
        S.R1 = 0x62054
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x6203c] = 6

EsoDoom.AotBlocks[0x62054] = function(S)
        -- 0x00062054 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062058 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0006205c JAL
        S.R1 = 0x62060
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x62054] = 3

EsoDoom.AotBlocks[0x62060] = function(S)
        -- 0x00062060 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00062064 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00062068 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0006206c SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00062070 JAL
        S.R1 = 0x62074
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x62060] = 5

EsoDoom.AotBlocks[0x62074] = function(S)
        -- 0x00062074 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00062078 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0006207c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062080 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R10), 0xFFFFFFFF)
        -- 0x00062084 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00062088 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0006208c BGEU
        if S.R8 >= S.R13 then S.pc = 0x620a0 else S.pc = 0x62090 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62074] = 7

EsoDoom.AotBlocks[0x62090] = function(S)
        -- 0x00062090 ADD
        S.R8 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x00062094 BGEU
        if S.R8 >= S.R13 then S.pc = 0x6209c else S.pc = 0x62098 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62090] = 2

EsoDoom.AotBlocks[0x62098] = function(S)
        -- 0x00062098 BGEU
        if S.R8 >= S.R9 then S.pc = 0x6212c else S.pc = 0x6209c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62098] = 1

EsoDoom.AotBlocks[0x6209c] = function(S)
        -- 0x0006209c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000620a0 SLLI
        S.R13 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x000620a4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x000620a8 JAL
        S.pc = 0x61c3c
        return
end
EsoDoom.AotBlockInsnCounts[0x6209c] = 4

EsoDoom.AotBlocks[0x620a0] = function(S)
        -- 0x000620a0 SLLI
        S.R13 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x000620a4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x000620a8 JAL
        S.pc = 0x61c3c
        return
end
EsoDoom.AotBlockInsnCounts[0x620a0] = 3

EsoDoom.AotBlocks[0x620ac] = function(S)
        -- 0x000620ac SLTIU
        S.R11 = (S.R12 < 0x100) and 1 or 0
        -- 0x000620b0 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x000620b4 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x000620b8 JAL
        S.pc = 0x61b30
        return
end
EsoDoom.AotBlockInsnCounts[0x620ac] = 4

EsoDoom.AotBlocks[0x620bc] = function(S)
        -- 0x000620bc ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000620c0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000620c4 JAL
        S.pc = 0x61ec0
        return
end
EsoDoom.AotBlockInsnCounts[0x620bc] = 3

EsoDoom.AotBlocks[0x620c8] = function(S)
        -- 0x000620c8 SLTIU
        S.R11 = (S.R13 < 0x100) and 1 or 0
        -- 0x000620cc SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x000620d0 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x000620d4 JAL
        S.pc = 0x61c98
        return
end
EsoDoom.AotBlockInsnCounts[0x620c8] = 4

EsoDoom.AotBlocks[0x620d8] = function(S)
        -- 0x000620d8 SLTU
        S.R12 = (S.R14 < S.R12) and 1 or 0
        -- 0x000620dc SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x000620e0 SLTU
        S.R13 = (S.R13 < S.R10) and 1 or 0
        -- 0x000620e4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000620e8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x000620ec ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000620f0 JAL
        S.pc = 0x61c6c
        return
end
EsoDoom.AotBlockInsnCounts[0x620d8] = 7

EsoDoom.AotBlocks[0x620f4] = function(S)
        -- 0x000620f4 SLLI
        S.R19 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x000620f8 SUB
        S.R14 = BitAnd((S.R10 - S.R12), 0xFFFFFFFF)
        -- 0x000620fc SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00062100 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00062104 ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062108 JAL
        S.pc = 0x61fdc
        return
end
EsoDoom.AotBlockInsnCounts[0x620f4] = 6

EsoDoom.AotBlocks[0x6210c] = function(S)
        -- 0x0006210c LUI
        S.R15 = 0x1000000
        -- 0x00062110 BGEU
        if S.R12 >= S.R15 then S.pc = 0x62120 else S.pc = 0x62114 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6210c] = 2

EsoDoom.AotBlocks[0x62114] = function(S)
        -- 0x00062114 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00062118 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0006211c JAL
        S.pc = 0x61ec0
        return
end
EsoDoom.AotBlockInsnCounts[0x62114] = 3

EsoDoom.AotBlocks[0x62120] = function(S)
        -- 0x00062120 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 24), 0xFFFFFFFF)
        -- 0x00062124 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00062128 JAL
        S.pc = 0x61ec0
        return
end
EsoDoom.AotBlockInsnCounts[0x62120] = 3

EsoDoom.AotBlocks[0x6212c] = function(S)
        -- 0x0006212c ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x00062130 JAL
        S.pc = 0x620a0
        return
end
EsoDoom.AotBlockInsnCounts[0x6212c] = 2

EsoDoom.AotBlocks[0x62134] = function(S)
        -- 0x00062134 ADDI
        S.R20 = BitAnd((S.R20 + (-2)), 0xFFFFFFFF)
        -- 0x00062138 ADD
        S.R14 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0006213c JAL
        S.pc = 0x6203c
        return
end
EsoDoom.AotBlockInsnCounts[0x62134] = 3

EsoDoom.AotBlocks[0x62140] = function(S)
        -- 0x00062140 ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x00062144 JAL
        S.pc = 0x61c30
        return
end
EsoDoom.AotBlockInsnCounts[0x62140] = 2

EsoDoom.AotBlocks[0x62148] = function(S)
        -- 0x00062148 ADDI
        S.R20 = BitAnd((S.R20 + (-2)), 0xFFFFFFFF)
        -- 0x0006214c ADD
        S.R14 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00062150 JAL
        S.pc = 0x61bd0
        return
end
EsoDoom.AotBlockInsnCounts[0x62148] = 3

EsoDoom.AotBlocks[0x62154] = function(S)
        -- 0x00062154 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00062158 JAL
        S.pc = 0x61e74
        return
end
EsoDoom.AotBlockInsnCounts[0x62154] = 2

EsoDoom.AotBlocks[0x6215c] = function(S)
        -- 0x0006215c ADDI
        S.R21 = BitAnd((S.R21 + (-2)), 0xFFFFFFFF)
        -- 0x00062160 ADD
        S.R15 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00062164 JAL
        S.pc = 0x61f64
        return
end
EsoDoom.AotBlockInsnCounts[0x6215c] = 3

EsoDoom.AotBlocks[0x62168] = function(S)
        -- 0x00062168 ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x0006216c ADD
        S.R15 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00062170 JAL
        S.pc = 0x61dd8
        return
end
EsoDoom.AotBlockInsnCounts[0x62168] = 3

EsoDoom.AotBlocks[0x62174] = function(S)
        -- 0x00062174 ADDI
        S.R13 = BitAnd((S.R13 + (-2)), 0xFFFFFFFF)
        -- 0x00062178 ADD
        S.R14 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0006217c JAL
        S.pc = 0x61fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x62174] = 3

EsoDoom.AotBlocks[0x62180] = function(S)
        -- 0x00062180 ADDI
        S.R20 = BitAnd((S.R20 + (-2)), 0xFFFFFFFF)
        -- 0x00062184 ADD
        S.R15 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00062188 JAL
        S.pc = 0x61d68
        return
end
EsoDoom.AotBlockInsnCounts[0x62180] = 3

EsoDoom.AotBlocks[0x6218c] = function(S)
        -- 0x0006218c ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00062190 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00062194 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00062198 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0006219c BNE
        if S.R13 ~= S.R0 then S.pc = 0x6230c else S.pc = 0x621a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6218c] = 5

EsoDoom.AotBlocks[0x621a0] = function(S)
        -- 0x000621a0 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x000621a4 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x000621a8 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x000621ac SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x000621b0 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x000621b4 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000621b8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000621bc BGEU
        if S.R11 >= S.R12 then S.pc = 0x62564 else S.pc = 0x621c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x621a0] = 8

EsoDoom.AotBlocks[0x621c0] = function(S)
        -- 0x000621c0 LUI
        S.R13 = 0x10000
        -- 0x000621c4 ADDI
        S.R16 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000621c8 BLTU
        if S.R12 < S.R13 then S.pc = 0x62734 else S.pc = 0x621cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x621c0] = 3

EsoDoom.AotBlocks[0x621cc] = function(S)
        -- 0x000621cc LUI
        S.R13 = 0x1000000
        -- 0x000621d0 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x000621d4 BGEU
        if S.R12 >= S.R13 then S.pc = 0x621dc else S.pc = 0x621d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x621cc] = 3

EsoDoom.AotBlocks[0x621d8] = function(S)
        -- 0x000621d8 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000621dc SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x000621e0 AUIPC
        S.R13 = 0x4841e0
        -- 0x000621e4 ADDI
        S.R13 = BitAnd((S.R13 + (-1356)), 0xFFFFFFFF)
        -- 0x000621e8 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x000621ec LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000621f0 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000621f4 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x000621f8 SUB
        S.R8 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x000621fc BEQ
        if S.R13 == S.R10 then S.pc = 0x62214 else S.pc = 0x62200 end
        return
end
EsoDoom.AotBlockInsnCounts[0x621d8] = 10

EsoDoom.AotBlocks[0x621dc] = function(S)
        -- 0x000621dc SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x000621e0 AUIPC
        S.R13 = 0x4841e0
        -- 0x000621e4 ADDI
        S.R13 = BitAnd((S.R13 + (-1356)), 0xFFFFFFFF)
        -- 0x000621e8 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x000621ec LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000621f0 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000621f4 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x000621f8 SUB
        S.R8 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x000621fc BEQ
        if S.R13 == S.R10 then S.pc = 0x62214 else S.pc = 0x62200 end
        return
end
EsoDoom.AotBlockInsnCounts[0x621dc] = 9

EsoDoom.AotBlocks[0x62200] = function(S)
        -- 0x00062200 SLL
        S.R16 = BitAnd((S.R14 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00062204 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00062208 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R13, S.R16), 0xFFFFFFFF)
        -- 0x0006220c SLL
        S.R9 = BitAnd((S.R12 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00062210 SLL
        S.R18 = BitAnd((S.R15 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00062214 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00062218 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0006221c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062220 SLLI
        S.R20 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00062224 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00062228 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x0006222c JAL
        S.R1 = 0x62230
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x62200] = 12

EsoDoom.AotBlocks[0x62214] = function(S)
        -- 0x00062214 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00062218 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0006221c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062220 SLLI
        S.R20 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00062224 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00062228 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x0006222c JAL
        S.R1 = 0x62230
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x62214] = 7

EsoDoom.AotBlocks[0x62230] = function(S)
        -- 0x00062230 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00062234 JAL
        S.R1 = 0x62238
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x62230] = 2

EsoDoom.AotBlocks[0x62238] = function(S)
        -- 0x00062238 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0006223c LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00062240 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062244 JAL
        S.R1 = 0x62248
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x62238] = 4

EsoDoom.AotBlocks[0x62248] = function(S)
        -- 0x00062248 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x0006224c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062250 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x00062254 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00062258 BGEU
        if S.R15 >= S.R13 then S.pc = 0x6227c else S.pc = 0x6225c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62248] = 5

EsoDoom.AotBlocks[0x6225c] = function(S)
        -- 0x0006225c ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00062260 SLTU
        S.R12 = (S.R15 < S.R9) and 1 or 0
        -- 0x00062264 SLTU
        S.R14 = (S.R15 < S.R13) and 1 or 0
        -- 0x00062268 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x0006226c AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R12)
        -- 0x00062270 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00062274 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R9)
        -- 0x00062278 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0006227c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00062280 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00062284 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062288 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0006228c JAL
        S.R1 = 0x62290
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x6225c] = 13

EsoDoom.AotBlocks[0x6227c] = function(S)
        -- 0x0006227c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00062280 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00062284 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062288 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0006228c JAL
        S.R1 = 0x62290
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x6227c] = 5

EsoDoom.AotBlocks[0x62290] = function(S)
        -- 0x00062290 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00062294 JAL
        S.R1 = 0x62298
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x62290] = 2

EsoDoom.AotBlocks[0x62298] = function(S)
        -- 0x00062298 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0006229c LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x000622a0 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000622a4 JAL
        S.R1 = 0x622a8
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x62298] = 4

EsoDoom.AotBlocks[0x622a8] = function(S)
        -- 0x000622a8 SLLI
        S.R15 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x000622ac LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x000622b0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000622b4 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000622b8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x000622bc BGEU
        if S.R10 >= S.R14 then S.pc = 0x622e0 else S.pc = 0x622c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x622a8] = 6

EsoDoom.AotBlocks[0x622c0] = function(S)
        -- 0x000622c0 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x000622c4 SLTU
        S.R13 = (S.R10 < S.R9) and 1 or 0
        -- 0x000622c8 SLTU
        S.R15 = (S.R10 < S.R14) and 1 or 0
        -- 0x000622cc SLTIU
        S.R13 = (S.R13 < 0x1) and 1 or 0
        -- 0x000622d0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x000622d4 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000622d8 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R9)
        -- 0x000622dc ADD
        S.R10 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000622e0 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x000622e4 SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x000622e8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000622ec LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000622f0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000622f4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000622f8 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000622fc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062300 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00062304 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062308 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x622c0] = 19

EsoDoom.AotBlocks[0x622e0] = function(S)
        -- 0x000622e0 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x000622e4 SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x000622e8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000622ec LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000622f0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000622f4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000622f8 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000622fc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062300 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00062304 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062308 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x622e0] = 11

EsoDoom.AotBlocks[0x62300] = function(S)
        -- 0x00062300 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00062304 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062308 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62300] = 3

EsoDoom.AotBlocks[0x6230c] = function(S)
        -- 0x0006230c ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00062310 BLTU
        if S.R11 < S.R13 then S.pc = 0x62300 else S.pc = 0x62314 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6230c] = 2

EsoDoom.AotBlocks[0x62314] = function(S)
        -- 0x00062314 ADDI
        S.R17 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00062318 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0006231c LUI
        S.R11 = 0x10000
        -- 0x00062320 BLTU
        if S.R13 < S.R11 then S.pc = 0x62750 else S.pc = 0x62324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62314] = 4

EsoDoom.AotBlocks[0x62324] = function(S)
        -- 0x00062324 LUI
        S.R10 = 0x1000000
        -- 0x00062328 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0006232c BGEU
        if S.R13 >= S.R10 then S.pc = 0x62334 else S.pc = 0x62330 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62324] = 3

EsoDoom.AotBlocks[0x62330] = function(S)
        -- 0x00062330 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00062334 SRL
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00062338 AUIPC
        S.R10 = 0x484338
        -- 0x0006233c ADDI
        S.R10 = BitAnd((S.R10 + (-1700)), 0xFFFFFFFF)
        -- 0x00062340 ADD
        S.R10 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x00062344 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00062348 ADDI
        S.R16 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0006234c ADD
        S.R9 = BitAnd((S.R9 + S.R11), 0xFFFFFFFF)
        -- 0x00062350 BEQ
        if S.R9 == S.R16 then S.pc = 0x62760 else S.pc = 0x62354 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62330] = 9

EsoDoom.AotBlocks[0x62334] = function(S)
        -- 0x00062334 SRL
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00062338 AUIPC
        S.R10 = 0x484338
        -- 0x0006233c ADDI
        S.R10 = BitAnd((S.R10 + (-1700)), 0xFFFFFFFF)
        -- 0x00062340 ADD
        S.R10 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x00062344 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00062348 ADDI
        S.R16 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0006234c ADD
        S.R9 = BitAnd((S.R9 + S.R11), 0xFFFFFFFF)
        -- 0x00062350 BEQ
        if S.R9 == S.R16 then S.pc = 0x62760 else S.pc = 0x62354 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62334] = 8

EsoDoom.AotBlocks[0x62354] = function(S)
        -- 0x00062354 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00062358 SUB
        S.R8 = BitAnd((S.R16 - S.R9), 0xFFFFFFFF)
        -- 0x0006235c SRL
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R12, S.R9 % 0x20), 0xFFFFFFFF)
        -- 0x00062360 SLL
        S.R13 = BitAnd((S.R13 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00062364 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00062368 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x0006236c SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, S.R9 % 0x20), 0xFFFFFFFF)
        -- 0x00062370 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R14, S.R9 % 0x20), 0xFFFFFFFF)
        -- 0x00062374 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00062378 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x0006237c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x00062380 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00062384 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00062388 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x0006238c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062390 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00062394 SLLI
        S.R21 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x00062398 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x0006239c SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x000623a0 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x000623a4 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x000623a8 SLL
        S.R23 = BitAnd((S.R12 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x000623ac SLL
        S.R24 = BitAnd((S.R15 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x000623b0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x000623b4 JAL
        S.R1 = 0x623b8
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x62354] = 25

EsoDoom.AotBlocks[0x623b8] = function(S)
        -- 0x000623b8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000623bc ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000623c0 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000623c4 JAL
        S.R1 = 0x623c8
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x623b8] = 4

EsoDoom.AotBlocks[0x623c8] = function(S)
        -- 0x000623c8 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x000623cc ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000623d0 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000623d4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000623d8 JAL
        S.R1 = 0x623dc
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x623c8] = 5

EsoDoom.AotBlocks[0x623d0] = function(S)
        -- 0x000623d0 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000623d4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000623d8 JAL
        S.R1 = 0x623dc
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x623d0] = 3

EsoDoom.AotBlocks[0x623dc] = function(S)
        -- 0x000623dc LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x000623e0 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000623e4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x000623e8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x000623ec BGEU
        if S.R15 >= S.R14 then S.pc = 0x62404 else S.pc = 0x623f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x623dc] = 5

EsoDoom.AotBlocks[0x623f0] = function(S)
        -- 0x000623f0 ADD
        S.R13 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x000623f4 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000623f8 BGEU
        if S.R13 >= S.R14 then S.pc = 0x62400 else S.pc = 0x623fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x623f0] = 3

EsoDoom.AotBlocks[0x623fc] = function(S)
        -- 0x000623fc BGEU
        if S.R13 >= S.R18 then S.pc = 0x627cc else S.pc = 0x62400 end
        return
end
EsoDoom.AotBlockInsnCounts[0x623fc] = 1

EsoDoom.AotBlocks[0x62400] = function(S)
        -- 0x00062400 ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00062404 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00062408 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006240c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062410 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00062414 JAL
        S.R1 = 0x62418
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x62400] = 6

EsoDoom.AotBlocks[0x62404] = function(S)
        -- 0x00062404 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00062408 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006240c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062410 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00062414 JAL
        S.R1 = 0x62418
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x62404] = 5

EsoDoom.AotBlocks[0x62418] = function(S)
        -- 0x00062418 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006241c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00062420 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00062424 JAL
        S.R1 = 0x62428
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x62418] = 4

EsoDoom.AotBlocks[0x62428] = function(S)
        -- 0x00062428 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0006242c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00062430 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062434 JAL
        S.R1 = 0x62438
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x62428] = 4

EsoDoom.AotBlocks[0x62438] = function(S)
        -- 0x00062438 SLLI
        S.R15 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x0006243c LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x00062440 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00062444 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062448 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x0006244c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00062450 BGEU
        if S.R15 >= S.R17 then S.pc = 0x62468 else S.pc = 0x62454 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62438] = 7

EsoDoom.AotBlocks[0x62454] = function(S)
        -- 0x00062454 ADD
        S.R12 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00062458 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006245c BGEU
        if S.R12 >= S.R17 then S.pc = 0x62464 else S.pc = 0x62460 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62454] = 3

EsoDoom.AotBlocks[0x62460] = function(S)
        -- 0x00062460 BGEU
        if S.R12 >= S.R18 then S.pc = 0x627c0 else S.pc = 0x62464 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62460] = 1

EsoDoom.AotBlocks[0x62464] = function(S)
        -- 0x00062464 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00062468 SUB
        S.R17 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x0006246c SLLI
        S.R15 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00062470 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00062474 SLLI
        S.R14 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00062478 SLLI
        S.R11 = BitAnd((S.R23 * 65536), 0xFFFFFFFF)
        -- 0x0006247c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00062480 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00062484 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00062488 JAL
        S.R1 = 0x6248c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x62464] = 10

EsoDoom.AotBlocks[0x62468] = function(S)
        -- 0x00062468 SUB
        S.R17 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x0006246c SLLI
        S.R15 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00062470 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00062474 SLLI
        S.R14 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00062478 SLLI
        S.R11 = BitAnd((S.R23 * 65536), 0xFFFFFFFF)
        -- 0x0006247c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00062480 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00062484 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00062488 JAL
        S.R1 = 0x6248c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x62468] = 9

EsoDoom.AotBlocks[0x6248c] = function(S)
        -- 0x0006248c ADDI
        S.R28 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00062490 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R23, 16), 0xFFFFFFFF)
        -- 0x00062494 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00062498 JAL
        S.R1 = 0x6249c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x6248c] = 4

EsoDoom.AotBlocks[0x6249c] = function(S)
        -- 0x0006249c SLLI
        S.R11 = BitAnd((S.R23 * 65536), 0xFFFFFFFF)
        -- 0x000624a0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000624a4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000624a8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000624ac JAL
        S.R1 = 0x624b0
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x6249c] = 5

EsoDoom.AotBlocks[0x624b0] = function(S)
        -- 0x000624b0 ADDI
        S.R30 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000624b4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R23, 16), 0xFFFFFFFF)
        -- 0x000624b8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000624bc JAL
        S.R1 = 0x624c0
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x624b0] = 4

EsoDoom.AotBlocks[0x624c0] = function(S)
        -- 0x000624c0 ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x000624c4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x000624c8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000624cc BGEU
        if S.R15 >= S.R30 then S.pc = 0x624d8 else S.pc = 0x624d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x624c0] = 4

EsoDoom.AotBlocks[0x624d0] = function(S)
        -- 0x000624d0 LUI
        S.R14 = 0x10000
        -- 0x000624d4 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000624d8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000624dc SLLI
        S.R28 = BitAnd((S.R28 * 65536), 0xFFFFFFFF)
        -- 0x000624e0 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x000624e4 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000624e8 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000624ec ADD
        S.R15 = BitAnd((S.R15 + S.R28), 0xFFFFFFFF)
        -- 0x000624f0 BLTU
        if S.R17 < S.R14 then S.pc = 0x62500 else S.pc = 0x624f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x624d0] = 9

EsoDoom.AotBlocks[0x624d8] = function(S)
        -- 0x000624d8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000624dc SLLI
        S.R28 = BitAnd((S.R28 * 65536), 0xFFFFFFFF)
        -- 0x000624e0 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x000624e4 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000624e8 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000624ec ADD
        S.R15 = BitAnd((S.R15 + S.R28), 0xFFFFFFFF)
        -- 0x000624f0 BLTU
        if S.R17 < S.R14 then S.pc = 0x62500 else S.pc = 0x624f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x624d8] = 7

EsoDoom.AotBlocks[0x624f4] = function(S)
        -- 0x000624f4 SUB
        S.R11 = BitAnd((S.R17 - S.R14), 0xFFFFFFFF)
        -- 0x000624f8 BNE
        if S.R17 ~= S.R14 then S.pc = 0x62518 else S.pc = 0x624fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x624f4] = 2

EsoDoom.AotBlocks[0x624fc] = function(S)
        -- 0x000624fc BGEU
        if S.R24 >= S.R15 then S.pc = 0x62518 else S.pc = 0x62500 end
        return
end
EsoDoom.AotBlockInsnCounts[0x624fc] = 1

EsoDoom.AotBlocks[0x62500] = function(S)
        -- 0x00062500 SUB
        S.R12 = BitAnd((S.R15 - S.R23), 0xFFFFFFFF)
        -- 0x00062504 SLTU
        S.R15 = (S.R15 < S.R12) and 1 or 0
        -- 0x00062508 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0006250c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00062510 SUB
        S.R11 = BitAnd((S.R17 - S.R14), 0xFFFFFFFF)
        -- 0x00062514 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00062518 SUB
        S.R15 = BitAnd((S.R24 - S.R15), 0xFFFFFFFF)
        -- 0x0006251c SLTU
        S.R18 = (S.R24 < S.R15) and 1 or 0
        -- 0x00062520 SUB
        S.R11 = BitAnd((S.R11 - S.R18), 0xFFFFFFFF)
        -- 0x00062524 SLL
        S.R9 = BitAnd((S.R11 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00062528 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0006252c SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x00062530 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x00062534 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00062538 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0006253c LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062540 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00062544 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062548 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0006254c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00062550 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00062554 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R9, S.R15), 0xFFFFFFFF)
        -- 0x00062558 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0006255c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062560 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62500] = 25

EsoDoom.AotBlocks[0x62518] = function(S)
        -- 0x00062518 SUB
        S.R15 = BitAnd((S.R24 - S.R15), 0xFFFFFFFF)
        -- 0x0006251c SLTU
        S.R18 = (S.R24 < S.R15) and 1 or 0
        -- 0x00062520 SUB
        S.R11 = BitAnd((S.R11 - S.R18), 0xFFFFFFFF)
        -- 0x00062524 SLL
        S.R9 = BitAnd((S.R11 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00062528 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0006252c SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x00062530 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x00062534 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00062538 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0006253c LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062540 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00062544 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062548 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0006254c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00062550 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00062554 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R9, S.R15), 0xFFFFFFFF)
        -- 0x00062558 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0006255c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062560 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62518] = 19

EsoDoom.AotBlocks[0x62564] = function(S)
        -- 0x00062564 BEQ
        if S.R12 == S.R0 then S.pc = 0x62744 else S.pc = 0x62568 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62564] = 1

EsoDoom.AotBlocks[0x62568] = function(S)
        -- 0x00062568 LUI
        S.R13 = 0x10000
        -- 0x0006256c BGEU
        if S.R12 >= S.R13 then S.pc = 0x6278c else S.pc = 0x62570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62568] = 2

EsoDoom.AotBlocks[0x62570] = function(S)
        -- 0x00062570 SLTIU
        S.R11 = (S.R12 < 0x100) and 1 or 0
        -- 0x00062574 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00062578 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0006257c SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00062580 AUIPC
        S.R13 = 0x483580
        -- 0x00062584 ADDI
        S.R13 = BitAnd((S.R13 + (1812)), 0xFFFFFFFF)
        -- 0x00062588 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0006258c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00062590 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00062594 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00062598 SUB
        S.R8 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x0006259c BEQ
        if S.R13 == S.R10 then S.pc = 0x62778 else S.pc = 0x625a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62570] = 12

EsoDoom.AotBlocks[0x62580] = function(S)
        -- 0x00062580 AUIPC
        S.R13 = 0x483580
        -- 0x00062584 ADDI
        S.R13 = BitAnd((S.R13 + (1812)), 0xFFFFFFFF)
        -- 0x00062588 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0006258c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00062590 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00062594 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00062598 SUB
        S.R8 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x0006259c BEQ
        if S.R13 == S.R10 then S.pc = 0x62778 else S.pc = 0x625a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62580] = 8

EsoDoom.AotBlocks[0x625a0] = function(S)
        -- 0x000625a0 SLL
        S.R9 = BitAnd((S.R12 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x000625a4 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x000625a8 SRL
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x000625ac ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000625b0 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x000625b4 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x000625b8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000625bc SLLI
        S.R20 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x000625c0 SLL
        S.R18 = BitAnd((S.R15 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x000625c4 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x000625c8 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x000625cc SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x000625d0 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x000625d4 JAL
        S.R1 = 0x625d8
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x625a0] = 14

EsoDoom.AotBlocks[0x625d8] = function(S)
        -- 0x000625d8 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000625dc JAL
        S.R1 = 0x625e0
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x625d8] = 2

EsoDoom.AotBlocks[0x625e0] = function(S)
        -- 0x000625e0 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000625e4 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x000625e8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000625ec JAL
        S.R1 = 0x625f0
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x625e0] = 4

EsoDoom.AotBlocks[0x625f0] = function(S)
        -- 0x000625f0 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x000625f4 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000625f8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x000625fc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00062600 BGEU
        if S.R15 >= S.R13 then S.pc = 0x62624 else S.pc = 0x62604 end
        return
end
EsoDoom.AotBlockInsnCounts[0x625f0] = 5

EsoDoom.AotBlocks[0x62604] = function(S)
        -- 0x00062604 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00062608 SLTU
        S.R12 = (S.R15 < S.R9) and 1 or 0
        -- 0x0006260c SLTU
        S.R14 = (S.R15 < S.R13) and 1 or 0
        -- 0x00062610 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x00062614 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R12)
        -- 0x00062618 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x0006261c AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R9)
        -- 0x00062620 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00062624 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00062628 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006262c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062630 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00062634 JAL
        S.R1 = 0x62638
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x62604] = 13

EsoDoom.AotBlocks[0x62624] = function(S)
        -- 0x00062624 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00062628 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006262c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062630 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00062634 JAL
        S.R1 = 0x62638
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x62624] = 5

EsoDoom.AotBlocks[0x62638] = function(S)
        -- 0x00062638 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0006263c JAL
        S.R1 = 0x62640
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x62638] = 2

EsoDoom.AotBlocks[0x62640] = function(S)
        -- 0x00062640 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00062644 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00062648 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0006264c JAL
        S.R1 = 0x62650
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x62640] = 4

EsoDoom.AotBlocks[0x62650] = function(S)
        -- 0x00062650 SLLI
        S.R15 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00062654 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00062658 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0006265c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062660 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00062664 BGEU
        if S.R15 >= S.R13 then S.pc = 0x62688 else S.pc = 0x62668 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62650] = 6

EsoDoom.AotBlocks[0x62668] = function(S)
        -- 0x00062668 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0006266c SLTU
        S.R12 = (S.R15 < S.R9) and 1 or 0
        -- 0x00062670 SLTU
        S.R14 = (S.R15 < S.R13) and 1 or 0
        -- 0x00062674 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x00062678 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R12)
        -- 0x0006267c SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00062680 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R9)
        -- 0x00062684 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00062688 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0006268c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00062690 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00062694 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062698 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0006269c JAL
        S.R1 = 0x626a0
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x62668] = 14

EsoDoom.AotBlocks[0x62688] = function(S)
        -- 0x00062688 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0006268c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00062690 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00062694 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062698 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0006269c JAL
        S.R1 = 0x626a0
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x62688] = 6

EsoDoom.AotBlocks[0x62690] = function(S)
        -- 0x00062690 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00062694 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062698 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0006269c JAL
        S.R1 = 0x626a0
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x62690] = 4

EsoDoom.AotBlocks[0x626a0] = function(S)
        -- 0x000626a0 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000626a4 JAL
        S.R1 = 0x626a8
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x626a0] = 2

EsoDoom.AotBlocks[0x626a8] = function(S)
        -- 0x000626a8 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000626ac LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x000626b0 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000626b4 JAL
        S.R1 = 0x626b8
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x626a8] = 4

EsoDoom.AotBlocks[0x626b8] = function(S)
        -- 0x000626b8 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x000626bc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000626c0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x000626c4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x000626c8 BGEU
        if S.R15 >= S.R13 then S.pc = 0x626ec else S.pc = 0x626cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x626b8] = 5

EsoDoom.AotBlocks[0x626cc] = function(S)
        -- 0x000626cc ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000626d0 SLTU
        S.R12 = (S.R15 < S.R9) and 1 or 0
        -- 0x000626d4 SLTU
        S.R14 = (S.R15 < S.R13) and 1 or 0
        -- 0x000626d8 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x000626dc AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R12)
        -- 0x000626e0 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x000626e4 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R9)
        -- 0x000626e8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000626ec SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000626f0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000626f4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000626f8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000626fc JAL
        S.R1 = 0x62700
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x626cc] = 13

EsoDoom.AotBlocks[0x626ec] = function(S)
        -- 0x000626ec SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000626f0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000626f4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000626f8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000626fc JAL
        S.R1 = 0x62700
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x626ec] = 5

EsoDoom.AotBlocks[0x62700] = function(S)
        -- 0x00062700 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00062704 JAL
        S.R1 = 0x62708
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x62700] = 2

EsoDoom.AotBlocks[0x62708] = function(S)
        -- 0x00062708 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0006270c LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00062710 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062714 SLLI
        S.R18 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x00062718 JAL
        S.R1 = 0x6271c
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x62708] = 5

EsoDoom.AotBlocks[0x6271c] = function(S)
        -- 0x0006271c LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00062720 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x00062724 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062728 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R18, S.R10), 0xFFFFFFFF)
        -- 0x0006272c BGEU
        if S.R10 >= S.R14 then S.pc = 0x622e0 else S.pc = 0x62730 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6271c] = 5

EsoDoom.AotBlocks[0x62730] = function(S)
        -- 0x00062730 JAL
        S.pc = 0x622c0
        return
end
EsoDoom.AotBlockInsnCounts[0x62730] = 1

EsoDoom.AotBlocks[0x62734] = function(S)
        -- 0x00062734 SLTIU
        S.R11 = (S.R12 < 0x100) and 1 or 0
        -- 0x00062738 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x0006273c SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00062740 JAL
        S.pc = 0x621dc
        return
end
EsoDoom.AotBlockInsnCounts[0x62734] = 4

EsoDoom.AotBlocks[0x62744] = function(S)
        -- 0x00062744 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062748 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006274c JAL
        S.pc = 0x62580
        return
end
EsoDoom.AotBlockInsnCounts[0x62744] = 3

EsoDoom.AotBlocks[0x62750] = function(S)
        -- 0x00062750 SLTIU
        S.R11 = (S.R13 < 0x100) and 1 or 0
        -- 0x00062754 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00062758 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0006275c JAL
        S.pc = 0x62334
        return
end
EsoDoom.AotBlockInsnCounts[0x62750] = 4

EsoDoom.AotBlocks[0x62760] = function(S)
        -- 0x00062760 BLTU
        if S.R13 < S.R14 then S.pc = 0x627ac else S.pc = 0x62764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62760] = 1

EsoDoom.AotBlocks[0x62764] = function(S)
        -- 0x00062764 BGEU
        if S.R15 >= S.R12 then S.pc = 0x627ac else S.pc = 0x62768 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62764] = 1

EsoDoom.AotBlocks[0x62768] = function(S)
        -- 0x00062768 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0006276c ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00062770 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00062774 JAL
        S.pc = 0x62300
        return
end
EsoDoom.AotBlockInsnCounts[0x62768] = 4

EsoDoom.AotBlocks[0x62778] = function(S)
        -- 0x00062778 SLLI
        S.R20 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0006277c SUB
        S.R15 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00062780 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00062784 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00062788 JAL
        S.pc = 0x62690
        return
end
EsoDoom.AotBlockInsnCounts[0x62778] = 5

EsoDoom.AotBlocks[0x6278c] = function(S)
        -- 0x0006278c LUI
        S.R13 = 0x1000000
        -- 0x00062790 BGEU
        if S.R12 >= S.R13 then S.pc = 0x627a0 else S.pc = 0x62794 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6278c] = 2

EsoDoom.AotBlocks[0x62794] = function(S)
        -- 0x00062794 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00062798 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0006279c JAL
        S.pc = 0x62580
        return
end
EsoDoom.AotBlockInsnCounts[0x62794] = 3

EsoDoom.AotBlocks[0x627a0] = function(S)
        -- 0x000627a0 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 24), 0xFFFFFFFF)
        -- 0x000627a4 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x000627a8 JAL
        S.pc = 0x62580
        return
end
EsoDoom.AotBlockInsnCounts[0x627a0] = 3

EsoDoom.AotBlocks[0x627ac] = function(S)
        -- 0x000627ac SUB
        S.R6 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x000627b0 SLTU
        S.R17 = (S.R15 < S.R6) and 1 or 0
        -- 0x000627b4 SUB
        S.R13 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x000627b8 SUB
        S.R17 = BitAnd((S.R13 - S.R17), 0xFFFFFFFF)
        -- 0x000627bc JAL
        S.pc = 0x62768
        return
end
EsoDoom.AotBlockInsnCounts[0x627ac] = 5

EsoDoom.AotBlocks[0x627c0] = function(S)
        -- 0x000627c0 ADDI
        S.R13 = BitAnd((S.R13 + (-2)), 0xFFFFFFFF)
        -- 0x000627c4 ADD
        S.R15 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x000627c8 JAL
        S.pc = 0x62468
        return
end
EsoDoom.AotBlockInsnCounts[0x627c0] = 3

EsoDoom.AotBlocks[0x627cc] = function(S)
        -- 0x000627cc ADDI
        S.R22 = BitAnd((S.R22 + (-2)), 0xFFFFFFFF)
        -- 0x000627d0 ADD
        S.R15 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x000627d4 JAL
        S.pc = 0x62404
        return
end
EsoDoom.AotBlockInsnCounts[0x627cc] = 3

EsoDoom.AotBlocks[0x627d8] = function(S)
        -- 0x000627d8 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x000627dc FSD
        S.fpu.fsd(10, S.R2 + (8))
        -- 0x000627e0 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x000627e4 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x000627e8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000627ec LW
        S.R9 = S.mem[(S.R2 + (12))] or 0
        -- 0x000627f0 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x000627f4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000627f8 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(2)
          S.bootState.CPU:WriteCSR(2, EsoDoom.BitOr(csr, S.R0))
          S.R15 = csr
        end
        -- 0x000627fc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R9, 20), 0xFFFFFFFF)
        -- 0x00062800 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7ff)
        -- 0x00062804 SLLI
        S.R14 = BitAnd((S.R9 * 4096), 0xFFFFFFFF)
        -- 0x00062808 ADDI
        S.R10 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0006280c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 12), 0xFFFFFFFF)
        -- 0x00062810 SW
        S.mem[(S.R2 + (48))] = S.R8
        -- 0x00062814 SW
        S.mem[(S.R2 + (60))] = S.R0
        -- 0x00062818 SW
        S.mem[(S.R2 + (56))] = S.R0
        -- 0x0006281c ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7fe)
        -- 0x00062820 SW
        S.mem[(S.R2 + (52))] = S.R14
        -- 0x00062824 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x00062828 BEQ
        if S.R10 == S.R0 then S.pc = 0x62898 else S.pc = 0x6282c end
        return
end
EsoDoom.AotBlockInsnCounts[0x627d8] = 21

EsoDoom.AotBlocks[0x6282c] = function(S)
        -- 0x0006282c LUI
        S.R10 = 0x4000
        -- 0x00062830 ADDI
        S.R10 = BitAnd((S.R10 + (-1024)), 0xFFFFFFFF)
        -- 0x00062834 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00062838 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R8, 4), 0xFFFFFFFF)
        -- 0x0006283c SLLI
        S.R10 = BitAnd((S.R14 * 268435456), 0xFFFFFFFF)
        -- 0x00062840 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00062844 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x00062848 SLLI
        S.R12 = BitAnd((S.R8 * 268435456), 0xFFFFFFFF)
        -- 0x0006284c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062850 SH
        do local a = S.R2 + (44)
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
        -- 0x00062854 SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x00062858 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0006285c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00062860 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00062864 SLLI
        S.R13 = BitAnd((S.R17 * 2147483648), 0xFFFFFFFF)
        -- 0x00062868 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0006286c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00062870 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00062874 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00062878 SW
        S.mem[(S.R11 + (8))] = S.R10
        -- 0x0006287c SW
        S.mem[(S.R11 + (0))] = S.R16
        -- 0x00062880 SW
        S.mem[(S.R11 + (4))] = S.R12
        -- 0x00062884 SW
        S.mem[(S.R11 + (12))] = S.R15
        -- 0x00062888 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0006288c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00062890 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00062894 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6282c] = 27

EsoDoom.AotBlocks[0x62850] = function(S)
        -- 0x00062850 SH
        do local a = S.R2 + (44)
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
        -- 0x00062854 SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x00062858 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0006285c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00062860 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00062864 SLLI
        S.R13 = BitAnd((S.R17 * 2147483648), 0xFFFFFFFF)
        -- 0x00062868 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0006286c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00062870 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00062874 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00062878 SW
        S.mem[(S.R11 + (8))] = S.R10
        -- 0x0006287c SW
        S.mem[(S.R11 + (0))] = S.R16
        -- 0x00062880 SW
        S.mem[(S.R11 + (4))] = S.R12
        -- 0x00062884 SW
        S.mem[(S.R11 + (12))] = S.R15
        -- 0x00062888 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0006288c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00062890 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00062894 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62850] = 18

EsoDoom.AotBlocks[0x62870] = function(S)
        -- 0x00062870 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00062874 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00062878 SW
        S.mem[(S.R11 + (8))] = S.R10
        -- 0x0006287c SW
        S.mem[(S.R11 + (0))] = S.R16
        -- 0x00062880 SW
        S.mem[(S.R11 + (4))] = S.R12
        -- 0x00062884 SW
        S.mem[(S.R11 + (12))] = S.R15
        -- 0x00062888 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0006288c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00062890 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00062894 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62870] = 10

EsoDoom.AotBlocks[0x62898] = function(S)
        -- 0x00062898 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x0006289c BNE
        if S.R15 ~= S.R0 then S.pc = 0x62920 else S.pc = 0x628a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62898] = 2

EsoDoom.AotBlocks[0x628a0] = function(S)
        -- 0x000628a0 BEQ
        if S.R10 == S.R0 then S.pc = 0x62974 else S.pc = 0x628a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x628a0] = 1

EsoDoom.AotBlocks[0x628a4] = function(S)
        -- 0x000628a4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000628a8 SW
        S.mem[(S.R2 + (28))] = S.R9
        -- 0x000628ac SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x000628b0 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x000628b4 BEQ
        if S.R14 == S.R0 then S.pc = 0x629a0 else S.pc = 0x628b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x628a4] = 5

EsoDoom.AotBlocks[0x628b8] = function(S)
        -- 0x000628b8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000628bc JAL
        S.R1 = 0x628c0
        S.pc = 0x634f4
        return
end
EsoDoom.AotBlockInsnCounts[0x628b8] = 2

EsoDoom.AotBlocks[0x628c0] = function(S)
        -- 0x000628c0 ADDI
        S.R6 = BitAnd((S.R10 + (49)), 0xFFFFFFFF)
        -- 0x000628c4 ANDI
        S.R28 = EsoDoom.BitAnd(S.R6, 0x1f)
        -- 0x000628c8 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x000628cc LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x000628d0 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 5), 0xFFFFFFFF)
        -- 0x000628d4 BEQ
        if S.R28 == S.R0 then S.pc = 0x62a64 else S.pc = 0x628d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x628c0] = 6

EsoDoom.AotBlocks[0x628d8] = function(S)
        -- 0x000628d8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000628dc ADDI
        S.R5 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000628e0 SLLI
        S.R30 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x000628e4 ADDI
        S.R15 = BitAnd((S.R2 + (60)), 0xFFFFFFFF)
        -- 0x000628e8 SUB
        S.R5 = BitAnd((S.R5 - S.R28), 0xFFFFFFFF)
        -- 0x000628ec SUB
        S.R15 = BitAnd((S.R15 - S.R30), 0xFFFFFFFF)
        -- 0x000628f0 ADDI
        S.R16 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000628f4 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000628f8 LW
        S.R29 = S.mem[(S.R15 + (-4))] or 0
        -- 0x000628fc ADD
        S.R31 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00062900 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R28 % 0x20)), 0xFFFFFFFF)
        -- 0x00062904 SRL
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R29, S.R5 % 0x20), 0xFFFFFFFF)
        -- 0x00062908 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x0006290c SW
        S.mem[(S.R31 + (0))] = S.R14
        -- 0x00062910 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062914 BNE
        if S.R16 ~= S.R15 then S.pc = 0x628f4 else S.pc = 0x62918 end
        return
end
EsoDoom.AotBlockInsnCounts[0x628d8] = 16

EsoDoom.AotBlocks[0x628dc] = function(S)
        -- 0x000628dc ADDI
        S.R5 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000628e0 SLLI
        S.R30 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x000628e4 ADDI
        S.R15 = BitAnd((S.R2 + (60)), 0xFFFFFFFF)
        -- 0x000628e8 SUB
        S.R5 = BitAnd((S.R5 - S.R28), 0xFFFFFFFF)
        -- 0x000628ec SUB
        S.R15 = BitAnd((S.R15 - S.R30), 0xFFFFFFFF)
        -- 0x000628f0 ADDI
        S.R16 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000628f4 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000628f8 LW
        S.R29 = S.mem[(S.R15 + (-4))] or 0
        -- 0x000628fc ADD
        S.R31 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00062900 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R28 % 0x20)), 0xFFFFFFFF)
        -- 0x00062904 SRL
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R29, S.R5 % 0x20), 0xFFFFFFFF)
        -- 0x00062908 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x0006290c SW
        S.mem[(S.R31 + (0))] = S.R14
        -- 0x00062910 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062914 BNE
        if S.R16 ~= S.R15 then S.pc = 0x628f4 else S.pc = 0x62918 end
        return
end
EsoDoom.AotBlockInsnCounts[0x628dc] = 15

EsoDoom.AotBlocks[0x628f4] = function(S)
        -- 0x000628f4 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000628f8 LW
        S.R29 = S.mem[(S.R15 + (-4))] or 0
        -- 0x000628fc ADD
        S.R31 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00062900 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R28 % 0x20)), 0xFFFFFFFF)
        -- 0x00062904 SRL
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R29, S.R5 % 0x20), 0xFFFFFFFF)
        -- 0x00062908 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x0006290c SW
        S.mem[(S.R31 + (0))] = S.R14
        -- 0x00062910 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062914 BNE
        if S.R16 ~= S.R15 then S.pc = 0x628f4 else S.pc = 0x62918 end
        return
end
EsoDoom.AotBlockInsnCounts[0x628f4] = 9

EsoDoom.AotBlocks[0x62918] = function(S)
        -- 0x00062918 ADDI
        S.R15 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x0006291c JAL
        S.pc = 0x629d0
        return
end
EsoDoom.AotBlockInsnCounts[0x62918] = 2

EsoDoom.AotBlocks[0x62920] = function(S)
        -- 0x00062920 BEQ
        if S.R10 == S.R0 then S.pc = 0x62988 else S.pc = 0x62924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62920] = 1

EsoDoom.AotBlocks[0x62924] = function(S)
        -- 0x00062924 LUI
        S.R13 = 0x8000
        -- 0x00062928 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0006292c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00062930 SH
        do local a = S.R2 + (44)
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
        -- 0x00062934 LW
        S.R15 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062938 LUI
        S.R10 = 0x7fff0000
        -- 0x0006293c SLLI
        S.R13 = BitAnd((S.R17 * 2147483648), 0xFFFFFFFF)
        -- 0x00062940 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00062944 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00062948 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0006294c SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R8, 4), 0xFFFFFFFF)
        -- 0x00062950 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00062954 SLLI
        S.R10 = BitAnd((S.R14 * 268435456), 0xFFFFFFFF)
        -- 0x00062958 LUI
        S.R13 = 0x80000
        -- 0x0006295c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R16), 0xFFFFFFFF)
        -- 0x00062960 SLLI
        S.R12 = BitAnd((S.R8 * 268435456), 0xFFFFFFFF)
        -- 0x00062964 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062968 BGEU
        if S.R14 >= S.R13 then S.pc = 0x62870 else S.pc = 0x6296c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62924] = 18

EsoDoom.AotBlocks[0x6296c] = function(S)
        -- 0x0006296c CSRRSI
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, 16))
        end
        -- 0x00062970 JAL
        S.pc = 0x62870
        return
end
EsoDoom.AotBlockInsnCounts[0x6296c] = 2

EsoDoom.AotBlocks[0x62974] = function(S)
        -- 0x00062974 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062978 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006297c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062980 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062984 JAL
        S.pc = 0x62850
        return
end
EsoDoom.AotBlockInsnCounts[0x62974] = 5

EsoDoom.AotBlocks[0x62988] = function(S)
        -- 0x00062988 LUI
        S.R15 = 0x8000
        -- 0x0006298c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00062990 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062994 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062998 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006299c JAL
        S.pc = 0x62850
        return
end
EsoDoom.AotBlockInsnCounts[0x62988] = 6

EsoDoom.AotBlocks[0x629a0] = function(S)
        -- 0x000629a0 JAL
        S.R1 = 0x629a4
        S.pc = 0x634f4
        return
end
EsoDoom.AotBlockInsnCounts[0x629a0] = 1

EsoDoom.AotBlocks[0x629a4] = function(S)
        -- 0x000629a4 ADDI
        S.R6 = BitAnd((S.R10 + (81)), 0xFFFFFFFF)
        -- 0x000629a8 ANDI
        S.R28 = EsoDoom.BitAnd(S.R6, 0x1f)
        -- 0x000629ac LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x000629b0 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x000629b4 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 5), 0xFFFFFFFF)
        -- 0x000629b8 BEQ
        if S.R28 == S.R0 then S.pc = 0x62a30 else S.pc = 0x629bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x629a4] = 6

EsoDoom.AotBlocks[0x629bc] = function(S)
        -- 0x000629bc ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000629c0 ADDI
        S.R10 = BitAnd((S.R10 + (32)), 0xFFFFFFFF)
        -- 0x000629c4 ADDI
        S.R16 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000629c8 ADDI
        S.R30 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x000629cc BEQ
        if S.R6 == S.R15 then S.pc = 0x628dc else S.pc = 0x629d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x629bc] = 5

EsoDoom.AotBlocks[0x629d0] = function(S)
        -- 0x000629d0 ADD
        S.R30 = BitAnd((S.R16 + S.R30), 0xFFFFFFFF)
        -- 0x000629d4 SLL
        S.R28 = BitAnd((S.R8 * 2^(S.R28 % 0x20)), 0xFFFFFFFF)
        -- 0x000629d8 SW
        S.mem[(S.R30 + (0))] = S.R28
        -- 0x000629dc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000629e0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000629e4 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000629e8 BLTU
        if S.R15 < S.R14 then S.pc = 0x629fc else S.pc = 0x629ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x629d0] = 7

EsoDoom.AotBlocks[0x629dc] = function(S)
        -- 0x000629dc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000629e0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000629e4 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000629e8 BLTU
        if S.R15 < S.R14 then S.pc = 0x629fc else S.pc = 0x629ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x629dc] = 4

EsoDoom.AotBlocks[0x629ec] = function(S)
        -- 0x000629ec SW
        S.mem[(S.R2 + (48))] = S.R0
        -- 0x000629f0 SW
        S.mem[(S.R16 + (4))] = S.R0
        -- 0x000629f4 ADDI
        S.R15 = BitAnd((S.R15 + (-8)), 0xFFFFFFFF)
        -- 0x000629f8 ADDI
        S.R16 = BitAnd((S.R2 + (56)), 0xFFFFFFFF)
        -- 0x000629fc ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062a00 BLTU
        if S.R15 < S.R14 then S.pc = 0x62a08 else S.pc = 0x62a04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x629ec] = 6

EsoDoom.AotBlocks[0x629fc] = function(S)
        -- 0x000629fc ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062a00 BLTU
        if S.R15 < S.R14 then S.pc = 0x62a08 else S.pc = 0x62a04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x629fc] = 2

EsoDoom.AotBlocks[0x62a04] = function(S)
        -- 0x00062a04 SW
        S.mem[(S.R16 + (0))] = S.R0
        -- 0x00062a08 LUI
        S.R15 = 0x4000
        -- 0x00062a0c ADDI
        S.R15 = BitAnd((S.R15 + (-1012)), 0xFFFFFFFF)
        -- 0x00062a10 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00062a14 SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x00062a18 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x00062a1c LW
        S.R10 = S.mem[(S.R2 + (56))] or 0
        -- 0x00062a20 LW
        S.R12 = S.mem[(S.R2 + (52))] or 0
        -- 0x00062a24 LW
        S.R16 = S.mem[(S.R2 + (48))] or 0
        -- 0x00062a28 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 17), 0xFFFFFFFF)
        -- 0x00062a2c JAL
        S.pc = 0x62850
        return
end
EsoDoom.AotBlockInsnCounts[0x62a04] = 11

EsoDoom.AotBlocks[0x62a08] = function(S)
        -- 0x00062a08 LUI
        S.R15 = 0x4000
        -- 0x00062a0c ADDI
        S.R15 = BitAnd((S.R15 + (-1012)), 0xFFFFFFFF)
        -- 0x00062a10 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00062a14 SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x00062a18 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x00062a1c LW
        S.R10 = S.mem[(S.R2 + (56))] or 0
        -- 0x00062a20 LW
        S.R12 = S.mem[(S.R2 + (52))] or 0
        -- 0x00062a24 LW
        S.R16 = S.mem[(S.R2 + (48))] or 0
        -- 0x00062a28 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 17), 0xFFFFFFFF)
        -- 0x00062a2c JAL
        S.pc = 0x62850
        return
end
EsoDoom.AotBlockInsnCounts[0x62a08] = 10

EsoDoom.AotBlocks[0x62a30] = function(S)
        -- 0x00062a30 ADDI
        S.R10 = BitAnd((S.R0 + (47)), 0xFFFFFFFF)
        -- 0x00062a34 SLLI
        S.R12 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x00062a38 ADDI
        S.R15 = BitAnd((S.R2 + (60)), 0xFFFFFFFF)
        -- 0x00062a3c SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00062a40 ADDI
        S.R16 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00062a44 ADDI
        S.R28 = BitAnd((S.R2 + (44)), 0xFFFFFFFF)
        -- 0x00062a48 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00062a4c ADD
        S.R14 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00062a50 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062a54 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x00062a58 BNE
        if S.R28 ~= S.R15 then S.pc = 0x62a48 else S.pc = 0x62a5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a30] = 11

EsoDoom.AotBlocks[0x62a34] = function(S)
        -- 0x00062a34 SLLI
        S.R12 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x00062a38 ADDI
        S.R15 = BitAnd((S.R2 + (60)), 0xFFFFFFFF)
        -- 0x00062a3c SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00062a40 ADDI
        S.R16 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00062a44 ADDI
        S.R28 = BitAnd((S.R2 + (44)), 0xFFFFFFFF)
        -- 0x00062a48 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00062a4c ADD
        S.R14 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00062a50 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062a54 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x00062a58 BNE
        if S.R28 ~= S.R15 then S.pc = 0x62a48 else S.pc = 0x62a5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a34] = 10

EsoDoom.AotBlocks[0x62a48] = function(S)
        -- 0x00062a48 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00062a4c ADD
        S.R14 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00062a50 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062a54 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x00062a58 BNE
        if S.R28 ~= S.R15 then S.pc = 0x62a48 else S.pc = 0x62a5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a48] = 5

EsoDoom.AotBlocks[0x62a5c] = function(S)
        -- 0x00062a5c ADDI
        S.R15 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x00062a60 JAL
        S.pc = 0x629dc
        return
end
EsoDoom.AotBlockInsnCounts[0x62a5c] = 2

EsoDoom.AotBlocks[0x62a64] = function(S)
        -- 0x00062a64 ADDI
        S.R10 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00062a68 JAL
        S.pc = 0x62a34
        return
end
EsoDoom.AotBlockInsnCounts[0x62a64] = 2

EsoDoom.AotBlocks[0x62a6c] = function(S)
        -- 0x00062a6c ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00062a70 LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x00062a74 LW
        S.R11 = S.mem[(S.R10 + (4))] or 0
        -- 0x00062a78 LW
        S.R14 = S.mem[(S.R10 + (8))] or 0
        -- 0x00062a7c LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x00062a80 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(2)
          S.bootState.CPU:WriteCSR(2, EsoDoom.BitOr(csr, S.R0))
          S.R6 = csr
        end
        -- 0x00062a84 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00062a88 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00062a8c SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00062a90 SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x00062a94 SW
        S.mem[(S.R2 + (40))] = S.R14
        -- 0x00062a98 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00062a9c SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x00062aa0 SW
        S.mem[(S.R2 + (16))] = S.R12
        -- 0x00062aa4 SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x00062aa8 SW
        S.mem[(S.R2 + (36))] = S.R11
        -- 0x00062aac SW
        S.mem[(S.R2 + (32))] = S.R12
        -- 0x00062ab0 SW
        S.mem[(S.R2 + (44))] = S.R13
        -- 0x00062ab4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 17), 0xFFFFFFFF)
        -- 0x00062ab8 ADDI
        S.R28 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00062abc ADDI
        S.R17 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00062ac0 ADDI
        S.R15 = BitAnd((S.R2 + (44)), 0xFFFFFFFF)
        -- 0x00062ac4 SLLI
        S.R11 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00062ac8 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x00062acc ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062ad0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 29), 0xFFFFFFFF)
        -- 0x00062ad4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00062ad8 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00062adc BNE
        if S.R17 ~= S.R15 then S.pc = 0x62ac4 else S.pc = 0x62ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a6c] = 29

EsoDoom.AotBlocks[0x62ac4] = function(S)
        -- 0x00062ac4 SLLI
        S.R11 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00062ac8 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x00062acc ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062ad0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 29), 0xFFFFFFFF)
        -- 0x00062ad4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00062ad8 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00062adc BNE
        if S.R17 ~= S.R15 then S.pc = 0x62ac4 else S.pc = 0x62ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ac4] = 7

EsoDoom.AotBlocks[0x62ae0] = function(S)
        -- 0x00062ae0 LUI
        S.R14 = 0x8000
        -- 0x00062ae4 SLLI
        S.R12 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00062ae8 ADDI
        S.R14 = BitAnd((S.R14 + (-2)), 0xFFFFFFFF)
        -- 0x00062aec ADDI
        S.R11 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00062af0 SW
        S.mem[(S.R2 + (32))] = S.R12
        -- 0x00062af4 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R14)
        -- 0x00062af8 LUI
        S.R13 = 0x8000
        -- 0x00062afc BEQ
        if S.R11 == S.R0 then S.pc = 0x62b48 else S.pc = 0x62b00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ae0] = 8

EsoDoom.AotBlocks[0x62b00] = function(S)
        -- 0x00062b00 LUI
        S.R14 = 0xffffc000
        -- 0x00062b04 ADDI
        S.R14 = BitAnd((S.R14 + (1024)), 0xFFFFFFFF)
        -- 0x00062b08 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00062b0c ADDI
        S.R13 = BitAnd((S.R0 + (2046)), 0xFFFFFFFF)
        -- 0x00062b10 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x62c28 else S.pc = 0x62b14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b00] = 5

EsoDoom.AotBlocks[0x62b14] = function(S)
        -- 0x00062b14 BEQ
        if S.R6 == S.R0 then S.pc = 0x62f50 else S.pc = 0x62b18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b14] = 1

EsoDoom.AotBlocks[0x62b18] = function(S)
        -- 0x00062b18 ADDI
        S.R15 = BitAnd((S.R6 + (-3)), 0xFFFFFFFF)
        -- 0x00062b1c BNE
        if S.R15 ~= S.R0 then S.pc = 0x62eb4 else S.pc = 0x62b20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b18] = 2

EsoDoom.AotBlocks[0x62b20] = function(S)
        -- 0x00062b20 BNE
        if S.R16 ~= S.R0 then S.pc = 0x62eb4 else S.pc = 0x62b24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b20] = 1

EsoDoom.AotBlocks[0x62b24] = function(S)
        -- 0x00062b24 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062b28 LUI
        S.R13 = 0x7ff00000
        -- 0x00062b2c SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00062b30 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062b34 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062b38 ADDI
        S.R28 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062b3c CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062b40 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062b44 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b24] = 9

EsoDoom.AotBlocks[0x62b40] = function(S)
        -- 0x00062b40 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062b44 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b40] = 2

EsoDoom.AotBlocks[0x62b48] = function(S)
        -- 0x00062b48 LW
        S.R28 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062b4c LW
        S.R17 = S.mem[(S.R2 + (40))] or 0
        -- 0x00062b50 LW
        S.R14 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062b54 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R17, S.R28), 0xFFFFFFFF)
        -- 0x00062b58 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00062b5c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062b60 BNE
        if S.R10 ~= S.R0 then S.pc = 0x62b8c else S.pc = 0x62b64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b48] = 7

EsoDoom.AotBlocks[0x62b64] = function(S)
        -- 0x00062b64 BNE
        if S.R15 ~= S.R0 then S.pc = 0x62ca0 else S.pc = 0x62b68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b64] = 1

EsoDoom.AotBlocks[0x62b68] = function(S)
        -- 0x00062b68 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062b6c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062b70 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062b74 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R16, S.R14), 0xFFFFFFFF)
        -- 0x00062b78 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00062b7c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062b80 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062b84 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062b88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b68] = 9

EsoDoom.AotBlocks[0x62b70] = function(S)
        -- 0x00062b70 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062b74 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R16, S.R14), 0xFFFFFFFF)
        -- 0x00062b78 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00062b7c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062b80 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062b84 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062b88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b70] = 7

EsoDoom.AotBlocks[0x62b84] = function(S)
        -- 0x00062b84 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062b88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b84] = 2

EsoDoom.AotBlocks[0x62b8c] = function(S)
        -- 0x00062b8c BEQ
        if S.R15 == S.R0 then S.pc = 0x62f30 else S.pc = 0x62b90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b8c] = 1

EsoDoom.AotBlocks[0x62b90] = function(S)
        -- 0x00062b90 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00062b94 BNE
        if S.R10 ~= S.R13 then S.pc = 0x62ba8 else S.pc = 0x62b98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b90] = 2

EsoDoom.AotBlocks[0x62b98] = function(S)
        -- 0x00062b98 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R14, 18), 0xFFFFFFFF)
        -- 0x00062b9c ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x1)
        -- 0x00062ba0 XORI
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, 0x1), 0xFFFFFFFF)
        -- 0x00062ba4 SLLI
        S.R11 = BitAnd((S.R11 * 16), 0xFFFFFFFF)
        -- 0x00062ba8 SLLI
        S.R15 = BitAnd((S.R14 * 16), 0xFFFFFFFF)
        -- 0x00062bac SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R17, 28), 0xFFFFFFFF)
        -- 0x00062bb0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062bb4 LUI
        S.R10 = 0x800000
        -- 0x00062bb8 AND
        S.R10 = EsoDoom.BitAnd(S.R14, S.R10)
        -- 0x00062bbc BEQ
        if S.R10 == S.R0 then S.pc = 0x62ee0 else S.pc = 0x62bc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b98] = 10

EsoDoom.AotBlocks[0x62ba8] = function(S)
        -- 0x00062ba8 SLLI
        S.R15 = BitAnd((S.R14 * 16), 0xFFFFFFFF)
        -- 0x00062bac SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R17, 28), 0xFFFFFFFF)
        -- 0x00062bb0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062bb4 LUI
        S.R10 = 0x800000
        -- 0x00062bb8 AND
        S.R10 = EsoDoom.BitAnd(S.R14, S.R10)
        -- 0x00062bbc BEQ
        if S.R10 == S.R0 then S.pc = 0x62ee0 else S.pc = 0x62bc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ba8] = 6

EsoDoom.AotBlocks[0x62bc0] = function(S)
        -- 0x00062bc0 LUI
        S.R13 = 0xff800000
        -- 0x00062bc4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00062bc8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R28, 28), 0xFFFFFFFF)
        -- 0x00062bcc SLLI
        S.R17 = BitAnd((S.R17 * 16), 0xFFFFFFFF)
        -- 0x00062bd0 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x00062bd4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R17), 0xFFFFFFFF)
        -- 0x00062bd8 LUI
        S.R13 = 0x400000
        -- 0x00062bdc OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00062be0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffff8)
        -- 0x00062be4 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062be8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00062bec SLLI
        S.R10 = BitAnd((S.R13 * 536870912), 0xFFFFFFFF)
        -- 0x00062bf0 SLLI
        S.R12 = BitAnd((S.R13 * 512), 0xFFFFFFFF)
        -- 0x00062bf4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00062bf8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R12, 12), 0xFFFFFFFF)
        -- 0x00062bfc SLLI
        S.R14 = BitAnd((S.R14 * 1048576), 0xFFFFFFFF)
        -- 0x00062c00 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062c04 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062c08 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R16), 0xFFFFFFFF)
        -- 0x00062c0c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00062c10 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062c14 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062c18 BEQ
        if S.R11 == S.R0 then S.pc = 0x62b84 else S.pc = 0x62c1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62bc0] = 23

EsoDoom.AotBlocks[0x62be8] = function(S)
        -- 0x00062be8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00062bec SLLI
        S.R10 = BitAnd((S.R13 * 536870912), 0xFFFFFFFF)
        -- 0x00062bf0 SLLI
        S.R12 = BitAnd((S.R13 * 512), 0xFFFFFFFF)
        -- 0x00062bf4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00062bf8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R12, 12), 0xFFFFFFFF)
        -- 0x00062bfc SLLI
        S.R14 = BitAnd((S.R14 * 1048576), 0xFFFFFFFF)
        -- 0x00062c00 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062c04 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062c08 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R16), 0xFFFFFFFF)
        -- 0x00062c0c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00062c10 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062c14 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062c18 BEQ
        if S.R11 == S.R0 then S.pc = 0x62b84 else S.pc = 0x62c1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62be8] = 13

EsoDoom.AotBlocks[0x62bfc] = function(S)
        -- 0x00062bfc SLLI
        S.R14 = BitAnd((S.R14 * 1048576), 0xFFFFFFFF)
        -- 0x00062c00 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062c04 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062c08 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R16), 0xFFFFFFFF)
        -- 0x00062c0c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00062c10 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062c14 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062c18 BEQ
        if S.R11 == S.R0 then S.pc = 0x62b84 else S.pc = 0x62c1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62bfc] = 8

EsoDoom.AotBlocks[0x62c1c] = function(S)
        -- 0x00062c1c ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00062c20 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062c24 JAL
        S.pc = 0x62b40
        return
end
EsoDoom.AotBlockInsnCounts[0x62c1c] = 3

EsoDoom.AotBlocks[0x62c28] = function(S)
        -- 0x00062c28 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x62cfc else S.pc = 0x62c2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62c28] = 1

EsoDoom.AotBlocks[0x62c2c] = function(S)
        -- 0x00062c2c LW
        S.R13 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062c30 LW
        S.R11 = S.mem[(S.R2 + (40))] or 0
        -- 0x00062c34 LW
        S.R17 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062c38 SLLI
        S.R15 = BitAnd((S.R13 * 16), 0xFFFFFFFF)
        -- 0x00062c3c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062c40 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 28), 0xFFFFFFFF)
        -- 0x00062c44 SLLI
        S.R12 = BitAnd((S.R11 * 16), 0xFFFFFFFF)
        -- 0x00062c48 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00062c4c SLTU
        S.R15 = (S.R0 < S.R15) and 1 or 0
        -- 0x00062c50 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00062c54 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 28), 0xFFFFFFFF)
        -- 0x00062c58 SLLI
        S.R12 = BitAnd((S.R17 * 16), 0xFFFFFFFF)
        -- 0x00062c5c ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00062c60 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x00062c64 BNE
        if S.R13 ~= S.R0 then S.pc = 0x62e3c else S.pc = 0x62c68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62c2c] = 15

EsoDoom.AotBlocks[0x62c68] = function(S)
        -- 0x00062c68 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062c6c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x631a0 else S.pc = 0x62c70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62c68] = 2

EsoDoom.AotBlocks[0x62c70] = function(S)
        -- 0x00062c70 LUI
        S.R28 = 0xffffc000
        -- 0x00062c74 ADDI
        S.R28 = BitAnd((S.R28 + (1025)), 0xFFFFFFFF)
        -- 0x00062c78 ADD
        S.R28 = BitAnd((S.R10 + S.R28), 0xFFFFFFFF)
        -- 0x00062c7c ADDI
        S.R14 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00062c80 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062c84 BNE
        if S.R28 ~= S.R14 then S.pc = 0x62e28 else S.pc = 0x62c88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62c70] = 6

EsoDoom.AotBlocks[0x62c88] = function(S)
        -- 0x00062c88 BNE
        if S.R6 ~= S.R0 then S.pc = 0x62e98 else S.pc = 0x62c8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62c88] = 1

EsoDoom.AotBlocks[0x62c8c] = function(S)
        -- 0x00062c8c ADDI
        S.R15 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00062c90 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062c94 ADDI
        S.R28 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062c98 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062c9c JAL
        S.pc = 0x62cd8
        return
end
EsoDoom.AotBlockInsnCounts[0x62c8c] = 5

EsoDoom.AotBlocks[0x62ca0] = function(S)
        -- 0x00062ca0 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062ca4 BEQ
        if S.R6 == S.R15 then S.pc = 0x630bc else S.pc = 0x62ca8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ca0] = 2

EsoDoom.AotBlocks[0x62ca8] = function(S)
        -- 0x00062ca8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062cac BEQ
        if S.R6 == S.R15 then S.pc = 0x630ac else S.pc = 0x62cb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ca8] = 2

EsoDoom.AotBlocks[0x62cb0] = function(S)
        -- 0x00062cb0 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062cb4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062cb8 BNE
        if S.R6 ~= S.R0 then S.pc = 0x63044 else S.pc = 0x62cbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x62cb0] = 3

EsoDoom.AotBlocks[0x62cbc] = function(S)
        -- 0x00062cbc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00062cc0 SLLI
        S.R14 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x00062cc4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062cc8 SLLI
        S.R15 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x00062ccc SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x00062cd0 ADDI
        S.R28 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062cd4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062cd8 SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x00062cdc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062ce0 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062ce4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x00062ce8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00062cec SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062cf0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062cf4 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062cf8 JAL
        S.pc = 0x62b40
        return
end
EsoDoom.AotBlockInsnCounts[0x62cbc] = 16

EsoDoom.AotBlocks[0x62cd8] = function(S)
        -- 0x00062cd8 SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x00062cdc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062ce0 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062ce4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x00062ce8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00062cec SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062cf0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062cf4 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062cf8 JAL
        S.pc = 0x62b40
        return
end
EsoDoom.AotBlockInsnCounts[0x62cd8] = 9

EsoDoom.AotBlocks[0x62cfc] = function(S)
        -- 0x00062cfc ADDI
        S.R13 = BitAnd((S.R0 + (-52)), 0xFFFFFFFF)
        -- 0x00062d00 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62ef0 else S.pc = 0x62d04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62cfc] = 2

EsoDoom.AotBlocks[0x62d04] = function(S)
        -- 0x00062d04 ADDI
        S.R13 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x00062d08 SUB
        S.R14 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00062d0c LW
        S.R31 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062d10 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x00062d14 LUI
        S.R13 = 0x80000
        -- 0x00062d18 SLLI
        S.R5 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00062d1c OR
        S.R31 = BitAnd(EsoDoom.BitOr(S.R31, S.R13), 0xFFFFFFFF)
        -- 0x00062d20 ADD
        S.R11 = BitAnd((S.R17 + S.R5), 0xFFFFFFFF)
        -- 0x00062d24 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1f)
        -- 0x00062d28 ADDI
        S.R29 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00062d2c SW
        S.mem[(S.R2 + (44))] = S.R31
        -- 0x00062d30 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00062d34 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062d38 LW
        S.R10 = S.mem[(S.R13 + (0))] or 0
        -- 0x00062d3c ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00062d40 OR
        S.R30 = BitAnd(EsoDoom.BitOr(S.R30, S.R10), 0xFFFFFFFF)
        -- 0x00062d44 BNE
        if S.R11 ~= S.R13 then S.pc = 0x62d38 else S.pc = 0x62d48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d04] = 17

EsoDoom.AotBlocks[0x62d38] = function(S)
        -- 0x00062d38 LW
        S.R10 = S.mem[(S.R13 + (0))] or 0
        -- 0x00062d3c ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00062d40 OR
        S.R30 = BitAnd(EsoDoom.BitOr(S.R30, S.R10), 0xFFFFFFFF)
        -- 0x00062d44 BNE
        if S.R11 ~= S.R13 then S.pc = 0x62d38 else S.pc = 0x62d48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d38] = 4

EsoDoom.AotBlocks[0x62d48] = function(S)
        -- 0x00062d48 ADDI
        S.R10 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062d4c SUB
        S.R13 = BitAnd((S.R10 - S.R12), 0xFFFFFFFF)
        -- 0x00062d50 BNE
        if S.R14 ~= S.R0 then S.pc = 0x62f78 else S.pc = 0x62d54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d48] = 3

EsoDoom.AotBlocks[0x62d54] = function(S)
        -- 0x00062d54 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00062d58 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00062d5c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00062d60 SW
        S.mem[(S.R15 + (-4))] = S.R11
        -- 0x00062d64 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62d80 else S.pc = 0x62d68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d54] = 5

EsoDoom.AotBlocks[0x62d68] = function(S)
        -- 0x00062d68 ADD
        S.R11 = BitAnd((S.R15 + S.R5), 0xFFFFFFFF)
        -- 0x00062d6c LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00062d70 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00062d74 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00062d78 SW
        S.mem[(S.R15 + (-4))] = S.R11
        -- 0x00062d7c BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x62d68 else S.pc = 0x62d80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d68] = 6

EsoDoom.AotBlocks[0x62d80] = function(S)
        -- 0x00062d80 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062d84 SUB
        S.R12 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00062d88 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062d8c SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00062d90 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00062d94 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00062d98 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00062d9c ADD
        S.R15 = BitAnd((S.R17 + S.R12), 0xFFFFFFFF)
        -- 0x00062da0 BLTU
        if S.R14 < S.R13 then S.pc = 0x62db4 else S.pc = 0x62da4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d80] = 9

EsoDoom.AotBlocks[0x62d88] = function(S)
        -- 0x00062d88 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062d8c SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00062d90 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00062d94 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00062d98 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00062d9c ADD
        S.R15 = BitAnd((S.R17 + S.R12), 0xFFFFFFFF)
        -- 0x00062da0 BLTU
        if S.R14 < S.R13 then S.pc = 0x62db4 else S.pc = 0x62da4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d88] = 7

EsoDoom.AotBlocks[0x62da4] = function(S)
        -- 0x00062da4 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00062da8 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00062dac ADDI
        S.R14 = BitAnd((S.R14 + (-8)), 0xFFFFFFFF)
        -- 0x00062db0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00062db4 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062db8 BLTU
        if S.R14 < S.R13 then S.pc = 0x62dc0 else S.pc = 0x62dbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x62da4] = 6

EsoDoom.AotBlocks[0x62db4] = function(S)
        -- 0x00062db4 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062db8 BLTU
        if S.R14 < S.R13 then S.pc = 0x62dc0 else S.pc = 0x62dbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x62db4] = 2

EsoDoom.AotBlocks[0x62dbc] = function(S)
        -- 0x00062dbc SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00062dc0 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x00062dc4 LW
        S.R12 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062dc8 SLTU
        S.R15 = (S.R0 < S.R30) and 1 or 0
        -- 0x00062dcc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00062dd0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062dd4 BEQ
        if S.R14 == S.R0 then S.pc = 0x62b68 else S.pc = 0x62dd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62dbc] = 7

EsoDoom.AotBlocks[0x62dc0] = function(S)
        -- 0x00062dc0 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x00062dc4 LW
        S.R12 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062dc8 SLTU
        S.R15 = (S.R0 < S.R30) and 1 or 0
        -- 0x00062dcc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00062dd0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062dd4 BEQ
        if S.R14 == S.R0 then S.pc = 0x62b68 else S.pc = 0x62dd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62dc0] = 6

EsoDoom.AotBlocks[0x62dd8] = function(S)
        -- 0x00062dd8 SLLI
        S.R11 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00062ddc SLLI
        S.R13 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00062de0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00062de4 ANDI
        S.R10 = EsoDoom.BitAnd(S.R11, 0x7)
        -- 0x00062de8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00062dec ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00062df0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x62f04 else S.pc = 0x62df4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62dd8] = 7

EsoDoom.AotBlocks[0x62df4] = function(S)
        -- 0x00062df4 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00062df8 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6306c else S.pc = 0x62dfc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62df4] = 2

EsoDoom.AotBlocks[0x62dfc] = function(S)
        -- 0x00062dfc BEQ
        if S.R13 == S.R0 then S.pc = 0x6304c else S.pc = 0x62e00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62dfc] = 1

EsoDoom.AotBlocks[0x62e00] = function(S)
        -- 0x00062e00 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062e04 BEQ
        if S.R6 == S.R14 then S.pc = 0x631e0 else S.pc = 0x62e08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e00] = 2

EsoDoom.AotBlocks[0x62e08] = function(S)
        -- 0x00062e08 BLT
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62e18 else S.pc = 0x62e0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e08] = 1

EsoDoom.AotBlocks[0x62e0c] = function(S)
        -- 0x00062e0c BEQ
        if S.R6 == S.R0 then S.pc = 0x631c0 else S.pc = 0x62e10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e0c] = 1

EsoDoom.AotBlocks[0x62e10] = function(S)
        -- 0x00062e10 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062e14 BEQ
        if S.R6 == S.R14 then S.pc = 0x631a8 else S.pc = 0x62e18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e10] = 2

EsoDoom.AotBlocks[0x62e18] = function(S)
        -- 0x00062e18 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062e1c ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062e20 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062e24 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x62cbc else S.pc = 0x62e28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e18] = 4

EsoDoom.AotBlocks[0x62e28] = function(S)
        -- 0x00062e28 LUI
        S.R13 = 0xff800000
        -- 0x00062e2c ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00062e30 ANDI
        S.R14 = EsoDoom.BitAnd(S.R28, 0x7ff)
        -- 0x00062e34 AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00062e38 JAL
        S.pc = 0x62be8
        return
end
EsoDoom.AotBlockInsnCounts[0x62e28] = 5

EsoDoom.AotBlocks[0x62e3c] = function(S)
        -- 0x00062e3c ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062e40 BEQ
        if S.R6 == S.R13 then S.pc = 0x630d8 else S.pc = 0x62e44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e3c] = 2

EsoDoom.AotBlocks[0x62e44] = function(S)
        -- 0x00062e44 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062e48 BEQ
        if S.R6 == S.R13 then S.pc = 0x62e7c else S.pc = 0x62e4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e44] = 2

EsoDoom.AotBlocks[0x62e4c] = function(S)
        -- 0x00062e4c BEQ
        if S.R6 == S.R0 then S.pc = 0x62fe8 else S.pc = 0x62e50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e4c] = 1

EsoDoom.AotBlocks[0x62e50] = function(S)
        -- 0x00062e50 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062e54 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062e58 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x630f8 else S.pc = 0x62e5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e50] = 3

EsoDoom.AotBlocks[0x62e54] = function(S)
        -- 0x00062e54 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062e58 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x630f8 else S.pc = 0x62e5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e54] = 2

EsoDoom.AotBlocks[0x62e5c] = function(S)
        -- 0x00062e5c ADDI
        S.R28 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00062e60 ADDI
        S.R14 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00062e64 BNE
        if S.R28 ~= S.R14 then S.pc = 0x62e28 else S.pc = 0x62e68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e5c] = 3

EsoDoom.AotBlocks[0x62e68] = function(S)
        -- 0x00062e68 LUI
        S.R15 = 0x7ff00000
        -- 0x00062e6c SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062e70 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00062e74 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00062e78 JAL
        S.pc = 0x62f5c
        return
end
EsoDoom.AotBlockInsnCounts[0x62e68] = 5

EsoDoom.AotBlocks[0x62e7c] = function(S)
        -- 0x00062e7c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062e80 BEQ
        if S.R16 == S.R0 then S.pc = 0x630e0 else S.pc = 0x62e84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e7c] = 2

EsoDoom.AotBlocks[0x62e80] = function(S)
        -- 0x00062e80 BEQ
        if S.R16 == S.R0 then S.pc = 0x630e0 else S.pc = 0x62e84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e80] = 1

EsoDoom.AotBlocks[0x62e84] = function(S)
        -- 0x00062e84 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062e88 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x630f8 else S.pc = 0x62e8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e84] = 2

EsoDoom.AotBlocks[0x62e8c] = function(S)
        -- 0x00062e8c ADDI
        S.R28 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00062e90 ADDI
        S.R14 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00062e94 BNE
        if S.R28 ~= S.R14 then S.pc = 0x62e28 else S.pc = 0x62e98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e8c] = 3

EsoDoom.AotBlocks[0x62e98] = function(S)
        -- 0x00062e98 ADDI
        S.R15 = BitAnd((S.R6 + (-3)), 0xFFFFFFFF)
        -- 0x00062e9c BNE
        if S.R15 ~= S.R0 then S.pc = 0x62ea4 else S.pc = 0x62ea0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e98] = 2

EsoDoom.AotBlocks[0x62ea0] = function(S)
        -- 0x00062ea0 BEQ
        if S.R16 == S.R0 then S.pc = 0x62c8c else S.pc = 0x62ea4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ea0] = 1

EsoDoom.AotBlocks[0x62ea4] = function(S)
        -- 0x00062ea4 ADDI
        S.R6 = BitAnd((S.R6 + (-2)), 0xFFFFFFFF)
        -- 0x00062ea8 BNE
        if S.R6 ~= S.R0 then S.pc = 0x62e68 else S.pc = 0x62eac end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ea4] = 2

EsoDoom.AotBlocks[0x62eac] = function(S)
        -- 0x00062eac BNE
        if S.R16 ~= S.R0 then S.pc = 0x62c8c else S.pc = 0x62eb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62eac] = 1

EsoDoom.AotBlocks[0x62eb0] = function(S)
        -- 0x00062eb0 JAL
        S.pc = 0x62e68
        return
end
EsoDoom.AotBlockInsnCounts[0x62eb0] = 1

EsoDoom.AotBlocks[0x62eb4] = function(S)
        -- 0x00062eb4 ADDI
        S.R15 = BitAnd((S.R6 + (-2)), 0xFFFFFFFF)
        -- 0x00062eb8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x63020 else S.pc = 0x62ebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x62eb4] = 2

EsoDoom.AotBlocks[0x62ebc] = function(S)
        -- 0x00062ebc BEQ
        if S.R16 == S.R0 then S.pc = 0x63020 else S.pc = 0x62ec0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ebc] = 1

EsoDoom.AotBlocks[0x62ec0] = function(S)
        -- 0x00062ec0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062ec4 LUI
        S.R13 = 0xfff00000
        -- 0x00062ec8 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00062ecc SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062ed0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062ed4 ADDI
        S.R28 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062ed8 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062edc JAL
        S.pc = 0x62b40
        return
end
EsoDoom.AotBlockInsnCounts[0x62ec0] = 8

EsoDoom.AotBlocks[0x62ee0] = function(S)
        -- 0x00062ee0 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062ee4 ADDI
        S.R14 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00062ee8 LUI
        S.R15 = 0x80000
        -- 0x00062eec JAL
        S.pc = 0x62bfc
        return
end
EsoDoom.AotBlockInsnCounts[0x62ee0] = 4

EsoDoom.AotBlocks[0x62ef0] = function(S)
        -- 0x00062ef0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062ef4 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00062ef8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062efc ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062f00 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062f04 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062f08 BEQ
        if S.R6 == S.R10 then S.pc = 0x631f8 else S.pc = 0x62f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ef0] = 7

EsoDoom.AotBlocks[0x62f04] = function(S)
        -- 0x00062f04 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062f08 BEQ
        if S.R6 == S.R10 then S.pc = 0x631f8 else S.pc = 0x62f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f04] = 2

EsoDoom.AotBlocks[0x62f0c] = function(S)
        -- 0x00062f0c ADDI
        S.R10 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062f10 BEQ
        if S.R6 == S.R10 then S.pc = 0x63280 else S.pc = 0x62f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f0c] = 2

EsoDoom.AotBlocks[0x62f14] = function(S)
        -- 0x00062f14 BEQ
        if S.R6 == S.R0 then S.pc = 0x63240 else S.pc = 0x62f18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f14] = 1

EsoDoom.AotBlocks[0x62f18] = function(S)
        -- 0x00062f18 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00062f1c BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6321c else S.pc = 0x62f20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f18] = 2

EsoDoom.AotBlocks[0x62f20] = function(S)
        -- 0x00062f20 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062f24 BEQ
        if S.R13 == S.R0 then S.pc = 0x63078 else S.pc = 0x62f28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f20] = 2

EsoDoom.AotBlocks[0x62f28] = function(S)
        -- 0x00062f28 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062f2c JAL
        S.pc = 0x62e50
        return
end
EsoDoom.AotBlockInsnCounts[0x62f28] = 2

EsoDoom.AotBlocks[0x62f30] = function(S)
        -- 0x00062f30 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062f34 LUI
        S.R15 = 0x7ff00000
        -- 0x00062f38 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062f3c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R16, S.R15), 0xFFFFFFFF)
        -- 0x00062f40 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00062f44 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062f48 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062f4c JAL
        S.pc = 0x62b84
        return
end
EsoDoom.AotBlockInsnCounts[0x62f30] = 8

EsoDoom.AotBlocks[0x62f50] = function(S)
        -- 0x00062f50 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062f54 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062f58 LUI
        S.R15 = 0x7ff00000
        -- 0x00062f5c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R16, S.R15), 0xFFFFFFFF)
        -- 0x00062f60 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00062f64 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062f68 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062f6c ADDI
        S.R28 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062f70 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062f74 JAL
        S.pc = 0x62b40
        return
end
EsoDoom.AotBlockInsnCounts[0x62f50] = 10

EsoDoom.AotBlocks[0x62f5c] = function(S)
        -- 0x00062f5c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R16, S.R15), 0xFFFFFFFF)
        -- 0x00062f60 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00062f64 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062f68 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062f6c ADDI
        S.R28 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062f70 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062f74 JAL
        S.pc = 0x62b40
        return
end
EsoDoom.AotBlockInsnCounts[0x62f5c] = 7

EsoDoom.AotBlocks[0x62f78] = function(S)
        -- 0x00062f78 ADD
        S.R5 = BitAnd((S.R17 + S.R5), 0xFFFFFFFF)
        -- 0x00062f7c LW
        S.R11 = S.mem[(S.R5 + (0))] or 0
        -- 0x00062f80 ADDI
        S.R5 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00062f84 SUB
        S.R5 = BitAnd((S.R5 - S.R14), 0xFFFFFFFF)
        -- 0x00062f88 SLL
        S.R11 = BitAnd((S.R11 * 2^(S.R5 % 0x20)), 0xFFFFFFFF)
        -- 0x00062f8c OR
        S.R30 = BitAnd(EsoDoom.BitOr(S.R30, S.R11), 0xFFFFFFFF)
        -- 0x00062f90 BEQ
        if S.R12 == S.R10 then S.pc = 0x63130 else S.pc = 0x62f94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f78] = 7

EsoDoom.AotBlocks[0x62f94] = function(S)
        -- 0x00062f94 SW
        S.mem[(S.R2 + (60))] = S.R8
        -- 0x00062f98 ADDI
        S.R7 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062f9c LW
        S.R11 = S.mem[(S.R29 + (0))] or 0
        -- 0x00062fa0 LW
        S.R10 = S.mem[(S.R29 + (4))] or 0
        -- 0x00062fa4 ADDI
        S.R8 = BitAnd((S.R7 + (1)), 0xFFFFFFFF)
        -- 0x00062fa8 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00062fac SLL
        S.R10 = BitAnd((S.R10 * 2^(S.R5 % 0x20)), 0xFFFFFFFF)
        -- 0x00062fb0 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00062fb4 SW
        S.mem[(S.R15 + (0))] = S.R11
        -- 0x00062fb8 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x00062fbc ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00062fc0 ADDI
        S.R7 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062fc4 BLT
        do local a = S.R8; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62f9c else S.pc = 0x62fc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f94] = 13

EsoDoom.AotBlocks[0x62f9c] = function(S)
        -- 0x00062f9c LW
        S.R11 = S.mem[(S.R29 + (0))] or 0
        -- 0x00062fa0 LW
        S.R10 = S.mem[(S.R29 + (4))] or 0
        -- 0x00062fa4 ADDI
        S.R8 = BitAnd((S.R7 + (1)), 0xFFFFFFFF)
        -- 0x00062fa8 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00062fac SLL
        S.R10 = BitAnd((S.R10 * 2^(S.R5 % 0x20)), 0xFFFFFFFF)
        -- 0x00062fb0 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00062fb4 SW
        S.mem[(S.R15 + (0))] = S.R11
        -- 0x00062fb8 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x00062fbc ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00062fc0 ADDI
        S.R7 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062fc4 BLT
        do local a = S.R8; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62f9c else S.pc = 0x62fc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f9c] = 11

EsoDoom.AotBlocks[0x62fc8] = function(S)
        -- 0x00062fc8 LW
        S.R8 = S.mem[(S.R2 + (60))] or 0
        -- 0x00062fcc ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062fd0 SUB
        S.R12 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00062fd4 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00062fd8 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00062fdc SRL
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R31, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00062fe0 SW
        S.mem[(S.R13 + (0))] = S.R31
        -- 0x00062fe4 JAL
        S.pc = 0x62d88
        return
end
EsoDoom.AotBlockInsnCounts[0x62fc8] = 8

EsoDoom.AotBlocks[0x62fd4] = function(S)
        -- 0x00062fd4 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00062fd8 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00062fdc SRL
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R31, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00062fe0 SW
        S.mem[(S.R13 + (0))] = S.R31
        -- 0x00062fe4 JAL
        S.pc = 0x62d88
        return
end
EsoDoom.AotBlockInsnCounts[0x62fd4] = 5

EsoDoom.AotBlocks[0x62fe8] = function(S)
        -- 0x00062fe8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00062fec ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062ff0 BEQ
        if S.R13 == S.R11 then S.pc = 0x631e8 else S.pc = 0x62ff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62fe8] = 3

EsoDoom.AotBlocks[0x62ff4] = function(S)
        -- 0x00062ff4 ADD
        S.R13 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00062ff8 SLTU
        S.R15 = (S.R13 < S.R15) and 1 or 0
        -- 0x00062ffc ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00063000 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00063004 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063008 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63170 else S.pc = 0x6300c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ff4] = 6

EsoDoom.AotBlocks[0x6300c] = function(S)
        -- 0x0006300c ADDI
        S.R28 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00063010 ADDI
        S.R14 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00063014 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063018 BEQ
        if S.R28 == S.R14 then S.pc = 0x62c8c else S.pc = 0x6301c end
        return
end
EsoDoom.AotBlockInsnCounts[0x6300c] = 4

EsoDoom.AotBlocks[0x6301c] = function(S)
        -- 0x0006301c JAL
        S.pc = 0x62e28
        return
end
EsoDoom.AotBlockInsnCounts[0x6301c] = 1

EsoDoom.AotBlocks[0x63020] = function(S)
        -- 0x00063020 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00063024 BEQ
        if S.R6 == S.R15 then S.pc = 0x63188 else S.pc = 0x63028 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63020] = 2

EsoDoom.AotBlocks[0x63028] = function(S)
        -- 0x00063028 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0006302c ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063030 BEQ
        if S.R6 == S.R15 then S.pc = 0x63178 else S.pc = 0x63034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63028] = 3

EsoDoom.AotBlocks[0x63034] = function(S)
        -- 0x00063034 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00063038 ADDI
        S.R14 = BitAnd((S.R0 + (2046)), 0xFFFFFFFF)
        -- 0x0006303c ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00063040 JAL
        S.pc = 0x62e54
        return
end
EsoDoom.AotBlockInsnCounts[0x63034] = 4

EsoDoom.AotBlocks[0x63044] = function(S)
        -- 0x00063044 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063048 JAL
        S.pc = 0x62cbc
        return
end
EsoDoom.AotBlockInsnCounts[0x63044] = 2

EsoDoom.AotBlocks[0x6304c] = function(S)
        -- 0x0006304c SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063050 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63094 else S.pc = 0x63054 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6304c] = 2

EsoDoom.AotBlocks[0x63054] = function(S)
        -- 0x00063054 LUI
        S.R13 = 0xff800000
        -- 0x00063058 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0006305c AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00063060 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063064 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063068 JAL
        S.pc = 0x62be8
        return
end
EsoDoom.AotBlockInsnCounts[0x63054] = 6

EsoDoom.AotBlocks[0x6306c] = function(S)
        -- 0x0006306c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063070 BNE
        if S.R13 ~= S.R0 then S.pc = 0x62e3c else S.pc = 0x63074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6306c] = 2

EsoDoom.AotBlocks[0x63074] = function(S)
        -- 0x00063074 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063078 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0006307c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63114 else S.pc = 0x63080 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63074] = 3

EsoDoom.AotBlocks[0x63078] = function(S)
        -- 0x00063078 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0006307c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63114 else S.pc = 0x63080 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63078] = 2

EsoDoom.AotBlocks[0x63080] = function(S)
        -- 0x00063080 LUI
        S.R13 = 0xff800000
        -- 0x00063084 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00063088 AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x0006308c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063090 JAL
        S.pc = 0x62be8
        return
end
EsoDoom.AotBlockInsnCounts[0x63080] = 5

EsoDoom.AotBlocks[0x63094] = function(S)
        -- 0x00063094 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00063098 SLLI
        S.R13 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x0006309c SLLI
        S.R15 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x000630a0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000630a4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x000630a8 JAL
        S.pc = 0x62b70
        return
end
EsoDoom.AotBlockInsnCounts[0x63094] = 6

EsoDoom.AotBlocks[0x630ac] = function(S)
        -- 0x000630ac BEQ
        if S.R16 == S.R0 then S.pc = 0x630cc else S.pc = 0x630b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x630ac] = 1

EsoDoom.AotBlocks[0x630b0] = function(S)
        -- 0x000630b0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000630b4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000630b8 JAL
        S.pc = 0x62e18
        return
end
EsoDoom.AotBlockInsnCounts[0x630b0] = 3

EsoDoom.AotBlocks[0x630bc] = function(S)
        -- 0x000630bc BNE
        if S.R16 ~= S.R0 then S.pc = 0x630cc else S.pc = 0x630c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x630bc] = 1

EsoDoom.AotBlocks[0x630c0] = function(S)
        -- 0x000630c0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000630c4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000630c8 JAL
        S.pc = 0x62cbc
        return
end
EsoDoom.AotBlockInsnCounts[0x630c0] = 3

EsoDoom.AotBlocks[0x630cc] = function(S)
        -- 0x000630cc ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000630d0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000630d4 JAL
        S.pc = 0x62cbc
        return
end
EsoDoom.AotBlockInsnCounts[0x630cc] = 3

EsoDoom.AotBlocks[0x630d8] = function(S)
        -- 0x000630d8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000630dc BEQ
        if S.R16 == S.R0 then S.pc = 0x62e84 else S.pc = 0x630e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x630d8] = 2

EsoDoom.AotBlocks[0x630e0] = function(S)
        -- 0x000630e0 ADDI
        S.R13 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000630e4 SLTU
        S.R15 = (S.R13 < S.R15) and 1 or 0
        -- 0x000630e8 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000630ec ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000630f0 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x000630f4 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62e8c else S.pc = 0x630f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x630e0] = 6

EsoDoom.AotBlocks[0x630f8] = function(S)
        -- 0x000630f8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x000630fc SLLI
        S.R10 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x00063100 SLLI
        S.R13 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x00063104 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00063108 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x7ff)
        -- 0x0006310c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x00063110 JAL
        S.pc = 0x62bfc
        return
end
EsoDoom.AotBlockInsnCounts[0x630f8] = 7

EsoDoom.AotBlocks[0x63114] = function(S)
        -- 0x00063114 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00063118 SLLI
        S.R14 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x0006311c SLLI
        S.R10 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x00063120 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00063124 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 12), 0xFFFFFFFF)
        -- 0x00063128 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006312c JAL
        S.pc = 0x62bfc
        return
end
EsoDoom.AotBlockInsnCounts[0x63114] = 7

EsoDoom.AotBlocks[0x63130] = function(S)
        -- 0x00063130 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063134 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063138 JAL
        S.pc = 0x62fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x63130] = 3

EsoDoom.AotBlocks[0x6313c] = function(S)
        -- 0x0006313c SLTIU
        S.R11 = (S.R11 < 0xfffffff8) and 1 or 0
        -- 0x00063140 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00063144 ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00063148 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x0006314c BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6333c else S.pc = 0x63150 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6313c] = 5

EsoDoom.AotBlocks[0x63150] = function(S)
        -- 0x00063150 BEQ
        if S.R13 == S.R0 then S.pc = 0x632fc else S.pc = 0x63154 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63150] = 1

EsoDoom.AotBlocks[0x63154] = function(S)
        -- 0x00063154 ADDI
        S.R14 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00063158 SLTU
        S.R15 = (S.R14 < S.R15) and 1 or 0
        -- 0x0006315c ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00063160 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00063164 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063168 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63304 else S.pc = 0x6316c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63154] = 6

EsoDoom.AotBlocks[0x63164] = function(S)
        -- 0x00063164 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063168 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63304 else S.pc = 0x6316c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63164] = 2

EsoDoom.AotBlocks[0x6316c] = function(S)
        -- 0x0006316c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063170 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063174 JAL
        S.pc = 0x630f8
        return
end
EsoDoom.AotBlockInsnCounts[0x6316c] = 3

EsoDoom.AotBlocks[0x63170] = function(S)
        -- 0x00063170 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063174 JAL
        S.pc = 0x630f8
        return
end
EsoDoom.AotBlockInsnCounts[0x63170] = 2

EsoDoom.AotBlocks[0x63178] = function(S)
        -- 0x00063178 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006317c ADDI
        S.R14 = BitAnd((S.R0 + (2046)), 0xFFFFFFFF)
        -- 0x00063180 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00063184 JAL
        S.pc = 0x62e80
        return
end
EsoDoom.AotBlockInsnCounts[0x63178] = 4

EsoDoom.AotBlocks[0x63188] = function(S)
        -- 0x00063188 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0006318c ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00063190 ADDI
        S.R14 = BitAnd((S.R0 + (2046)), 0xFFFFFFFF)
        -- 0x00063194 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00063198 BEQ
        if S.R16 == S.R0 then S.pc = 0x62e84 else S.pc = 0x6319c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63188] = 5

EsoDoom.AotBlocks[0x6319c] = function(S)
        -- 0x0006319c JAL
        S.pc = 0x630e0
        return
end
EsoDoom.AotBlockInsnCounts[0x6319c] = 1

EsoDoom.AotBlocks[0x631a0] = function(S)
        -- 0x000631a0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000631a4 JAL
        S.pc = 0x630f8
        return
end
EsoDoom.AotBlockInsnCounts[0x631a0] = 2

EsoDoom.AotBlocks[0x631a8] = function(S)
        -- 0x000631a8 BEQ
        if S.R16 == S.R0 then S.pc = 0x62e18 else S.pc = 0x631ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x631a8] = 1

EsoDoom.AotBlocks[0x631ac] = function(S)
        -- 0x000631ac ADDI
        S.R14 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000631b0 SLTU
        S.R15 = (S.R14 < S.R15) and 1 or 0
        -- 0x000631b4 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000631b8 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000631bc JAL
        S.pc = 0x62e18
        return
end
EsoDoom.AotBlockInsnCounts[0x631ac] = 5

EsoDoom.AotBlocks[0x631c0] = function(S)
        -- 0x000631c0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x000631c4 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000631c8 BEQ
        if S.R14 == S.R13 then S.pc = 0x62e18 else S.pc = 0x631cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x631c0] = 3

EsoDoom.AotBlocks[0x631cc] = function(S)
        -- 0x000631cc ADD
        S.R14 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000631d0 SLTU
        S.R15 = (S.R14 < S.R15) and 1 or 0
        -- 0x000631d4 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000631d8 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000631dc JAL
        S.pc = 0x62e18
        return
end
EsoDoom.AotBlockInsnCounts[0x631cc] = 5

EsoDoom.AotBlocks[0x631e0] = function(S)
        -- 0x000631e0 BNE
        if S.R16 ~= S.R0 then S.pc = 0x62e18 else S.pc = 0x631e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x631e0] = 1

EsoDoom.AotBlocks[0x631e4] = function(S)
        -- 0x000631e4 JAL
        S.pc = 0x631ac
        return
end
EsoDoom.AotBlockInsnCounts[0x631e4] = 1

EsoDoom.AotBlocks[0x631e8] = function(S)
        -- 0x000631e8 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x000631ec BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6300c else S.pc = 0x631f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x631e8] = 2

EsoDoom.AotBlocks[0x631f0] = function(S)
        -- 0x000631f0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000631f4 JAL
        S.pc = 0x630f8
        return
end
EsoDoom.AotBlockInsnCounts[0x631f0] = 2

EsoDoom.AotBlocks[0x631f8] = function(S)
        -- 0x000631f8 BNE
        if S.R16 ~= S.R0 then S.pc = 0x632a4 else S.pc = 0x631fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x631f8] = 1

EsoDoom.AotBlocks[0x631fc] = function(S)
        -- 0x000631fc SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00063200 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6321c else S.pc = 0x63204 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x631fc] = 2

EsoDoom.AotBlocks[0x63204] = function(S)
        -- 0x00063204 BEQ
        if S.R13 == S.R0 then S.pc = 0x632fc else S.pc = 0x63208 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63204] = 1

EsoDoom.AotBlocks[0x63208] = function(S)
        -- 0x00063208 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0006320c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6316c else S.pc = 0x63210 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63208] = 2

EsoDoom.AotBlocks[0x63210] = function(S)
        -- 0x00063210 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063214 ADDI
        S.R11 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00063218 JAL
        S.pc = 0x62e28
        return
end
EsoDoom.AotBlockInsnCounts[0x63210] = 3

EsoDoom.AotBlocks[0x6321c] = function(S)
        -- 0x0006321c BNE
        if S.R13 ~= S.R0 then S.pc = 0x62e18 else S.pc = 0x63220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6321c] = 1

EsoDoom.AotBlocks[0x63220] = function(S)
        -- 0x00063220 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063224 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x62cbc else S.pc = 0x63228 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63220] = 2

EsoDoom.AotBlocks[0x63228] = function(S)
        -- 0x00063228 LUI
        S.R13 = 0xff800000
        -- 0x0006322c ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00063230 AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00063234 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063238 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0006323c JAL
        S.pc = 0x62be8
        return
end
EsoDoom.AotBlockInsnCounts[0x63228] = 6

EsoDoom.AotBlocks[0x63240] = function(S)
        -- 0x00063240 ANDI
        S.R17 = EsoDoom.BitAnd(S.R11, 0xf)
        -- 0x00063244 ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00063248 BEQ
        if S.R17 == S.R10 then S.pc = 0x63364 else S.pc = 0x6324c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63240] = 3

EsoDoom.AotBlocks[0x6324c] = function(S)
        -- 0x0006324c SLTIU
        S.R11 = (S.R11 < 0xfffffffc) and 1 or 0
        -- 0x00063250 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00063254 ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00063258 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x0006325c BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63344 else S.pc = 0x63260 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6324c] = 5

EsoDoom.AotBlocks[0x63254] = function(S)
        -- 0x00063254 ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00063258 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x0006325c BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63344 else S.pc = 0x63260 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63254] = 3

EsoDoom.AotBlocks[0x63260] = function(S)
        -- 0x00063260 BEQ
        if S.R13 == S.R0 then S.pc = 0x63220 else S.pc = 0x63264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63260] = 1

EsoDoom.AotBlocks[0x63264] = function(S)
        -- 0x00063264 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00063268 BEQ
        if S.R14 == S.R10 then S.pc = 0x62e18 else S.pc = 0x6326c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63264] = 2

EsoDoom.AotBlocks[0x6326c] = function(S)
        -- 0x0006326c ADDI
        S.R14 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00063270 SLTU
        S.R15 = (S.R14 < S.R15) and 1 or 0
        -- 0x00063274 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00063278 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0006327c JAL
        S.pc = 0x62e18
        return
end
EsoDoom.AotBlockInsnCounts[0x6326c] = 5

EsoDoom.AotBlocks[0x63280] = function(S)
        -- 0x00063280 BEQ
        if S.R16 == S.R0 then S.pc = 0x6313c else S.pc = 0x63284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63280] = 1

EsoDoom.AotBlocks[0x63284] = function(S)
        -- 0x00063284 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00063288 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6321c else S.pc = 0x6328c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63284] = 2

EsoDoom.AotBlocks[0x6328c] = function(S)
        -- 0x0006328c SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063290 BEQ
        if S.R13 == S.R0 then S.pc = 0x632c0 else S.pc = 0x63294 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6328c] = 2

EsoDoom.AotBlocks[0x63294] = function(S)
        -- 0x00063294 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00063298 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62e28 else S.pc = 0x6329c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63294] = 2

EsoDoom.AotBlocks[0x6329c] = function(S)
        -- 0x0006329c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000632a0 JAL
        S.pc = 0x630f8
        return
end
EsoDoom.AotBlockInsnCounts[0x6329c] = 2

EsoDoom.AotBlocks[0x632a4] = function(S)
        -- 0x000632a4 SLTIU
        S.R11 = (S.R11 < 0xfffffff8) and 1 or 0
        -- 0x000632a8 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x000632ac ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x000632b0 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x000632b4 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6333c else S.pc = 0x632b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x632a4] = 5

EsoDoom.AotBlocks[0x632b8] = function(S)
        -- 0x000632b8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x63154 else S.pc = 0x632bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x632b8] = 1

EsoDoom.AotBlocks[0x632bc] = function(S)
        -- 0x000632bc SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x000632c0 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x632dc else S.pc = 0x632c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x632bc] = 2

EsoDoom.AotBlocks[0x632c0] = function(S)
        -- 0x000632c0 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x632dc else S.pc = 0x632c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x632c0] = 1

EsoDoom.AotBlocks[0x632c4] = function(S)
        -- 0x000632c4 LUI
        S.R13 = 0xff800000
        -- 0x000632c8 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000632cc AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x000632d0 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000632d4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000632d8 JAL
        S.pc = 0x62be8
        return
end
EsoDoom.AotBlockInsnCounts[0x632c4] = 6

EsoDoom.AotBlocks[0x632dc] = function(S)
        -- 0x000632dc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x000632e0 SLLI
        S.R14 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x000632e4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x000632e8 SLLI
        S.R15 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x000632ec SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x000632f0 ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000632f4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000632f8 JAL
        S.pc = 0x62cd8
        return
end
EsoDoom.AotBlockInsnCounts[0x632dc] = 8

EsoDoom.AotBlocks[0x632fc] = function(S)
        -- 0x000632fc SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063300 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6331c else S.pc = 0x63304 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x632fc] = 2

EsoDoom.AotBlocks[0x63304] = function(S)
        -- 0x00063304 LUI
        S.R13 = 0xff800000
        -- 0x00063308 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0006330c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063310 AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00063314 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00063318 JAL
        S.pc = 0x62be8
        return
end
EsoDoom.AotBlockInsnCounts[0x63304] = 6

EsoDoom.AotBlocks[0x6331c] = function(S)
        -- 0x0006331c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00063320 SLLI
        S.R14 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x00063324 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00063328 SLLI
        S.R15 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x0006332c SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x00063330 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063334 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063338 JAL
        S.pc = 0x62cd8
        return
end
EsoDoom.AotBlockInsnCounts[0x6331c] = 8

EsoDoom.AotBlocks[0x6333c] = function(S)
        -- 0x0006333c BNE
        if S.R13 ~= S.R0 then S.pc = 0x631ac else S.pc = 0x63340 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6333c] = 1

EsoDoom.AotBlocks[0x63340] = function(S)
        -- 0x00063340 JAL
        S.pc = 0x63220
        return
end
EsoDoom.AotBlockInsnCounts[0x63340] = 1

EsoDoom.AotBlocks[0x63344] = function(S)
        -- 0x00063344 BEQ
        if S.R13 == S.R0 then S.pc = 0x632fc else S.pc = 0x63348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63344] = 1

EsoDoom.AotBlocks[0x63348] = function(S)
        -- 0x00063348 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x0006334c BEQ
        if S.R14 == S.R10 then S.pc = 0x63164 else S.pc = 0x63350 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63348] = 2

EsoDoom.AotBlocks[0x63350] = function(S)
        -- 0x00063350 ADDI
        S.R14 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00063354 SLTU
        S.R15 = (S.R14 < S.R15) and 1 or 0
        -- 0x00063358 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0006335c ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00063360 JAL
        S.pc = 0x63164
        return
end
EsoDoom.AotBlockInsnCounts[0x63350] = 5

EsoDoom.AotBlocks[0x63364] = function(S)
        -- 0x00063364 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00063368 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6337c else S.pc = 0x6336c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63364] = 2

EsoDoom.AotBlocks[0x6336c] = function(S)
        -- 0x0006336c BEQ
        if S.R13 == S.R0 then S.pc = 0x63220 else S.pc = 0x63370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6336c] = 1

EsoDoom.AotBlocks[0x63370] = function(S)
        -- 0x00063370 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00063374 BNE
        if S.R14 ~= S.R17 then S.pc = 0x6326c else S.pc = 0x63378 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63370] = 2

EsoDoom.AotBlocks[0x63378] = function(S)
        -- 0x00063378 JAL
        S.pc = 0x62e18
        return
end
EsoDoom.AotBlockInsnCounts[0x63378] = 1

EsoDoom.AotBlocks[0x6337c] = function(S)
        -- 0x0006337c BEQ
        if S.R13 == S.R0 then S.pc = 0x632fc else S.pc = 0x63380 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6337c] = 1

EsoDoom.AotBlocks[0x63380] = function(S)
        -- 0x00063380 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00063384 BNE
        if S.R14 ~= S.R17 then S.pc = 0x63350 else S.pc = 0x63388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63380] = 2

EsoDoom.AotBlocks[0x63388] = function(S)
        -- 0x00063388 JAL
        S.pc = 0x63164
        return
end
EsoDoom.AotBlockInsnCounts[0x63388] = 1

EsoDoom.AotBlocks[0x6338c] = function(S)
        -- 0x0006338c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00063390 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063394 ANDI
        S.R13 = EsoDoom.BitAnd(S.R11, 0x1)
        -- 0x00063398 BEQ
        if S.R13 == S.R0 then S.pc = 0x633a0 else S.pc = 0x6339c end
        return
end
EsoDoom.AotBlockInsnCounts[0x6338c] = 4

EsoDoom.AotBlocks[0x63394] = function(S)
        -- 0x00063394 ANDI
        S.R13 = EsoDoom.BitAnd(S.R11, 0x1)
        -- 0x00063398 BEQ
        if S.R13 == S.R0 then S.pc = 0x633a0 else S.pc = 0x6339c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63394] = 2

EsoDoom.AotBlocks[0x6339c] = function(S)
        -- 0x0006339c ADD
        S.R10 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000633a0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x000633a4 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000633a8 BNE
        if S.R11 ~= S.R0 then S.pc = 0x63394 else S.pc = 0x633ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x6339c] = 4

EsoDoom.AotBlocks[0x633a0] = function(S)
        -- 0x000633a0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x000633a4 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000633a8 BNE
        if S.R11 ~= S.R0 then S.pc = 0x63394 else S.pc = 0x633ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x633a0] = 3

EsoDoom.AotBlocks[0x633ac] = function(S)
        -- 0x000633ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x633ac] = 1

EsoDoom.AotBlocks[0x633b0] = function(S)
        -- 0x000633b0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000633b4 ADDI
        S.R5 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000633b8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000633bc ADDI
        S.R7 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000633c0 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000633c4 ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000633c8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000633cc ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000633d0 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000633d4 ADD
        S.R17 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x000633d8 ANDI
        S.R29 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000633dc ADD
        S.R30 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x000633e0 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x000633e4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x000633e8 SLTU
        S.R31 = (S.R17 < S.R16) and 1 or 0
        -- 0x000633ec SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000633f0 BEQ
        if S.R29 == S.R0 then S.pc = 0x633fc else S.pc = 0x633f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x633b0] = 17

EsoDoom.AotBlocks[0x633d4] = function(S)
        -- 0x000633d4 ADD
        S.R17 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x000633d8 ANDI
        S.R29 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000633dc ADD
        S.R30 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x000633e0 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x000633e4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x000633e8 SLTU
        S.R31 = (S.R17 < S.R16) and 1 or 0
        -- 0x000633ec SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000633f0 BEQ
        if S.R29 == S.R0 then S.pc = 0x633fc else S.pc = 0x633f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x633d4] = 8

EsoDoom.AotBlocks[0x633f4] = function(S)
        -- 0x000633f4 ADDI
        S.R16 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000633f8 ADD
        S.R6 = BitAnd((S.R31 + S.R30), 0xFFFFFFFF)
        -- 0x000633fc SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00063400 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R28), 0xFFFFFFFF)
        -- 0x00063404 BNE
        if S.R14 ~= S.R0 then S.pc = 0x633d4 else S.pc = 0x63408 end
        return
end
EsoDoom.AotBlockInsnCounts[0x633f4] = 5

EsoDoom.AotBlocks[0x633fc] = function(S)
        -- 0x000633fc SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00063400 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R28), 0xFFFFFFFF)
        -- 0x00063404 BNE
        if S.R14 ~= S.R0 then S.pc = 0x633d4 else S.pc = 0x63408 end
        return
end
EsoDoom.AotBlockInsnCounts[0x633fc] = 3

EsoDoom.AotBlocks[0x63408] = function(S)
        -- 0x00063408 BEQ
        if S.R11 == S.R0 then S.pc = 0x63418 else S.pc = 0x6340c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63408] = 1

EsoDoom.AotBlocks[0x6340c] = function(S)
        -- 0x0006340c ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00063410 JAL
        S.R1 = 0x63414
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x6340c] = 2

EsoDoom.AotBlocks[0x63414] = function(S)
        -- 0x00063414 ADD
        S.R6 = BitAnd((S.R10 + S.R6), 0xFFFFFFFF)
        -- 0x00063418 BEQ
        if S.R5 == S.R0 then S.pc = 0x6342c else S.pc = 0x6341c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63414] = 2

EsoDoom.AotBlocks[0x63418] = function(S)
        -- 0x00063418 BEQ
        if S.R5 == S.R0 then S.pc = 0x6342c else S.pc = 0x6341c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63418] = 1

EsoDoom.AotBlocks[0x6341c] = function(S)
        -- 0x0006341c ADDI
        S.R10 = BitAnd((S.R7 + (0)), 0xFFFFFFFF)
        -- 0x00063420 ADDI
        S.R11 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x00063424 JAL
        S.R1 = 0x63428
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x6341c] = 3

EsoDoom.AotBlocks[0x63428] = function(S)
        -- 0x00063428 ADD
        S.R6 = BitAnd((S.R10 + S.R6), 0xFFFFFFFF)
        -- 0x0006342c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063430 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00063434 ADDI
        S.R11 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00063438 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0006343c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63428] = 6

EsoDoom.AotBlocks[0x6342c] = function(S)
        -- 0x0006342c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063430 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00063434 ADDI
        S.R11 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00063438 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0006343c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6342c] = 5

EsoDoom.AotBlocks[0x63440] = function(S)
        -- 0x00063440 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x634a0 else S.pc = 0x63444 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63440] = 1

EsoDoom.AotBlocks[0x63444] = function(S)
        -- 0x00063444 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x634b0 else S.pc = 0x63448 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63444] = 1

EsoDoom.AotBlocks[0x63448] = function(S)
        -- 0x00063448 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0006344c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00063450 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063454 BEQ
        if S.R12 == S.R0 then S.pc = 0x6348c else S.pc = 0x63458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63448] = 4

EsoDoom.AotBlocks[0x63458] = function(S)
        -- 0x00063458 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0006345c BGEU
        if S.R12 >= S.R11 then S.pc = 0x63470 else S.pc = 0x63460 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63458] = 2

EsoDoom.AotBlocks[0x63460] = function(S)
        -- 0x00063460 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63470 else S.pc = 0x63464 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63460] = 1

EsoDoom.AotBlocks[0x63464] = function(S)
        -- 0x00063464 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00063468 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0006346c BLTU
        if S.R12 < S.R11 then S.pc = 0x63460 else S.pc = 0x63470 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63464] = 3

EsoDoom.AotBlocks[0x63470] = function(S)
        -- 0x00063470 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063474 BLTU
        if S.R11 < S.R12 then S.pc = 0x63480 else S.pc = 0x63478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63470] = 2

EsoDoom.AotBlocks[0x63474] = function(S)
        -- 0x00063474 BLTU
        if S.R11 < S.R12 then S.pc = 0x63480 else S.pc = 0x63478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63474] = 1

EsoDoom.AotBlocks[0x63478] = function(S)
        -- 0x00063478 SUB
        S.R11 = BitAnd((S.R11 - S.R12), 0xFFFFFFFF)
        -- 0x0006347c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00063480 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00063484 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x00063488 BNE
        if S.R13 ~= S.R0 then S.pc = 0x63474 else S.pc = 0x6348c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63478] = 5

EsoDoom.AotBlocks[0x63480] = function(S)
        -- 0x00063480 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00063484 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x00063488 BNE
        if S.R13 ~= S.R0 then S.pc = 0x63474 else S.pc = 0x6348c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63480] = 3

EsoDoom.AotBlocks[0x6348c] = function(S)
        -- 0x0006348c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6348c] = 1

EsoDoom.AotBlocks[0x63490] = function(S)
        -- 0x00063490 ADDI
        S.R5 = BitAnd((S.R1 + (0)), 0xFFFFFFFF)
        -- 0x00063494 JAL
        S.R1 = 0x63498
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x63490] = 2

EsoDoom.AotBlocks[0x63498] = function(S)
        -- 0x00063498 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0006349c JALR
        do local t = S.R5 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63498] = 2

EsoDoom.AotBlocks[0x634a0] = function(S)
        -- 0x000634a0 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000634a4 BLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x634b4 else S.pc = 0x634a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x634a0] = 2

EsoDoom.AotBlocks[0x634a8] = function(S)
        -- 0x000634a8 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x000634ac JAL
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x634a8] = 2

EsoDoom.AotBlocks[0x634b0] = function(S)
        -- 0x000634b0 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x000634b4 ADDI
        S.R5 = BitAnd((S.R1 + (0)), 0xFFFFFFFF)
        -- 0x000634b8 JAL
        S.R1 = 0x634bc
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x634b0] = 3

EsoDoom.AotBlocks[0x634b4] = function(S)
        -- 0x000634b4 ADDI
        S.R5 = BitAnd((S.R1 + (0)), 0xFFFFFFFF)
        -- 0x000634b8 JAL
        S.R1 = 0x634bc
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x634b4] = 2

EsoDoom.AotBlocks[0x634bc] = function(S)
        -- 0x000634bc SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000634c0 JALR
        do local t = S.R5 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x634bc] = 2

EsoDoom.AotBlocks[0x634c4] = function(S)
        -- 0x000634c4 ADDI
        S.R5 = BitAnd((S.R1 + (0)), 0xFFFFFFFF)
        -- 0x000634c8 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x634dc else S.pc = 0x634cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x634c4] = 2

EsoDoom.AotBlocks[0x634cc] = function(S)
        -- 0x000634cc BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x634e4 else S.pc = 0x634d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x634cc] = 1

EsoDoom.AotBlocks[0x634d0] = function(S)
        -- 0x000634d0 JAL
        S.R1 = 0x634d4
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x634d0] = 1

EsoDoom.AotBlocks[0x634d4] = function(S)
        -- 0x000634d4 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000634d8 JALR
        do local t = S.R5 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x634d4] = 2

EsoDoom.AotBlocks[0x634dc] = function(S)
        -- 0x000634dc SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x000634e0 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x634d0 else S.pc = 0x634e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x634dc] = 2

EsoDoom.AotBlocks[0x634e4] = function(S)
        -- 0x000634e4 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000634e8 JAL
        S.R1 = 0x634ec
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x634e4] = 2

EsoDoom.AotBlocks[0x634ec] = function(S)
        -- 0x000634ec SUB
        S.R10 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x000634f0 JALR
        do local t = S.R5 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x634ec] = 2

EsoDoom.AotBlocks[0x634f4] = function(S)
        -- 0x000634f4 LUI
        S.R15 = 0x10000
        -- 0x000634f8 BGEU
        if S.R10 >= S.R15 then S.pc = 0x6352c else S.pc = 0x634fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x634f4] = 2

EsoDoom.AotBlocks[0x634fc] = function(S)
        -- 0x000634fc SLTIU
        S.R15 = (S.R10 < 0x100) and 1 or 0
        -- 0x00063500 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x00063504 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00063508 ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0006350c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00063510 SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00063514 AUIPC
        S.R15 = 0x483514
        -- 0x00063518 ADDI
        S.R15 = BitAnd((S.R15 + (1920)), 0xFFFFFFFF)
        -- 0x0006351c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00063520 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00063524 SUB
        S.R10 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00063528 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x634fc] = 12

EsoDoom.AotBlocks[0x6352c] = function(S)
        -- 0x0006352c LUI
        S.R15 = 0x1000000
        -- 0x00063530 BGEU
        if S.R10 >= S.R15 then S.pc = 0x63558 else S.pc = 0x63534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6352c] = 2

EsoDoom.AotBlocks[0x63534] = function(S)
        -- 0x00063534 ADDI
        S.R14 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00063538 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0006353c SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00063540 AUIPC
        S.R15 = 0x483540
        -- 0x00063544 ADDI
        S.R15 = BitAnd((S.R15 + (1876)), 0xFFFFFFFF)
        -- 0x00063548 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0006354c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00063550 SUB
        S.R10 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00063554 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63534] = 9

EsoDoom.AotBlocks[0x63558] = function(S)
        -- 0x00063558 ADDI
        S.R15 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0006355c SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00063560 AUIPC
        S.R15 = 0x483560
        -- 0x00063564 ADDI
        S.R15 = BitAnd((S.R15 + (1844)), 0xFFFFFFFF)
        -- 0x00063568 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0006356c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00063570 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00063574 SUB
        S.R10 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00063578 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63558] = 9

EsoDoom.AotBlocks[0x6357c] = function(S)
        -- 0x0006357c ADDI
        S.R17 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x00063580 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63584
        return
end
EsoDoom.AotBlockInsnCounts[0x6357c] = 2

EsoDoom.AotBlocks[0x63584] = function(S)
        -- 0x00063584 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6358c else S.pc = 0x63588 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63584] = 1

EsoDoom.AotBlocks[0x63588] = function(S)
        -- 0x00063588 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63588] = 1

EsoDoom.AotBlocks[0x6358c] = function(S)
        -- 0x0006358c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00063590 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00063594 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00063598 JAL
        S.R1 = 0x6359c
        S.pc = 0x54660
        return
end
EsoDoom.AotBlockInsnCounts[0x6358c] = 4

EsoDoom.AotBlocks[0x6359c] = function(S)
        -- 0x0006359c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000635a0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000635a4 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000635a8 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000635ac ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000635b0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000635b4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000635b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6359c] = 8

EsoDoom.AotBlocks[0x635bc] = function(S)
        -- 0x000635bc ADDI
        S.R17 = BitAnd((S.R0 + (93)), 0xFFFFFFFF)
        -- 0x000635c0 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x635c4
        return
end
EsoDoom.AotBlockInsnCounts[0x635bc] = 2

EsoDoom.AotBlocks[0x635c4] = function(S)
        -- 0x000635c4 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x635cc else S.pc = 0x635c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x635c4] = 1

EsoDoom.AotBlocks[0x635c8] = function(S)
        -- 0x000635c8 JAL
        S.pc = 0x635c8
        return
end
EsoDoom.AotBlockInsnCounts[0x635c8] = 1

EsoDoom.AotBlocks[0x635cc] = function(S)
        -- 0x000635cc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000635d0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000635d4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000635d8 JAL
        S.R1 = 0x635dc
        S.pc = 0x54660
        return
end
EsoDoom.AotBlockInsnCounts[0x635cc] = 4

EsoDoom.AotBlocks[0x635dc] = function(S)
        -- 0x000635dc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000635e0 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000635e4 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000635e8 JAL
        S.pc = 0x635e8
        return
end
EsoDoom.AotBlockInsnCounts[0x635dc] = 4

EsoDoom.AotBlocks[0x635e8] = function(S)
        -- 0x000635e8 JAL
        S.pc = 0x635e8
        return
end
EsoDoom.AotBlockInsnCounts[0x635e8] = 1

EsoDoom.AotBlocks[0x635ec] = function(S)
        -- 0x000635ec ADDI
        S.R2 = BitAnd((S.R2 + (-160)), 0xFFFFFFFF)
        -- 0x000635f0 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000635f4 SW
        S.mem[(S.R2 + (156))] = S.R1
        -- 0x000635f8 SW
        S.mem[(S.R2 + (152))] = S.R8
        -- 0x000635fc ADDI
        S.R17 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00063600 ADDI
        S.R11 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00063604 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63608
        return
end
EsoDoom.AotBlockInsnCounts[0x635ec] = 7

EsoDoom.AotBlocks[0x63608] = function(S)
        -- 0x00063608 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006360c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63630 else S.pc = 0x63610 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63608] = 2

EsoDoom.AotBlocks[0x63610] = function(S)
        -- 0x00063610 ADDI
        S.R11 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00063614 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00063618 JAL
        S.R1 = 0x6361c
        S.pc = 0x6392c
        return
end
EsoDoom.AotBlockInsnCounts[0x63610] = 3

EsoDoom.AotBlocks[0x6361c] = function(S)
        -- 0x0006361c LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x00063620 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00063624 LW
        S.R8 = S.mem[(S.R2 + (152))] or 0
        -- 0x00063628 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0006362c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6361c] = 5

EsoDoom.AotBlocks[0x63630] = function(S)
        -- 0x00063630 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00063634 SUB
        S.R8 = BitAnd((S.R0 - S.R8), 0xFFFFFFFF)
        -- 0x00063638 JAL
        S.R1 = 0x6363c
        S.pc = 0x54660
        return
end
EsoDoom.AotBlockInsnCounts[0x63630] = 3

EsoDoom.AotBlocks[0x6363c] = function(S)
        -- 0x0006363c SW
        S.mem[(S.R10 + (0))] = S.R8
        -- 0x00063640 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063644 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063648 JAL
        S.pc = 0x63610
        return
end
EsoDoom.AotBlockInsnCounts[0x6363c] = 4

EsoDoom.AotBlocks[0x6364c] = function(S)
        -- 0x0006364c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063650 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6364c] = 2

EsoDoom.AotBlocks[0x63654] = function(S)
        -- 0x00063654 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00063658 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0006365c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00063660 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00063664 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00063668 ADDI
        S.R17 = BitAnd((S.R0 + (403)), 0xFFFFFFFF)
        -- 0x0006366c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063670 ADDI
        S.R11 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00063674 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63678
        return
end
EsoDoom.AotBlockInsnCounts[0x63654] = 9

EsoDoom.AotBlocks[0x63678] = function(S)
        -- 0x00063678 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006367c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x636b8 else S.pc = 0x63680 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63678] = 2

EsoDoom.AotBlocks[0x63680] = function(S)
        -- 0x00063680 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00063684 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00063688 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x0006368c SW
        S.mem[(S.R9 + (0))] = S.R14
        -- 0x00063690 SW
        S.mem[(S.R9 + (4))] = S.R15
        -- 0x00063694 ADDI
        S.R11 = BitAnd((S.R0 + (1000)), 0xFFFFFFFF)
        -- 0x00063698 JAL
        S.R1 = 0x6369c
        S.pc = 0x63440
        return
end
EsoDoom.AotBlockInsnCounts[0x63680] = 7

EsoDoom.AotBlocks[0x6369c] = function(S)
        -- 0x0006369c SW
        S.mem[(S.R9 + (8))] = S.R10
        -- 0x000636a0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000636a4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000636a8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000636ac LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000636b0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000636b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6369c] = 7

EsoDoom.AotBlocks[0x636b8] = function(S)
        -- 0x000636b8 SUB
        S.R8 = BitAnd((S.R0 - S.R8), 0xFFFFFFFF)
        -- 0x000636bc JAL
        S.R1 = 0x636c0
        S.pc = 0x54660
        return
end
EsoDoom.AotBlockInsnCounts[0x636b8] = 2

EsoDoom.AotBlocks[0x636c0] = function(S)
        -- 0x000636c0 SW
        S.mem[(S.R10 + (0))] = S.R8
        -- 0x000636c4 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000636c8 JAL
        S.pc = 0x63680
        return
end
EsoDoom.AotBlockInsnCounts[0x636c0] = 3

EsoDoom.AotBlocks[0x636cc] = function(S)
        -- 0x000636cc ADDI
        S.R2 = BitAnd((S.R2 + (-112)), 0xFFFFFFFF)
        -- 0x000636d0 ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x000636d4 SW
        S.mem[(S.R2 + (108))] = S.R1
        -- 0x000636d8 JAL
        S.R1 = 0x636dc
        S.pc = 0x635ec
        return
end
EsoDoom.AotBlockInsnCounts[0x636cc] = 4

EsoDoom.AotBlocks[0x636dc] = function(S)
        -- 0x000636dc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000636e0 BEQ
        if S.R10 == S.R15 then S.pc = 0x636fc else S.pc = 0x636e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x636dc] = 2

EsoDoom.AotBlocks[0x636e4] = function(S)
        -- 0x000636e4 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000636e8 LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x000636ec SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 13), 0xFFFFFFFF)
        -- 0x000636f0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x000636f4 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x000636f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x636e4] = 6

EsoDoom.AotBlocks[0x636fc] = function(S)
        -- 0x000636fc LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x00063700 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063704 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x00063708 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x636fc] = 4

EsoDoom.AotBlocks[0x6370c] = function(S)
        -- 0x0006370c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00063710 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00063714 JAL
        S.R1 = 0x63718
        S.pc = 0x54660
        return
end
EsoDoom.AotBlockInsnCounts[0x6370c] = 3

EsoDoom.AotBlocks[0x63718] = function(S)
        -- 0x00063718 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0006371c ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00063720 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00063724 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063728 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0006372c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63718] = 6

EsoDoom.AotBlocks[0x63730] = function(S)
        -- 0x00063730 ADDI
        S.R17 = BitAnd((S.R0 + (1025)), 0xFFFFFFFF)
        -- 0x00063734 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63738
        return
end
EsoDoom.AotBlockInsnCounts[0x63730] = 2

EsoDoom.AotBlocks[0x63738] = function(S)
        -- 0x00063738 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63740 else S.pc = 0x6373c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63738] = 1

EsoDoom.AotBlocks[0x6373c] = function(S)
        -- 0x0006373c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6373c] = 1

EsoDoom.AotBlocks[0x63740] = function(S)
        -- 0x00063740 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00063744 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00063748 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0006374c JAL
        S.R1 = 0x63750
        S.pc = 0x54660
        return
end
EsoDoom.AotBlockInsnCounts[0x63740] = 4

EsoDoom.AotBlocks[0x63750] = function(S)
        -- 0x00063750 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063754 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00063758 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0006375c SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00063760 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063764 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00063768 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0006376c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63750] = 8

EsoDoom.AotBlocks[0x63770] = function(S)
        -- 0x00063770 ADDI
        S.R17 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x00063774 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63778
        return
end
EsoDoom.AotBlockInsnCounts[0x63770] = 2

EsoDoom.AotBlocks[0x63778] = function(S)
        -- 0x00063778 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63780 else S.pc = 0x6377c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63778] = 1

EsoDoom.AotBlocks[0x6377c] = function(S)
        -- 0x0006377c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6377c] = 1

EsoDoom.AotBlocks[0x63780] = function(S)
        -- 0x00063780 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00063784 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00063788 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0006378c JAL
        S.R1 = 0x63790
        S.pc = 0x54660
        return
end
EsoDoom.AotBlockInsnCounts[0x63780] = 4

EsoDoom.AotBlocks[0x63790] = function(S)
        -- 0x00063790 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063794 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00063798 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0006379c SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000637a0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000637a4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000637a8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000637ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63790] = 8

EsoDoom.AotBlocks[0x637b0] = function(S)
        -- 0x000637b0 ADDI
        S.R17 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x000637b4 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x637b8
        return
end
EsoDoom.AotBlockInsnCounts[0x637b0] = 2

EsoDoom.AotBlocks[0x637b8] = function(S)
        -- 0x000637b8 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x637c0 else S.pc = 0x637bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x637b8] = 1

EsoDoom.AotBlocks[0x637bc] = function(S)
        -- 0x000637bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x637bc] = 1

EsoDoom.AotBlocks[0x637c0] = function(S)
        -- 0x000637c0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000637c4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000637c8 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000637cc JAL
        S.R1 = 0x637d0
        S.pc = 0x54660
        return
end
EsoDoom.AotBlockInsnCounts[0x637c0] = 4

EsoDoom.AotBlocks[0x637d0] = function(S)
        -- 0x000637d0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000637d4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000637d8 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000637dc SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000637e0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000637e4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000637e8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000637ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x637d0] = 8

EsoDoom.AotBlocks[0x637f0] = function(S)
        -- 0x000637f0 ADDI
        S.R17 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x000637f4 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x637f8
        return
end
EsoDoom.AotBlockInsnCounts[0x637f0] = 2

EsoDoom.AotBlocks[0x637f8] = function(S)
        -- 0x000637f8 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63800 else S.pc = 0x637fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x637f8] = 1

EsoDoom.AotBlocks[0x637fc] = function(S)
        -- 0x000637fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x637fc] = 1

EsoDoom.AotBlocks[0x63800] = function(S)
        -- 0x00063800 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00063804 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00063808 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0006380c JAL
        S.R1 = 0x63810
        S.pc = 0x54660
        return
end
EsoDoom.AotBlockInsnCounts[0x63800] = 4

EsoDoom.AotBlocks[0x63810] = function(S)
        -- 0x00063810 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063814 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00063818 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0006381c SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00063820 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063824 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00063828 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0006382c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63810] = 8

EsoDoom.AotBlocks[0x63830] = function(S)
        -- 0x00063830 ADDI
        S.R13 = BitAnd((S.R3 + (812)), 0xFFFFFFFF)
        -- 0x00063834 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x00063838 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0006383c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00063840 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00063844 BNE
        if S.R15 ~= S.R0 then S.pc = 0x63864 else S.pc = 0x63848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63830] = 6

EsoDoom.AotBlocks[0x63848] = function(S)
        -- 0x00063848 ADDI
        S.R17 = BitAnd((S.R0 + (214)), 0xFFFFFFFF)
        -- 0x0006384c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063850 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63854
        return
end
EsoDoom.AotBlockInsnCounts[0x63848] = 3

EsoDoom.AotBlocks[0x63854] = function(S)
        -- 0x00063854 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063858 BEQ
        if S.R10 == S.R15 then S.pc = 0x63890 else S.pc = 0x6385c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63854] = 2

EsoDoom.AotBlocks[0x6385c] = function(S)
        -- 0x0006385c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00063860 SW
        S.mem[(S.R13 + (0))] = S.R10
        -- 0x00063864 ADD
        S.R10 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00063868 ADDI
        S.R17 = BitAnd((S.R0 + (214)), 0xFFFFFFFF)
        -- 0x0006386c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63870
        return
end
EsoDoom.AotBlockInsnCounts[0x6385c] = 5

EsoDoom.AotBlocks[0x63864] = function(S)
        -- 0x00063864 ADD
        S.R10 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00063868 ADDI
        S.R17 = BitAnd((S.R0 + (214)), 0xFFFFFFFF)
        -- 0x0006386c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63870
        return
end
EsoDoom.AotBlockInsnCounts[0x63864] = 3

EsoDoom.AotBlocks[0x63870] = function(S)
        -- 0x00063870 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x00063874 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00063878 BNE
        if S.R10 ~= S.R14 then S.pc = 0x63890 else S.pc = 0x6387c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63870] = 3

EsoDoom.AotBlocks[0x6387c] = function(S)
        -- 0x0006387c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063880 SW
        S.mem[(S.R13 + (0))] = S.R10
        -- 0x00063884 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00063888 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0006388c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6387c] = 5

EsoDoom.AotBlocks[0x63890] = function(S)
        -- 0x00063890 JAL
        S.R1 = 0x63894
        S.pc = 0x54660
        return
end
EsoDoom.AotBlockInsnCounts[0x63890] = 1

EsoDoom.AotBlocks[0x63894] = function(S)
        -- 0x00063894 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063898 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0006389c SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000638a0 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000638a4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000638a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63894] = 6

EsoDoom.AotBlocks[0x638ac] = function(S)
        -- 0x000638ac ADDI
        S.R17 = BitAnd((S.R0 + (1026)), 0xFFFFFFFF)
        -- 0x000638b0 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x638b4
        return
end
EsoDoom.AotBlockInsnCounts[0x638ac] = 2

EsoDoom.AotBlocks[0x638b4] = function(S)
        -- 0x000638b4 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x638bc else S.pc = 0x638b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x638b4] = 1

EsoDoom.AotBlocks[0x638b8] = function(S)
        -- 0x000638b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x638b8] = 1

EsoDoom.AotBlocks[0x638bc] = function(S)
        -- 0x000638bc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000638c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000638c4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000638c8 JAL
        S.R1 = 0x638cc
        S.pc = 0x54660
        return
end
EsoDoom.AotBlockInsnCounts[0x638bc] = 4

EsoDoom.AotBlocks[0x638cc] = function(S)
        -- 0x000638cc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000638d0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000638d4 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000638d8 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000638dc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000638e0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000638e4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000638e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x638cc] = 8

EsoDoom.AotBlocks[0x638ec] = function(S)
        -- 0x000638ec ADDI
        S.R17 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x000638f0 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x638f4
        return
end
EsoDoom.AotBlockInsnCounts[0x638ec] = 2

EsoDoom.AotBlocks[0x638f4] = function(S)
        -- 0x000638f4 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x638fc else S.pc = 0x638f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x638f4] = 1

EsoDoom.AotBlocks[0x638f8] = function(S)
        -- 0x000638f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x638f8] = 1

EsoDoom.AotBlocks[0x638fc] = function(S)
        -- 0x000638fc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00063900 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00063904 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00063908 JAL
        S.R1 = 0x6390c
        S.pc = 0x54660
        return
end
EsoDoom.AotBlockInsnCounts[0x638fc] = 4

EsoDoom.AotBlocks[0x6390c] = function(S)
        -- 0x0006390c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063910 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00063914 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00063918 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0006391c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063920 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00063924 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00063928 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6390c] = 8

EsoDoom.AotBlocks[0x6392c] = function(S)
        -- 0x0006392c LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00063930 LW
        S.R14 = S.mem[(S.R11 + (8))] or 0
        -- 0x00063934 LW
        S.R15 = S.mem[(S.R11 + (16))] or 0
        -- 0x00063938 LW
        S.R7 = S.mem[(S.R11 + (20))] or 0
        -- 0x0006393c LW
        S.R5 = S.mem[(S.R11 + (24))] or 0
        -- 0x00063940 LW
        S.R31 = S.mem[(S.R11 + (28))] or 0
        -- 0x00063944 LW
        S.R30 = S.mem[(S.R11 + (32))] or 0
        -- 0x00063948 LW
        S.R29 = S.mem[(S.R11 + (48))] or 0
        -- 0x0006394c LW
        S.R28 = S.mem[(S.R11 + (64))] or 0
        -- 0x00063950 LW
        S.R6 = S.mem[(S.R11 + (56))] or 0
        -- 0x00063954 LW
        S.R16 = S.mem[(S.R11 + (72))] or 0
        -- 0x00063958 LW
        S.R17 = S.mem[(S.R11 + (76))] or 0
        -- 0x0006395c LW
        S.R12 = S.mem[(S.R11 + (88))] or 0
        -- 0x00063960 SH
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
        -- 0x00063964 SH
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
        -- 0x00063968 LW
        S.R13 = S.mem[(S.R11 + (92))] or 0
        -- 0x0006396c LW
        S.R14 = S.mem[(S.R11 + (104))] or 0
        -- 0x00063970 SW
        S.mem[(S.R10 + (4))] = S.R15
        -- 0x00063974 LW
        S.R15 = S.mem[(S.R11 + (108))] or 0
        -- 0x00063978 SH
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
        -- 0x0006397c SH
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
        -- 0x00063980 SH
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
        -- 0x00063984 SH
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
        -- 0x00063988 SW
        S.mem[(S.R10 + (16))] = S.R29
        -- 0x0006398c SW
        S.mem[(S.R10 + (76))] = S.R28
        -- 0x00063990 SW
        S.mem[(S.R10 + (72))] = S.R6
        -- 0x00063994 SW
        S.mem[(S.R10 + (24))] = S.R16
        -- 0x00063998 SW
        S.mem[(S.R10 + (28))] = S.R17
        -- 0x0006399c SW
        S.mem[(S.R10 + (40))] = S.R12
        -- 0x000639a0 SW
        S.mem[(S.R10 + (44))] = S.R13
        -- 0x000639a4 SW
        S.mem[(S.R10 + (56))] = S.R14
        -- 0x000639a8 SW
        S.mem[(S.R10 + (60))] = S.R15
        -- 0x000639ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6392c] = 33

